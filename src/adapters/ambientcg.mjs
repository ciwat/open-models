import fs from 'node:fs';
import path from 'node:path';
import { unzipSync } from 'fflate';
import { CACHE, get, download, within, slug } from '../util.mjs';

const API = 'https://ambientcg.com/api/v3/assets';

/** NOT YET RUN LIVE. Texture sets (CC0), not models. */
export async function* discover({ limit = Infinity } = {}) {
  let url = `${API}?type=material&limit=100&include=downloads,title,url`;
  let n = 0;
  while (url) {
    const page = await (await get(url)).json();
    for (const a of page.assets || []) {
      const dl = a.downloads?.find((d) => d.attributes === '1K-JPG');
      if (!dl) continue;
      if (n++ >= limit) return;
      yield {
        source: 'ambientcg', id: slug(a.id), title: a.title || a.id, creator: 'ambientCG', format: 'textures', license: 'CC0-1.0',
        licenseUrl: 'https://docs.ambientcg.com/license/', sourceUrl: a.url,
        async fetch() {
          const root = within(path.join(CACHE, 'ambientcg'), slug(a.id));
          const zip = await download(dl.url, path.join(root, 'set.zip'));
          return { file: zip, root };
        },
      };
    }
    url = page.nextPageHttp;
  }
}

/** Extract only known map images, by base name, so zip paths are never trusted. */
export function extractMaps(zipFile, outDir) {
  const want = /_(Color|NormalGL|Roughness|Metalness|AmbientOcclusion|Displacement|Opacity)\.jpg$/i;
  const files = unzipSync(fs.readFileSync(zipFile), { filter: (f) => want.test(f.name) && f.originalSize < 20e6 });
  fs.mkdirSync(outDir, { recursive: true });
  return Object.entries(files).map(([name, data]) => {
    const map = name.match(want)[1].toLowerCase() + '.jpg';
    fs.writeFileSync(path.join(outDir, map), data);
    return map;
  });
}
