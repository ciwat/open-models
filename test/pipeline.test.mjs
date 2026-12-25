import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { Document } from '@gltf-transform/core';
import sharp from 'sharp';

process.env.SAMPLER_CACHE = fs.mkdtempSync(path.join(os.tmpdir(), 'sampler-'));
const { within, config, slug } = await import('../src/util.mjs');
const { reduce, triangles } = await import('../src/reduce.mjs');
const { load, io } = await import('../src/load.mjs');
const { build } = await import('../src/build.mjs');
const { zipSync } = await import('fflate');

/** A textured, wavy grid of 2*n*n triangles. */
async function grid(n, png) {
  const pos = [], uv = [], idx = [];
  for (let y = 0; y <= n; y++) for (let x = 0; x <= n; x++) {
    pos.push(x / n, y / n, 0.05 * Math.sin((x / n) * 9) * Math.cos((y / n) * 7));
    uv.push(x / n, y / n);
  }
  for (let y = 0; y < n; y++) for (let x = 0; x < n; x++) {
    const a = y * (n + 1) + x, b = a + 1, c = a + n + 1, d = c + 1;
    idx.push(a, b, c, b, d, c);
  }
  const doc = new Document(), buf = doc.createBuffer();
  const acc = (type, arr) => doc.createAccessor().setType(type).setArray(arr).setBuffer(buf);
  const tex = doc.createTexture('t').setImage(png).setMimeType('image/png');
  const prim = doc.createPrimitive()
    .setAttribute('POSITION', acc('VEC3', new Float32Array(pos)))
    .setAttribute('TEXCOORD_0', acc('VEC2', new Float32Array(uv)))
    .setIndices(acc('SCALAR', new Uint32Array(idx)))
    .setMaterial(doc.createMaterial('m').setBaseColorTexture(tex));
  doc.createScene().addChild(doc.createNode().setMesh(doc.createMesh().addPrimitive(prim)));
  return doc;
}
const image = (w, alpha) => sharp({ create: { width: w, height: w, channels: 4, background: { r: 200, g: 40, b: 40, alpha } } }).png().toBuffer();

test('reducer gets under the cap and keeps UVs and texture', async () => {
  const doc = await grid(200, await image(2048, 1));
  const r = await reduce(doc, async (d) => -triangles(d));
  assert.equal(r.before, 80000);
  assert.ok(r.after < config.triangleCap && r.after > 5000, String(r.after));
  const prim = r.doc.getRoot().listMeshes()[0].listPrimitives()[0];
  assert.ok(prim.getAttribute('TEXCOORD_0'));
  const meta = await sharp(r.doc.getRoot().listTextures()[0].getImage()).metadata();
  assert.equal(meta.width, config.textureMax);
});

test('resizing a transparent texture on an opaque material keeps its color', async () => {
  const r = await reduce(await grid(4, await image(2048, 0)), async () => 0);
  const { data } = await sharp(r.doc.getRoot().listTextures()[0].getImage()).raw().toBuffer({ resolveWithObject: true });
  assert.ok(data[0] > 180, `red channel was ${data[0]}`);
});

test('paths cannot escape, and outside references are never read', async () => {
  assert.throws(() => within('/a/b', '../c'));
  assert.equal(slug('../../x (A).glb'), 'x-a-glb');
  const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'gltf-'));
  fs.mkdirSync(path.join(dir, 'm'));
  fs.writeFileSync(path.join(dir, 'secret.png'), 'SECRET');
  fs.writeFileSync(path.join(dir, 'm/a.gltf'), JSON.stringify({ asset: { version: '2.0' }, images: [{ uri: '../secret.png' }], textures: [{ source: 0 }] }));
  const doc = await load(path.join(dir, 'm/a.gltf'), path.join(dir, 'm'), 'gltf');
  assert.deepEqual(doc.missing, ['secret.png']);
  assert.ok(!Buffer.from(doc.getRoot().listTextures()[0].getImage()).includes('SECRET'));
});

test('unlisted licenses are refused', async () => {
  await assert.rejects(build({ license: 'CC-BY-NC-4.0', source: 'manual', id: 'x' }), /license not allowed/);
});

