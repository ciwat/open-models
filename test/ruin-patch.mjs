// The whole of psx_ruin.maxpat without Max: its objects by max-sim.mjs, its sound by gen-sim.mjs.
import fs from 'node:fs';
import vm from 'node:vm';
import { runPatch } from './max-sim.mjs';
import { gen } from './gen-sim.mjs';
const MAX = new URL('../psx/max/', import.meta.url).pathname;
export function open({ samplerate = 48000, sound = true, patch = 'psx_ruin.maxpat', count = 16 } = {}) {
  let now = 1e6; const buffers = {}, heard = [], tape = (n) => buffers[n] || (buffers[n] = { len: 262144, ch: 1, v: new Float32Array(262144) });
  class Buffer { constructor(n) { this.t = tape(n); } poke(c, at, a) { [].concat(a).forEach((x, i) => { this.t.v[at + i] = x; }); } peek(c, at, n) { return Array.from(this.t.v.subarray(at, at + n)); } }
  const compile = (code, env, name) => {
    const context = vm.createContext({ ...env, Buffer, Date: { now: () => now }, messagename: '' }); vm.runInContext(code, context, { filename: name });
    return { context, find(head) { if (head !== 'anything') context.messagename = head; try { const f = vm.runInContext(/^[\w$]+$/.test(head) ? `typeof ${head} === 'function' ? ${head} : undefined` : head, context); return f; } catch { return undefined; } }, read: (q) => vm.runInContext(q, context) };
  };
  const sim = runPatch(JSON.parse(fs.readFileSync(MAX + patch, 'utf8')), { now: () => now, compile, read: (n) => { try { return fs.readFileSync(MAX + n, 'utf8'); } catch { return undefined; } } });
  const voices = Array.from({ length: count }, () => gen(MAX + 'psx_ruinvoicedsp.gendsp', { samplerate, buffers })), fall = gen(MAX + 'psx_ruinfalldsp.gendsp', { samplerate, buffers }), street = gen(MAX + 'psx_ruinstreetdsp.gendsp', { samplerate, buffers });
  sim.boxes.get('po').script = (head, m) => voices[m[1] - 1].set(m[2], m[3]); sim.boxes.get('fa').script = (head, m) => fall.set(m[0], m[1]); sim.boxes.get('st').script = (head, m) => street.set(m[0], m[1]);
  const hulk = sim.boxes.has('hg') ? gen(MAX + 'psx_hulkdsp.gendsp', { samplerate, buffers }) : null; if (hulk) sim.boxes.get('hg').script = (head, m) => hulk.set(m[0], m[1]);
  const js = (id, q) => sim.boxes.get(id).run.read(q);
  sim.start();
  return Object.assign(sim, { voices, fall, hulk, street, js, heard, run(seconds) {
    for (let k = 0; k < Math.round(seconds * 60); k++) {
      now += 1000 / 60; sim.frame();
      if (sound) { const n = Math.round(samplerate / 60), mix = [0, 1, 2, 3].map(() => new Float32Array(n)); for (const v of [...voices.slice(0, js('rn', 'things.length')), fall, ...(hulk ? [hulk] : [])]) v.run(n).forEach((c, i) => c.forEach((x, s) => { mix[i][s] += x; })); heard.push(street.run(n, mix)[0]); }
    } return sim; } });
}
