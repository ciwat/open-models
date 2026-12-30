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
    b.run(`load("${n}"); feel("curiosity", 5); savefile("copy")`); c.run('load("copy")');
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

function overworld(disk) {
  let t = 1e6;
  const read = (n) => { const u = new URL(n, DIR); return fs.existsSync(u) ? fs.readFileSync(u, 'utf8') : undefined; };
  const compile = (code, env) => { const c = vm.createContext({ ...env, messagename: '', patcher: {}, Date: class extends Date { static now() { return t; } } }); vm.runInContext(code, c); return { find: (n) => { try { return vm.runInContext(n, c); } catch (e) { if (e.name === 'ReferenceError' || e.name === 'SyntaxError') return undefined; throw e; } } }; };
  const m = runPatch(JSON.parse(read('psx_overworld.maxpat')), { read, compile, now: () => t, disk });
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
  w.tap('p'); assert.match(w.said(), /teal_creature is here.*comes along/); assert.equal(w.in('recipe.length'), 0);
  w.go('reef'); assert.deepEqual(w.in('herd.map((b) => [b.scene, !!b.pos])'), [['reef', true]]);
});

test('R rides: the reins steer, the camera draws back without a jerk, and you get down on your feet', () => {
  const w = overworld(), eye = () => w.m.get('wlk-wk', 'viewpoint()').slice(), dist = (a, b) => Math.hypot(...a.map((v, i) => v - b[i]));
  w.go('mars'); w.tap('r'); assert.match(w.said(), /G calls something/);
  w.m.send('wlk-wk', 'teleport', -12, 1.65, -10, 0, 0); w.step(5);
  w.tap('g'); w.step(30);
  let last = eye(), jump = 0, before = null, jerk = 0;
  const watched = (n) => { for (let i = 0; i < n; i++) { w.step(1); const e = eye(), d = e.map((v, k) => v - last[k]); jump = Math.max(jump, Math.hypot(...d)); if (before) jerk = Math.max(jerk, dist(d, before)); before = d; last = e; } };
  w.tap('r'); last = eye(); watched(150);
  assert.match(w.said(), /^Riding strider/);
  const saddle = w.m.get('wlk-wk', 'rider.seat'), size = 5;
  assert.ok(dist(eye(), saddle) > 1.2 * size && dist(eye(), saddle) < 3 * size, `behind it by ${dist(eye(), saddle)}`);
  const from = w.in('herd[0].pos');
  w.m.key('w'); w.m.key('a'); watched(60); w.m.keyup('a'); watched(60);
  assert.ok(dist(w.in('herd[0].pos'), from) > 3, 'it goes'); assert.ok(jump < 0.7 && jerk < 0.3, `camera moves ${jump} a frame, jerks ${jerk}`);
  // the gates of the overworld go by where the mount stands, not by the camera
  const gate = w.m.get('ow', 'pos'), at = w.in('herd[0].pos'); assert.ok(Math.hypot(gate[0] - at[0], gate[2] - at[2]) < 2.5);
  w.tap('\t'); watched(90); assert.ok(dist(eye(), w.m.get('wlk-wk', 'rider.seat')) < 1.6, 'in the saddle'); w.m.keyup('w');
  w.tap('r'); w.step(150);
  assert.equal(w.m.get('wlk-wk', 'rider'), null); assert.ok(Math.abs(w.m.get('wlk-wk', 'optics.lens') - 50) < 0.1, 'the lens is back');
  const y = eye()[1], floor = w.m.get('wlk-wk', 'feet'); assert.ok(Math.abs(y - floor - 1.65) < 0.1); assert.ok(w.m.get('wlk-wk', 'grounded'));
  assert.deepEqual(w.m.log.filter((l) => /doodle|walk/.test(l)), []);
});
test('riding goes through a gate, wings fly, trees are lookouts and small things refuse', () => {
  const w = overworld();
  w.go('mars'); w.m.send('wlk-wk', 'teleport', -12, 1.65, -10, 0, 0); w.step(5);
  w.m.send('dd-js', 'call', 'beast'); w.step(10); w.tap('r');
  w.m.key(' '); w.step(150); assert.ok(w.in('ridden.alt') > 4 && w.in('ridden.aloft'), 'up'); w.m.keyup(' '); w.step(900); assert.equal(w.in('ridden.aloft'), false, 'and down');
  w.go('reef'); assert.ok(w.in('!!ridden') ? w.m.get('wlk-wk', '!!rider') : /too big/.test(w.said()), 'still riding, or told why not');
  w.tap('h'); assert.equal(w.in('herd.length'), 0); assert.equal(w.m.get('wlk-wk', 'rider'), null);
  w.go('mars'); w.m.send('wlk-wk', 'teleport', -12, 1.65, -10, 0, 0); w.step(5);
  w.m.send('dd-js', 'call', 'tree'); w.step(5); w.tap('r'); assert.match(w.said(), /the view is good/);
  const at = w.in('ridden.pos'); w.m.key('w'); w.step(60); w.m.keyup('w'); assert.deepEqual(w.in('ridden.pos').map((v) => v.toFixed(3)), at.map((v) => v.toFixed(3)));
  w.m.send('wlk-wk', 'mode', 'fly'); w.step(2); assert.equal(w.in('ridden'), null, 'flying off by yourself lets go');
  w.m.send('wlk-wk', 'mode', 'walk'); w.m.send('dd-js', 'dismiss', 'all'); w.m.send('dd-js', 'call', 'fern'); w.step(5); w.tap('r'); assert.match(w.said(), /too small to ride/);
});
test('every doodle that is big enough has somewhere to sit', () => {
  const b = boot();
  for (const n of b.run('book.called')) { b.run(`load("${n}")`); const s = JSON.parse(b.run('JSON.stringify(saddle())')); assert.ok(s.rest.every(Number.isFinite), n); assert.ok(b.run(`${s.rest[1]} > low0 + tall * 0.2`), `${n} sits at ${s.rest[1]}`); }
  const on = (n) => { b.run(`load("${n}")`); return b.run('parts[bones[saddle().bone].part].recipe.kind'); };
  assert.equal(on('homestead'), 'building.roof'); assert.equal(on('strider'), 'building.roof'); assert.equal(on('beast'), 'creature.body'); assert.equal(on('gcdtown'), 'fractal.town'); assert.equal(on('sierpinski'), 'fractal.pascal'); assert.equal(on('hailstone'), 'fractal.collatz', 'not down on a root'); assert.equal(on('skiff'), 'machine.hull', 'in the boat');
});
test('every premade doodle loads whole, within the ink, and can be picked from the menus', () => {
  const b = boot(), names = fs.readdirSync(DIR).map((f) => /^doodle_(\w+)\.json$/.exec(f)?.[1]).filter(Boolean);
  assert.ok(names.length >= 50);
  assert.deepEqual(JSON.parse(b.run('JSON.stringify([...book.called].sort())')), [...names].sort(), 'G calls each of them');
  for (const patch of ['psx_overworld.maxpat', 'psx_doodle.maxpat']) {
    const text = fs.readFileSync(new URL(patch, DIR), 'utf8');
    for (const n of names) assert.match(text, new RegExp(`"${n}"`), `${patch} lists ${n}`);
  }
  for (const n of names) {
    const d = JSON.parse(fs.readFileSync(new URL(`doodle_${n}.json`, DIR), 'utf8'));
    b.run(`load("${n}"); for (let i = 0; i < 20; i++) tick(0.07)`);
    const r = JSON.parse(b.run('JSON.stringify({ parts: recipe.length, used, tris: skin.f.length, budget: book.budget, cap: CAP, nan: geo.some((v) => !Number.isFinite(v)) })'));
    assert.ok(r.parts === d.parts.length && r.used <= r.budget && r.tris < r.cap && !r.nan, `${n}: ${JSON.stringify(r)}`);
  }
});
test('every premade doodle answers a call in the overworld', () => {
  const w = overworld();
  w.go('mars'); w.m.send('wlk-wk', 'teleport', -12, 1.65, -10, 0, 0); w.step(5);
  for (const n of fs.readdirSync(DIR).map((f) => /^doodle_(\w+)\.json$/.exec(f)?.[1]).filter(Boolean)) {
    w.m.send('dd-js', 'call', n); w.step(3);
    assert.ok(w.said().startsWith(`${n} is here`), `${n}: ${w.said()}`); w.tap('h');
  }
  assert.deepEqual(w.m.log.filter((l) => /doodle|walk/.test(l)), []);
});
const pen = (b, pts) => { for (const [x, y] of pts) b.run(`mouse(${640 + x * 720 / 4.66}, ${360 - y * 720 / 4.66}, 1)`); b.run('mouse(0, 0, 0)'); };
const oval = (x, y, rx, ry = rx) => [...ring(40, (t) => [x + rx * Math.cos(t), y + ry * Math.sin(t)]), [x + rx, y]];
test('from the front and from above a line lands where it was drawn, on what is seen there', () => {
  const b = boot(), part = (e) => JSON.parse(b.run(`JSON.stringify((() => { const q = parts[parts.length - 1], c = q.copies.map((k) => { const v = skin.v.slice(k.v0, k.v1), r = (i) => [Math.min(...v.map((p) => p[i])), Math.max(...v.map((p) => p[i]))]; return [r(0), r(1), r(2)]; }); return { on: q.host && q.host.recipe.kind, c }; })())`));
  const near = (a, x, by = 0.06) => assert.ok(Math.abs(a - x) < by, `${a} is not ${x}`);
  b.run('clear(); draw(1); kind("creature.body")'); pen(b, oval(0, 0, 1.1, 0.5)); b.run('kind("creature.head")'); pen(b, oval(1.3, 0.6, 0.5, 0.45));
  b.run('from("front"); kind("creature.eye")'); pen(b, oval(-0.2, 0.7, 0.1));
  let q = part(); assert.equal(q.on, 'creature.head'); assert.equal(q.c.length, 2);
  near(q.c[0][2][0], 0.1); near(q.c[0][2][1], 0.3); near(q.c[1][2][0], -0.3); near(q.c[0][1][0], 0.6); assert.ok(q.c[0][0][1] > 1.6, `on the face, not inside the head: ${q.c[0][0]}`);
  pen(b, oval(0, 0.8, 0.08)); assert.equal(part().c.length, 1, 'one in the middle has no twin');
  b.run('from("top"); kind("creature.wing")'); pen(b, [[0.3, 0.2], [0, 0.2], [-0.4, 0.2], [-0.7, 1], [-0.9, 1.6], [-0.3, 1.9], [0.2, 1.5], [0.25, 0.8], [0.3, 0.2]]);
  q = part(); assert.equal(q.on, 'creature.body'); assert.equal(q.c.length, 2); near(q.c[0][2][0], -1.9, 0.12); near(q.c[1][2][1], 1.9, 0.12); assert.ok(q.c[0][1][1] - q.c[0][1][0] < 0.3, 'it lies flat');
  // and from the side again, on something drawn from above
  b.run('from("side"); kind("creature.horn")'); pen(b, [[1.2, 0.9], [1.4, 0.9], [1.35, 1.4], [1.3, 1.7], [1.25, 1.4], [1.2, 0.9]]); assert.equal(part().on, 'creature.head');
  const was = b.run('JSON.stringify(skin.v)'), text = b.run('JSON.stringify(pack())'); assert.equal(JSON.parse(text).parts.filter((p) => p.view).length, 3);
  b.c.t = text; b.run('clear(); unpack(JSON.parse(t))');
  const back = JSON.parse(b.run('JSON.stringify(skin.v)')), old = JSON.parse(was); assert.equal(back.length, old.length); assert.ok(back.every((v, i) => Math.hypot(...v.map((e, k) => e - old[i][k])) < 0.03));
  b.run('from("behind"); from("constructor")'); assert.equal(b.run('facing'), 'side');
});
test('scribbles from any side never break it', () => {
  const b = boot(); let s = 99; const rnd = () => (s = (s * 16807) % 2147483647) / 2147483647, kinds = b.run('Object.keys(KINDS)');
  b.run('book.budget = 1e9');
  for (let i = 0; i < 360; i++) {
    if (i % 6 === 0) b.run('clear(); draw(1)');
    b.run(`from("${['side', 'front', 'top', 'quarter'][Math.floor(rnd() * 4)]}"); kind("${kinds[Math.floor(rnd() * kinds.length)]}"); grow("${rnd() < 0.1 ? 'whorl' : 'auto'}")`);
    const x = (rnd() - 0.5) * 2, y = (rnd() - 0.5) * 2, r = 0.2 + rnd() * 0.8, w = rnd() * 0.4, f = rnd() * 6;
    pen(b, ring(50, (t) => { const q = r * (1 + w * Math.sin(3 * t + f)); return [x + q * Math.cos(t), y + q * Math.sin(t) * (0.3 + w)]; }).concat(rnd() < 0.85 ? [[x + r * (1 + w * Math.sin(f)), y]] : []));
    b.run('draw(0); touch(); for (let i = 0; i < 3; i++) tick(0.13)');
    const q = JSON.parse(b.run(`JSON.stringify({ nan: geo.some((v) => !Number.isFinite(v)), order: bones.every((q, i) => q.parent < i), owned: skin.bone.every((q) => q >= 0 && q < bones.length), far: Math.max(...skin.v.flat().map(Math.abs)), vol: parts.every((p) => p.copies.every((c) => { let v = 0; for (const f of skin.f.slice(c.f0, c.f1)) { const [A, B, C] = f.map((k) => skin.v[k]); v += A[0] * (B[1] * C[2] - B[2] * C[1]) - A[1] * (B[0] * C[2] - B[2] * C[0]) + A[2] * (B[0] * C[1] - B[1] * C[0]); } return v > -1e-6; })) })`));
    assert.deepEqual([q.nan, q.order, q.owned, q.vol], [false, true, true, true], `scribble ${i}: ${JSON.stringify(q)} ${b.run('JSON.stringify(parts.map((p) => [p.recipe.kind, p.view]))')}`); assert.ok(q.far < 40);
    b.run('draw(1); tick(0.02)');
  }
  assert.ok(!b.out.some((o) => o[0] === 'post'), String(b.out.find((o) => o[0] === 'post')));
});
test('V turns the easel, in the overworld too', () => {
  const w = overworld(); w.go('mars'); w.tap('p'); assert.equal(w.in('facing'), 'side');
  w.tap('v'); assert.equal(w.in('facing'), 'front'); w.step(3); w.tap('v'); assert.equal(w.in('facing'), 'top'); w.step(3); w.tap('v'); assert.equal(w.in('facing'), 'side');
  w.tap('v'); for (let i = 0; i <= 40; i++) w.m.mouse(640 + 120 * Math.cos(i / 40 * 6.283), 360 + 90 * Math.sin(i / 40 * 6.283), 1); w.m.mouse(0, 0, 0);
  w.step(2); assert.match(w.said(), /from the front/); w.tap('p'); assert.match(w.said(), /teal_creature is here/); assert.equal(w.in('facing'), 'side');
  assert.deepEqual(w.m.log.filter((l) => /doodle|walk/.test(l)), []);
});
const heard = `(() => { const s = sing().samples; let loud = 0, turns = 0; for (let i = 1; i < s.length; i++) { loud = larger(loud, abs(s[i])); if (s[i] > 0 !== s[i - 1] > 0) turns++; } return JSON.stringify({ n: s.length, loud, bad: s.some((v) => !Number.isFinite(v)), end: abs(s[s.length - 1]), root: compose().root, turns, bands: Array.from({ length: 40 }, (_, i) => { const a = floor(s.length * i / 40), b = floor(s.length * (i + 1) / 40); let e = 0, z = 0; for (let j = a + 1; j < b; j++) { e += s[j] * s[j]; if (s[j] > 0 !== s[j - 1] > 0) z++; } return [Math.sqrt(e / (b - a)), z / (b - a)]; }) }); })()`;
test('every premade doodle has a clean sound of its own', () => {
  const b = boot(), all = {};
  for (const n of b.run('book.called')) {
    b.run(`load("${n}")`); const r = all[n] = JSON.parse(b.run(heard));
    assert.ok(!r.bad && r.loud > 0.3 && r.loud < 0.96 && r.end < 0.01 && r.n > 0.4 * 22050, `${n}: ${JSON.stringify({ ...r, bands: 0 })}`);
    assert.equal(b.run(heard), b.run(heard), `${n} sounds the same each time`);
  }
  const names = Object.keys(all), far = (p, q) => Math.hypot(...p.bands.flatMap((e, i) => [e[0] - q.bands[i][0], 2 * (e[1] - q.bands[i][1])]), (p.n - q.n) / 22050);
  for (const p of names) for (const q of names) if (p < q) assert.ok(far(all[p], all[q]) > 0.25, `${p} and ${q} sound alike: ${far(all[p], all[q])}`);
  const kinds = b.run('Object.keys(KINDS).filter((k) => { const w = KINDS[k].sound; return !MODES[w] && !AIRS[w] && !VOICES[w]; })'); assert.equal(kinds.length, 0, `no sound for ${kinds}`);
});
test('size, parts and attributes make the sound', () => {
  const b = boot(), get = () => JSON.parse(b.run(heard)); b.run('load("beast")');
  b.run('metres(0.4)'); const small = get(); b.run('metres(20)'); const big = get();
  assert.ok(small.root > 5 * big.root, 'big is low'); assert.ok(big.n > small.n, 'and slow');
  b.run('metres(2.4)'); const was = b.run(heard); b.run('undo()'); assert.notEqual(b.run(heard), was, 'without its wings it sounds different'); b.run('redo()'); assert.equal(b.run(heard), was);
  for (const t of ['attack', 'magic', 'guard', 'hp', 'agility']) { b.run(`load("beast"); scores.${t} = 5`); const lo = b.run(heard); b.run(`scores.${t} = 95`); assert.notEqual(b.run(heard), lo, t); }
  // a harp's shorter strings are higher
  b.run('load("harp")'); const s = JSON.parse(b.run('JSON.stringify(compose().list.filter((e) => e.as === "string").map((e) => e.f))')); const own = new Set(s.map((v) => v.toFixed(1))).size; assert.ok(s.length > 4 && own > 2 && own <= 5, 'it plays its tune on the five it has');
});
test('T plays it where it stands, through the sound of the scene', () => {
  const w = overworld(); w.go('mars'); w.step(300);
  w.m.send('dd-js', 'call', 'beast'); w.step(3); w.tap('t'); assert.match(w.said(), /^beast: voice.* Hz/);
  const snd = (c) => JSON.parse(w.m.get('snd-js', `JSON.stringify(${c})`)), one = () => snd('emitters.filter((e) => e.d.cry).map((e) => ({ v: e.voice && e.voice.sent, at: e.at, n: e.name, loud: e.loud }))');
  let e = one(); assert.equal(e.length, 1); assert.equal(e[0].v.kind, 4); assert.ok(e[0].v.gain > 0.05 && e[0].v.len > 9000, JSON.stringify(e)); assert.equal(e[0].n, 'beast');
  const tape = w.m.tapes.get('psxcries'); assert.ok(tape.slice(e[0].v.from, e[0].v.from + e[0].v.len).some((v) => Math.abs(v) > 0.3), 'its samples are where the voice reads');
  w.step(5); const p = w.in('herd[0].pos'); e = one(); assert.ok(Math.hypot(e[0].at[0] - p[0], e[0].at[2] - p[2]) < 0.5, 'it comes from the doodle');
  w.tap('t'); assert.equal(one().length, 1, 'touched again it starts over'); w.step(260); assert.equal(one().length, 0, 'and is over'); assert.ok(snd('emitters.every((e, i) => e.i === i)'));
  w.m.send('dd-js', 'call', 'ox'); w.step(3); w.tap('t'); assert.equal(one().length, 1); w.m.send('dd-t', 'bang'); w.step(2); assert.equal(one().length, 1, 'the button does the same');
  w.go('reef'); w.tap('t'); w.step(2); assert.deepEqual(w.m.log.filter((l) => /doodle|walk|sound|works/.test(l)), []);
});
test('the credits know doodles as a kind of their own', () => {
  const w = overworld(); w.go('mars'); w.m.send('dd-js', 'call', 'beast'); w.step(3);
  const wk = (c) => JSON.parse(w.m.get('wk-js', `JSON.stringify(${c})`)), mat = (k) => w.m.boxes.get('dd-mat').state.param[k];
  const point = () => { const [x, y] = wk('onscreen(DOODLE + 1)'); w.m.send('wk-js', 'mouse', (x + 1) * 640, (1 - y) * 360, 0, 0, 0, 0, 0, 0, 0, 0, 0); };
  assert.equal(wk('drawn_n'), 1); point(); w.m.key('c'); w.step(40);
  assert.equal(wk('focus > DOODLE'), true); assert.match(w.m.boxes.get('wk-txt').state.text, /^Beast\. {2}Ready-made, AI-generated\. {2}creature, 2\.4 m tall, walks\. {2}body, neck, head/);
  assert.equal(mat('works_focus')[0], 1); assert.ok(mat('works_pick')[0] > 0.5 && mat('works')[0] > 0.9); assert.deepEqual(mat('works_split'), [0, 0, 9999, 9999]);
  assert.equal(w.m.boxes.get('mat').state.param.works_focus[0], 0, 'nothing in the scene lights up with it');
  // its number is in the length of its normals; the shader reads it from there
  assert.ok(w.in('Array.from({ length: 50 }, (_, i) => hypot(geo[i * 12 + 5], geo[i * 12 + 6], geo[i * 12 + 7]))').every((l) => Math.abs(l - 2) < 1e-3));
  w.m.keyup('c'); w.tap('h'); w.step(3); assert.equal(wk('drawn_n'), 0); assert.equal(wk('focus > DOODLE'), false);
  // the list of the whole scene has them too, and still fits on the screen
  for (const n of ['stag', 'ox', 'tree']) w.m.send('dd-js', 'call', n); w.step(2);
  w.m.get('wk-js', '(function () { focus = 0; held = 0; down = 1; drawn = ""; draw(); down = 0; drawn = ""; return 0; })()'); const text = wk('cells.length'), top = wk('Math.min.apply(null, cells.map(function (c) { return c[1]; }))'); assert.ok(text > 600 && top >= 0, `${text} ${top}`);
  w.m.send('dd-js', 'dismiss', 'all'); w.step(2);
  // one you draw is yours, and a ready-made one you add to becomes yours
  w.m.send('dd-js', 'call', 'pup'); w.step(2); assert.match(wk('doodled[1].credit[0]'), /Ready-made/); w.tap('h');
  w.tap('p'); for (let i = 0; i <= 40; i++) w.m.mouse(640 + 150 * Math.cos(i / 6.4), 360 + 90 * Math.sin(i / 6.4), 1); w.m.mouse(0, 0, 0); w.tap('p'); w.step(2);
  assert.deepEqual(wk('[doodled[1].title, doodled[1].credit[0]]'), ['Teal creature', 'Drawn by you']);
  w.go('reef'); assert.deepEqual(w.m.log.filter((l) => /doodle|walk|sound|works/.test(l)), []);
});

