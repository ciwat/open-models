import path from 'node:path';
import fs from 'node:fs';
import crypto from 'node:crypto';
import { CACHE, get, download, within, slug } from '../util.mjs';

const API = 'https://api.polyhaven.com';

/** NOT YET RUN LIVE. Assets are CC0; the API needs an identifying User-Agent. */
export async function* discover({ limit = Infinity } = {}) {
  const assets = await (await get(`${API}/assets?type=models`)).json();
  let n = 0;
  for (const [key, info] of Object.entries(assets)) {
    if (n++ >= limit) return;
    yield {
      source: 'polyhaven', id: slug(key), title: info.name || key, creator: Object.keys(info.authors || {}).join(', ') || 'Poly Haven',
      format: 'gltf', license: 'CC0-1.0', licenseUrl: 'https://polyhaven.com/license', sourceUrl: `https://polyhaven.com/a/${encodeURIComponent(key)}`,
      async fetch() {
        const files = await (await get(`${API}/files/${encodeURIComponent(key)}`)).json();
        const g = (files.gltf?.['1k'] || files.gltf?.['2k'])?.gltf;
        if (!g) throw new Error('no glTF download');
        const root = within(path.join(CACHE, 'polyhaven'), slug(key));
        const grab = async (url, rel, md5) => {
          const f = await download(url, within(root, rel));
          if (md5 && crypto.createHash('md5').update(fs.readFileSync(f)).digest('hex') !== md5) {
            fs.unlinkSync(f);
            throw new Error(`checksum mismatch for ${rel}`);
          }
          return f;
        };
        for (const [rel, x] of Object.entries(g.include || {})) await grab(x.url, rel, x.md5);
        return { file: await grab(g.url, 'model.gltf', g.md5), root };
      },
    };
  }
}
