import fs from 'node:fs';
import path from 'node:path';
import { CACHE, walk, slug, gitClone } from '../util.mjs';

const PACKS = ['Dungeon-Remastered', 'City-Builder-Bits', 'Character-Pack-Skeletons', 'Furniture-Bits', 'Restaurant-Bits', 'Space-Base-Bits', 'Medieval-Hexagon-Pack'];

export async function* discover() {
  for (const pack of PACKS) {
    const repo = `https://github.com/KayKit-Game-Assets/KayKit-${pack}-1.0`;
    const dir = gitClone(repo, path.join(CACHE, 'kaykit', pack));
    const files = walk(dir);
    // License gate: the pack must ship its own CC0 text.
    const lic = files.find((f) => /license[^/]*$/i.test(path.basename(f)));
    if (!lic || !/Creative Commons Zero|CC0/i.test(fs.readFileSync(lic, 'utf8'))) {
      console.warn(`skip ${pack}: no CC0 license file`);
      continue;
    }
    const seen = new Set();
    for (const f of files.filter((f) => /\.(glb|gltf)$/i.test(f)).sort()) {
      const name = path.basename(f).replace(/\.(glb|gltf)$/i, '').replace(/\.gltf$/i, '');
      if (seen.has(slug(name))) continue;
      seen.add(slug(name));
      yield {
        source: 'kaykit', id: slug(`${pack}-${name}`), title: name.replace(/_/g, ' '), creator: 'Kay Lousberg', format: 'gltf',
        file: f, root: dir, license: 'CC0-1.0', licenseUrl: 'https://creativecommons.org/publicdomain/zero/1.0/',
        sourceUrl: repo,
      };
    }
  }
}
