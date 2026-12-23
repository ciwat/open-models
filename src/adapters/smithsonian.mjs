import path from 'node:path';
import { CACHE, get, download, within, slug } from '../util.mjs';

const API = 'https://3d-api.si.edu/api/v1.0/content/file/search';
const RANK = { low: 0, medium: 1, high: 2 };

// "name-150k-1024-low" and "name-150k-4096-high" are the same object.
const VARIANT = /([-_](512|1024|2048|4096|8192))?[-_](low|med|medium|high|highest)(?=[-_.]|$)/i;

/**
 * The API returns every quality of every file, so group rows by object and try
 * the lightest first. Results are streamed page by page; a package's rows are
 * adjacent, so only the last one on a page can still be incomplete.
 */
export async function* discover() {
  let pending = new Map();
  for (let start = 0, total = 1; start < total; start += 100) {
    const page = await (await get(`${API}?file_type=glb&rows=100&start=${start}`)).json();
    total = page.rowCount || 0;
    if (!page.rows?.length) break;
    for (const { title, content: c } of page.rows) {
      const rank = RANK[String(c?.quality).toLowerCase()];
      if (rank === undefined || !c.uri?.endsWith('.glb')) continue; // skips the "AR" variants
      const stem = c.uri.split('/').pop().replace(/\.glb$/i, '').replace(VARIANT, '');
      const pkg = String(c.model_url), key = `${pkg}/${stem}`;
      if (!pending.has(key)) pending.set(key, { title, stem, pkg, files: [] });
      pending.get(key).files.push({ rank, uri: c.uri });
    }
    const open = start + 100 < total ? String(page.rows.at(-1).content?.model_url) : null;
    for (const [key, m] of pending) {
      if (m.pkg === open) continue;
      pending.delete(key);
      yield item(m);
    }
  }
  for (const m of pending.values()) yield item(m);
}

function item(m) {
  const id = slug(`${m.stem}-${m.pkg.slice(-8)}`);
  const files = m.files.sort((a, b) => a.rank - b.rank);
  return {
    source: 'smithsonian', id, title: m.title, creator: 'Smithsonian Institution', format: 'glb', license: 'CC0-1.0',
    licenseUrl: 'https://www.si.edu/openaccess', sourceUrl: files[0].uri,
    async fetch() {
      const root = within(path.join(CACHE, 'smithsonian'), id);
      // Some listed files are missing on the server: try the next quality up.
      for (const [i, f] of files.entries()) {
        try {
          const file = await download(f.uri, path.join(root, `model-${f.rank}.glb`));
          this.sourceUrl = f.uri;
          return { file, root };
        } catch (e) {
          if (!/HTTP 404/.test(e.message) || i === files.length - 1) throw e;
        }
      }
    },
  };
}
