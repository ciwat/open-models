// Builds the "bones & art" sample pack for the spice rack from the low-poly library:
// glb (<=18k tris) -> ~3k tris, Z-up, centred, bounding-sphere radius 1, baseColor texture 512px, as Wavefront OBJ + MTL.
// usage (from the repo root): node pack/build_pack.mjs <outdir>
import fs from 'node:fs';
import path from 'node:path';
import sharp from 'sharp';
import { dequantize, flatten, join, weld } from '@gltf-transform/functions';
import { MeshoptSimplifier } from 'meshoptimizer';
import { io } from '../../src/load.mjs';
import { instances } from '../../src/reduce.mjs';

await MeshoptSimplifier.ready;
const ROOT = path.resolve(import.meta.dirname, '..', '..');
const OUT = path.resolve(process.argv[2] || 'pack-out');
const TARGET = 3000, TEX = 512;
const M = Object.fromEntries(fs.readFileSync(path.join(ROOT, 'manifest.jsonl'), 'utf8').trim().split('\n').map((l) => { const j = JSON.parse(l); return [j.id, j]; }));

// id in manifest, rack id/label, rack settings. buoyancy < 0 sinks; size is the world radius of the bounding sphere.
const PICKS = [
  { src: 'paldeerskull-150k-374c9ce6', id: 'deer-skull', label: 'Deer skull', kind: 'bone', size: 0.05, buoyancy: -0.1 },
  { src: 'bison-bison-linnaeus-150k-0fbaef49', id: 'bison-femur', label: 'Bison femur', kind: 'bone', size: 0.055, buoyancy: -0.3 },
  { src: 'odocoileus-hemionus-150k-7cb2b584', id: 'deer-vertebra', label: 'Vertebra', kind: 'bone', size: 0.04, buoyancy: -0.3 },
  { src: 'smilodon-fatalis-leidy-150k-e5c4a249', id: 'sabre-tooth', label: 'Sabre tooth', kind: 'bone', size: 0.04, buoyancy: -0.2 },
  { src: 'nmafa-74-20-1a-150k-7278c2f4', id: 'tusk', label: 'Tusk', kind: 'bone', size: 0.055, buoyancy: 0.2 },
  { src: 'bison-latifrons-150k-9cf56d8d', id: 'bison-teeth', label: 'Bison teeth', kind: 'bone', size: 0.04, buoyancy: -0.4 },
  { src: 'f1980-191-mesh-smooth-textured-150k-8ce88125', id: 'baluster-vase', label: 'Baluster vase', kind: 'art', size: 0.05, buoyancy: -0.2 },
  { src: 'f1980-193-smooth-textured-150k-8ce88125', id: 'beaker-vase', label: 'Beaker vase', kind: 'art', size: 0.045, buoyancy: -0.2 },
  { src: 'figure-of-a-dancer-150k-e35def04', id: 'dancer', label: 'Dancer figurine', kind: 'art', size: 0.05, buoyancy: -0.3 },
  { src: 'incense-burner-in-the-form-of-a-mountain-boshanlu-150k-45d9a664', id: 'incense-burner', label: 'Incense burner', kind: 'art', size: 0.045, buoyancy: -0.3 },
  { src: 'f1930-54-part-01-smartscan-fixed-textured-150k-8ce88125', id: 'ritual-vessel', label: 'Ritual vessel', kind: 'art', size: 0.05, buoyancy: -0.4 },
  { src: 'furniture-bits-pictureframe-large-a', id: 'picture-frame', label: 'Picture frame', kind: 'art', size: 0.05, buoyancy: 0.6 },
];
const strip = (s) => s.replace(/<[^>]+>/g, '');

