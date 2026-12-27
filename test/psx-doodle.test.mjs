// The sketch-to-rig script: every outline must give a closed, low-poly solid whose bones hold it together, whatever is drawn.
import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import vm from 'node:vm';
import { runPatch } from './max-sim.mjs';

const DIR = new URL('../psx/max/', import.meta.url), disk = {};
function boot() {
  const out = [];
  class File {
    constructor(n, how) { this.n = n; if (how === 'write') disk[n] = ''; const u = new URL(n, DIR); this.s = disk[n] ?? (fs.existsSync(u) ? fs.readFileSync(u, 'utf8') : undefined); this.isopen = this.s !== undefined; this.eof = this.isopen ? this.s.length : 0; this.position = 0; }
    readstring(k) { const s = this.s.slice(this.position, this.position + k); this.position += k; return s; }
    writestring(t) { disk[this.n] += t; } close() {}
  }
  class JitterMatrix { constructor() { this.name = 'm'; } copyarraytomatrix(a) { this.a = a; } }
  const c = vm.createContext({ File, JitterMatrix, post: (s) => out.push(['post', s]), outlet: (...a) => out.push(a) });
  vm.runInContext(fs.readFileSync(new URL('psx.doodle.js', DIR), 'utf8'), c);
  const run = (s) => vm.runInContext(s, c);
  assert.ok(run('open()'));
  return { run, out, c };
}
// every edge is used once each way: no holes, and no triangle inside out
const CLOSED = `(function (m) { const E = new Set(); let bad = 0; for (const f of m.f) for (let e = 0; e < 3; e++) { const k = f[e] + ',' + f[(e + 1) % 3]; if (E.has(k)) bad++; E.add(k); } for (const k of E) if (!E.has(k.split(',').reverse().join(','))) bad++; return bad; })`;
const ring = (n, f) => Array.from({ length: n }, (_, i) => f(i / n * 2 * Math.PI));
const star = (k, a, b) => ring(k * 2, (t) => { const r = Math.round(t / Math.PI * k) % 2 ? b : a; return [r * Math.sin(t), r * Math.cos(t)]; });
const SHAPES = {
  circle: [ring(50, (t) => [Math.cos(t), Math.sin(t)]), 0], square: [[[-1, -1], [1, -1], [1, 1], [-1, 1]], 0],
  tee: [[[-1.2, 0.9], [-1.2, 0.5], [-0.25, 0.5], [-0.2, -1.2], [0.2, -1.2], [0.25, 0.5], [1.2, 0.5], [1.2, 0.9]], 1],
  cross: [[[-0.2, 0.2], [-0.2, 1.2], [0.2, 1.2], [0.2, 0.2], [1.2, 0.2], [1.2, -0.2], [0.2, -0.2], [0.2, -1.2], [-0.2, -1.2], [-0.2, -0.2], [-1.2, -0.2], [-1.2, 0.2]], 2],
  star: [star(5, 1.4, 0.5), 3],
};
test('hubs are found where an outline forks, and the solid is closed', () => {
  const b = boot();
  for (const [name, [p, hubs]] of Object.entries(SHAPES)) for (const form of ['round', 'fin', 'blade', 'shell', 'bowl', 'slab', 'block']) for (const sides of [2, 3, 5]) {
    b.c.q = p;
    const r = JSON.parse(b.run(`(() => { const m = solid(outline(q), book.forms.${form}, ${sides}, 1.7); return JSON.stringify({ hubs: m.sk.hub.filter(Boolean).length, bad: ${CLOSED}(m), vol: m.volume, tris: m.f.length }); })()`));
    assert.equal(r.hubs, hubs, `${name}: hubs`); assert.equal(r.bad, 0, `${name} ${form} ${sides}: open edges`);
    assert.ok(r.vol > 0 && r.tris < 700, `${name} ${form}: ${JSON.stringify(r)}`);
  }
});
test('scribbles of every kind never break it', () => {
  const b = boot();
  let s = 7;
  const rnd = () => (s = (s * 16807) % 2147483647) / 2147483647;
  const kinds = b.run('Object.keys(KINDS)'), forms = ['auto', ...b.run('Object.keys(book.forms)')];
  b.run('book.budget = 1e9');
  let built = 0;
  for (let i = 0; i < 400; i++) {
    if (i % 6 === 0) b.run('clear(); draw(1)');
    const k = 1 + Math.floor(rnd() * 5), a = Array.from({ length: k }, () => [rnd() * 0.5, rnd() * 6.3]), cx = 640 + (rnd() - 0.5) * 300, cy = 360 + (rnd() - 0.5) * 200, size = 25 + rnd() * 160, turns = rnd() < 0.15 ? 0.6 : 1 + (rnd() < 0.2 ? rnd() * 0.4 : 0);
    b.run(`kind("${kinds[i % kinds.length]}"); form("${forms[Math.floor(rnd() * forms.length)]}"); pair("auto"); ink(${i % 14})`);
    for (let j = 0; j <= 70; j++) { const t = j / 70 * 6.283 * turns, r = size * a.reduce((q, [m, f], n) => q + m * Math.sin((n + 2) * t + f), 1); b.run(`mouse(${cx + r * Math.cos(t)}, ${cy + r * Math.sin(t) * (0.3 + a[0][0])}, 1)`); }
    b.run('mouse(0, 0, 0); draw(0); touch(); for (let i = 0; i < 4; i++) tick(0.13);');
    const r = JSON.parse(b.run(`JSON.stringify({ n: parts.length, bad: parts.reduce((s, q) => s + ${CLOSED}(q.made), 0), nan: geo.some((v) => !Number.isFinite(v)), far: geo.reduce((m, v, i) => i % 12 < 3 && Math.abs(v) > m ? Math.abs(v) : m, 0), order: bones.every((q, i) => q.parent < i), owned: skin.bone.every((q) => q >= 0 && q < bones.length) })`));
    assert.deepEqual([r.bad, r.nan, r.order, r.owned], [0, false, true, true], `scribble ${i}: ${JSON.stringify(r)}`); assert.ok(r.far < 40, `scribble ${i}: ${JSON.stringify(r)} ${b.run("JSON.stringify(parts.map((q) => [q.recipe.kind, q.recipe.form, q.lift, q.reach]))")}`);
    built += r.n > 0; b.run('draw(1)');
  }
  assert.ok(built > 380); assert.ok(!b.out.some((o) => o[0] === 'post'), String(b.out.find((o) => o[0] === 'post')));
});
test('a foot on the ground stays where it is while the body moves on', () => {
  const b = boot();
  b.run('load("beast"); draw(0); for (let i = 0; i < 200; i++) tick(1 / 60);');
  const drift = b.run(`(() => { const q = parts.find((q) => q.kind.motor === 'walk'), made = q.made, out = []; let was = null;
    const foot = made.st.reduce((m, s, i) => gap(s.at, q.pivot) > gap(made.st[m].at, q.pivot) ? i : m, 0), v = made.owner.indexOf(foot) + q.copies[0].first;
    for (let i = 0; i < 300; i++) { tick(1 / 60); const g = gait + q.turn, down = g - floor(g) < 0.55 && g - floor(g) > 0.05, x = posed.out[v * 3] + travel; if (down && was !== null) out.push(x - was); was = down ? x : null; }
    return out.reduce((s, d) => s + abs(d), 0) / out.length * 60 / stride.speed; })()`);
  assert.ok(drift < 0.2, `slides at ${drift} of its speed`);
});
test('a doodle is saved as its lines and comes back the same', () => {
  const b = boot(), c = boot();
  for (const n of JSON.parse(fs.readFileSync(new URL('anatomy.json', DIR), 'utf8')).called) {
    b.run(`load("${n}"); feel("curiosity", 5); save("copy")`); c.run('load("copy")');
    const see = 'JSON.stringify([skin.v, skin.f, scores, nature, bones.length])';
    assert.equal(b.run(see), c.run(see), n); assert.ok(b.run('skin.f.length <= CAP'), `${n} is cut short`); assert.equal(b.run('size'), JSON.parse(fs.readFileSync(new URL(`doodle_${n}.json`, DIR), 'utf8')).size);
  }
});
test('the parts of every example hang where they should', () => {
  const b = boot(), on = (n) => { b.run(`load("${n}")`); return b.run('parts.map((q) => q.recipe.kind.split(".")[1] + ">" + (q.host ? q.host.recipe.kind.split(".")[1] : "")).join(" ")'); };
  assert.equal(on('beast'), 'body> neck>body head>neck jaw>head horn>head eye>head leg>body leg>body tail>body wing>body');
  assert.equal(on('strider'), 'wall> roof>wall chimney>roof door>wall window>wall leg>wall tail>wall flag>roof');
  assert.equal(b.run('stride.way'), 'walk');
});
test('growth follows the arithmetic', () => {
  const b = boot(), n = (kind, order, line, modulo) => { b.c.d = { parts: [{ kind, ink: 0, order, modulo, line: line || [-100, -100, 100, -100, 100, 100, -100, 100, -100, -100] }] }; b.run('unpack(d)'); return b.run('parts[0].clones.length'); };
  assert.equal(n('fractal.pascal', 3), 27); assert.equal(n('fractal.pascal', 4), 81);      // 3 to the order, as Sierpinski's triangle has
  assert.equal(n('fractal.pascal', 2, null, 3), 36);                                         // modulo 3 leaves 6 to the order
  assert.equal(n('fractal.carpet', 2), 64); assert.equal(n('fractal.sponge', 1), 20); assert.equal(n('fractal.sponge', 2), 400);
  assert.equal(n('fractal.dust', 4), 31); assert.equal(n('fractal.town', 2), 36);
  assert.ok(b.run('parts[0].clones.every((q, i) => abs(q.s[1] * 6 - gcd(i % 6 + 1, floor(i / 6) + 1)) < 1e-9)'));
  const up = [-10, -100, 10, -100, 10, 0, -10, 0, -10, -100];
  n('fractal.collatz', 3, up);
  assert.ok(b.run('parts[0].clones.every((q) => q.up < 0 ? q.n === 1 : parts[0].clones[q.up].n === (q.n % 2 ? 3 * q.n + 1 : q.n / 2))'));
});

