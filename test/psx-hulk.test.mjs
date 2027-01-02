// psx_hulk.maxpat: the creature, its city and the two sides of the game, without Max.
import test from 'node:test';
import assert from 'node:assert/strict';
import { open } from './ruin-patch.mjs';
import { measure } from './ruin-rig.mjs';
const game = (samplerate = 8000) => { const s = open({ patch: 'psx_hulk.maxpat', count: 32, samplerate }), J = (q) => s.js('hu', q); s.run(0.5); const tap = (k) => { s.key(k); s.run(0.05); s.keyup(k); };
  return Object.assign(s, { J, tap, smash(...names) { for (const n of names) s.boxes.get('hu').script('smash', ['smash', n]); s.run(1.2); }, still() { J('params.speed = 0; params.turn = 0; params.temper = 0; params.hunters = 0; 0'); } }); };
const clean = (s) => assert.deepEqual(s.log.filter((l) => /ERROR|no control|understand/.test(l)), []);

test('sixteen parts and sixteen things to wreck, and every part is drawn where the skeleton puts it', () => {
  const s = game(); assert.equal(s.js('rn', 'things.length'), 32); assert.equal(s.J('parts.length + city.length'), 32);
  const d = s.matrices.get(s.boxes.get('rt').state.jit_matrix[0]).data, texel = (row, i) => { const k = (row * 32 + i) * 4; return [d[k + 1], d[k + 2], d[k + 3], d[k]]; };
  s.J('parts').forEach((p, n) => { assert.ok(Math.hypot(...texel(n, 2).slice(0, 3).map((v, k) => v - p.pos[k])) < 1e-3, p.name); assert.ok(Math.abs(Math.hypot(...texel(n, 30)) - 1) < 1e-3); assert.ok(Math.hypot(p.pos[0] - s.J('h.pos[0]'), p.pos[2] - s.J('h.pos[2]')) < 6 && p.pos[1] >= 0 && p.pos[1] < 11, p.name); });
  clean(s);
});
test('left alone it walks to the city and breaks it', () => {
  const s = game(), from = s.J('h.pos.slice()'); s.run(4); assert.ok(Math.hypot(s.J('h.pos[0]') - from[0], s.J('h.pos[2]') - from[2]) > 5); for (let i = 0; i < 90 && !s.J('city.some((t) => t.down)'); i++) s.run(1); assert.ok(s.J('city.some((t) => t.down)')); clean(s);
});
test('a tower comes down with the floor it stands on', () => {
  const s = game(); s.still(); s.J('doom.push({ n: 16, at: 0 })'); s.run(5); assert.ok(s.J('city[0].down && city[1].down && city[2].down')); assert.ok(!s.J('city[3].down'));
});
test('the less of its legs is left, the slower it is', () => {
  const s = game(); s.J('params.heal = 0; params.temper = 0; 0'); const pace = [s.J('able().pace')]; for (const k of ['shinL', 'thighR', 'armL', 'armR']) { s.smash(k); pace.push(s.J('able().pace')); }
  for (let i = 1; i < pace.length; i++) assert.ok(pace[i] < pace[i - 1], pace.join()); assert.equal(pace[4], 0); s.run(2); const at = s.J('h.pos.slice()'); s.run(2); assert.ok(Math.hypot(s.J('h.pos[0]') - at[0], s.J('h.pos[2]') - at[2]) < 0.2, 'it lies still'); assert.ok(s.J('h.hip') < 2, 'and low');
});
test('each power is lost with its material', () => {
  const s = game(); s.still(); s.J('params.heal = 0; h.wait = { slam: 0, volley: 0, grab: 0, warp: 0 }; 0'); const can = () => s.J('JSON.stringify([able().slam, able().volley, able().grab, able().warp].map((v) => v > 0))');
  assert.equal(can(), '[true,true,true,true]'); s.smash('fistL', 'fistR'); assert.equal(can(), '[false,true,true,true]'); s.smash('glassL', 'glassR', 'glassB'); assert.equal(can(), '[false,false,true,true]');
  s.smash('armL', 'armR'); assert.equal(can(), '[false,false,false,true]'); for (const k of ['slam', 'volley', 'grab']) assert.equal(s.J(`power('${k}')`), false); assert.equal(s.J("power('warp')"), true); s.run(1); assert.ok(s.J('h.warp') > 0);
  s.smash('crysL', 'crysR', 'crown'); s.run(1); assert.equal(can(), '[false,false,false,false]'); assert.ok(s.J('h.warp') <= 0, 'and the warp goes out with them'); clean(s);
});
test('parts grow back while a crystal lives, a crystal never does, and without them nothing does', () => {
  const s = game(); s.still(); s.smash('armL', 'crown'); s.run(22); assert.ok(s.J("good('armL')") > 0.5); assert.ok(s.J("good('crown')") === 0);
  s.smash('crysL', 'crysR'); assert.equal(s.J('hearts()'), 0); s.smash('armL'); s.run(22); assert.equal(s.J("good('armL')"), 0); assert.equal(s.J('done'), ''); s.smash('chest'); assert.equal(s.J('done'), 'It is down.'); s.run(4); assert.ok(s.J('parts.every((p) => p.off)'), 'all of it');
  s.tap('t'); s.run(0.5); assert.ok(s.J('done === "" && parts.every((p) => !p.off && p.health > 0.9) && city.every((t) => !t.down)')); clean(s);
});
test('the crystals on its back cannot be reached until the glass over them is gone', () => {
  const s = game(); s.still(); s.J('params.heal = 0'); assert.equal(s.js('rn', 'things[13].guard'), true); s.J('hit(13, 9)'); s.run(0.5); assert.equal(s.J("good('crysL')"), 1); s.smash('glassL'); assert.equal(s.js('rn', 'things[13].guard'), false); assert.equal(s.js('rn', 'things[14].guard'), true);
});
test('Z changes sides: the keys and the camera go with it', () => {
  const s = game(); s.J('params.hunters = 2; 0'); s.tap('z'); s.run(1); assert.equal(s.J('side'), 'hulk'); assert.ok(s.js('wk', '!!rider')); assert.ok(s.js('rn', 'off'));
  const yaw = s.J('h.yaw'), at = s.J('h.pos.slice()'); s.key('w'); s.key('d'); s.run(1); s.keyup('d'); s.keyup('w'); assert.ok(s.J('h.yaw') < yaw - 10, 'D turns right'); assert.ok(Math.hypot(s.J('h.pos[0]') - at[0], s.J('h.pos[2]') - at[2]) > 1);
  s.J('h.act = null; h.wait.slam = 0'); s.tap('e'); assert.equal(s.J('h.act.what'), 'slam'); assert.ok(s.js('rn', 'things.every((t) => !t.gate)')); s.run(5); assert.ok(s.J('crew.length') >= 2);
  s.tap('z'); s.run(1); assert.equal(s.J('side'), 'hunter'); assert.ok(s.js('wk', '!rider')); assert.ok(!s.js('rn', 'off')); clean(s);
});
test('what it grabs, it throws, and it lands', () => {
  const s = game(); s.still(); s.J('h.act = null; h.wait.grab = 0; power("grab")'); s.run(1); assert.ok(s.J('!!h.load')); s.J('power("grab", [h.pos[0], 0, h.pos[2] + 30])'); s.run(0.6); assert.ok(s.J('!h.load && cars.some((c) => c.how === "fly")')); s.run(4); assert.ok(s.J('cars.every((c) => c.how === "parked")')); clean(s);
});
test('all of it together stays in range', () => {
  const s = game(48000); s.J('params.speed = 4.4; 0'); s.heard.length = 0; for (const k of ['slam', 'volley', 'grab', 'warp']) { s.J(`h.act = null; h.wait.${k} = 0; power('${k}')`); s.run(1.2); } s.smash('chest', 'armL', 'glassB');
  const x = new Float32Array(s.heard.length * 800); s.heard.forEach((h, i) => x.set(h, i * 800)); const q = measure(x); assert.ok(q.db > -60 && q.peak <= 1, JSON.stringify([q.db, q.peak]));
});
