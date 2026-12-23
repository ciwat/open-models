import fs from 'node:fs';
import path from 'node:path';
import { CACHE, walk, slug, gitClone } from '../util.mjs';

const REPO = 'https://github.com/nasa/NASA-3D-Resources';
const TERMS = 'https://www.nasa.gov/nasa-brand-center/images-and-media/';

/** One entry per GLB; STL (no color) only for subjects that have no GLB. */
export async function* discover() {
  const dir = gitClone(REPO, path.join(CACHE, 'nasa'), ['/3D Models/**', '/3D Printing/**']);
  const files = walk(dir);
  const make = (file, format, note) => {
    const rel = path.relative(dir, file).split(path.sep).join('/');
    const name = path.basename(file).replace(/\.(glb|stl)$/i, '');
    return {
      source: 'nasa', id: slug(name), title: name, creator: 'NASA', format, file, root: path.dirname(file), note,
      sourceUrl: `${REPO}/blob/HEAD/${encodeURI(rel)}`, license: 'NASA-media-guidelines', licenseUrl: TERMS,
    };
  };
  const glbs = files.filter((f) => /\.glb$/i.test(f));
  for (const f of glbs) yield make(f, 'glb');

  const subject = (f) => slug(path.basename(path.dirname(f)).replace(/\s*\(.*?\)/g, ''));
  const covered = new Set(glbs.map(subject));
  const stls = new Map();
  for (const f of files.filter((f) => /\.stl$/i.test(f) && !covered.has(subject(f)))) {
    stls.set(subject(f), [...(stls.get(subject(f)) || []), f]);
  }
  for (const list of stls.values()) {
    list.sort((a, b) => fs.statSync(b).size - fs.statSync(a).size);
    yield make(list[0], 'stl', list.length > 1 ? `geometry only; largest of ${list.length} STL parts` : 'geometry only');
  }
}
