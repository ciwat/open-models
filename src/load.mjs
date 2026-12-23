import fs from 'node:fs';
import path from 'node:path';
import { NodeIO, Document } from '@gltf-transform/core';
import { ALL_EXTENSIONS } from '@gltf-transform/extensions';
import { MeshoptDecoder, MeshoptSimplifier } from 'meshoptimizer';
import draco3d from 'draco3dgltf';
import { within } from './util.mjs';

await MeshoptDecoder.ready;
await MeshoptSimplifier.ready;
export const io = new NodeIO()
  .registerExtensions(ALL_EXTENSIONS)
  .registerDependencies({ 'meshopt.decoder': MeshoptDecoder, 'draco3d.decoder': await draco3d.createDecoderModule() });

// 1x1 gray PNG, stands in for textures the upstream repository never shipped.
const GRAY = Buffer.from('iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAAAAAA6fptVAAAACklEQVR4nGNoAAAAggCBd81ytgAAAABJRU5ErkJggg==', 'base64');

/**
 * Resolve a model's file references ourselves: never outside its own folder
 * (that would leak local files into published assets), tolerant of wrong case
 * and Windows separators.
 */
function resolveRef(uri, file, root) {
  if (/^[a-z]{2,}:/i.test(uri)) throw new Error(`external URL in model: ${uri}`);
  const rel = decodeURIComponent(uri).replace(/\\/g, '/');
  let target;
  // A reference outside the folder is never read; treat it as missing.
  try { target = within(root, path.join(path.relative(root, path.dirname(file)), rel)); } catch { return null; }
  if (!fs.existsSync(target)) {
    const want = path.basename(rel).toLowerCase();
    const hit = fs.readdirSync(path.dirname(file)).find((n) => n.toLowerCase() === want);
    if (!hit) return null;
    target = path.join(path.dirname(file), hit);
  }
  within(fs.realpathSync(root), fs.realpathSync(target));
  return target;
}

export async function load(file, root, format) {
  if (format === 'stl') return fromStl(file);
  const bytes = fs.readFileSync(file);
  const isGlb = bytes.subarray(0, 4).toString() === 'glTF';
  const json = isGlb ? JSON.parse(bytes.subarray(20, 20 + bytes.readUInt32LE(12)).toString()) : JSON.parse(bytes.toString());
  // Read the GLB binary chunk ourselves so external files can be resolved below.
  const resources = {};
  if (isGlb) {
    const at = 20 + bytes.readUInt32LE(12);
    if (at + 8 <= bytes.length && json.buffers?.[0] && !json.buffers[0].uri) {
      resources['__bin'] = bytes.subarray(at + 8, at + 8 + bytes.readUInt32LE(at));
      json.buffers[0].uri = '__bin';
    }
  }
  const missing = [];
  for (const [kind, list] of [['buffer', json.buffers || []], ['image', json.images || []]]) {
    for (const r of list) {
      if (!r.uri || r.uri.startsWith('data:') || r.uri === '__bin') continue;
      const target = resolveRef(r.uri, file, root);
      if (target && (kind === 'buffer' || /\.(png|jpe?g|webp|ktx2)$/i.test(target))) {
        resources[r.uri] = fs.readFileSync(target);
        if (kind === 'image') r.mimeType ||= `image/${path.extname(target).slice(1).toLowerCase().replace('jpg', 'jpeg')}`;
      } else if (kind === 'image') {
        missing.push(path.basename(r.uri.replace(/\\/g, '/')));
        resources[r.uri] = GRAY;
        r.mimeType = 'image/png';
      } else throw new Error(`missing referenced file: ${r.uri}`);
    }
  }
  // Inline data: URIs.
  for (const [i, r] of [...(json.buffers || []), ...(json.images || [])].entries()) {
    if (!r.uri?.startsWith('data:')) continue;
    r.mimeType ||= r.uri.slice(5, r.uri.indexOf(';'));
    resources[`__data${i}`] = Buffer.from(r.uri.slice(r.uri.indexOf(',') + 1), 'base64');
    r.uri = `__data${i}`;
  }
  const doc = await io.readJSON({ json, resources });
  doc.setLogger({ debug() {}, info() {}, warn() {}, error() {} });
  // Decoded on read; drop the extensions so output is plain glTF.
  for (const e of doc.getRoot().listExtensionsUsed()) if (/draco|meshopt/i.test(e.extensionName)) e.dispose();
  if (missing.length) doc.missing = missing;
  return doc;
}

