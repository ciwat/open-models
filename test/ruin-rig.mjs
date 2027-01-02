// psx.ruin.js and its three gen~ devices, wired together as in psx_ruin.maxpat but without Max.
import fs from 'node:fs';
import vm from 'node:vm';
import { gen } from './gen-sim.mjs';
const MAX = new URL('../psx/max/', import.meta.url).pathname;
export function rig({ files = {}, samplerate = 48000, mute = false } = {}) {
  const buffers = {}, log = [], out = [], voices = []; let now = 1e6;
  const tape = (n) => buffers[n] || (buffers[n] = { len: 262144, ch: 1, v: new Float32Array(262144) });
  class Buffer { constructor(n) { this.t = tape(n); } poke(c, at, a) { [].concat(a).forEach((x, i) => { if (!Number.isFinite(x)) throw Error('a buffer is given ' + x); this.t.v[at + i] = x; }); } peek(c, at, n) { return Array.from(this.t.v.subarray(at, at + n)); } }
  class File { constructor(n) { this.t = files[n] ?? (fs.existsSync(MAX + n) ? fs.readFileSync(MAX + n, 'utf8') : undefined); this.isopen = typeof this.t === 'string'; this.eof = this.isopen ? this.t.length : 0; this.position = 0; } readstring(k) { const s = this.t.slice(this.position, this.position + k); this.position += k; return s; } close() {} }
  const matrices = new Map(); let serial = 0;
  class JitterMatrix { constructor(planes, type, ...dim) { this.name = 'u' + ++serial; this.dim = dim.length === 1 ? dim[0] : dim; this.size = dim.reduce((a, b) => a * b, planes); this.planecount = planes; this.data = []; matrices.set(this.name, this); }
    copyarraytomatrix(a) { if (a.length !== this.size) throw Error(`a matrix of ${this.size} is given ${a.length} numbers`); this.data = a; } setcell1d(i, ...v) { v.forEach((x, k) => { this.data[i * v.length + k] = x; }); } freepeer() { matrices.delete(this.name); } }
  const fall = gen(MAX + 'psx_ruinfalldsp.gendsp', { samplerate, buffers }), street = gen(MAX + 'psx_ruinstreetdsp.gendsp', { samplerate, buffers });
  for (let i = 0; i < 16; i++) voices.push(gen(MAX + 'psx_ruinvoicedsp.gendsp', { samplerate, buffers }));
  const context = vm.createContext({ Buffer, File, JitterMatrix, Date: { now: () => now }, messagename: '', post: (...a) => log.push(a.join(' ')), error: (...a) => log.push('ERROR ' + a.join(' ')), outlet: (n, ...m) => {
    m = m.flat(); for (const x of m) if (typeof x === 'number' && !Number.isFinite(x)) throw Error(`outlet ${n} says ${m.join(' ')}`);
    if (n === 0) { if (m[0] !== 'setvalue') throw Error('poly~ is told ' + m[0]); voices[m[1] - 1].set(m[2], m[3]); } else if (n === 1) fall.set(m[0], m[1]); else if (n === 2) street.set(m[0], m[1]); else out.push([n, ...m]);
  } });
  vm.runInContext(fs.readFileSync(MAX + 'psx.ruin.js', 'utf8'), context);
  const find = (code) => vm.runInContext(code, context);
  const api = { voices, fall, street, buffers, log, out, matrices, find, heard: [[], []],
    send(name, ...a) { const f = context[name]; if (typeof f === 'function') f(...a); else { context.messagename = name; context.anything(...a); } },
    last(n, ...head) { for (let i = out.length - 1; i >= 0; i--) if (out[i][0] === n && head.every((h, k) => out[i][k + 1] === h)) return out[i].slice(1 + head.length); },
    at(x, y, z, yaw = 0, pitch = 0) { const a = yaw * Math.PI / 180, b = pitch * Math.PI / 180; api.eye = [1, x, y, z, Math.cos(a), 0, -Math.sin(a), 0, 1, 0, -Math.sin(a) * Math.cos(b), Math.sin(b), -Math.cos(a) * Math.cos(b)]; },
    run(seconds) { // pictures at 60 a second, sound in between
      for (let k = 0; k < Math.round(seconds * 60); k++) {
        now += 1000 / 60; if (api.eye) context.view(...api.eye); context.bang(); if (out.length > 4000) out.splice(0, out.length - 1000);
        const n = Math.round(samplerate / 60), mix = [0, 1, 2, 3].map(() => new Float32Array(n));
        for (const v of [...voices.slice(0, find('things.length')), fall]) v.run(n).forEach((c, i) => c.forEach((x, s) => { mix[i][s] += x; }));
        const o = street.run(n, mix); if (!mute) { api.heard[0].push(o[0]); api.heard[1].push(o[1]); }
      }
      return api; },
    sound() { const n = api.heard[0].reduce((a, b) => a + b.length, 0), x = new Float32Array(n); let o = 0; for (const b of api.heard[0]) { x.set(b, o); o += b.length; } api.heard = [[], []]; return x; } };
  api.at(0, 1.65, 2.5);
  return api;
}
export const room = (notes, more = {}) => ({ 'psx_test_scene.json': JSON.stringify({ name: 'test', ruin: { notes, ...more } }) });
export function measure(x, samplerate = 48000) {                  // loudness, and where the middle of the spectrum is
  const N = 16384, P = new Float64Array(N / 2); let e = 0, peak = 0; for (const v of x) { e += v * v; peak = Math.max(peak, Math.abs(v)); }
  for (let o = 0; o + N <= x.length; o += N) { const re = new Float64Array(N), im = new Float64Array(N); for (let k = 0; k < N; k++) re[k] = x[o + k] * (0.5 - 0.5 * Math.cos(2 * Math.PI * k / N));
    for (let i = 1, j = 0; i < N; i++) { let b = N >> 1; for (; j & b; b >>= 1) j ^= b; j ^= b; if (i < j) { const t = re[i]; re[i] = re[j]; re[j] = t; } }
    for (let l = 2; l <= N; l <<= 1) for (let i = 0; i < N; i += l) for (let k = 0; k < l / 2; k++) { const a = -2 * Math.PI * k / l, c = Math.cos(a), s = Math.sin(a), q = i + k + l / 2, xr = re[q] * c - im[q] * s, xi = re[q] * s + im[q] * c; re[q] = re[i + k] - xr; im[q] = im[i + k] - xi; re[i + k] += xr; im[i + k] += xi; }
    for (let k = 0; k < N / 2; k++) P[k] += re[k] * re[k] + im[k] * im[k]; }
  let s = 0, c = 0, top = 0; for (let k = 12; k < N / 2; k++) { const f = k * samplerate / N; s += P[k]; c += P[k] * Math.log(f); if (P[k] > P[top]) top = k; }
  return { db: 10 * Math.log10(e / x.length + 1e-12), peak, hz: s > 0 ? Math.exp(c / s) : 0, top: top * samplerate / N };
}