test('a scramble gets through and heals as the attributes say', () => {
  const w = overworld(); w.go('mars');
  w.m.send('dd-js', 'call', 'gcdtown'); w.m.send('dd-js', 'call', 'fern'); w.step(5);
  const torn = () => w.in('herd.map((b) => b.s.torn)'), shares = () => w.in('herd.map((b, i) => { const s = new Set(); for (let o = 0; o < put * 12; o += 12) if (Math.floor(Math.hypot(geo[o + 5], geo[o + 6], geo[o + 7]) - 0.5) === i + 1) s.add(Math.floor(geo[o + 3])); return [...s]; })');
  assert.deepEqual(torn(), [0, 0]); assert.deepEqual(shares(), [[0], [0]]); assert.equal(w.m.boxes.get('dd-mat').state.param.own[0], 1);
  w.tap('x'); const hit = torn(); assert.ok(hit[0] > 0.02 && hit[0] < 0.2, `a town resists: ${hit}`); assert.ok(hit[1] > 0.45, `a fern does not: ${hit}`);
  for (const [i, s] of shares().entries()) { assert.equal(s.length, 1); assert.ok(Math.abs(s[0] / 64 - hit[i]) < 0.05, 'each brings its own share to the shader'); }
  w.step(60 * 6); assert.equal(torn()[1], 0, 'but it heals'); assert.equal(w.in('storm'), 0);
  w.m.send('js', 'set', 'scramble', 0.8); w.step(3); assert.ok(torn()[1] > 0.5); w.step(60 * 6); assert.equal(torn()[1], 0, 'even while the scene stays scrambled'); w.m.send('js', 'step'); w.step(3); assert.ok(torn()[1] > 0.5, 'until the next arrangement');
  assert.deepEqual(w.m.log.filter((l) => /doodle|walk|sound|works/.test(l)), []);
});
test('touched while scrambled, its samples come from elsewhere, without a click', () => {
  const w = overworld(); w.go('mars'); w.step(300); w.m.send('dd-js', 'call', 'fern'); w.step(3); w.tap('t');
  const voice = () => JSON.parse(w.m.get('snd-js', 'JSON.stringify(emitters.filter((e) => e.d.cry).map((e) => e.voice.sent))'))[0], tape = () => w.m.tapes.get('psxcries'), cut = (v) => tape().slice(v.from, v.from + v.len), whole = cut(voice());
  w.tap('x'); w.tap('t'); const v = voice(), s = cut(v); assert.equal(v.from, w.in('SLOTS * SLOT')); const played = w.in('Array.from(herd[0].s.tape.samples)'); assert.equal(s.length, played.length); assert.ok(s.every(Number.isFinite)); assert.notDeepEqual(s, played);
  const jump = (a) => a.reduce((m, x, i) => i ? Math.max(m, Math.abs(x - a[i - 1])) : m, 0); assert.ok(jump(s) < jump(whole) * 1.3 + 0.03, `${jump(s)} ${jump(whole)}`);
  assert.ok(w.in('(SLOTS + 1) * SLOT') < 12 * 44100, 'it fits the buffer');
  w.step(60 * 8); w.tap('t'); assert.notEqual(voice().from, v.from, 'whole again');
});
test('every trait is reachable, and burst shows it in its own patch', () => {
  const b = boot(); assert.ok(b.run('Object.values(KINDS).every((k) => Object.keys(k.gives || {}).every((t) => book.traits[t]))'));
  b.run('load("willow"); draw(0); burst(1)'); const t = b.run('torn'); assert.ok(t > 0.4 && t < 0.7); b.run('for (let i = 0; i < 20; i++) tick(0.1)'); assert.equal(b.run('torn'), 0); b.run('burst(1); load("ox")'); assert.equal(b.run('torn'), 0);
});
test('I changes the ink on the easel, and a card says what you draw with', () => {
  const w = overworld(); w.go('mars'); w.tap('p'); w.step(20);
  const card = () => w.m.get('wk-js', 'paper && paper.slice(0, 7).join()'), label = () => w.m.boxes.get('wk-mesh').state.enable?.[0];
  assert.equal(card(), 'creature,body,teal,5,side,auto (round),auto (none)'); assert.equal(label(), 1);
  w.tap('i'); assert.equal(card(), 'creature,body,blue,6,side,auto (round),auto (none)'); assert.match(w.said(), /Ink: blue/); w.tap('I'); w.tap('I'); assert.match(card(), /green,4/);
  w.tap('.'); assert.match(card(), /^creature,head/); w.tap('>'); assert.match(card(), /^vegetation,trunk/); w.tap('<'); w.tap('<'); assert.match(card(), /^instrument,soundbox/); w.tap('v'); assert.match(card(), /front/);
  for (let i = 0; i <= 40; i++) w.m.mouse(640 + 120 * Math.cos(i / 40 * 6.283), 360 + 90 * Math.sin(i / 40 * 6.283), 1); w.m.mouse(0, 0, 0); w.step(2);
  assert.equal(w.in('recipe[0].ink'), 4); w.tap('p'); w.step(90); assert.equal(card(), null); assert.equal(label(), 0, 'gone with the easel');
  w.tap('i'); assert.equal(w.in('herd[0].s.recipe[0].ink'), 4, 'what lives keeps its ink');
  assert.deepEqual(w.m.log.filter((l) => /doodle|walk|sound|works/.test(l)), []);
});
test('what you draw in the overworld is kept in one file, and listed', () => {
  const disk = new Map(), FILE = 'my_doodles.json', kept = () => JSON.parse(disk.get(FILE)).doodles, sketch = (w, r) => { w.tap('p'); for (let i = 0; i <= 40; i++) w.m.mouse(640 + r * Math.cos(i / 40 * 6.283), 360 + 90 * Math.sin(i / 40 * 6.283), 1); w.m.mouse(0, 0, 0); w.step(2); };
  let w = overworld(disk); w.go('mars'); const row = () => JSON.parse(w.m.get('wk-js', 'JSON.stringify(menu && [menu[0], menu[2], menu[3 + 5 * menu[2]]])')), menu = () => w.m.boxes.get('dd-mm').state.items;
  w.tap('l'); assert.match(w.said(), /Nothing of your own yet/); w.step(240); assert.equal(row(), null, 'and that goes by itself'); assert.equal(disk.size, 0, 'nothing drawn, nothing written');
  sketch(w, 120); w.tap('p'); assert.match(w.said(), /^Kept in your list/); sketch(w, 200); w.tap('p'); sketch(w, 60); w.tap('i'); w.tap('p');
  assert.deepEqual(kept().map((d) => d.name), ['teal_creature', 'teal_creature_2', 'teal_creature_3']); assert.match(kept()[0].drawn, /^\d{4}-\d\d-\d\d$/); assert.deepEqual(menu(), kept().map((d) => d.name));
  assert.equal(JSON.parse(disk.get('my_doodles_backup.json')).doodles.length, 2, 'the one before is the backup');
  w.tap(']'); const size = w.in('nearest().s.size'), who = w.in('nearest().s.name'); assert.equal(kept().find((d) => d.name === who).size, size, 'and its size with it');
  w.m.send('dd-js', 'call', 'ox'); w.step(3); for (let i = 0; i < 4; i++) w.tap(']'); assert.equal(kept().length, 3, 'ready-made ones are not kept');
  // tomorrow
  w = overworld(disk); w.go('mars'); assert.equal(menu().length, 3); w.tap('l'); w.step(10);
  assert.deepEqual(row(), ['YOUR DOODLES  3 of 3', 2, 'teal creature 3']); assert.equal(w.m.boxes.get('wk-mesh').state.enable[0], 1); w.tap(','); assert.equal(row()[1], 1); w.tap('.'); w.tap('.'); assert.equal(row()[1], 0);
  w.m.send('dd-js', 'rename', 'old', 'faithful'); assert.equal(kept()[0].name, 'old_faithful'); assert.equal(row()[2], 'old faithful');
  w.m.send('wlk-pd', 13); w.step(3); w.m.send('wlk-pu', 13); assert.equal(w.in('herd[0].s.name'), 'old_faithful'); assert.equal(row(), null, 'called, and the list is closed'); w.step(90); assert.equal(w.m.boxes.get('wk-mesh').state.enable[0], 0);
  w.m.send('dd-js', 'rename', 'bob'); assert.equal(w.in('herd[0].s.name'), 'bob'); assert.equal(kept()[0].name, 'bob'); w.m.send('dd-js', 'rename', 'ox'); assert.equal(kept()[0].name, 'ox_2', 'not one that is taken'); assert.equal(kept().length, 3);
  const back = () => { w.m.send('wlk-pd', 8); w.step(1); w.m.send('wlk-pu', 8); w.step(1); }; w.tap('l'); back(); assert.equal(kept().length, 3, 'once is not enough'); w.tap(','); back(); assert.equal(kept().length, 3); back(); assert.deepEqual(kept().map((d) => d.name), ['ox_2', 'teal_creature_3']);
  w.m.send('dd-mm', 1); w.step(3); assert.equal(w.in('herd[1].s.name'), 'teal_creature_3', 'the menu calls too');
  // a damaged file is mended from the backup
  disk.set(FILE, '{"doodles": [{"na'); w = overworld(disk); w.go('mars'); assert.equal(menu().length, 3); w.tap('l'); sketch(w, 90); assert.equal(row(), null, 'the easel closes the list'); w.tap('p'); assert.equal(kept().length, 4);
  w.tap('l'); w.go('reef'); assert.equal(row(), null); assert.deepEqual(w.m.log.filter((l) => /doodle|walk|sound|works/.test(l)), []);
});
test('each doodle has a melody, and touching it again varies it', () => {
  const b = boot(), tune = (turn) => JSON.parse(b.run(`JSON.stringify(melody(${turn}))`)), text = (turn) => tune(turn).map((e) => e.d + (e.quiet ? '-' : '')).join(' ');
  assert.ok(b.run('Object.values(KINDS).every((k) => FIGURES[k.melody]) && book.inks.every((i) => i.mode[0] === 0)'));
  const themes = new Set();
  for (const n of b.run('open(), book.called')) { b.run(`load("${n}")`); themes.add(text(0)); assert.equal(text(4), text(0), 'every fourth is the theme'); for (let i = 1; i < 12; i++) { if (i % 4) assert.notEqual(text(i), text(0), `${n} ${i}`); assert.equal(text(i), text(i)); assert.ok(tune(i).every((e) => e.r > 0 && e.d >= -5 && e.d <= 11)); } }
  assert.ok(themes.size > 50, `${themes.size} themes`);
  b.run('load("beast"); metres(0.4)'); const small = tune(0).length; b.run('metres(20)'); assert.ok(small > tune(0).length + 2, 'small ones have more to say'); b.run('metres(2.4)');
  const was = b.run('scaleof().join()'), first = text(0); b.run('recipe.forEach((r) => { r.ink = 3; }); assemble()'); assert.notEqual(b.run('scaleof().join()'), was, 'the ink is the scale');
  b.run('load("beast"); KINDS["creature.leg"].melody = "coil"; assemble()'); assert.notEqual(text(0), first, 'and the kinds the figures');
});
test('T again plays the next variation, worked out in between', () => {
  const w = overworld(); w.go('mars'); w.step(300); w.m.send('dd-js', 'call', 'ox'); w.step(3); const heard = [];
  for (let i = 0; i < 5; i++) { w.tap('t'); heard.push(w.in('Array.from(herd[0].s.tape.samples).slice(0, 30000).join()')); assert.match(w.said(), i % 4 ? new RegExp(`variation ${i % 4}`) : /its theme/); w.step(90); assert.equal(w.in('herd[0].s.next.work'), null, 'ready before the next touch'); }
  assert.equal(new Set(heard).size, 4); assert.equal(heard[4], heard[0]);
  assert.deepEqual(w.m.log.filter((l) => /doodle|walk|sound|works/.test(l)), []);
});
test('those with heads or senses hear each other, turn and answer', () => {
  const w = overworld(); w.go('mars'); w.step(200);
  for (const n of ['ox', 'hare', 'fern']) { w.m.send('dd-js', 'call', n); w.step(5); }
  w.m.send('dd-js', 'talk', 0);
  assert.deepEqual(w.in('herd.map((b) => aware(b))'), [true, true, false], 'a fern has no ears');
  const cries = []; w.in('(globalThis.CRIES = [], globalThis.cry0 = cry, cry = function (b, l) { CRIES.push([b.s.name, l ? l.notes.map((e) => e.d) : null, clock]); return cry0(b, l); }, 0)');
  w.in('(withdoodle(herd[0], () => touch(herd[0])), 0)'); const said = new Set(); let looked = 0, waits = [];
  for (let i = 0; i < 60 * 14; i++) { w.step(1); if (/ to /.test(w.said())) said.add(w.said()); looked = Math.max(looked, Math.abs(w.in('herd[1].heed'))); if (w.in('!!(chat && chat.line && chat.wait < 0.05 && chat.line.work)')) waits.push(i); }
  const c = w.in('CRIES'); assert.ok(c.length >= 3, `${c.length} calls`); assert.ok(c.every((q) => q[0] !== 'fern')); assert.deepEqual(c.slice(0, 3).map((q) => q[0]), ['ox', 'hare', 'ox'], 'in turn');
  assert.ok([...said].some((s) => /^hare to ox: (an echo|an answer|a question|in its own words|a goodbye)(, with .+)?$/.test(s)), [...said].join()); assert.ok([...said].some((s) => /goodbye/.test(s))); assert.ok(looked > 0.05); assert.deepEqual(waits, [], 'worked out before it is due');
  assert.equal(w.in('chat'), null, 'and it ends'); assert.ok(w.in('closeness(herd[0], herd[1])') > 0.2);
  // toward each other
  const off = w.in('(() => { const [a, b] = herd, to = Math.atan2(-(b.pos[2] - a.pos[2]), b.pos[0] - a.pos[0]); return Math.abs(Math.atan2(Math.sin(to - a.yaw), Math.cos(to - a.yaw))); })()'); assert.ok(off < 0.7, `${off}`);
  const n = c.length; w.step(60 * 60); assert.equal(w.in('CRIES.length'), n, 'talk 0: only when touched'); w.tap('j'); w.step(60 * 60); assert.ok(w.in('CRIES.length') > n + 1, 'J: of their own accord');
  w.tap('t'); w.step(3); w.go('reef'); assert.equal(w.in('chat'), null); w.m.send('dd-js', 'dismiss', 'all'); w.step(60); w.m.send('dd-js', 'call', 'ox'); w.tap('t'); w.step(200); assert.equal(w.in('chat'), null, 'nobody to answer');
  assert.deepEqual(w.m.log.filter((l) => /doodle|walk|sound|works/.test(l)), []);
});
test('an answer takes up what was heard, and friends keep a phrase', () => {
  const b = boot(); b.run('open(); load("hare")'); const heard = [{ d: 0, r: 1 }, { d: 4, r: 1 }, { d: 2, r: 1 }, { d: 7, r: 2 }], ask = (close, seed, last) => JSON.parse(b.run(`JSON.stringify(reply(${JSON.stringify(heard)}, ${close}, dice(${seed}), ${!!last}))`));
  const kinds = {}; for (let i = 0; i < 300; i++) { const r = ask(1, i); (kinds[r.manner] = kinds[r.manner] || []).push(r.notes.map((e) => e.d)); assert.ok(r.notes.length > 2 && r.notes.every((e) => e.r > 0 && e.d >= -5 && e.d <= 11)); }
  assert.deepEqual(kinds['an echo'][0], [0, 4, 2, 7], 'a friend repeats it exactly'); assert.ok(kinds['a question'].every((d) => d[d.length - 1] > d[1])); assert.ok(kinds['an answer'].every((d) => d[d.length - 1] === 0));
  let far = 0; for (let i = 0; i < 300; i++) { const r = ask(0, i); if (r.manner === 'an echo') { far++; assert.notDeepEqual(r.notes.map((e) => e.d), [0, 4, 2, 7]); } } assert.ok(far < kinds['an echo'].length / 2, 'strangers seldom do'); assert.equal(ask(0, 1, true).manner, 'a goodbye');
  const theme = b.run('melody(0).map((e) => e.d).join()'); b.run('picked = [{ d: 0, r: 1 }, { d: 4, r: 1 }, { d: 2, r: 1 }]'); assert.equal(b.run('melody(0).map((e) => e.d).join()'), theme, 'its theme stays its own'); assert.match(b.run('melody(2).map((e) => e.d).join()'), /0,4,2$/);
  b.run('load("ox")'); assert.equal(b.run('picked'), null);
});
test('F changes the shape and G the growth on the easel', () => {
  const w = overworld(); w.go('mars'); w.tap('p'); w.step(5); const card = () => w.m.get('wk-js', 'paper && paper.slice(5, 7).join()');
  const oval = () => { for (let i = 0; i <= 40; i++) w.m.mouse(640 + 120 * Math.cos(i / 40 * 6.283), 360 + 90 * Math.sin(i / 40 * 6.283), 1); w.m.mouse(0, 0, 0); w.step(2); };
  w.m.send('dd-js', 'easel', 0); w.m.key('w'); w.step(60); w.m.keyup('w'); w.step(60); w.tap('p'); w.step(3); const stood = w.in('you.at.map((v) => Math.round(v * 100) / 100 + 0)'); w.tap('f'); w.step(10); assert.deepEqual(w.in('you.at.map((v) => Math.round(v * 100) / 100 + 0)'), stood, 'F does not send you back while you draw'); assert.equal(card(), 'round,auto (none)'); assert.match(w.said(), /Shape: round/); w.tap('F'); w.tap('F'); assert.match(card(), /^block/); w.tap('g'); w.tap('g'); assert.equal(card(), 'block,sprout'); assert.equal(w.in('herd.length'), 0, 'G calls nobody while you draw'); w.tap('G');
  oval(); assert.equal(w.in('recipe[0].form'), 'block'); assert.equal(w.in('recipe[0].grow'), 'none');
  const seen = new Set(); for (let i = 0; i < 12; i++) { seen.add(card().split(',')[1]); w.tap('g'); } assert.equal(seen.size, w.in('Object.keys(RULES).length') + 2, 'all of them, and round again'); assert.equal(card(), 'block,none');
  w.tap('p'); w.tap('g'); assert.equal(w.in('herd.length'), 2, 'on foot G calls again'); w.tap('f'); w.step(10); assert.notDeepEqual(w.in('you.at.map((v) => Math.round(v * 100) / 100 + 0)'), stood, 'and F brings you back'); assert.deepEqual(w.m.log.filter((l) => /doodle|walk|sound|works/.test(l)), []);
});
test('your own remember their friends', () => {
  const disk = new Map(), kept = () => JSON.parse(disk.get('my_doodles.json')).doodles; let w = overworld(disk); w.go('mars');
  w.tap('p'); for (const [k, x, y, r] of [['creature.body', 640, 380, 110], ['creature.head', 760, 300, 50]]) { w.m.send('dd-js', 'kind', k); for (let i = 0; i <= 40; i++) w.m.mouse(x + r * Math.cos(i / 40 * 6.283), y + 0.8 * r * Math.sin(i / 40 * 6.283), 1); w.m.mouse(0, 0, 0); w.step(2); } w.tap('p');
  w.m.send('dd-js', 'call', 'ox'); w.m.send('dd-js', 'talk', 0); w.step(60); for (let i = 0; i < 6; i++) { w.in('(withdoodle(herd[1], () => touch(herd[1])), 0)'); w.step(60 * 14); }
  const close = kept()[0].friends.ox; assert.ok(close > 0.5, `${close}`); assert.ok(kept()[0].picked.length > 0); assert.equal(disk.has('doodle_ox.json'), false);
  w = overworld(disk); w.go('mars'); w.m.send('dd-js', 'call', 'teal_creature'); w.m.send('dd-js', 'call', 'ox'); w.step(5); assert.equal(w.in('closeness(herd[1], herd[0])'), close, 'another day'); assert.deepEqual(w.in('herd[0].s.picked'), kept()[0].picked);
  w.m.send('dd-js', 'dismiss', 'all'); w.m.send('dd-js', 'call', 'ox'); assert.deepEqual(w.in('herd[0].s.picked') || null, (JSON.parse(disk.get('my_doodles.json')).ready_made.ox || {}).picked || null, 'the ready-made ones too'); assert.deepEqual(w.m.log.filter((l) => /doodle|walk|sound|works/.test(l)), []);
});
const mounted = (disk, who = 'ox') => {
  const w = overworld(disk); w.go('mars'); w.step(200); w.m.send('dd-js', 'call', who); w.step(5); w.m.send('dd-js', 'talk', 0); w.tap('r'); w.step(60); assert.ok(w.in('!!ridden'), w.said());
  w.live = () => JSON.parse(w.m.get('snd-js', 'JSON.stringify(emitters.filter((e) => e.d.cry && e.id >= 1000000 && e.id < 2000000).map((e) => ({ id: e.id, sent: e.voice && e.voice.sent })))'));
  w.sings = () => w.in('duet.sung && duet.sung.p'); w.friend = (v) => w.in(`(ridden.s.player = ${v}, 0)`); w.play = (p, v = 100, n = 40) => { w.m.send('dd-js', 'note', p, v); w.step(n); }; w.clean = () => assert.deepEqual(w.m.log.filter((l) => /doodle|walk|sound|works|cauldron/.test(l)), []);
  return w;
};
test('you play, and the one you ride follows as well as it knows you', () => {
  const w = mounted(); assert.equal(w.in('duet.reeds.filter((r) => r.work).length'), 0, 'practised by now');
  const loyal = w.in('Math.min(1, 0.8 + 0.4 * ridden.s.nature.loyalty / 99)'), at = (f) => w.friend(f / loyal), scale = w.in('duet.scale'), root = w.in('duet.root'), inscale = (p) => scale.some((s) => Math.abs((((p - root - s) % 12) + 12) % 12) < 1e-6 || Math.abs((((p - root - s) % 12) + 12) % 12 - 12) < 1e-6);
  const tries = (n = 24) => { const out = []; for (let i = 0; i < n; i++) { const p = Math.round(root) + (i * 5) % 17; w.play(p, 100, 30); out.push([p, w.sings()]); w.play(p, 0, 20); assert.equal(w.live().length, 0, 'let go'); } return out; };
  const off = (l) => l.reduce((n, [p, s]) => n + Math.abs(p - s), 0) / l.length;
  at(0.05); const stranger = tries(); assert.ok(stranger.every(([, s]) => inscale(s))); at(0.45); const half = tries(); assert.ok(half.every(([, s]) => inscale(s))); at(0.7); const near = tries(); assert.ok(near.every(([, s]) => inscale(s)));
  assert.ok(off(stranger) > off(half) && off(half) > off(near), [off(stranger), off(half), off(near)].join()); assert.ok(off(near) < 1.6);
  { at(0.86); assert.equal(off(tries()), 0, 'exactly what you play'); }
  // loudness
  const swing = () => { w.play(60, 20); const a = w.live()[0].sent.gain; w.play(60, 0, 20); w.play(60, 127); const b = w.live()[0].sent.gain; w.play(60, 0, 20); return b / a; };
  at(0.05); const deaf = swing(); at(0.8); const keen = swing(); assert.ok(Math.abs(deaf - 1) < 0.1, `${deaf}`); assert.ok(keen > 2, `${keen}`);
  // no wait when it knows you, and held as long as you hold
  at(0.8); w.m.send('dd-js', 'note', 62, 90); assert.equal(w.live().length, 1, 'at once'); w.step(300); assert.equal(w.live().length, 1); const id = w.live()[0].id; w.m.send('dd-js', 'note', 64, 90); w.m.send('dd-js', 'note', 64, 0); w.step(30); assert.equal(w.live().length, 1); w.play(62, 0, 20); assert.equal(w.live().length, 0); assert.ok(id >= 1000000);
  w.play(60, 90); w.tap('r'); w.step(5); assert.equal(w.live().length, 0, 'down again: quiet'); assert.equal(w.in('duet'), null); w.play(60, 90); assert.match(w.said(), /while you ride/); w.m.send('dd-js', 'befriend', 0.5); assert.match(w.said(), /friendship 50/); w.clean();
});
test('the sound has the pitch it should, and goes round without a seam', () => {
  const b = boot(); b.run('open()'); const cents = (a, c) => 1200 * Math.log2(a / c);
  const pitch = (s, f, back) => { let best = 0, m = -1; const from = back ? back : 1500, long = Math.min(6000, s.length - from - 900); for (let d = 22050 / f * 0.9; d < 22050 / f * 1.1; d += 0.02) { let x = 0, a = 0; const n = Math.floor(d), u = d - n; for (let i = from; i < from + long; i += 2) { const v = s[i + n] * (1 - u) + s[i + n + 1] * u; x += s[i] * v; a += v * v; } x /= Math.sqrt(a || 1); if (x > m) { m = x; best = d; } } return 22050 / best; };
  for (const [n, kind] of [['ox', 'voice'], ['hare', 'voice'], ['harp', 'string'], ['octopus', 'voice'], ['whale', 'voice']]) {
    if (!b.run('book.called').includes(n)) continue;
    b.run(`load("${n}")`); const root = b.run('compose(0).root');
    for (const k of [1, 2]) { const r = JSON.parse(b.run(`(() => { const g = holding(${root * k}); let r; do r = g.next(); while (!r.done); r = r.value; return JSON.stringify({ s: Array.from(r.samples), f: r.root, back: r.back, as: r.says[0] }); })()`));
      assert.equal(r.as, kind, n); assert.ok(r.s.every(Number.isFinite)); const p = Math.max(...r.s.map(Math.abs)); assert.ok(p > 0.15 && p < 1, `${n} ${p}`); assert.ok(Math.abs(cents(r.f, Math.min(Math.max(root * k, 45), 1900))) < 70, `${n} ${r.f} ${root * k}`);
      assert.ok(Math.abs(cents(pitch(r.s, r.f, r.back), r.f)) < 12, `${n} x${k}: ${pitch(r.s, r.f, r.back)} for ${r.f}`);
      if (kind === 'voice') { assert.ok(r.back > 0); const step = Math.max(...r.s.slice(r.back).map((v, i, a) => i ? Math.abs(v - a[i - 1]) : 0)); assert.ok(Math.abs(r.s[r.s.length - 2] - r.s[r.back]) < step * 1.05 + 1e-3 && r.s[r.s.length - 1] === r.s[r.back], 'the seam'); }
    }
  }
  const end = b.run('NOTES + 4 * NSLOT'); assert.ok(end < 40 * 44100);
  for (const n of b.run('book.called')) { b.run(`load("${n}")`); const r = b.run('(() => { const g = holding(compose(0).root); let r; do r = g.next(); while (!r.done); r = r.value; let p = 0; for (const v of r.samples) p = Math.max(p, Math.abs(v)); return [p, r.root, r.samples.every(Number.isFinite)]; })()'); assert.ok(r[0] > 0.1 && r[0] < 1 && r[1] > 20 && r[2], `${n} ${r}`); }
});
test('1 to 0 are ten even notes over one to three octaves, and the cauldron keeps out of it', () => {
  const w = mounted(); w.friend(1); w.in('(ridden.s.nature.loyalty = 99, 0)'); const root = w.in('duet.root'), ten = () => [...'1234567890'].map((c) => { w.m.key(c); w.step(20); const p = w.sings(); w.m.keyup(c); w.step(15); return p - root; });
  const even = (n, low) => ten().forEach((p, i) => assert.ok(Math.abs(p - (low + i * 12 * n / 9)) < 1e-6, `${n}: ${i} ${p}`));
  const low = (n) => 12 * Math.round((w.in('duet.home') - root - 6 * n) / 12); even(2, low(2)); w.tap('+'); even(3, low(3)); w.tap('+'); assert.equal(w.in('octaves'), 3); w.tap('-'); w.tap('-'); even(1, low(1)); w.tap('-'); assert.equal(w.in('octaves'), 1); w.tap('='); assert.equal(w.in('octaves'), 2);
  w.m.key('!'); w.step(3); assert.ok(Math.abs(w.sings() - root - low(2)) < 1e-6, 'with shift too'); w.m.keyup('1'); w.step(20); assert.equal(w.in('duet.sung'), null);
  assert.equal(w.m.get('cat-js', 'mounted'), 1); w.tap('r'); assert.equal(w.m.get('cat-js', 'mounted'), 0); w.tap('5'); assert.equal(w.in('duet'), null);
  const card = () => w.m.get('wk-js', 'duo && duo.slice(0, 4).join()'); assert.equal(card(), null); w.clean();
});
test('friendship with you grows on the way, and everyone remembers it', () => {
  const disk = new Map(); let w = mounted(disk); const f = () => w.in('herd[0].s.player || 0'), was = f(); w.m.key('w'); w.step(60 * 20); w.m.keyup('w'); const rode = f(); assert.ok(rode > was + 0.02, `${was} ${rode}`);
  for (let i = 0; i < 5; i++) w.play(60, 90, 10), w.play(60, 0, 10); assert.ok(f() > rode); const top = f(); w.tap('t'); assert.ok(f() > top); const once = f(); w.tap('t'); assert.ok(f() - once < 0.002, 'not for hammering T');
  assert.match(w.m.get('wk-js', 'duo && duo.join()') || '', /^ox,\d+,/); w.friend(0.62); w.tap('r'); const file = JSON.parse(disk.get('my_doodles.json')); assert.ok(Math.abs(file.ready_made.ox.player - 0.62) < 0.02); assert.deepEqual(file.doodles, []);
  w = overworld(disk); w.go('mars'); w.step(100); w.m.send('dd-js', 'call', 'ox'); w.step(5); assert.ok(Math.abs(f() - 0.62) < 0.02, 'the next day'); w.m.send('dd-js', 'call', 'hare'); assert.equal(w.in('herd[1].s.player'), 0, 'the hare does not know you'); assert.deepEqual(w.m.log.filter((l) => /doodle|walk|sound|works/.test(l)), []);
});
test('the voice in gen~ goes round where it is told', () => {
  const code = JSON.parse(fs.readFileSync(new URL('psx_voicedsp.gendsp', DIR), 'utf8')).patcher.boxes.map((b) => b.box.code).find(Boolean).replace(/\r/g, ''), a = code.indexOf('if (v_kind > 3.5) {\n        if (c_on'), part = code.slice(a, code.indexOf('else if (v_kind < 0.5)', a));
  assert.match(code, /Param v_back\(0\);/); assert.match(part, /v_back/);
  const run = (loop, n) => new Function('v_loop', 'N', `const v_torn = 0, v_block = 2756, v_seed = 0, min = Math.min, max = Math.max, sin = Math.sin; let away, m, b, r, q, c_off = 0, c_res = 0, c_last = 0; const v_kind = 4, v_len = 101, v_from = 1000, v_back = 41, samplerate = 44100, c_speed = 1.5, cries = 0, floor = Math.floor, peek = (b, i) => i; let c_on = 1, c_pos = 0, y = 0, n, f, i; const out = []; for (let t = 0; t < N; t++) { y = 0; ${part} out.push(y); } return out;`)(loop, n);
  const held = run(1, 1000); assert.ok(held.every((v) => v >= 1000 && v <= 1100)); assert.ok(held.slice(200).every((v) => v >= 1040.9)); assert.equal(run(0, 1000).slice(300).every((v) => v === 0), true, 'and a call ends');
});
test('which layers join a reply is drawn by lot, weighted by the attributes, and stays the habit of each', () => {
  const b = boot(); b.run('open()'); const M = b.run('Object.keys(MIXES)'), n = {}, habits = new Set(), sorts = {};
  for (const who of b.run('book.called')) {
    b.run(`load("${who}")`); const all = b.run('compose(0).layers.filter((l) => !l.lead).length'), of = (m) => JSON.parse(b.run(`JSON.stringify(mixof("${m}").map((l) => [l.key, sortof(l.as)]))`));
    for (const m of M) { const a = of(m); assert.deepEqual(of(m), a, 'the same each time'); (n[m] = n[m] || []).push(all ? a.length / all : 0); if (m !== 'an echo' && all) assert.ok(a.length > 0, `${who} ${m}`); for (const [, s] of a) { sorts[m] = sorts[m] || {}; sorts[m][s] = (sorts[m][s] || 0) + 1; } }
    if (all > 1) habits.add(M.map((m) => of(m).length).join());
  }
  const mean = (l) => l.reduce((a, c) => a + c, 0) / l.length; assert.ok(mean(n['an echo']) < 0.12); assert.ok(mean(n['in its own words']) > 0.65 && mean(n['in its own words']) < 1); assert.ok(habits.size > 12, `${habits.size}`);
  assert.ok(sorts['an answer'].heavy > sorts['an answer'].airy + (sorts['an answer'].bright || 0)); assert.ok(sorts['a goodbye'].airy >= sorts['a question'].airy); assert.ok(sorts['a question'].bright > sorts['an answer'].bright);
  b.run('load("ox")'); const heard = b.run('(() => { const only = mixof("an answer").map((l) => l.key), a = compose(1, melody(1), only), l = compose(1, melody(1)); return [a.list.length, l.list.length, a.list.every((e) => e.of === a.layers.find((q) => q.lead).key || only.includes(e.of))]; })()'); assert.ok(heard[0] < heard[1] && heard[2]);
  // more attack, sooner a second layer; the lot follows the attributes
  const from = b.run('band()[0].from'); b.run('scores.attack = 99'); assert.ok(b.run('band()[0].from') <= from);
});
test('the harder you play the more of it sounds, as far as it trusts you', () => {
  const w = mounted(), rings = () => JSON.parse(w.m.get('snd-js', 'JSON.stringify(emitters.filter((e) => e.d.cry && e.id >= 2000000).map((e) => e.voice.sent))')), hit = (v) => { w.play(60, v, 6); const r = rings(); w.play(60, 0, 100); assert.equal(rings().length, 0, 'they ring out'); return r; };
  assert.equal(w.in('duet.band.length'), 2); assert.ok(w.in('duet.band[0].from < duet.band[1].from')); assert.equal(w.in('duet.band.flatMap((l) => l.hits).filter((t) => t.work).length'), 0);
  w.friend(1); const n = [10, 40, 60, 80, 100, 127].map((v) => hit(v).length); assert.equal(n[0], 0); assert.equal(n[5], 2); assert.deepEqual([...n].sort(), n, n.join());
  w.friend(0.45); assert.equal(hit(127).length, 1); w.friend(0.1); assert.equal(hit(127).length, 0, 'a stranger gives you the tune alone');
  w.friend(1); const r = hit(127); assert.ok(r.every((s) => s.loop === 0 && s.gain > 0 && s.from >= w.in('EXTRA') && s.from + s.len <= w.in('EXTRA + 2 * NSLOT'))); assert.ok(w.in('(EXTRA + 2 * NSLOT)') < 40 * 44100);
  w.play(60, 127, 3); assert.match(w.in('duet.its'), /^C4( \+ \w+){2}$/); for (let i = 0; i < 12; i++) w.play(61 + i, 127, 3); assert.ok(rings().length <= 4); w.tap('r'); w.step(10); assert.equal(rings().length, 0); w.clean();
  const b = boot(); b.run('open()'); for (const who of b.run('book.called')) { b.run(`load("${who}")`); for (const l of b.run('band().length ? [0, 1].slice(0, band().length) : []')) { const p = b.run(`(() => { const g = striking(band()[${l}], compose(0).root); let r; do r = g.next(); while (!r.done); let p = 0; for (const v of r.value.samples) p = Math.max(p, Math.abs(v)); return p; })()`); assert.ok(p > 0.1 && p < 1, `${who} ${l} ${p}`); } }
});
test('a card shows friendship and what you hear, on foot and in the saddle; variations leave layers out', () => {
  const w = overworld(); w.go('mars'); w.step(200); w.m.send('dd-js', 'call', 'ox'); w.step(5); w.m.send('dd-js', 'talk', 0); w.in('(herd[0].s.player = 0.5, 0)');
  const card = () => w.m.get('wk-js', 'duo && duo.slice(0, 6).join("|")'), shown = () => w.m.boxes.get('wk-mesh').state.enable?.[0], heard = [];
  for (let i = 0; i < 5; i++) { w.tap('t'); w.step(3); assert.match(card(), new RegExp(`^ox\\|5\\d\\|${i % 4 ? 'variation ' + i % 4 : 'its theme'}\\|0\\|\\|voice`), card()); assert.equal(shown(), 1); heard.push(card().split('|')[5].split(' + ')); w.step(60); }
  assert.ok(heard.slice(1, 4).every((h) => h.length < heard[0].length && h.every((n) => heard[0].includes(n))), JSON.stringify(heard)); assert.deepEqual(heard[4], heard[0]); assert.ok(new Set(heard.map((h) => h.join())).size > 1);
  w.step(600); assert.equal(card(), null, 'and it goes'); assert.equal(shown(), 0);
  w.tap('r'); w.step(30); assert.match(card(), /^ox\|\d+\|/); assert.equal(card().split('|')[3], '2', 'as soon as you are on'); w.step(600); assert.equal(card(), null); w.m.send('dd-js', 'note', 60, 90); w.step(3); assert.match(card(), /C4/); w.tap('r'); w.step(5); assert.equal(card(), null);
  assert.deepEqual(w.m.log.filter((l) => /doodle|walk|sound|works/.test(l)), []);
  const b = boot(); b.run('open()'); for (const n of b.run('book.called')) { b.run(`load("${n}")`); const r = JSON.parse(b.run('JSON.stringify([compose(0).layers.length - 1, ...[1, 2, 3].map((t) => callmix(t).length)])')); if (r[0]) assert.ok(r.slice(1).every((k) => k < r[0]), `${n} ${r}`); }
});
test('a line lands under the mouse whatever the size of the window', () => {
  const drawn = (win) => { const w = overworld(); w.go('mars'); if (win) w.m.boxes.get('w').state.size8 = win; const [a, b] = win || [1280, 720]; w.tap('p');
    for (let i = 0; i <= 40; i++) w.m.mouse(a * (0.6 + 0.15 * Math.cos(i / 40 * 6.283)), b * (0.45 + 0.2 * Math.sin(i / 40 * 6.283)), 1); w.m.mouse(0, 0, 0); w.step(2); return w.in('recipe[0].line'); };
  const plain = drawn(); for (const win of [[1920, 1080], [2560, 1440], [1280, 651], [900, 900]]) drawn(win).forEach((v, i) => assert.ok(Math.abs(v - plain[i]) <= 2, `${win}: ${v} for ${plain[i]}`));
});
test('size is in the pitch of what it sings with you, as in its calls', () => {
  const at = {}; for (const [n, size] of [['moth', 1.3], ['ox', 2.4], ['serpent', 7]]) { const w = mounted(new Map(), n); w.friend(1); w.in('(ridden.s.nature.loyalty = 99, 0)'); assert.equal(w.in('ridden.s.size'), size);
    w.play(60, 100); at[n] = w.sings(); assert.equal(((at[n] - 60) % 12 + 12) % 12, 0, 'still a C'); assert.ok(Math.abs(at[n] - w.in('duet.home')) <= 6.01, `${n}: ${at[n]} for ${w.in('duet.home')}`); assert.equal(w.in('duet.yours'), 'C4');
    const s = w.live()[0].sent; w.play(60, 0, 20); w.m.key('1'); w.step(20); const one = w.sings(); w.m.keyup('1'); w.step(20); w.m.key('0'); w.step(20); const ten = w.sings(); w.m.keyup('0'); w.step(20); assert.ok(Math.abs((one + ten) / 2 - w.in('duet.home')) <= 6.01); assert.ok(s.speed > 0.3 && s.speed < 3, `${n} ${s.speed}`);
    w.m.send('dd-js', 'register', 0); w.play(60, 100); assert.equal(w.sings(), 60); w.play(60, 0, 20); w.clean(); }
  assert.ok(at.moth >= at.ox && at.ox > at.serpent, JSON.stringify(at));
  const w = mounted(), home = w.in('duet.home'); for (let i = 0; i < 12; i++) w.tap(']'); w.step(60); assert.ok(w.in('duet.home') < home - 5, 'made bigger under you, it sings lower'); w.clean();
  const b = boot(); b.run('open()'); for (const n of b.run('book.called')) { b.run(`load("${n}")`); assert.ok(b.run('(() => { const c = compose(0); return c.layers.some((l) => l.lead) && c.list.some((e) => e.of === c.leadkey); })()'), `${n} has no tune`); }
});
test('the picture can stand on end: window, grid, lens, cards and pen turn together, and it is remembered', () => {
  const files = new Map(), w = overworld(files), st = (id) => w.m.boxes.get(id).state, near = (a, b, e = 0.02) => assert.ok(Math.abs(a - b) < e, `${a} for ${b}`); w.go('mars'); w.step(30);
  const shape = () => { const y = w.m.get('wk-js', 'cam'), r = Math.hypot(...y.right), u = Math.hypot(...y.up); return [r / u, u]; };
  const look = () => JSON.stringify([st('w').size, st('node').dim, st('mat').param.snap, st('cam').lens_angle, w.m.get('wk-js', '[W, H]')]), wide = look();
  assert.equal(st('w').size, undefined, 'nothing is touched while it is wide'); near(shape()[0], 16 / 9); assert.equal([...files.keys()].some((k) => /my_screen/.test(k)), false);
  w.m.key('\\'); w.step(5); assert.deepEqual(st('w').size, [540, 960]); assert.deepEqual(st('node').dim, [180, 320]); assert.deepEqual(st('mat').param.snap, [180, 320]); assert.deepEqual([...w.m.get('wk-js', '[W, H]')], [360, 640]);
  const [a, u] = shape(); near(a, 9 / 16); near(st('cam').lens_angle, Math.atan(u) * 360 / Math.PI, 0.1); assert.ok(st('cam').lens_angle > 70 && st('cam').lens_angle < 85, `${st('cam').lens_angle}`);
  for (let i = 0; i < 20; i++) { w.m.key('\\'); w.step(3); } assert.deepEqual(st('node').dim, [180, 320], 'a held key turns it once');
  w.m.send('r1', 'bang'); w.step(2); assert.deepEqual(st('node').dim, [360, 640]); assert.deepEqual(st('mat').param.snap, [360, 640]); w.m.send('r0', 'bang'); w.step(2);
  // riding widens it further, never past what a lens can do
  w.m.send('dd-js', 'call', 'ox'); w.step(5); w.tap('r'); w.step(120); near(shape()[0], 9 / 16); assert.ok(st('cam').lens_angle > 80 && st('cam').lens_angle <= 96, `${st('cam').lens_angle}`); near(st('cam').lens_angle, Math.atan(shape()[1]) * 360 / Math.PI, 0.1);
  // the cards stay on the paper
  const inside = (what) => { const m = w.m.matrices.get(st('wk-mesh').jit_matrix[0]).data; for (let i = 0; i < m.length; i += 12) if (!m[i + 5]) assert.ok(m[i] >= 0 && m[i] <= 360 && m[i + 1] >= 0 && m[i + 1] <= 640, `${what}: ${m[i]} ${m[i + 1]}`); };
  w.m.send('dd-js', 'note', 60, 90); w.step(20); inside('singing'); w.m.send('dd-js', 'note', 60, 0); w.tap('r'); w.step(300);
  w.tap('l'); w.step(20); assert.ok(w.m.get('wk-js', '!!menu')); inside('empty list'); w.m.send('wk-js', 'sketches', 'YOUR DOODLES  3 of 40', ', . choose  Enter call  Backspace forget  L close', 2, ...Array.from({ length: 12 }, () => ['W'.repeat(40), 'machine, ' + 'W'.repeat(30), 1, 0, 0]).flat()); w.step(20); inside('list'); w.tap('l'); w.step(20); w.tap('p'); w.step(20); assert.ok(w.m.get('wk-js', '!!paper')); inside('easel'); w.tap('p'); w.step(60);
  // guided shots: the lens, the sky and the credits agree
  w.m.send('js', 'walk', 0); w.step(5); near(shape()[0], 9 / 16); near(st('cam').lens_angle, Math.atan(shape()[1]) * 360 / Math.PI, 0.1); assert.ok(st('cam').lens_angle > 70); w.m.send('js', 'walk', 1); w.step(5);
  // what was chosen outlives the patch
  const again = overworld(files); again.go('mars'); again.step(5); assert.deepEqual(again.m.boxes.get('node').state.dim, [180, 320]); assert.deepEqual(again.m.boxes.get('w').state.size, [540, 960]);
  again.m.send('sc-w', 'bang'); assert.deepEqual(again.m.boxes.get('w').state.size, [1080, 1920]);
  w.m.send('sc-js', 'landscape'); w.step(120); assert.deepEqual(JSON.parse(look()).slice(1), [[320, 180], ...JSON.parse(wide).slice(2)]); near(shape()[0], 16 / 9); assert.deepEqual(st('w').size, [1280, 720]);
  for (const bad of ['{', '{"portrait":1,"tall":[0,"x"]}']) { const d = new Map([['my_screen.json', bad]]), x = overworld(d); x.step(2); assert.ok(!x.m.boxes.get('w').state.size || x.m.boxes.get('w').state.size.join() === '540,960'); }
  assert.deepEqual(w.m.log.filter((l) => /ERROR|screen/.test(l)), []);
});
test('a tall window draws where the mouse is', () => {
  const drawn = (tall, win) => { const w = overworld(); w.go('mars'); if (tall) w.m.send('sc-js', 'portrait'); w.m.boxes.get('w').state.size8 = win; const [a, b] = win, r = 0.14 * b; w.tap('p');
    for (let i = 0; i <= 40; i++) w.m.mouse(a / 2 + r * Math.cos(i / 40 * 6.283), b * 0.45 + r * Math.sin(i / 40 * 6.283), 1); w.m.mouse(0, 0, 0); w.step(2); return w.in('recipe[0].line'); };
  const plain = drawn(0, [1280, 720]); for (const win of [[540, 960], [1080, 1920]]) drawn(1, win).forEach((v, i) => assert.ok(Math.abs(v - plain[i]) <= 2, `${win}: ${v} for ${plain[i]}`));
});
test('a note it sings comes apart with it, and heals with it', () => {
  const w = mounted(); w.friend(1); const v = () => w.live()[0].sent, rips = () => JSON.parse(w.m.get('snd-js', 'JSON.stringify(emitters.filter((e) => e.d.cry && e.id >= 1000000 && e.voice).map((e) => e.voice.sent.torn))'));
  w.play(60, 127, 20); assert.equal(v().torn, 0); const go = v().go, share = w.in('through(ridden.s.scores)');
  w.m.key('x'); w.step(4); w.m.keyup('x'); const top = v().torn; assert.ok(top > 0.05 && top <= share + 0.02, `${top} of ${share}`); assert.equal(v().go, go, 'the same note goes on'); assert.ok(Math.abs(top - w.in('ridden.s.torn')) < 0.02);
  w.play(64, 127, 6); const all = rips(); assert.ok(all.length > 1 && all.every((t) => t > 0.02), `new ones and those that join in too: ${all}`);
  w.step(60); assert.ok(v().torn < top); w.step(60 * 40); assert.equal(v().torn, 0, 'whole again'); assert.equal(w.in('ridden.s.torn'), 0);
  // a call afterwards must not find the voice still torn
  w.m.key('x'); w.step(4); w.m.keyup('x'); w.play(60, 0); w.play(64, 0, 40); w.tap('r'); w.tap('t'); w.step(5); assert.deepEqual(JSON.parse(w.m.get('snd-js', 'JSON.stringify(emitters.filter((e) => e.d.cry && e.voice).map((e) => e.voice.sent.torn))')), [0]); w.clean();
  // how much of it: those that resist hardly notice
  const b = boot(); b.run('open()'); const shares = b.run('book.called').map((n) => { b.run(`load("${n}")`); return b.run('through(scores)'); }); assert.ok(Math.max(...shares) > 0.8 && Math.min(...shares) < 0.5);
});
test('torn, the voice stays in the note, without clicks, and as many blocks go astray as asked', () => {
  const code = JSON.parse(fs.readFileSync(new URL('psx_voicedsp.gendsp', DIR), 'utf8')).patcher.boxes.map((b) => b.box.code).find(Boolean).replace(/\r/g, ''), a = code.indexOf('if (v_kind > 3.5) {\n        if (c_on'), part = code.slice(a, code.indexOf('else if (v_kind < 0.5)', a));
  assert.ok(a > 0);
  const F = 200, L = 22050 * 1.2 | 0, run = (v_torn, v_seed = 3, loop = 1) => { const seen = [0, 1e9, 0]; return Object.assign(new Function('v_torn', 'v_seed', 'v_loop', 'seen', `const v_kind = 4, v_len = ${L}, v_from = 5000, v_back = 6615, v_block = 2756, samplerate = 44100, c_speed = 1, cries = 0, floor = Math.floor, min = Math.min, max = Math.max, sin = Math.sin, peek = (b, i) => { seen[1] = min(seen[1], i); seen[2] = max(seen[2], i); return 0.3 * sin(2 * Math.PI * ${F} * i / 22050); };
    let c_on = 1, c_pos = 0, y = 0, n, f, i, away, m, b, r, q, c_off = 0, c_res = 0, c_last = 0; const out = []; for (let t = 0; t < 44100 * 4; t++) { y = 0; ${part} out.push(y); if (c_off) seen[0]++; } return out;`)(v_torn, v_seed, loop, seen), { seen, share: seen[0] / (44100 * 4) }); };
  const steepest = (o) => { let m = 0; for (let i = 1; i < o.length; i++) m = Math.max(m, Math.abs(o[i] - o[i - 1])); return m; };
  const clean = run(0), half = [1, 2, 3, 4, 5, 6, 7, 8].map((s) => run(0.5, s)), full = run(1);
  assert.equal(clean.share, 0); assert.equal(full.share, 1); const mean = half.reduce((s, o) => s + o.share, 0) / 8; assert.ok(mean > 0.35 && mean < 0.65, `${mean}`);
  for (const o of [...half, full, run(1, 9, 0)]) { assert.ok(o.seen[1] >= 5000 && o.seen[2] <= 5000 + L, `${o.seen}`); assert.ok(o.every((v) => Math.abs(v) < 1)); assert.ok(steepest(o) < 0.05, `${steepest(o)}`); assert.notDeepEqual(o.slice(0, 44100), clean.slice(0, 44100)); }
  assert.ok(run(1, 9, 0).slice(-44100).every((v) => Math.abs(v) < 1e-6), 'what rings out still ends');
});
test('U hides the cards and brings them back, and it is remembered; the list still comes', () => {
  const files = new Map(), w = mounted(files), on = () => w.m.boxes.get('wk-mesh').state.enable?.[0]; w.friend(1);
  w.play(60, 90, 40); assert.equal(on(), 1); w.tap('u'); w.step(120); assert.equal(on(), 0, 'gone while it sings'); assert.ok(w.sings()); assert.equal(JSON.parse(files.get('my_screen.json')).cards, 0);
  for (let i = 0; i < 20; i++) { w.m.key('u'); w.step(3); } w.step(60); w.m.keyup('u'); assert.equal(on(), 1, 'a held key counts once'); w.step(60); w.tap('u'); w.step(120); assert.equal(on(), 0); w.play(60, 0); w.tap('r'); w.step(30);
  w.tap('p'); w.step(60); assert.equal(on(), 0, 'nor while drawing'); w.tap('p'); w.step(30); w.tap('l'); w.step(60); assert.equal(on(), 1); w.step(400); assert.equal(on(), 0); w.m.key('c'); w.step(60); assert.equal(on(), 1, 'credits too'); w.m.keyup('c'); w.step(600);
  const x = mounted(files); x.play(60, 90, 60); assert.equal(x.m.boxes.get('wk-mesh').state.enable?.[0], 0, 'the next day'); assert.equal(x.m.boxes.get('w').state.size, undefined); x.tap('u'); x.step(60); assert.equal(x.m.boxes.get('wk-mesh').state.enable?.[0], 1); w.clean(); x.clean();
});
const rod = (...a) => { const o = []; for (let i = 1; i < a.length; i++) for (let j = 0; j < 12; j++) o.push([0, 1].map((k) => a[i - 1][k] + (a[i][k] - a[i - 1][k]) * j / 12)); o.push(a[a.length - 1]); return o; };
test('from three quarters: on the skin, reaching out, or in the middle, and always under the line', () => {
  const b = boot(), last = () => JSON.parse(b.run(`JSON.stringify((() => { const q = parts[parts.length - 1]; return { view: q.recipe.view, on: q.host && q.host.recipe.kind, c: q.copies.map((k) => skin.v.slice(k.v0, k.v1)) }; })())`));
  const box = (l, i) => [Math.min(...l.map((v) => v[i])), Math.max(...l.map((v) => v[i]))], tip = (l, k = 1) => l.reduce((m, v) => k * v[0] > k * m[0] ? v : m), seen = (v) => JSON.parse(b.run(`JSON.stringify(onsheet("quarter", ${JSON.stringify(v)}))`));
  const mirrored = ([p, q]) => p.every((v, i) => Math.hypot(v[0] - q[i][0], v[1] - q[i][1], v[2] + q[i][2]) < 1e-6);
  b.run('clear(); draw(1); from("quarter")'); assert.equal(b.run('facing'), 'side', 'nothing to add to yet');
  b.run('kind("creature.body")'); pen(b, oval(0, 0, 1, 0.5)); b.run('kind("creature.head")'); pen(b, oval(1.2, 0.6, 0.45, 0.4)); b.run('from("quarter")'); assert.equal(b.run('facing'), 'quarter');
  b.run('kind("creature.eye")'); pen(b, oval(1.05, 0.35, 0.08)); let q = last(); assert.equal(q.on, 'creature.head'); assert.equal(q.c.length, 2); assert.ok(mirrored(q.c)); assert.ok(box(q.c[0], 2)[0] > 0, 'on the near side');
  // an arm forward and out
  b.run('kind("creature.arm")'); pen(b, rod([0.35, 0], [0.9, -0.35], [1.5, -0.45])); q = last(); assert.equal(q.on, 'creature.body'); assert.equal(q.c.length, 2); assert.ok(mirrored(q.c));
  const hand = tip(q.c[0]), root = tip(q.c[0], -1), there = seen(hand); assert.ok(Math.hypot(there[0] - 1.5, there[1] + 0.45) < 0.12, `under the line: ${there}`); assert.ok(hand[0] - root[0] > 0.8 && hand[2] - root[2] > 0.25, `forward and out: ${root} ${hand}`); assert.ok(box(q.c[0], 2)[0] > 0 && box(q.c[1], 2)[1] < 0, 'clear of each other');
  // legs stand
  b.run('kind("creature.leg")'); pen(b, rod([-0.35, -0.35], [-0.35, -1.2])); q = last(); assert.equal(q.c.length, 2); const x = box(q.c[0], 0), y = box(q.c[0], 1); assert.ok((x[1] - x[0]) < 0.45 * (y[1] - y[0]));
  // the rest is in the middle, and under the line as well
  b.run('kind("creature.tail")'); pen(b, rod([-0.6, 0.05], [-1.1, 0.1], [-1.5, 0.5])); q = last(); assert.equal(q.c.length, 1); assert.equal(q.on, 'creature.body'); assert.equal(q.view, 'quarter'); let z = box(q.c[0], 2); assert.ok(Math.abs(z[0] + z[1]) < 0.01); const end = seen(tip(q.c[0], -1)); assert.ok(Math.hypot(end[0] + 1.5, end[1] - 0.5) < 0.15, `${end}`);
  // T: one ear, on the side it was begun; from the side one arm over the body is on the side you see, a horn that sticks out is in the middle
  b.run('kind("creature.ear"); twins()'); assert.equal(b.run('twinsnow()'), 'single'); pen(b, rod([0.65, 0.25], [0.4, 0.7], [0.2, 1])); q = last(); assert.equal(q.c.length, 1); assert.ok(box(q.c[0], 2)[0] > 0); b.run('undo()');
  pen(b, rod([0.75, 0.6], [0.7, 1], [0.7, 1.4])); q = last(); assert.equal(q.c.length, 1); z = box(q.c[0], 2); assert.ok(Math.abs(z[0] + z[1]) < 0.01, 'begun on top, it stands in the middle');
  b.run('kind("creature.eye")'); assert.equal(b.run('twinsnow()'), 'pair', 'the next part has its own habit'); b.run('twins(); twins()'); assert.equal(b.run('twinsnow()'), 'pair');
  b.run('from("side"); kind("creature.arm"); twins()'); pen(b, rod([-0.2, 0.2], [0, 0], [0.2, -0.25])); q = last(); assert.equal(q.c.length, 1); z = box(q.c[0], 2); assert.ok(z[0] + z[1] > 0.4, `${z}`);
  b.run('kind("creature.horn"); twins()'); assert.equal(b.run('twinsnow()'), 'pair'); pen(b, rod([1.2, 0.9], [1.3, 1.5])); assert.equal(last().c.length, 2);
  // it survives being written down
  const was = b.run('JSON.stringify(skin.v)'); b.c.t = b.run('JSON.stringify(pack())'); b.run('clear(); unpack(JSON.parse(t))'); const back = JSON.parse(b.run('JSON.stringify(skin.v)')), old = JSON.parse(was); assert.equal(back.length, old.length); assert.ok(back.every((v, i) => Math.hypot(...v.map((e, k) => e - old[i][k])) < 0.04));
  b.run('from("quarter"); while (recipe.length) undo()'); assert.equal(b.run('facing'), 'side');
});
test('V goes on to three quarters and T makes it one or two, in the overworld', () => {
  const w = overworld(); w.go('mars'); w.tap('p'); const round = () => { const o = []; for (let i = 0; i < 4; i++) { w.tap('v'); w.step(3); o.push(w.in('facing')); } return o; };
  assert.deepEqual(round(), ['front', 'top', 'side', 'front']); w.m.send('dd-js', 'from', 'side'); for (let i = 0; i <= 40; i++) w.m.mouse(640 + 150 * Math.cos(i / 40 * 6.283), 360 + 80 * Math.sin(i / 40 * 6.283), 1); w.m.mouse(0, 0, 0); w.step(3);
  assert.deepEqual(round(), ['front', 'top', 'quarter', 'side']); w.m.send('dd-js', 'from', 'quarter'); w.step(3); assert.equal(w.m.get('wk-js', 'paper[4]'), '3/4'); assert.ok(w.in('seamed.lines.length') > 10);
  w.m.send('dd-js', 'kind', 'creature.eye'); w.step(3); assert.equal(w.m.get('wk-js', 'paper[7]'), 'pair'); w.tap('t'); w.step(3); assert.equal(w.m.get('wk-js', 'paper[7]'), 'single'); assert.equal(w.m.get('wk-js', 'paper.length'), 8 + 14 * 3); w.tap('p'); w.step(30); assert.deepEqual(w.m.log.filter((l) => /doodle|walk|works/.test(l)), []);
});
test('Z takes a line back and Y or shift Z brings it back, until something new is drawn', () => {
  const w = overworld(); w.go('mars'); w.tap('p'); const n = () => w.in('recipe.length'), draw = (x, r) => { for (let i = 0; i <= 40; i++) w.m.mouse(x + r * Math.cos(i / 40 * 6.283), 360 + r * 0.6 * Math.sin(i / 40 * 6.283), 1); w.m.mouse(0, 0, 0); w.step(3); };
  draw(640, 150); draw(760, 60); const two = w.in('JSON.stringify(skin.v)'); w.tap('z'); w.tap('z'); assert.equal(n(), 0); w.tap('y'); assert.equal(n(), 1); w.tap('Z'); assert.equal(n(), 2); assert.equal(w.in('JSON.stringify(skin.v)'), two);
  w.tap('y'); assert.equal(n(), 2); assert.match(w.said(), /Nothing to bring back/); w.tap('z'); draw(560, 60); w.tap('y'); assert.equal(n(), 2, 'a new line takes its place');
  const m = w.m.matrices.get(w.m.boxes.get('wk-mesh').state.jit_matrix[0]).data; for (let i = 0; i < m.length; i += 12) if (!m[i + 5]) assert.ok(m[i] <= 341, 'on the card');
});
