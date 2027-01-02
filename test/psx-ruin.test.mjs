// psx_ruin.maxpat: the patch as it is saved, its scripts and its gen~ devices, without Max. What Max itself does cannot be checked here.
import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import { rig, room, measure } from './ruin-rig.mjs';
import { open } from './ruin-patch.mjs';
const MAX = new URL('../psx/max/', import.meta.url), one = (material, p = {}, more = {}) => room([{ note: 60, material, pos: [0, 0, 0] }], { p: { load: 0.5, brittle: 0.45, tuning: 0.5, coupling: 0, debris: 0, street: 0, ...p }, ...more });
const ready = (files, action) => { const g = rig({ files }); g.send('scene', 'test'); g.run(0.1); if (action) g.send('action', action); g.sound(); return g; };
const quiet = (g) => assert.deepEqual(g.log.filter((l) => l.startsWith('ERROR')), []);

test('each material sounds under each touch, and nothing runs away', () => {
  for (const m of ['cable', 'rebar', 'slab', 'timber', 'glass', 'sheet']) for (const a of ['pull', 'strike', 'grind']) {
    const g = ready(one(m), a); g.send('note', 60, 0.8); g.run(0.6); g.send('note', 60, 0); g.run(0.1); const q = measure(g.sound());
    assert.ok(q.db > -75 && q.db < -3 && q.peak <= 1, `${a} ${m}: ${q.db.toFixed(1)} dB, peak ${q.peak}`); assert.equal(g.voices[0].beyond, 0); quiet(g);
  }
});
test('held long enough it breaks, and left alone it mends', () => {
  const g = ready(one('cable', { load: 1, repair: 0.9 }), 'pull'); g.send('note', 60, 1); g.run(0.7);
  assert.equal(g.find('things[0].health'), 0); assert.ok(g.find('things[0].fails') === 1); g.send('note', 60, 0); g.run(0.5); assert.equal(g.find('things[0].health'), 0, 'the rubble settles first'); g.run(1.6); assert.equal(g.find('things[0].health'), 1);
});
test('let go early, the tension in it rings', () => {
  const g = ready(one('cable', { load: 0.35, brittle: 0.9 }), 'pull'); g.send('note', 60, 0.8); g.run(0.9); g.sound(); g.send('note', 60, 0); g.run(0.3); assert.equal(g.find('things[0].fails'), 0); assert.ok(measure(g.sound()).db > -45);
});
test('a failure brings down its neighbours, and the chain ends', () => {
  const notes = [0, 1, 2, 3, 4, 5].map((i) => ({ note: 40 + i, material: 'slab', pos: [i, 0, 0] })), g = ready(room(notes, { p: { load: 1, brittle: 0.6, coupling: 1, debris: 0.3, repair: 0.95 } }), 'pull');
  g.send('note', 42, 1); g.run(1.5); g.send('note', 42, 0); const down = g.find('things.filter((t) => t.fails > 0).length'); assert.ok(down >= 3, down + ' fell'); g.run(5); const total = g.find('things.reduce((a, t) => a + t.fails, 0)'); g.run(3); assert.equal(g.find('things.reduce((a, t) => a + t.fails, 0)'), total);
});
test('debris falls in the time gravity gives it, splits, and comes to rest', () => {
  const g = ready(one('slab', { debris: 0.6, gravity: 0.5, crumble: 0.9 }, { surface: 'concrete' })); g.send('drop'); g.run(0.1); assert.ok(g.find('alive.size') > 5); assert.ok(measure(g.sound()).db < -60, 'nothing has landed yet');
  g.run(0.8); assert.ok(measure(g.sound()).db > -60, 'it has now'); assert.ok(g.fall.history.h_serial > g.find('headcount'), 'some have split'); g.run(8); assert.equal(g.find('alive.size'), 0); assert.ok(g.find('rubble.length') > 5); assert.equal(g.fall.beyond, 0);
});
test('every form, surface, chunk and preset can be chosen', () => {
  const g = ready(one('rebar')); for (const f of ['line', 'ring', 'grid', 'web', 'grain', 'own']) { g.send('form', f); g.send('note', 60, 0.8); g.run(0.05); g.send('note', 60, 0); }
  for (const s of g.find('Object.keys(SURFACES)')) { g.send('surface', s); for (const c of ['same', ...g.find('STUFFS')]) { g.send('chunks', c); g.send('drop'); } g.run(0.1); }
  for (const p of g.find('Object.keys(PRESETS)')) { g.send('preset', ...p.split(' ')); g.run(0.05); } for (let i = 0; i < 12; i++) { g.send('invent'); g.send('note', 60, 1); g.run(0.1); g.send('note', 60, 0); } g.send('real'); quiet(g);
  assert.ok(g.heard[0].every((b) => b.every((v) => Math.abs(v) <= 1)));
});
test('a net is in one piece, and no structure outgrows its memory', () => {
  const g = ready(one('cable'));
  for (let k = 0; k < 200; k++) { const s = g.find(`structure({ form: 'web', E: 2e11, rho: 7800, h: 0.002, L: ${0.1 + k / 20}, sigma: 7e8, fixed: 1 })`), on = new Set([0]); for (let i = 0; i < s.n; i++) for (const l of s.links) if (on.has(l[0]) || on.has(l[1])) { on.add(l[0]); on.add(l[1]); } assert.equal(on.size, s.n); assert.ok(s.n <= 84 && s.links.length <= 170 && s.hinges.length <= 170); }
  for (const f of ['line', 'ring', 'grid', 'grain']) for (const L of [0.01, 0.3, 30]) { const s = g.find(`structure({ form: '${f}', E: 2e11, rho: 7800, h: 0.01, L: ${L}, sigma: 1e6 })`); assert.ok(s.n <= 84 && s.links.length <= 170 && s.hinges.length <= 170); }
});
test('the patch plays every scene: look, hold E, and it is pulled', () => {
  const s = open({ sound: false }); s.run(0.3); assert.equal(s.js('rn', 'place'), 'ruin-party-wall');
  for (const name of s.js('rn', 'SERIES')) {
    s.boxes.get('js').script('scene', ['scene', name]); s.run(0.1); const n = s.js('rn', 'things.length'); assert.ok(n >= 11 && n <= 16, name + ' has ' + n);
    for (let i = 0; i < n; i++) { s.boxes.get('rn').script('look', ['look', i]); s.run(0.4); assert.equal(s.js('rn', 'aimed'), i, `${name}: nothing in the way of number ${i}`); }
    s.key('e'); s.run(0.05); assert.equal(s.voices[n - 1].params.v_gate, 1); s.keyup('e'); s.run(0.05); assert.equal(s.voices[n - 1].params.v_gate, 0);
    assert.ok(s.js('rn', 'exit.length') >= 3);
  }
  assert.deepEqual(s.log.filter((l) => /ERROR|no control|understand/.test(l)), []);
});
test('the shader finds every object where the scene puts it, through a texture that Jitter fills as ARGB', () => {
  const s = open({ sound: false }); s.run(0.2);
  for (const name of s.js('rn', 'SERIES')) {
    s.boxes.get('js').script('scene', ['scene', name]); s.run(0.1); const d = s.matrices.get(s.boxes.get('rt').state.jit_matrix[0]).data, texel = (row, i) => { const k = (row * 32 + i) * 4; return [d[k + 1], d[k + 2], d[k + 3], d[k]]; };
    s.js('rn', 'things').forEach((t, n) => { assert.equal(texel(n, 1)[0], n + 1); assert.ok(Math.hypot(...texel(n, 2).slice(0, 3).map((v, k) => v - t.pos[k])) < 1e-4, `${name} ${n}`); assert.ok(Math.abs(texel(n, 3)[1] - t.height) < 1e-4); });
  }
});
test('debris stays behind in the scene it fell in, and the next scene has its own', () => {
  const s = open(); s.run(0.2); s.boxes.get('rn').script('drop', ['drop']); s.run(0.5); assert.ok(s.js('rn', 'alive.size') > 3);
  s.key('n'); s.run(1.6); assert.equal(s.js('rn', 'place'), 'ruin-bridge'); assert.equal(s.js('rn', 'alive.size + rubble.length'), 0); s.run(1); s.boxes.get('rn').script('drop', ['drop']); s.run(0.3); assert.ok(s.js('rn', 'alive.size') > 3);
});
test('N leads on and the pedal, the mod wheel and the sliders arrive', () => {
  const s = open({ sound: false }); s.run(0.2); s.key('n'); s.run(1.5); assert.equal(s.js('rn', 'place'), 'ruin-bridge');
  s.out('f-stiff', 0, 0.9); assert.equal(s.js('rn', 'p.stiff'), 0.9); s.out('c3', 0, 'load', 0.25); assert.equal(s.js('rn', 'p.load'), 0.25); s.out('nn', 0, 'note', 36, 0.9); s.run(0.05); assert.equal(s.js('rn', 'things.filter((t) => t.gate).length'), 1); s.out('nn', 0, 'note', 36, 0); assert.equal(s.js('rn', 'things.filter((t) => t.gate).length'), 0);
});
test('the shader is given every setting it asks for, and what it asks for is bound', () => {
  const x = fs.readFileSync(new URL('psx.ruin.jxs', MAX), 'utf8'), names = [...x.matchAll(/<param name="(\w+)"/g)].map((m) => m[1]), bound = [...x.matchAll(/<bind param="(\w+)"/g)].map((m) => m[1]);
  assert.deepEqual([...names].sort(), [...new Set(bound)].sort());
  for (const n of ['vp', 'fp']) { const code = x.match(new RegExp(`<program name="${n}"[\\s\\S]*?<!\\[CDATA\\[([\\s\\S]*?)\\]\\]>`))[1], used = [...code.matchAll(/^(?:uniform|in) \w+ (jit_\w+|\w+);/gm)].map((m) => m[1]), here = [...x.matchAll(new RegExp(`<bind param="(\\w+)" program="${n}"`, 'g'))].map((m) => m[1]); assert.deepEqual(used.sort(), here.sort()); }
  const s = open({ sound: false }); s.run(0.3); const told = Object.keys(s.boxes.get('rm').state.param); for (const n of told) assert.ok(names.includes(n), n + ' is unknown to the shader');
});
test('the .gendsp files are what gen/ says they are', async () => {
  const { spawnSync } = await import('node:child_process'), { mkdtempSync } = fs, dir = mkdtempSync('/tmp/ruin-');
  const r = spawnSync('python3', ['-c', `import sys; sys.path.insert(0, ${JSON.stringify(new URL('../psx/tools', import.meta.url).pathname)}); import ruin_gen; ruin_gen.write(${JSON.stringify(dir)})`]); if (r.error) return; assert.equal(r.status, 0, String(r.stderr));
  for (const f of fs.readdirSync(dir)) assert.equal(fs.readFileSync(dir + '/' + f, 'utf8'), fs.readFileSync(new URL(f, MAX), 'utf8'), f + ': run python tools/build_ruin.py patch');
});
