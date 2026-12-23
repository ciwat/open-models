import fs from 'node:fs';
import path from 'node:path';
import { CACHE, walk, slug, gitClone } from '../util.mjs';

const REPO = 'https://github.com/KhronosGroup/glTF-Sample-Assets';

// Most of this collection is renderer test files; keep the ones that depict a real subject.
const SUBJECTS = new Set(["avocado", "barramundifish", "boombox", "corset", "diffusetransmissionteacup", "flighthelmet", "glassvaseflowers", "lantern", "scatteringskull", "scifihelmet", "sheenchair", "suzanne", "toycar", "waterbottle"]);

/** Mixed-license collection: only models whose every legal entry is CC0. */
export async function* discover() {
  const dir = gitClone(REPO, path.join(CACHE, 'khronos'), ['/Models/*/metadata.json']);
  const ok = [];
  for (const m of walk(path.join(dir, 'Models')).filter((f) => f.endsWith('metadata.json'))) {
    const meta = JSON.parse(fs.readFileSync(m, 'utf8'));
    if (SUBJECTS.has(path.basename(path.dirname(m)).toLowerCase()) && meta.legal?.length && meta.legal.every((l) => /^CC0/i.test(l.spdx || l.license || ''))) ok.push({ meta, folder: path.basename(path.dirname(m)) });
  }
  const { execFileSync } = await import('node:child_process');
  execFileSync('git', ['-C', dir, 'sparse-checkout', 'set', '--no-cone', '/Models/*/metadata.json', ...ok.map((o) => `/Models/${o.folder}/**`)]);
  for (const { meta, folder } of ok) {
    const base = path.join(dir, 'Models', folder);
    const file = walk(path.join(base, 'glTF-Binary')).find((f) => f.endsWith('.glb')) || walk(path.join(base, 'glTF')).find((f) => f.endsWith('.gltf'));
    if (!file) continue;
    yield {
      source: 'khronos', id: slug(folder), title: meta.name || folder, creator: [...new Set(meta.legal.map((l) => l.artist).filter(Boolean))].join(', '),
      format: 'gltf', file, root: base, license: 'CC0-1.0', licenseUrl: 'https://creativecommons.org/publicdomain/zero/1.0/',
      sourceUrl: `${REPO}/tree/main/Models/${folder}`,
    };
  }
}
