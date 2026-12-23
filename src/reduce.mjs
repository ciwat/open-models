import { dedup, prune, flatten, join, weld, dequantize, unpartition, compactPrimitive, cloneDocument, listTextureSlots } from '@gltf-transform/functions';
import { MeshoptSimplifier } from 'meshoptimizer';
import sharp from 'sharp';
import { config } from './util.mjs';

await MeshoptSimplifier.ready;

/** Every drawn triangle primitive with its world matrix (instances repeat). */
export function instances(doc) {
  const out = [];
  for (const scene of doc.getRoot().listScenes()) scene.traverse((node) => {
    for (const prim of node.getMesh()?.listPrimitives() || []) if (prim.getMode() >= 4) out.push({ prim, m: node.getWorldMatrix() });
  });
  return out;
}
const triCount = (p) => {
  const n = (p.getIndices() || p.getAttribute('POSITION')).getCount();
  return p.getMode() === 4 ? n / 3 : n - 2;
};
export const triangles = (doc) => Math.round(instances(doc).reduce((s, i) => s + triCount(i.prim), 0));

/** UVs and vertex colors, weighted so the simplifier avoids smearing them. */
function attributes(prim) {
  const parts = [['TEXCOORD_0', 2, 0.5], ['COLOR_0', 3, 0.5]]
    .map(([name, size, w]) => ({ acc: prim.getAttribute(name), size, w }))
    .filter((p) => p.acc);
  const stride = parts.reduce((s, p) => s + p.size, 0);
  if (!stride) return null;
  const count = prim.getAttribute('POSITION').getCount();
  const data = new Float32Array(count * stride);
  const el = [];
  for (let v = 0; v < count; v++) {
    let o = v * stride;
    for (const p of parts) { p.acc.getElement(v, el); for (let k = 0; k < p.size; k++) data[o++] = el[k]; }
  }
  return { data, stride, weights: parts.flatMap((p) => Array(p.size).fill(p.w)) };
}

/** One simplification pass toward `ratio` of each primitive's triangles. */
function pass(doc, ratio, error, flags) {
  eachPrim(doc, (prim, idx, pos) => {
    const target = Math.floor((idx.length / 3) * ratio) * 3;
    return target >= idx.length ? null : simplify(prim, idx, pos, target, error, flags);
  });
}

function simplify(prim, idx, pos, target, error, flags) {
  const a = attributes(prim);
  return (a
    ? MeshoptSimplifier.simplifyWithAttributes(idx, pos, 3, a.data, a.stride, a.weights, null, target, error, flags)
    : MeshoptSimplifier.simplify(idx, pos, 3, target, error, flags))[0];
}

/** Replace each triangle primitive's indices with fn's result (null = leave alone). */
function eachPrim(doc, fn) {
  const done = new Set();
  for (const { prim, m } of instances(doc)) {
    if (done.has(prim) || prim.getMode() !== 4 || !prim.getIndices() || prim.listTargets().length || prim.isDisposed()) continue;
    done.add(prim);
    const idx = new Uint32Array(prim.getIndices().getArray());
    const pos = new Float32Array(prim.getAttribute('POSITION').getArray());
    const out = fn(prim, idx, pos, Math.max(Math.hypot(m[0], m[1], m[2]), Math.hypot(m[4], m[5], m[6]), Math.hypot(m[8], m[9], m[10])) || 1);
    if (!out) continue;
    if (!out.length) { prim.dispose(); continue; }
    const old = prim.getIndices();
    prim.setIndices(doc.createAccessor().setType('SCALAR').setArray(new Uint32Array(out)).setBuffer(old.getBuffer()));
    compactPrimitive(prim);
  }
}

function diagonal(doc) {
  const lo = [Infinity, Infinity, Infinity], hi = [-Infinity, -Infinity, -Infinity];
  for (const { prim, m } of instances(doc)) {
    const P = prim.getAttribute('POSITION'), p = [];
    for (let i = 0; i < P.getCount(); i++) {
      P.getElement(i, p);
      for (let a = 0; a < 3; a++) {
        const v = m[a] * p[0] + m[4 + a] * p[1] + m[8 + a] * p[2] + m[12 + a];
        if (v < lo[a]) lo[a] = v;
        if (v > hi[a]) hi[a] = v;
      }
    }
  }
  return Math.hypot(...hi.map((h, i) => h - lo[i])) || 1;
}

/**
 * Spend the budget by error, not by ratio: find the smallest world-space error
 * limit, shared by every part, that fits under the cap.
 */
function uniformError(doc, cap, flags) {
  const size = diagonal(doc);
  const at = (rel) => {
    const copy = cloneDocument(doc);
    eachPrim(copy, (prim, idx, pos, scale) => simplify(prim, idx, pos, 0, (rel * size) / scale, [...flags, 'ErrorAbsolute']));
    return copy;
  };
  let lo = Math.log(1e-5), hi = Math.log(0.5), best = null, rel = null;
  for (let i = 0; i < 11; i++) {
    const mid = (lo + hi) / 2, copy = at(Math.exp(mid));
    const n = triangles(copy);
    if (n < cap) { best = copy; rel = Math.exp(mid); hi = mid; if (n > cap * 0.93) break; }
    else lo = mid;
  }
  return best && { doc: best, label: `error=${rel.toExponential(1)}` };
}

