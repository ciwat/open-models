import fs from 'node:fs';
import path from 'node:path';
import { ROOT } from './util.mjs';

const FILE = path.join(ROOT, 'manifest.jsonl');
export const readManifest = () => (fs.existsSync(FILE) ? fs.readFileSync(FILE, 'utf8').split('\n').filter(Boolean).map((l) => JSON.parse(l)) : []);
export const writeManifest = (rows) =>
  fs.writeFileSync(FILE, rows.sort((a, b) => `${a.source}/${a.id}`.localeCompare(`${b.source}/${b.id}`)).map((r) => JSON.stringify(r)).join('\n') + '\n');
