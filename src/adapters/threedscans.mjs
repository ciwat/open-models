import fs from 'node:fs';
import path from 'node:path';
import { ROOT, CACHE, get, download, within, slug, walk, sha256 } from '../util.mjs';
import { extract } from '../unzip.mjs';

const SITE = 'https://threedscans.com';
const base = {
  source: 'threedscans', creator: 'Three D Scans (Oliver Laric)', format: 'stl', license: 'ThreeDScans-no-restrictions',
  licenseUrl: SITE, note: 'untextured scan; confirm usage terms with the site',
};
const stlFrom = (zip, dir) => {
  const [stl] = extract(zip, dir, /\.stl$/i).sort((a, b) => fs.statSync(b).size - fs.statSync(a).size);
  if (!stl) throw new Error('no STL in archive');
  return { file: stl, root: dir };
};

/** NOT YET RUN LIVE. Also reads zips placed in data/inbox/threedscans/. */
export async function* discover({ limit = Infinity } = {}) {
  let n = 0;
  const local = walk(path.join(ROOT, 'data/inbox/threedscans')).filter((f) => /\.zip$/i.test(f));
  for (const zip of local) {
    if (n++ >= limit) return;
    const title = path.basename(zip).replace(/(\.stl)?\.zip$/i, '');
    const id = slug(title);
    yield { ...base, id, title, sourceUrl: SITE, async fetch() { return stlFrom(zip, within(path.join(CACHE, 'threedscans'), `${id}-${sha256(zip).slice(0, 8)}`)); } };
  }
  if (local.length) return;

  const seen = new Set();
  for (let page = 1; ; page++) {
    const res = await get(page === 1 ? `${SITE}/` : `${SITE}/page/${page}/`, { gapMs: 1500 }).catch((e) => {
      if (page > 1 && /HTTP 404/.test(e.message)) return null;
      throw e;
    });
    if (!res) return;
    const links = [...(await res.text()).matchAll(/href="(https:\/\/threedscans\.com\/[a-z0-9-]+\/[a-z0-9-]+\/)"/g)]
      .map((m) => m[1]).filter((u) => !/\/(page|wp-[a-z]+|category|tag|feed)\//.test(u) && !seen.has(u));
    if (!links.length) return;
    for (const url of links) {
      if (seen.has(url)) continue;
      seen.add(url);
      if (n++ >= limit) return;
      const id = slug(url.split('/').filter(Boolean).pop());
      yield {
        ...base, id, title: id.replace(/-/g, ' '), sourceUrl: url,
        async fetch() {
          const html = await (await get(url, { gapMs: 1500 })).text();
          const link = html.match(/href="(https:\/\/threedscans\.com\/wp-content\/uploads\/[^"]+\.zip)"/i)?.[1];
          if (!link) throw new Error('no download link on page');
          const dir = within(path.join(CACHE, 'threedscans'), id);
          return stlFrom(await download(link, path.join(dir, 'scan.zip')), dir);
        },
      };
    }
  }
}
