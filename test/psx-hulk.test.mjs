// psx_hulk.maxpat: the creature, its city and the two sides of the game, without Max.
import test from 'node:test';
import assert from 'node:assert/strict';
import { open } from './ruin-patch.mjs';
import { measure } from './ruin-rig.mjs';
const game = (samplerate = 8000) => { const s = open({ patch: 'psx_hulk.maxpat', count: 64, samplerate }), J = (q) => s.js('hu', q); s.run(0.5); const tap = (k) => { s.key(k); s.run(0.05); s.keyup(k); };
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

const solo = (s) => { const out = [], run = s.hulk.run.bind(s.hulk); s.hulk.run = (...a) => { const r = run(...a); out.push(r[0].slice()); return r; }; return { clear() { out.length = 0; }, level() { const x = new Float32Array(out.reduce((a, b) => a + b.length, 0)); let k = 0; for (const b of out) { x.set(b, k); k += b.length; } return measure(x, s.rate || 48000); } }; };
test('moving stone drones: silent at rest, louder on the march, and a lost leg is silent', () => {
  const s = game(48000), ear = solo(s); s.still(); s.J('params.heal = 0; lonely = 1e9; 0'); s.J("for (const k of ['j_v0', 'j_v1', 'j_v2', 'j_v3']) told[k] = undefined; grinding = () => {}; 0"); const set = (v) => { for (const k of [0, 1, 2, 3]) s.hulk.set('j_v' + k, v); };
  s.hulk.set('v_gain', 1); set(0); s.run(3); ear.clear(); s.run(0.5); const rest = ear.level().db; set(0.15); s.run(0.3); ear.clear(); s.run(1); const slow = ear.level().db; set(1.5); s.run(0.3); ear.clear(); s.run(1); const fast = ear.level();
  assert.ok(rest < -60 && slow > rest + 15 && fast.db > slow + 3, [rest, slow, fast.db].join()); assert.equal(s.hulk.beyond, 0); assert.ok(fast.peak < 1);
});
test('the joints are told how fast the skeleton really moves', () => {
  const s = game(); s.J('params.temper = 0; params.heal = 0; mind = () => ({ f: 1, r: 0, run: 0 }); 0'); s.run(1); let most = 0; for (let i = 0; i < 20; i++) { s.run(0.1); most = Math.max(most, s.hulk.params.j_v0); } assert.ok(most > 1, String(most));
  s.smash('shinL', 'thighL'); s.run(0.3); assert.equal(s.hulk.params.j_v0, 0); clean(s);
});
test('it cries: louder than it walks, lower at the end of its life, and hurt matters more than loneliness', () => {
  const s = game(48000), ear = solo(s); s.still(); s.J('lonely = 1e9; 0'); s.run(1.5); s.hulk.set('v_gain', 1); assert.equal(s.J("cry('call')"), true); assert.equal(s.J("cry('call')"), false, 'not over itself'); s.run(0.5); s.J("told.v_gain = undefined; 0"); ear.clear(); s.run(2); const call = ear.level(); assert.ok(call.db > -40 && call.hz > 120, JSON.stringify(call));
  assert.equal(s.J("cry('pain')"), true); assert.equal(s.J('cried.kind'), 'pain'); s.smash('crysL', 'crysR', 'crown', 'chest'); assert.equal(s.J('cried.kind'), 'death'); assert.equal(s.hulk.params.c_hearts, 0); s.run(9);
  assert.ok([...Object.values(s.hulk.data)].every((d) => d.v.every(Number.isFinite))); assert.equal(s.hulk.beyond, 0); clean(s);
});
test('V is its voice', () => { const s = game(); s.tap('z'); s.run(0.5); s.J('cried.until = -9; 0'); const n = s.hulk.params.c_go; s.tap('v'); assert.ok(s.hulk.params.c_go > n); clean(s); });
// ---------- the testing ground, and the cauldron ----------
const ground = (samplerate) => { const s = game(samplerate); s.tap('n'); s.run(3); s.still(); return s; };
test('N goes to the testing ground and back: the same creature, more to wreck', () => {
  const s = game(); assert.equal(s.J('city.length'), 16); s.tap('n'); s.run(3); assert.equal(s.js('rn', 'place'), 'hulk-ground'); assert.ok(s.J('city.length') > 40 && s.J('cars.length') > 20); assert.equal(s.J('parts.length'), 16); assert.ok(s.J('notes.length') <= 64);
  s.still(); for (const z of s.J('Object.keys(map.zones)')) { s.boxes.get('hu').script('visit', ['visit', z]); s.run(0.3); const at = s.J('map.zones')[z]; assert.ok(Math.hypot(s.js('rn', 'eye[0]') - at[0], s.js('rn', 'eye[2]') - at[1]) < 2, z); assert.ok(Math.hypot(s.J('h.pos[0]') - at[3], s.J('h.pos[2]') - at[4]) < 3, z + ' creature'); }
  s.tap('n'); s.run(3); assert.equal(s.J('city.length'), 16); clean(s);
});
test('every building of both maps can be walked to, and nothing stands in something else', () => {
  const s = game(); for (let m = 0; m < 2; m++) { for (const n of s.J('city.filter((t) => t.pos[1] < 1).map((t) => t.n)')) { assert.ok(s.J(`map.streets.some((x) => map.streets.some((z) => clear([x, 0, z], city[${n} - BONES].pos, 2)))`), `${n} ${s.J(`city[${n} - BONES].name`)}`); assert.ok(s.J(`map.blocks.every((k) => { const t = city[${n} - BONES], x = Math.max(k[0], Math.min(k[2], t.pos[0])), z = Math.max(k[1], Math.min(k[3], t.pos[2])); return gap(t, [x, 0, z]) > 0.3; })`), String(n)); } s.tap('n'); s.run(3); }
});
test('the cauldron: what is in it changes the creature, and tipping it out ends that', () => {
  const s = ground(); s.J('calm = 1; 0'); s.tap('b'); s.run(0.3); assert.ok(s.J('!!vat')); const pour = (k, t = 2.5) => { s.key(k); s.run(t); s.keyup(k); s.run(3); }, tip = () => { s.tap('v'); s.run(5); };
  const gravity = s.fall.params.p_gravity; pour('2'); assert.ok(s.J('B.g') < 0.6 && s.fall.params.p_gravity < gravity * 0.8, 'goo'); tip(); assert.ok(Math.abs(s.J('B.g') - 1) < 0.02);
  const load = s.js('rn', 'p.load'); pour('3'); assert.ok(s.J('B.hits') > 1.4 && s.js('rn', 'p.load') > load * 1.3, 'ember'); tip(); assert.ok(Math.abs(s.js('rn', 'p.load') - load) < 0.01);
  pour('9'); assert.ok(s.J('B.time') < 0.4, 'nougat'); tip(); assert.equal(s.js('rn', 'things[13].guard'), true); pour('4', 4); assert.equal(s.js('rn', 'things[13].guard'), false, 'pearl'); tip(); assert.equal(s.js('rn', 'things[13].guard'), true); clean(s);
});
test('it comes for the pot and kicks it over; put away, the brew boils off', () => {
  const s = ground(); s.boxes.get('hu').script('visit', ['visit', 'yard']); s.J('params.speed = 6; params.turn = 90; immune = 1; 0'); s.run(0.3); s.tap('b'); s.key('5'); s.run(3); s.keyup('5'); assert.ok(s.J('B.strength') > 0.5); for (let i = 0; i < 40 && s.J('!!vat'); i++) s.run(1); assert.ok(s.J('vat === null'), 'kicked'); s.run(5); assert.ok(s.J('B.strength') < 0.05);
  s.J('calm = 1; h.pos = [-17, 0, 0]; 0'); s.tap('b'); s.key('5'); s.run(3); s.keyup('5'); s.run(1); s.tap('b'); s.run(3); assert.ok(s.J('vat === null') && s.J('B.strength') > 0.4, 'still in force'); s.run(34); assert.ok(s.J('B.strength') < 0.05, 'gone'); clean(s);
});
test('as the creature you have a pot of your own size', () => {
  const s = ground(); s.boxes.get('hu').script('visit', ['visit', 'yard']); s.tap('z'); s.run(0.5); s.tap('b'); s.run(0.3); assert.equal(s.J('vat.size'), 4.5); s.key('1'); s.run(2.5); s.keyup('1'); s.run(2); assert.ok(s.J('B.pace') < 0.8); s.J('params.speed = 4.4; 0'); s.key('w'); s.run(2); s.keyup('w'); assert.ok(s.J('h.v') > 3.5, 'your own brew does not slow you'); s.tap(' '); s.run(5); assert.ok(s.J('vat === null') && s.J('B.pace') > 0.97); clean(s);
});
