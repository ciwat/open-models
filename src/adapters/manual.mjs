import fs from 'node:fs';
import path from 'node:path';
import { ROOT, CACHE, download, within, slug } from '../util.mjs';

/**
 * Hand-picked items from data/manual.json (Three D Scans, Quaternius, Kenney, ...).
 * Each: { title, creator, license, licenseUrl, sourceUrl, file | url }
 */
export async function* discover() {
  const list = path.join(ROOT, 'data/manual.json');
  if (!fs.existsSync(list)) return;
  for (const item of JSON.parse(fs.readFileSync(list, 'utf8'))) {
    const id = slug(item.title);
    const ext = path.extname(item.file || new URL(item.url).pathname).toLowerCase();
    if (!['.glb', '.gltf', '.stl'].includes(ext)) { console.warn(`skip ${item.title}: unsupported ${ext}`); continue; }
    yield {
      ...item, source: 'manual', id, format: ext === '.stl' ? 'stl' : 'gltf',
      async fetch() {
        if (item.file) { const file = path.resolve(ROOT, item.file); return { file, root: path.dirname(file) }; }
        const root = within(path.join(CACHE, 'manual'), id);
        return { file: await download(item.url, path.join(root, 'model' + ext)), root };
      },
    };
  }
}