async function collect(name, routes) {
  const real = globalThis.fetch;
  globalThis.fetch = async (url) => {
    const hit = Object.entries(routes).find(([k]) => String(url).includes(k));
    return hit ? new Response(Buffer.isBuffer(hit[1]) || hit[1] instanceof Uint8Array || typeof hit[1] === 'string' ? hit[1] : JSON.stringify(hit[1])) : new Response('', { status: 404 });
  };
  try {
    const out = [];
    for await (const item of (await import(`../src/adapters/${name}.mjs`)).discover({ limit: 1 })) out.push({ ...item, got: await item.fetch() });
    return out;
  } finally { globalThis.fetch = real; }
}

// The three tests below use mocked responses; these adapters have not run live.
test('polyhaven adapter', async () => {
  const [a] = await collect('polyhaven', {
    '/assets?type=models': { Chair_01: { name: 'Chair', authors: { Ann: 'All' } } },
    '/files/Chair_01': { gltf: { '1k': { gltf: { url: 'https://x/c.gltf', include: { 'textures/d.jpg': { url: 'https://x/d.jpg' } } } } } },
    'c.gltf': { asset: { version: '2.0' } }, 'd.jpg': Buffer.from('jpg'),
  });
  assert.equal(a.license, 'CC0-1.0');
  assert.ok(fs.existsSync(path.join(a.got.root, 'textures/d.jpg')));
});

test('smithsonian adapter keeps the lightest file per part', async () => {
  const row = (file, quality) => ({ title: 'Bust', content: { uri: `https://x/${file}`, quality, model_url: '3d_package:abcd1234' } });
  const [a] = await collect('smithsonian', {
    'file/search': { rowCount: 3, rows: [row('bust-high.glb', 'High'), row('bust-low.glb', 'Low'), row('bust-med.glb', 'Medium')] },
    'bust-low.glb': Buffer.from('glTF'),
  });
  assert.equal(a.sourceUrl, 'https://x/bust-low.glb');
});

test('threedscans adapter unzips a scan', async () => {
  const [a] = await collect('threedscans', {
    'scan.stl.zip': zipSync({ 'scan.stl': new Uint8Array([1, 2, 3]), '__MACOSX/x.stl': new Uint8Array([1]) }),
    '/uncategorized/siren/': '<a href="https://threedscans.com/wp-content/uploads/2025/10/scan.stl.zip">get</a>',
    'threedscans.com/': '<a href="https://threedscans.com/uncategorized/siren/">Siren</a>',
  });
  assert.equal(a.id, 'siren');
  assert.equal(fs.statSync(a.got.file).size, 3);
});

test('ambientcg adapter extracts only known maps', async () => {
  const zip = zipSync({ 'Rock_1K-JPG_Color.jpg': new Uint8Array([1]), '../../evil.sh': new Uint8Array([1]) });
  const [a] = await collect('ambientcg', {
    'api/v3/assets': { assets: [{ id: 'Rock', title: 'Rock', url: 'https://x', downloads: [{ attributes: '1K-JPG', url: 'https://x/r.zip' }] }] },
    'r.zip': zip,
  });
  const { extractMaps } = await import('../src/adapters/ambientcg.mjs');
  assert.deepEqual(extractMaps(a.got.file, path.join(a.got.root, 'maps')), ['color.jpg']);
});

test('4K PBR maps are all downscaled to the limit', async () => {
  const doc = await grid(4, await image(4096, 1));
  const m = doc.getRoot().listMaterials()[0];
  const add = (name, png) => doc.createTexture(name).setImage(png).setMimeType('image/png');
  m.setNormalTexture(add('n', await image(4096, 1))).setMetallicRoughnessTexture(add('r', await image(2048, 1)));
  const r = await reduce(doc, async () => 0);
  for (const t of r.doc.getRoot().listTextures()) assert.equal((await sharp(t.getImage()).metadata()).width, config.textureMax);
});

test('museum credits are read, and unclear ones are refused', async () => {
  const { parseCredit } = await import('../src/adapters/museum.mjs');
  const a = parseCredit('Stele by Cleveland Museum of Art, Ohio on Sketchfab, CC0, https://sketchfab.com/3d-models/abc\n');
  assert.deepEqual([a.title, a.creator, a.license], ['Stele', 'Cleveland Museum of Art, Ohio', 'CC0-1.0']);
  const b = parseCredit('Brain by HRA, NIH 3D 3DPX-020960, CC-BY 4.0, https://3d.nih.gov/entries/3DPX-020960');
  assert.deepEqual([b.title, b.creator, b.license], ['Brain', 'HRA', 'CC-BY-4.0']);
  assert.equal(parseCredit('Bell by X on Sketchfab, CC BY-ND, https://sketchfab.com/3d-models/abc'), null);
});
