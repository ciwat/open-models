import fs from 'node:fs';
import path from 'node:path';
import { ROOT, CACHE, within, slug, walk, sha256 } from '../util.mjs';
import { extract } from '../unzip.mjs';

/** Reads pack zips you downloaded into data/inbox/quaternius/. */
export async function* discover() {
  const zips = walk(path.join(ROOT, 'data/inbox/quaternius')).filter((f) => /\.zip$/i.test(f));
  if (!zips.length) console.warn('quaternius: put pack zips in data/inbox/quaternius/');
  for (const zip of zips.sort()) {
    const pack = path.basename(zip).replace(/( by quaternius)?\.zip$/i, '');
    const dir = within(path.join(CACHE, 'quaternius'), `${slug(pack)}-${sha256(zip).slice(0, 8)}`);
    const files = extract(zip, dir, /\.(gltf|glb|bin|png|jpe?g|webp|txt|md)$/i);
    // License gate: the pack itself must say CC0.
    if (!files.some((f) => /\.(txt|md)$/i.test(f) && /CC0|Creative Commons Zero/i.test(fs.readFileSync(f, 'utf8')))) {
      console.warn(`skip ${pack}: no CC0 license text inside the zip`);
      continue;
    }
    const models = files.filter((f) => /\.(gltf|glb)$/i.test(f)).sort();
    if (!models.length) console.warn(`skip ${pack}: no glTF files (FBX/OBJ-only packs are not supported)`);
    for (const file of models) {
      const name = path.basename(file).replace(/\.(gltf|glb)$/i, '');
      yield {
        source: 'quaternius', id: slug(`${pack}-${name}`), title: name.replace(/_/g, ' '), creator: 'Quaternius', format: 'gltf',
        file, root: dir, license: 'CC0-1.0', licenseUrl: 'https://creativecommons.org/publicdomain/zero/1.0/', sourceUrl: 'https://quaternius.com',
      };
    }
  }
}
