import fs from 'node:fs';
import path from 'node:path';
import { unzipSync } from 'fflate';
import { within } from './util.mjs';

/** Extract wanted files from an untrusted zip; nothing lands outside outDir. */
export function extract(zipFile, outDir, want, maxBytes = 800e6) {
  let total = 0;
  const files = unzipSync(fs.readFileSync(zipFile), {
    filter: (f) => want.test(f.name) && !f.name.includes('__MACOSX') && (total += f.originalSize) < maxBytes,
  });
  if (total >= maxBytes) throw new Error('archive too large when unpacked');
  return Object.entries(files).map(([name, data]) => {
    const out = within(outDir, name);
    fs.mkdirSync(path.dirname(out), { recursive: true });
    fs.writeFileSync(out, data);
    return out;
  });
}
