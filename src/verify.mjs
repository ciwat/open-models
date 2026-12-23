import fs from 'node:fs';
import path from 'node:path';
import sharp from 'sharp';
import { ROOT, config, within } from './util.mjs';
import { readManifest } from './manifest.mjs';
import { load } from './load.mjs';
import { triangles } from './reduce.mjs';

export async function verify() {
  const problems = [], rows = readManifest(), seen = new Set();
  for (const r of rows) {
    const bad = (m) => problems.push(`${r.source}/${r.id}: ${m}`);
    try {
      if (seen.has(r.path)) bad('duplicate path');
      seen.add(r.path);
      if (!config.allowedLicenses.includes(r.license)) bad(`license ${r.license}`);
      if (!r.sourceUrl) bad('no source URL');
      const dir = within(ROOT, r.path);
      if (r.kind === 'textures') { for (const m of r.maps) if (!fs.existsSync(within(dir, m))) bad(`missing ${m}`); continue; }
      const doc = await load(path.join(dir, 'model.glb'), dir, 'glb');
      const n = triangles(doc);
      if (n >= config.triangleCap) bad(`${n} triangles`);
      if (!fs.existsSync(path.join(dir, 'thumb.webp'))) bad('no thumbnail');
      for (const t of doc.getRoot().listTextures()) {
        const m = await sharp(t.getImage()).metadata();
        if (Math.max(m.width, m.height) > config.textureMax) bad(`texture ${m.width}x${m.height}`);
      }
    } catch (e) { bad(e.message); }
  }
  return { count: rows.length, problems };
}