const COLOR_SLOTS = ['baseColorTexture', 'emissiveTexture', 'diffuseTexture'];
const PLAIN_SLOTS = [...COLOR_SLOTS, 'normalTexture', 'occlusionTexture', 'metallicRoughnessTexture'];

/**
 * Downscale only. Alpha is dropped first when nothing uses it, because resizing
 * with alpha blacks out color under transparent pixels. Large opaque color maps
 * become JPEG; everything else stays lossless PNG (or JPEG if it already was).
 */
async function textures(doc) {
  const list = doc.getRoot().listTextures();
  const max = list.length > 16 ? config.textureMax / 2 : config.textureMax;
  for (const t of list) {
    const data = t.getImage();
    if (!data || t.getMimeType() === 'image/ktx2') continue;
    const meta = await sharp(data).metadata();
    const slots = listTextureSlots(t);
    const parents = t.listParents().filter((p) => p.propertyType === 'Material');
    const opaque = slots.every((s) => PLAIN_SLOTS.includes(s)) &&
      !(slots.some((s) => s === 'baseColorTexture') && parents.some((m) => m.getAlphaMode() !== 'OPAQUE'));
    const big = Math.max(meta.width, meta.height) > max;
    const isJpeg = t.getMimeType() === 'image/jpeg';
    const toJpeg = isJpeg || (opaque && slots.every((s) => COLOR_SLOTS.includes(s)) && data.byteLength > 256e3);
    const keep = !big && (isJpeg || (t.getMimeType() === 'image/png' && !toJpeg));
    if (keep) continue;
    let img = sharp(data);
    if (opaque && meta.hasAlpha) {
      const raw = await img.removeAlpha().raw().toBuffer({ resolveWithObject: true });
      img = sharp(raw.data, { raw: raw.info });
    }
    if (big) img = img.resize(max, max, { fit: 'inside' });
    img = toJpeg ? img.jpeg({ quality: config.jpegQuality, chromaSubsampling: '4:4:4' }) : img.png({ compressionLevel: 9 });
    t.setImage(new Uint8Array(await img.toBuffer())).setMimeType(toJpeg ? 'image/jpeg' : 'image/png');
    if (t.getURI()) t.setURI(t.getURI().replace(/\.\w+$/, toJpeg ? '.jpg' : '.png'));
  }
  for (const e of doc.getRoot().listExtensionsUsed()) {
    if (e.extensionName === 'EXT_texture_webp' && !doc.getRoot().listTextures().some((t) => t.getMimeType() === 'image/webp')) e.dispose();
  }
}

/**
 * Bring a document under the triangle cap. Gentle simplification first; if that
 * is not enough, try several methods and keep the one `score` likes best.
 * Returns { doc, before, after, steps, faceted, crude }.
 */
export async function reduce(input, score) {
  const cap = config.triangleCap;
  const before = triangles(input);
  let doc = input;
  await doc.transform(dequantize(), dedup(), flatten(), join(), weld());
  await textures(doc);
  const steps = [];
  let faceted = false, crude = false;
  for (const error of [0.002, 0.01]) {
    if (triangles(doc) < cap) break;
    pass(doc, (cap * 0.98) / triangles(doc), error, ['LockBorder']);
    steps.push(`gentle:${error}=${triangles(doc)}`);
  }
  if (triangles(doc) >= cap) {
    faceted = true;
    // Restart from the untouched mesh so the gentle passes don't bias the result.
    for (const { prim } of instances(doc)) for (const k of ['NORMAL', 'TANGENT']) if (!prim.listTargets().length) prim.setAttribute(k, null);
    await doc.transform(weld());
    const candidates = [];
    for (const [name, flags] of [['seams', ['Permissive']], ['seams-prune', ['Permissive', 'Prune']], ['borders-prune', ['Prune']]]) {
      const c = uniformError(doc, cap, flags);
      if (c) candidates.push({ ...c, label: `${name} ${c.label}` });
    }
    const sloppy = cloneDocument(doc);
    for (let i = 0; i < 6 && triangles(sloppy) >= cap; i++) {
      const ratio = (cap * 0.95) / triangles(sloppy);
      eachPrim(sloppy, (prim, idx, pos) => MeshoptSimplifier.simplifySloppy(idx, pos, 3, null, Math.floor((idx.length / 3) * ratio) * 3, 1)[0]);
    }
    if (triangles(sloppy) < cap) candidates.push({ doc: sloppy, label: 'sloppy', crude: true });
    if (!candidates.length) throw new Error('could not get under the cap');
    for (const c of candidates) c.score = await score(c.doc);
    const best = candidates.sort((a, b) => a.score - b.score)[0];
    doc = best.doc;
    crude = !!best.crude;
    steps.push(`${best.label}=${triangles(doc)}`);
  }
  await doc.transform(prune({ keepAttributes: true, keepSolidTextures: true }), unpartition());
  return { doc, before, after: triangles(doc), steps, faceted, crude };
}
