import fs from 'node:fs';
import path from 'node:path';
import { ROOT, slug } from '../util.mjs';

/**
 * Scans fetched by psx/tools/fetch_museums.py and fetch_nih.py: a .glb in psx/models
 * with its credit in a .txt of the same name, "Title by Creator ..., LICENSE, URL".
 */
const LICENSES = {
  CC0: ['CC0-1.0', 'https://creativecommons.org/publicdomain/zero/1.0/'],
  'public domain': ['public-domain', ''],
  'CC BY': ['CC-BY-4.0', 'https://creativecommons.org/licenses/by/4.0/'],
  'CC-BY 4.0': ['CC-BY-4.0', 'https://creativecommons.org/licenses/by/4.0/'],
  'CC BY-SA': ['CC-BY-SA-4.0', 'https://creativecommons.org/licenses/by-sa/4.0/'],
  'CC BY-NC': ['CC-BY-NC-4.0', 'https://creativecommons.org/licenses/by-nc/4.0/'],
  'CC BY-NC-SA': ['CC-BY-NC-SA-4.0', 'https://creativecommons.org/licenses/by-nc-sa/4.0/'],
};

export function parseCredit(text) {
  const parts = text.trim().split(', ');
  const sourceUrl = parts.pop(), [license, licenseUrl] = LICENSES[parts.pop()] || [];
  if (!license || !/^https:\/\/\S+$/.test(sourceUrl)) return null;
  const head = parts.join(', ').replace(/, NIH 3D 3DPX-\d+$/, '').replace(/ on Sketchfab$/, '');
  const at = head.lastIndexOf(' by ');
  if (at < 1) return null;
  return { title: head.slice(0, at), creator: head.slice(at + 4), license, licenseUrl: licenseUrl || sourceUrl, sourceUrl };
}

export async function* discover() {
  const dir = path.join(ROOT, 'psx/models');
  if (!fs.existsSync(dir)) return;
  for (const name of fs.readdirSync(dir).filter((n) => n.toLowerCase().endsWith('.glb')).sort()) {
    const file = path.join(dir, name), note = file.slice(0, -4) + '.txt';
    const credit = fs.existsSync(note) && parseCredit(fs.readFileSync(note, 'utf8'));
    if (!credit) { console.warn(`skip ${name}: no usable credit in its .txt file`); continue; }
    // Non-commercial models stay on your computer; this library is shared.
    if (credit.license.includes('-NC')) { console.warn(`skip ${name}: ${credit.license}`); continue; }
    yield { ...credit, source: 'museum', id: slug(name.slice(0, -4)), format: 'gltf', file, root: dir };
  }
}
