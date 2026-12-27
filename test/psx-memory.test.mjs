// The memory page is dealt by the time spent looking, no scene crowds out the rest, and the scene you are in is left out.
import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import vm from 'node:vm';

const code = fs.readFileSync(new URL('../psx/max/psx.memory.js', import.meta.url), 'utf8') + ';this.inside = () => ({ minds, dealt, mixed }); this.deck = deck;';
function fresh() {
  const sent = [], c = vm.createContext({ outlet: (...a) => sent.push(a), post() {}, Date, Math, JitterMatrix: function () { this.name = 'm'; this.copyarraytomatrix = () => {}; this.importmovie = () => { throw Error('no page here'); }; } });
  vm.runInContext(code, c); c.scene('now');
  c.add = (kind, scene, seconds) => c.inside().minds[kind].set(scene + seconds, { scene, seconds, pixels: new Uint8Array(64 * 64 * 3), next: 1e9 });
  return Object.assign(c, { sent });
}
test('cells follow the time spent looking', () => {
  const c = fresh(); c.crowd(1); c.add('glimpse', 'a', 30); c.add('glimpse', 'b', 10); c.add('glimpse', 'now', 500);
  const cards = c.deck('glimpse', 64), n = (s) => cards.filter((m) => m.scene === s).length;
  assert.equal(cards.length, 64); assert.equal(n('now'), 0); assert.ok(Math.abs(n('a') - 48) <= 1, `${n('a')} cells for three quarters of the time`);
});
test('one scene cannot crowd out the others', () => {
  const c = fresh(); c.add('glimpse', 'long', 1000); for (const s of ['a', 'b', 'c']) c.add('glimpse', s, 100);
  assert.ok(c.deck('glimpse', 64).filter((m) => m.scene === 'long').length <= 40);
});
test('mix shares the page between glimpses and textures, and forget empties it', () => {
  const c = fresh(); c.add('glimpse', 'a', 5); c.mix(0.5); assert.equal(c.inside().dealt, 64, 'one kind fills the page alone');
  c.add('texture', 'a', 5); c.mix(0.25); assert.equal(c.inside().dealt, 64);
  c.forget(); assert.equal(c.inside().dealt, 0); assert.deepEqual(c.sent.filter((s) => s[1] === 'remembers').at(-1).slice(1), ['remembers', 0]);
});
test('the length of a trip comes from what is remembered', () => {
  const c = fresh(), o = vm.createContext({ outlet() {}, post() {}, arrayfromargs: (a) => Array.from(a), Date, File: function () {} });
  vm.runInContext(fs.readFileSync(new URL('../psx/max/psx.overworld.js', import.meta.url), 'utf8'), o);
  assert.equal(c.chance(), -1); o.chance(-1); assert.equal(o.howmany(), 3);
  c.add('glimpse', 'a', 1); const m = [...c.inside().minds.glimpse.values()][0], first = c.chance(), seen = {};
  assert.equal(c.chance(), first, 'the same memories give the same number');
  for (let i = 0; i < 2000; i++) { m.seconds += 0.1; o.chance(c.chance()); const n = o.howmany(); seen[n] = (seen[n] || 0) + 1; }
  assert.deepEqual(Object.keys(seen), ['1', '2', '3', '4', '5']); for (const n in seen) assert.ok(seen[n] > 320 && seen[n] < 480, `${n}: ${seen[n]} of 2000`);
  o.vary(0); assert.equal(o.howmany(), 3); o.stops(2); o.vary(5); o.chance(0); assert.equal(o.howmany(), 1); o.chance(0.9999999); assert.equal(o.howmany(), 7);
});