fs.mkdirSync(path.join(OUT, 'models'), { recursive: true });
const items = [], credits = [];
for (const pk of PICKS) {
  const m = M[pk.src]; if (!m) throw new Error('not in manifest: ' + pk.src);
  if (m.license !== 'CC0-1.0') throw new Error(`${pk.src}: license ${m.license}, expected CC0-1.0`);
  const doc = await io.read(path.join(ROOT, m.path, 'model.glb'));
  await doc.transform(dequantize(), flatten(), join(), weld());
  const inst = instances(doc);
  if (inst.length !== 1) throw new Error(`${pk.src}: ${inst.length} primitives after join`);
  const { prim, m: W } = inst[0];
  const P = prim.getAttribute('POSITION'), N = prim.getAttribute('NORMAL'), T = prim.getAttribute('TEXCOORD_0');
  const count = P.getCount();
  let idx = new Uint32Array(prim.getIndices().getArray());
  const pos = new Float32Array(P.getArray());
  const tris0 = idx.length / 3;
  if (tris0 > TARGET) {
    const uv = new Float32Array(T.getArray());
    idx = MeshoptSimplifier.simplifyWithAttributes(idx, pos, 3, uv, 2, [0.5, 0.5], null, TARGET * 3, 0.08, [])[0];
  }
  // compact, bake world matrix + Y-up -> Z-up, centre, normalise to a bounding sphere of radius 1
  const remap = new Map(), vs = [];
  for (const i of idx) if (!remap.has(i)) { remap.set(i, vs.length); vs.push(i); }
  const wp = vs.map((i) => {
    const x = pos[3 * i], y = pos[3 * i + 1], z = pos[3 * i + 2];
    const X = W[0] * x + W[4] * y + W[8] * z + W[12], Y = W[1] * x + W[5] * y + W[9] * z + W[13], Z = W[2] * x + W[6] * y + W[10] * z + W[14];
    return [X, -Z, Y];
  });
  const lo = [0, 1, 2].map((a) => Math.min(...wp.map((p) => p[a]))), hi = [0, 1, 2].map((a) => Math.max(...wp.map((p) => p[a])));
  const c = lo.map((l, a) => (l + hi[a]) / 2);
  const R = Math.max(...wp.map((p) => Math.hypot(p[0] - c[0], p[1] - c[1], p[2] - c[2]))) || 1;
  const nrm = N ? vs.map((i) => { const e = []; N.getElement(i, e); const X = W[0] * e[0] + W[4] * e[1] + W[8] * e[2], Y = W[1] * e[0] + W[5] * e[1] + W[9] * e[2], Z = W[2] * e[0] + W[6] * e[1] + W[10] * e[2]; const l = Math.hypot(X, Y, Z) || 1; return [X / l, -Z / l, Y / l]; }) : null;
  const uvs = vs.map((i) => { const e = []; T.getElement(i, e); return [e[0], 1 - e[1]]; });
  // texture
  const mat = prim.getMaterial();
  const tex = mat?.getBaseColorTexture();
  let mtl = `newmtl ${pk.id}\nKa 1 1 1\nKd 1 1 1\nKs 0.05 0.05 0.05\nNs 12\n`;
  if (tex) {
    await sharp(Buffer.from(tex.getImage())).resize(TEX, TEX, { fit: 'inside', withoutEnlargement: true }).jpeg({ quality: 85 }).toFile(path.join(OUT, 'models', pk.id + '.jpg'));
    mtl += `map_Kd ${pk.id}.jpg\n`;
  } else {
    // the library keeps only normal/occlusion maps for these (no colour map), so give them a material colour
    const hex = pk.kind === 'bone' ? '#e8dcc0' : '#d6cdbc', k = [1, 3, 5].map((i) => parseInt(hex.slice(i, i + 2), 16) / 255);
    mtl = mtl.replace('Kd 1 1 1', `Kd ${k.map((v) => v.toFixed(3)).join(' ')}`);
  }
  fs.writeFileSync(path.join(OUT, 'models', pk.id + '.mtl'), mtl);
  let o = `# ${pk.label}: ${strip(m.title)}\n# ${m.creator}, ${m.license}, ${m.sourceUrl}\n# derived from the low-poly library: simplified to ${idx.length / 3} triangles, Z-up, bounding sphere radius 1\nmtllib ${pk.id}.mtl\no ${pk.id}\n`;
  for (const p of wp) o += `v ${((p[0] - c[0]) / R).toFixed(5)} ${((p[1] - c[1]) / R).toFixed(5)} ${((p[2] - c[2]) / R).toFixed(5)}\n`;
  for (const t of uvs) o += `vt ${t[0].toFixed(5)} ${t[1].toFixed(5)}\n`;
  if (nrm) for (const n of nrm) o += `vn ${n[0].toFixed(4)} ${n[1].toFixed(4)} ${n[2].toFixed(4)}\n`;
  o += `usemtl ${pk.id}\ns 1\n`;
  for (let t = 0; t < idx.length; t += 3) {
    const f = [0, 1, 2].map((k) => remap.get(idx[t + k]) + 1);
    // the Y-up -> Z-up map (x,-z,y) is a proper rotation, so winding is unchanged
    o += nrm ? `f ${f.map((v) => `${v}/${v}/${v}`).join(' ')}\n` : `f ${f.map((v) => `${v}/${v}`).join(' ')}\n`;
  }
  fs.writeFileSync(path.join(OUT, 'models', pk.id + '.obj'), o);
  // rack entry: one primitive slot, loaded as a jit.gl.model; texture colours are kept (no tint)
  items.push({
    id: pk.id, label: pk.label, cat: 'Bones & art (sample pack)', model: `models/${pk.id}.obj`, size: pk.size,
    color: pk.kind === 'bone' ? '#e8dcc0' : '#9ab0c0', behave: 'float', buoyancy: pk.buoyancy, drag: 0.6, tumble: pk.kind === 'bone' ? 1 : 0.5,
    bump: 0.5, occlusion: 0.6, stain: 0.02, count: { pinch: 1, shake: 3, pour: 1 },
  });
  credits.push({ id: pk.id, title: strip(m.title), creator: m.creator, license: m.license, licenseUrl: m.licenseUrl, sourceUrl: m.sourceUrl, libraryPath: m.path, trianglesBefore: tris0, trianglesAfter: idx.length / 3 });
  console.log(pk.id.padEnd(16), `${tris0} -> ${idx.length / 3} tris`, tex ? 'tex' : 'flat', 'R=' + R.toFixed(3));
}
fs.writeFileSync(path.join(OUT, 'herbs_pack_bones_art.json'), JSON.stringify({ herbs: items }, null, 1));
fs.writeFileSync(path.join(OUT, 'pack-credits.json'), JSON.stringify(credits, null, 1));
