// Turn a selection made in the gallery into a folder Max/Jitter can load.
import fs from 'node:fs';
import path from 'node:path';
import { unweld, normals } from '@gltf-transform/functions';
import { ROOT, within, slug } from './util.mjs';
import { readManifest } from './manifest.mjs';
import { load, io } from './load.mjs';
import { triangles } from './reduce.mjs';
import { maxpat } from './maxpat.mjs';

export async function pack(selectionFile) {
  const sel = JSON.parse(fs.readFileSync(selectionFile, 'utf8'));
  const rows = new Map(readManifest().map((r) => [`${r.source}/${r.id}`, r]));
  const name = slug(sel.name || 'pack');
  const out = path.join(ROOT, 'packs', name);
  fs.rmSync(out, { recursive: true, force: true });
  fs.mkdirSync(out, { recursive: true });
  const models = [], skipped = [];
  for (const { source, id } of sel.models) {
    // Only ids present in the manifest are used, never paths from the selection file.
    const row = rows.get(`${source}/${id}`);
    if (!row || row.kind === 'textures') { skipped.push(`${source}/${id}: not a model in the library`); continue; }
    try {
      // Max looks files up by name, so every file name must be unique in the pack.
      const key = `${slug(source)}-${slug(id)}`;
      const dir = path.join(out, 'models', key);
      const src = within(ROOT, row.path);
      const doc = await load(path.join(src, 'model.glb'), src, 'glb');
      // Faceted models have no normals, which would leave them unlit.
      const bare = doc.getRoot().listMeshes().some((m) => m.listPrimitives().some((p) => p.getMode() === 4 && !p.getAttribute('NORMAL')));
      if (bare) await doc.transform(unweld(), normals({ overwrite: false }));
      doc.getRoot().listBuffers().forEach((b, i) => b.setURI(`${key}${i ? '-' + i : ''}.bin`));
      doc.getRoot().listTextures().forEach((t, i) => t.setURI(`${key}-tex${i}.${t.getMimeType() === 'image/jpeg' ? 'jpg' : 'png'}`));
      fs.mkdirSync(dir, { recursive: true });
      await io.write(path.join(dir, `${key}.gltf`), doc);
      models.push({
        name: row.title, file: `models/${key}/${key}.gltf`, triangles: triangles(doc),
        source: row.source, creator: row.creator, license: row.license, sourceUrl: row.sourceUrl,
      });
    } catch (e) { skipped.push(`${source}/${id}: ${e.message}`); }
  }
  fs.writeFileSync(path.join(out, 'pack.json'), JSON.stringify({ name, models }, null, 2));
  fs.writeFileSync(path.join(out, 'CREDITS.md'), `# ${name}\n\nModels were converted and may be simplified.\n\n` +
    models.map((m) => `- ${m.name}: ${m.creator || m.source}, ${m.license}, ${m.sourceUrl}`).join('\n') + '\n');
  fs.copyFileSync(path.join(ROOT, 'max/packloader.js'), path.join(out, 'packloader.js'));
  fs.writeFileSync(path.join(out, `${name}.maxpat`), JSON.stringify(maxpat(), null, 2));
  return { out, models, skipped };
}
