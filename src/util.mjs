import fs from 'node:fs';
import path from 'node:path';
import crypto from 'node:crypto';
import { execFileSync } from 'node:child_process';

export const ROOT = path.resolve(import.meta.dirname, '..');
export const config = JSON.parse(fs.readFileSync(path.join(ROOT, 'config.json')));
export const CACHE = path.resolve(process.env.SAMPLER_CACHE || path.join(ROOT, '.cache'));

export const slug = (s) => s.toLowerCase().replace(/\+/g, ' plus ').replace(/[^a-z0-9]+/g, '-').replace(/^-|-$/g, '').slice(0, 80) || 'item';
export const sha256 = (file) => crypto.createHash('sha256').update(fs.readFileSync(file)).digest('hex');

/** Join an untrusted relative path under base; throws if it escapes. */
export function within(base, rel) {
  const full = path.resolve(base, rel);
  if (full !== path.resolve(base) && !full.startsWith(path.resolve(base) + path.sep)) throw new Error(`path escapes ${base}: ${rel}`);
  return full;
}

let last = 0;
/** Rate-limited fetch with retries. Node needs NODE_USE_ENV_PROXY=1 behind a proxy. */
export async function get(url, { tries = 3, gapMs = 500 } = {}) {
  for (let i = 1; ; i++) {
    const wait = last + gapMs - Date.now();
    if (wait > 0) await new Promise((r) => setTimeout(r, wait));
    last = Date.now();
    try {
      const res = await fetch(url, { headers: { 'User-Agent': config.userAgent } });
      if (!res.ok) throw new Error(`HTTP ${res.status} ${url}`);
      return res;
    } catch (e) {
      if (i >= tries || /HTTP 404/.test(e.message)) throw e;
      await new Promise((r) => setTimeout(r, 1000 * 2 ** i));
    }
  }
}

export async function download(url, file) {
  if (fs.existsSync(file)) return file;
  if (!url.startsWith('https://')) throw new Error(`refusing non-https URL ${url}`);
  const res = await get(url);
  if (Number(res.headers.get('content-length') || 0) > config.maxSourceMB * 1e6) throw new Error('source file too large');
  const buf = Buffer.from(await res.arrayBuffer());
  if (buf.length > config.maxSourceMB * 1e6) throw new Error('source file too large');
  fs.mkdirSync(path.dirname(file), { recursive: true });
  fs.writeFileSync(file + '.part', buf);
  fs.renameSync(file + '.part', file);
  return file;
}

export function gitClone(url, dir, sparse) {
  if (fs.existsSync(path.join(dir, '.git'))) return dir;
  fs.mkdirSync(path.dirname(dir), { recursive: true });
  const git = (...a) => execFileSync('git', a, { stdio: ['ignore', 'ignore', 'inherit'] });
  git('-c', 'core.symlinks=false', 'clone', '-q', '--depth', '1', ...(sparse ? ['--filter=blob:none', '--no-checkout'] : []), url, dir);
  if (sparse) {
    git('-C', dir, 'sparse-checkout', 'set', '--no-cone', ...sparse);
    git('-C', dir, 'checkout', '-q');
  }
  return dir;
}

export function walk(dir) {
  if (!fs.existsSync(dir)) return [];
  return fs.readdirSync(dir, { withFileTypes: true }).flatMap((e) => {
    if (e.name === '.git') return [];
    const p = path.join(dir, e.name);
    return e.isDirectory() ? walk(p) : e.isFile() ? [p] : [];
  });
}