const PRE_LIMIT = 400000;

/** Merge identical positions (STL repeats every corner). Open-addressing hash. */
function weldPositions(pos) {
  const n = pos.length / 3, bits = new Uint32Array(pos.buffer, pos.byteOffset, pos.length);
  let cap = 1;
  while (cap < n * 2) cap *= 2;
  const table = new Int32Array(cap).fill(-1), indices = new Uint32Array(n), out = new Float32Array(pos.length);
  let count = 0;
  for (let v = 0; v < n; v++) {
    const x = bits[v * 3], y = bits[v * 3 + 1], z = bits[v * 3 + 2];
    let h = (Math.imul(x, 73856093) ^ Math.imul(y, 19349663) ^ Math.imul(z, 83492791)) >>> 0;
    h = (h ^ (h >>> 16)) & (cap - 1);
    for (;;) {
      const i = table[h];
      if (i < 0) { table[h] = count; out.set(pos.subarray(v * 3, v * 3 + 3), count * 3); indices[v] = count++; break; }
      if (out[i * 3] === pos[v * 3] && out[i * 3 + 1] === pos[v * 3 + 1] && out[i * 3 + 2] === pos[v * 3 + 2]) { indices[v] = i; break; }
      h = (h + 1) & (cap - 1);
    }
  }
  return { positions: out.slice(0, count * 3), indices };
}

/** Drop vertices no triangle uses. */
function compact(positions, indices) {
  const map = new Int32Array(positions.length / 3).fill(-1), out = new Float32Array(positions.length);
  let count = 0;
  for (let i = 0; i < indices.length; i++) {
    const v = indices[i];
    if (map[v] < 0) { out.set(positions.subarray(v * 3, v * 3 + 3), count * 3); map[v] = count++; }
    indices[i] = map[v];
  }
  return { positions: out.slice(0, count * 3), indices };
}

/** Binary or ASCII STL -> Document. STL is Z-up and colorless. */
function fromStl(file) {
  const buf = fs.readFileSync(file);
  let pos;
  if (buf.length >= 84 && buf.length === 84 + 50 * buf.readUInt32LE(80)) {
    const n = buf.readUInt32LE(80);
    pos = new Float32Array(n * 9);
    for (let t = 0; t < n; t++) for (let i = 0; i < 9; i++) pos[t * 9 + i] = buf.readFloatLE(84 + t * 50 + 12 + i * 4);
  } else {
    pos = Float32Array.from([...buf.toString().matchAll(/vertex\s+(\S+)\s+(\S+)\s+(\S+)/g)].flatMap((m) => [+m[1], +m[2], +m[3]]));
  }
  if (!pos.length) throw new Error('empty or unreadable STL');
  for (let i = 0; i < pos.length; i += 3) [pos[i + 1], pos[i + 2]] = [pos[i + 2], -pos[i + 1]];
  const sourceTriangles = pos.length / 9;
  let { positions, indices } = weldPositions(pos);
  if (indices.length / 3 > PRE_LIMIT) {
    const [fewer] = MeshoptSimplifier.simplify(indices, positions, 3, PRE_LIMIT * 3, 0.01, []);
    ({ positions, indices } = compact(positions, new Uint32Array(fewer)));
  }
  const doc = new Document();
  doc.sourceTriangles = sourceTriangles;
  const buffer = doc.createBuffer();
  const acc = doc.createAccessor().setType('VEC3').setArray(positions).setBuffer(buffer);
  const idx = doc.createAccessor().setType('SCALAR').setArray(indices).setBuffer(buffer);
  const mat = doc.createMaterial('plain').setBaseColorFactor([0.7, 0.7, 0.7, 1]).setMetallicFactor(0).setRoughnessFactor(0.8);
  const prim = doc.createPrimitive().setAttribute('POSITION', acc).setIndices(idx).setMaterial(mat);
  doc.createScene().addChild(doc.createNode('model').setMesh(doc.createMesh().addPrimitive(prim)));
  return doc;
}
