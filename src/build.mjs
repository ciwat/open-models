import fs from 'node:fs';
import path from 'node:path';
import { ROOT, config, sha256, slug } from './util.mjs';
import { load, io } from './load.mjs';
import { reduce } from './reduce.mjs';
import { soup, bounds, render, colorDiff, shapeError, png } from './check.mjs';
import { extractMaps } from './adapters/ambientcg.mjs';

export async function build(item) {
  if (!config.allowedLicenses.includes(item.license)) throw new Error(`license not allowed: ${item.license}`);
  const { file, root } = item.fetch ? await item.fetch() : item;
  if (fs.statSync(file).size > config.maxSourceMB * 1e6) throw new Error('source file too large');
  const rel = path.posix.join('assets', item.source, slug(item.id));
  const out = path.join(ROOT, rel);
  const base = {
    source: item.source, id: slug(item.id), title: item.title, creator: item.creator, license: item.license,
    licenseUrl: item.licenseUrl, sourceUrl: item.sourceUrl, retrieved: new Date().toISOString().slice(0, 10),
    sourceSha256: sha256(file), path: rel, ...(item.note && { note: item.note }),
  };

  if (item.format === 'textures') {
    const maps = extractMaps(file, out);
    if (!maps.length) throw new Error('no texture maps in archive');
    return { ...base, kind: 'textures', maps };
  }

  const doc = await load(file, root, item.format);
  const src = await soup(doc);
  const frame = bounds(src);
  const before = render(src, frame);
  const note = [item.note, doc.missing && `textures missing upstream: ${doc.missing.join(', ')}`].filter(Boolean).join('; ');
  // Lower is better: surface distance (% of size) plus visible color change.
  const r = await reduce(doc, async (candidate) => {
    const t = await soup(candidate);
    return t.length ? shapeError(src, t, frame) + colorDiff(before, render(t, frame)) / 4 : Infinity;
  });
  const red = await soup(r.doc);
  const after = render(red, frame);
  if (!red.length) throw new Error('nothing left to draw');
  if (r.after >= config.triangleCap) throw new Error(`still ${r.after} triangles`);
  const changed = r.after !== (doc.sourceTriangles || r.before);
  const error = changed ? shapeError(src, red, frame) : 0;
  const color = colorDiff(before, after);
  const reasons = [
    r.crude && 'crude simplification',
    error > config.reviewShapeErrorPct && 'shape changed',
    color > config.reviewColorDiff && 'color changed',
    doc.missing && 'missing texture',
  ].filter(Boolean);

  fs.mkdirSync(out, { recursive: true });
  await io.write(path.join(out, 'model.glb'), r.doc);
  await png(after).webp({ quality: 80 }).toFile(path.join(out, 'thumb.webp'));
  return {
    ...base, kind: 'model', triangles: { before: doc.sourceTriangles || r.before, after: r.after }, steps: r.steps, faceted: r.faceted,
    shapeErrorPct: +error.toFixed(2), colorDiff: +color.toFixed(1), bytes: fs.statSync(path.join(out, 'model.glb')).size,
    ...(note && { note }), review: reasons.length > 0, ...(reasons.length && { reviewReasons: reasons }),
  };
}