function overworld() {
  let t = 1e6;
  const read = (n) => { const u = new URL(n, DIR); return fs.existsSync(u) ? fs.readFileSync(u, 'utf8') : undefined; };
  const compile = (code, env) => { const c = vm.createContext({ ...env, messagename: '', patcher: {}, Date: class extends Date { static now() { return t; } } }); vm.runInContext(code, c); return { find: (n) => { try { return vm.runInContext(n, c); } catch (e) { if (e.name === 'ReferenceError' || e.name === 'SyntaxError') return undefined; throw e; } } }; };
  const m = runPatch(JSON.parse(read('psx_overworld.maxpat')), { read, compile, now: () => t });
  const step = (n) => { for (let i = 0; i < n; i++) { t += 1000 / 60; m.frame(); } };
  // The overworld itself is built, not kept in Git: the demo scenes have everything needed
  const go = (name) => { m.send('js', 'scene', name); m.send('js', 'walk', 1); step(30); };
  const tap = (c) => { m.key(c); step(2); m.keyup(c); step(1); };
  m.start(); step(120);                    // says the overworld is not built, and waits
  return { m, step, go, tap, said: () => m.boxes.get('dd-txt').state.text, in: (code) => JSON.parse(m.get('dd-js', `JSON.stringify(${code})`)), shown: () => m.boxes.get('dd-mesh').state.enable?.[0] };
}
test('in the overworld patch they come when called, follow, stay and go home', () => {
  const w = overworld();
  w.go('mars'); w.tap('g');
  assert.match(w.said(), /^strider is here: 5 m tall/); assert.equal(w.shown(), 1);
  const from = w.in('herd[0].pos');
  w.m.send('wlk-wk', 'teleport', -12, 1.65, -10, 0, 0); w.step(1600);
  const [to, d] = w.in('[herd[0].pos, away(herd[0])]');
  assert.ok(Math.hypot(to[0] - from[0], to[2] - from[2]) > 5, 'it walked'); assert.ok(d < 12, `it kept up: ${d}`);
  w.tap(']'); assert.equal(w.in('herd[0].s.size'), 9); w.tap('k');
  const at = w.in('herd[0].pos'); w.m.key('s'); w.step(300); w.m.keyup('s'); assert.deepEqual(w.in('herd[0].pos'), at);
  w.go('reef'); assert.equal(w.shown(), 0, 'what stays is left behind'); w.go('mars'); assert.equal(w.shown(), 1, 'and is still there');
  w.tap('h'); assert.equal(w.in('herd.length'), 0); assert.equal(w.shown(), 0);
  assert.deepEqual(w.m.log.filter((l) => /doodle|walk/.test(l)), []);
});
test('one drawn in the air comes to life, and goes along through a gate', () => {
  const w = overworld();
  w.go('mars'); w.tap('p'); assert.match(w.said(), /Drag to draw/);
  const look = w.m.get('dd-js', 'you.fwd.join()');
  w.m.send('dd-js', 'kind', 'creature.body');
  for (let i = 0; i <= 60; i++) { w.m.mouse(640 + 190 * Math.cos(i / 9.55), 330 + 90 * Math.sin(i / 9.55), 1); w.step(1); }
  w.m.mouse(0, 0, 0);
  w.m.send('dd-js', 'kind', 'creature.leg');
  [[540, 350], [530, 420], [525, 500], [520, 560], [570, 560], [580, 480], [590, 410], [600, 350], [560, 345], [540, 350]].forEach(([x, y]) => w.m.mouse(x, y, 1)); w.m.mouse(0, 0, 0);
  w.step(2); assert.equal(w.m.get('dd-js', 'you.fwd.join()'), look, 'drawing does not turn the head');
  assert.match(w.said(), /creature leg x 2 on body/);
  w.tap('p'); assert.match(w.said(), /yours is here.*comes along/); assert.equal(w.in('recipe.length'), 0);
  w.go('reef'); assert.deepEqual(w.in('herd.map((b) => [b.scene, !!b.pos])'), [['reef', true]]);
});
