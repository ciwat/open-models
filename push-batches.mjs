// Run from inside your repo folder:  node ..\push-batches.mjs --dry-run   then without --dry-run
// Commits and pushes in pieces of about 400 MB. Your files are never modified or deleted.
import fs from 'node:fs';
import path from 'node:path';
import { execFileSync } from 'node:child_process';

const LIMIT = Number(process.env.BATCH_MB || 400) * 1e6;
const dry = process.argv.includes('--dry-run');
const git = (...a) => execFileSync('git', a, { encoding: 'utf8', maxBuffer: 1e9 });
const show = (...a) => execFileSync('git', a, { stdio: 'inherit' });
const has = (ref) => { try { execFileSync('git', ['rev-parse', '--verify', '-q', ref], { stdio: 'ignore' }); return true; } catch { return false; } };
const mb = (n) => `${(n / 1e6).toFixed(0)} MB`;

if (!fs.existsSync('.git')) throw new Error('Run this from inside your repo folder (open-models).');

if (dry) {
  const sizes = new Map();
  (function walk(dir) {
    for (const e of fs.readdirSync(dir, { withFileTypes: true })) {
      if (['.git', '.cache', 'node_modules'].includes(e.name)) continue;
      const p = path.join(dir, e.name);
      if (e.isDirectory()) walk(p);
      else if (e.isFile()) {
        const key = p.split(path.sep).slice(0, p.startsWith('assets') ? 2 : 1).join('/');
        const s = sizes.get(key) || [0, 0];
        sizes.set(key, [s[0] + fs.statSync(p).size, s[1] + 1]);
      }
    }
  })('.');
  for (const [k, [bytes, n]] of [...sizes].sort((a, b) => b[1][0] - a[1][0])) console.log(mb(bytes).padStart(9), `${n} files`.padStart(12), ' ', k);
  console.log('Total', mb([...sizes.values()].reduce((t, s) => t + s[0], 0)), '- nothing was changed.');
  process.exit(0);
}

show('fetch', 'origin');
// Undo only commits that never reached GitHub; files on disk stay as they are.
if (has('refs/remotes/origin/main')) git('reset', '-q', 'origin/main');
else { if (has('HEAD')) git('update-ref', '-d', 'HEAD'); git('read-tree', '--empty'); }

const files = [...new Set(git('ls-files', '-z', '--others', '--modified', '--exclude-standard').split('\0'))]
  .filter((f) => f && fs.existsSync(f) && !/(^|\/)(node_modules|\.cache)\//.test(f));
const batches = [[]];
let size = 0;
for (const f of files) {
  const n = fs.statSync(f).size;
  if (n >= 100e6) { console.warn(`SKIPPED (over GitHub's 100 MB file limit): ${f}`); continue; }
  if (size + n > LIMIT && batches.at(-1).length) { batches.push([]); size = 0; }
  batches.at(-1).push(f);
  size += n;
}
if (!batches[0].length) { console.log('Nothing left to push.'); process.exit(0); }

for (const [i, batch] of batches.entries()) {
  console.log(`\nPiece ${i + 1} of ${batches.length}: ${batch.length} files`);
  for (let j = 0; j < batch.length; j += 100) git('--literal-pathspecs', 'add', '--', ...batch.slice(j, j + 100));
  git('commit', '-q', '-m', `Add low-poly library (part ${i + 1} of ${batches.length})`);
  try { show('push', 'origin', 'HEAD:main'); } catch {
    console.error('\nThat piece failed. Run the script again: it resumes from what GitHub already has.');
    process.exit(1);
  }
}
console.log('\nDone.');
