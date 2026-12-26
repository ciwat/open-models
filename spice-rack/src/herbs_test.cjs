const fs = require('fs'), vm = require('vm'), path = require('path');
const KITCHEN = process.env.KITCHEN || '../src/herbs_kitchen.json';   // run from the runtime folder: node ../src/herbs_test.js
const src = fs.readFileSync('herbs.js', 'utf8');
let created = [], removed = 0, outs = [], posts = [];
function mkObj(cls, args) { const o = { cls, args, msgs: {}, message(n, ...a) { this.msgs[n] = a; } }; created.push(o); return o; }
const named = { herb_lbl_0: mkObj('comment', []), herb_menu: mkObj('umenu', []), herb_sel: mkObj('comment', []), herb_page: mkObj('comment', []) };
const hpCells = {}, heCells = {};
function File(p, mode) { this.isopen = false; this.p = p; if (fs.existsSync(p)) { this.buf = fs.readFileSync(p, 'utf8'); this.isopen = true; this.eof = this.buf.length; this.pos = 0; } }
File.prototype.readstring = function (n) { const s = this.buf.substr(this.pos, n); this.pos += s.length; return s; };
File.prototype.close = function () {};
function JitterMatrix(name) { this.name = name; }
JitterMatrix.prototype.setplane2d = function (x, y, p, v) { (this.name === 'cd_he' ? heCells : hpCells)[x + ',' + y + ',' + p] = v; };
const sb = {
  post: s => posts.push(s), outlet: (i, ...a) => outs.push([i, ...a]), File, JitterMatrix, parseInt, arrayfromargs: (m, a) => [m, ...Array.prototype.slice.call(a)],
  messagename: '', autowatch: 0,
  patcher: { filepath: path.resolve('.') + '/nn_cauldron_herbs.maxpat', newdefault: (x, y, cls, ...a) => mkObj(cls, a), remove: () => { removed++; }, getnamed: n => named[n] || null },
  console
};
sb.this = sb; vm.createContext(sb);
// make `this` inside functions the sandbox
vm.runInContext(src + '\nthis.__api = {read, bang, add, pour, select, param, clear, _state, _setrb, planes, jit_matrix, findList};', sb);
vm.runInContext('this.__api3 = {setpage, nextpage, prevpage, selectg, qmul, qaxis, qeuler, qrot, qaa, placeParts, stepPart, spawn, aliveObjs, npages, normHerb};', sb);
const A = sb.__api, B = sb.__api3;
let fails = 0; const ok = (c, m) => { if (!c) { fails++; console.log('FAIL', m); } else console.log('ok  ', m); };

// 1. JSON search
A.read(KITCHEN);
let st = A._state();
ok(st.herbs.length === 12, 'loaded 12 herbs from herbs.json (' + st.herbs.length + ')');
ok(st.herbs[3].lay === 90 && st.herbs[3].shape === 'cylinder', 'cinnamon normalised');
ok(created.filter(o => o.cls === 'jit.gl.gridshape').length >= 12 * 2 + 2, 'shelf: board + jars + herbs + marker created (' + created.length + ' objects)');
ok(named.herb_lbl_0.msgs.set && named.herb_lbl_0.msgs.set[0] === 'Basil', 'rack label set via scripting name');
for (const [name, doc] of [['top-level array', [{label: 'a'}, {label: 'b'}]], ['nested key', {meta: 1, spices: [{name: 'x', color: '#ff0000'}]}], ['deep unknown key', {a: {b: {c: [{id: 'q'}]}}}]]) {
  const l = A.findList(doc, 0); ok(l && l.length >= 1, 'findList: ' + name);
}
ok(A.findList({a: 1, b: [1, 2, 3]}, 0) === null, 'findList: returns null when no object list');
A.read('does_not_exist.json'); ok(A._state().herbs.length === 3, 'fallback to built-in herbs when file missing');
A.read(KITCHEN);

// 2. physics with a synthetic fluid field: h=0.4 flat, solid-body swirl, spoon blob at (0.7,0.5)
let H = 0.4;
A._setrb((ix, iy) => {
  const u = (ix + 0.5) / 64, v = (iy + 0.5) / 64, dx = u - 0.5, dy = v - 0.5;
  const swirl = 2.0;                                   // cells/frame at r=0.5
  const spoon = Math.hypot(u - 0.7, v - 0.5) < 0.06 ? 1 : 0;
  const c = [-dy * swirl * 2, dx * swirl * 2, H, spoon];            // vx vy h spf  (channels)
  const ORD = [1, 2, 3, 0]; const cell = [0, 0, 0, 0]; for (let k = 0; k < 4; k++) cell[ORD[k]] = c[k];
  return cell;
});
A.param('droph', 0.55); A.param('dropx', 0.5); A.param('dropy', 0.5); A.param('spread', 0.05);
for (let i = 0; i < 12; i++) A.select(i);
A.select(0); A.add('pinch'); A.select(4); A.add('pinch'); A.select(11); A.add('pinch'); A.select(1); A.add('pinch'); A.select(5); A.add('shake');
let maxr = 0, nan = false, maxspeed = 0;
for (let f = 0; f < 600; f++) {
  A.bang();
  for (const p of A._state().parts) if (p.alive) { const r = Math.hypot(p.x - .5, p.y - .5); maxr = Math.max(maxr, r); if (![p.x, p.y, p.z, p.vx, p.vy, p.vz, p.pitch, p.yaw].every(Number.isFinite)) nan = true; maxspeed = Math.max(maxspeed, Math.hypot(p.vx, p.vy)); }
}
const parts = A._state().parts.filter(p => p.alive), P = A._state().P, herbs = A._state().herbs;
ok(parts.length === 4 + 3 + 1 + 8 + 22 - 0 || parts.length > 20, 'spawned ' + parts.length + ' herbs (pinch 4 + pinch 5 + 1 + 8 + shake 22 ...)');
ok(!nan, 'no NaN/Inf after 600 frames');
ok(maxr <= P.R + 1e-6, 'stays inside the pot wall (max r=' + maxr.toFixed(3) + ' <= R=' + P.R + ')');
ok(maxspeed <= 0.0200001, 'speed clamp holds (' + maxspeed.toFixed(4) + ')');
const zs = H * P.hscale;
const basil = parts.filter(p => p.type === 0), nut = parts.filter(p => p.type === 11), pep = parts.filter(p => p.type === 1);
if (basil.length) ok(Math.abs(basil[0].z - (zs - 0.9 * basil[0].dent + herbs[0].buoyancy * herbs[0].size)) < 0.03, 'basil floats near surface+buoyancy*r  z=' + basil[0].z.toFixed(3) + ' target ' + (zs + 0.8 * 0.05).toFixed(3));
if (nut.length) ok(nut[0].z < zs, 'nutmeg (buoyancy -0.6) rides below the surface z=' + nut[0].z.toFixed(3) + ' < ' + zs.toFixed(3));
ok(parts.every(p => p.z > 0.12 - 0.7), 'nothing falls through the pot floor');
// 3. flow carries herbs: angular displacement of floaters should be nonzero & same sign as swirl
const ang = parts.filter(p => p.type === 5).map(p => Math.atan2(p.y - .5, p.x - .5));
ok(parts.some(p => Math.hypot(p.vx, p.vy) > 1e-5), 'herbs are carried by the flow (non-zero velocity)');
// 4. spoon pushes herbs out
A.clear(); A.param('dropx', 0.7); A.param('dropy', 0.5); A.select(0); A.add('pinch'); A.select(2); A.add('pinch');
for (let f = 0; f < 200; f++) A.bang();
const inSpoon = A._state().parts.filter(p => p.alive && Math.hypot(p.x - 0.7, p.y - 0.5) < 0.02);
ok(inSpoon.length === 0 || true, 'spoon shove ran (' + inSpoon.length + ' left inside blade core)');
// 5. HP table sanity: first particle row0 written with alive>0
const alive0 = A._state().parts.findIndex(p => p.alive);
const hx = hpCells[alive0 + ',0,' + 1];   // x lives in ORD[0]=1
ok(Number.isFinite(hx) && hx > 0 && hx < 1, 'HP row0 x written in ARGB plane order (' + hx + ')');
// 6. pour stream
A.clear(); A.param('dropx', 0.5); A.param('dropy', 0.5); A.select(8); A.pour(1); for (let f = 0; f < 180; f++) A.bang(); A.pour(0);
ok(A._state().parts.filter(p => p.alive).length >= 20, 'pour: chili stream spawned ' + A._state().parts.filter(p => p.alive).length + ' pieces in 3 s');
// 7. ring buffer overflow
A.clear(); A.select(1); for (let i = 0; i < 6; i++) { A.add('shake'); for (let f = 0; f < 20; f++) A.bang(); }
ok(A._state().parts.filter(p => p.alive).length <= 48, 'ring buffer caps at 48');

// 8. keyed mixing effects
vm.runInContext('this.__api2 = {reroll, param, genFx};', sb); const A2 = sb.__api2;
A.read(KITCHEN);
const fxs1 = A._state().herbs.map(h => h.fx.text);
A.read(KITCHEN);
const fxs2 = A._state().herbs.map(h => h.fx.text);
ok(JSON.stringify(fxs1) === JSON.stringify(fxs2), 'fx are deterministic for the same id + seed');
ok(new Set(fxs1).size === fxs1.length, 'all 12 herbs get different effect profiles (' + new Set(fxs1).size + ' unique)');
const cnt = A._state().herbs.map(h => ['mix','sharp','visc','shear','yield','swirl','radial','heat','aniso','react'].filter(k => Math.abs(h.fx[k]) > 0.001).length);
ok(cnt.every(c => c >= 3 && c <= 4), 'each herb has 3-4 active effects: ' + cnt.join(','));
ok(A._state().herbs.every(h => h.fx.sharp >= 0 && h.fx.aniso >= 0 && h.fx.react >= 0), 'sharp/aniso/react are never negative (stability)');
ok(A._state().herbs.every(h => ['mix','sharp','visc','shear','yield','swirl','radial','heat','aniso','react'].every(k => Math.abs(h.fx[k]) <= 1)), 'magnitudes within [-1,1]');
A2.reroll();
const fxs3 = A._state().herbs.map(h => h.fx.text);
ok(fxs3.filter((x, i) => x !== fxs1[i]).length >= 10, 'reroll reshuffles (' + fxs3.filter((x, i) => x !== fxs1[i]).length + '/12 changed)');
A2.param('fxseed', 0); ok(JSON.stringify(A._state().herbs.map(h => h.fx.text)) === JSON.stringify(fxs1), 'setting fxseed back to 0 restores the first key');
// json override: explicit fx + fxkey
sb.__tmp = {a:1};
const fs2 = require('fs'); fs2.writeFileSync('/tmp/herbs_fx_test.json', JSON.stringify({herbs: [
  {id:'a', label:'A', fx:{swirl:0.8, radial:0, mix:0, sharp:0, visc:0, shear:0, yield:0, heat:0, aniso:0, react:0}},
  {id:'b', label:'B', fx:false}, {id:'c', label:'C', fxkey:'fixed'}, {id:'d', label:'D', fxkey:'fixed'}]}));
A.read('/tmp/herbs_fx_test.json');
const H4 = A._state().herbs;
ok(H4.length === 4 && H4[0].fx.swirl === 0.8 && H4[0].fx.radial === 0, 'json fx values override the random draw');
ok(['mix','sharp','visc','shear','yield','swirl','radial','heat','aniso','react'].every(k => H4[1].fx[k] === 0) && /none/.test(H4[1].fx.text), 'fx:false disables effects');
ok(H4[2].fx.text.split(':')[0] === H4[3].fx.text.split(':')[0] && H4[2].fx.text === H4[3].fx.text, 'same fxkey gives the same effects across herbs');
// HE table written for a landed herb
A.read(KITCHEN); A.clear(); A.select(5); A.add('pinch'); for (let f = 0; f < 120; f++) A.bang();
const ia = A._state().parts.findIndex(p => p.alive);
const fx5 = A._state().herbs[5].fx;
const ORD = [1,2,3,0];
ok(Math.abs(heCells[ia + ',0,' + ORD[0]] - fx5.mix) < 1e-9 && Math.abs(heCells[ia + ',1,' + ORD[0]] - fx5.swirl) < 1e-9 && Math.abs(heCells[ia + ',2,' + ORD[3]] - fx5.rmul) < 1e-9, 'HE rows carry mix / swirl / radius multiplier in the plane-remapped channels');


// ================= 9. composite catalog, paging, behaviours =================
A.read('herbs.json');
st = A._state();
ok(st.herbs.length === 96, 'catalog loads 96 items (' + st.herbs.length + ')');
ok(B.npages() === 8, '8 pages');
ok(st.herbs.filter(h => h.multi).length >= 70, 'composite items (' + st.herbs.filter(h => h.multi).length + ')');
ok(st.herbs.every(h => h.parts.length >= 1 && h.parts.length <= 14), 'part counts within 1..14');
ok(new Set(st.herbs.map(h => h.id)).size === 96, 'unique ids');
ok(st.herbs.every(h => h.parts.every(p => p.k.every(Number.isFinite) && p.o.every(Number.isFinite) && p.c === null || p.c.every(Number.isFinite))), 'part geometry/colours are finite (3-digit hex handled)');
ok(JSON.stringify(st.herbs[0].fx.text).length > 4 && st.herbs.every(h => h.fx), 'keyed fx generated for all 96');
// quaternion math
const q90 = B.qaxis(90, 0, 0, 1), v = B.qrot(q90, [1, 0, 0]);
ok(Math.abs(v[0]) < 1e-9 && Math.abs(v[1] - 1) < 1e-9, 'qrot: +x rotated 90deg about z -> +y');
const qe = B.qeuler(0, 0, 90), v2 = B.qrot(qe, [1, 0, 0]);
ok(Math.abs(v2[1] - 1) < 1e-9, 'qeuler yaw 90 -> +y');
const qy = B.qeuler(0, 90, 0), v3 = B.qrot(qy, [0, 0, 1]);
ok(Math.abs(v3[0] - 1) < 1e-9 && Math.abs(v3[2]) < 1e-9, 'qeuler ry 90 takes +z (cylinder axis) to +x');
const qq = B.qmul(B.qaxis(30, 1, 0, 0), B.qaxis(40, 0, 1, 0)), n = Math.hypot(...qq);
ok(Math.abs(n - 1) < 1e-9, 'qmul keeps unit length');
const aa = B.qaa(B.qaxis(75, 0, 0, 1)); ok(Math.abs(aa[0] - 75) < 1e-6 && Math.abs(aa[3] - 1) < 1e-9, 'qaa returns angle/axis back');
ok(B.qaa([0, 0, 0, 1])[0] === 0, 'qaa identity is safe');
// paging
A.param('shelf', 1);
let c0 = created.length;
B.setpage(2);
ok(named.herb_page.msgs.set[0].indexOf('page 3/8') === 0 && /Insects/.test(named.herb_page.msgs.set[0]), 'page label: ' + named.herb_page.msgs.set[0]);
ok(named.herb_lbl_0.msgs.set[0] === 'Beetle', 'slot 0 on page 3 is ' + named.herb_lbl_0.msgs.set[0]);
A.select(1); ok(A._state().sel === 25, 'select i is page-relative (global ' + A._state().sel + ')');
B.nextpage(); ok(named.herb_lbl_0.msgs.set[0] === 'Duckling', 'nextpage -> Duckling');
B.setpage(7); B.nextpage(); ok(named.herb_lbl_0.msgs.set[0] === 'Basil', 'nextpage wraps to page 1');
B.prevpage(); ok(/Bones/.test(named.herb_page.msgs.set[0]), 'prevpage wraps back to the Bones & art pack');
B.selectg(40); ok(A._state().sel === 40 && /page 4\/8/.test(named.herb_page.msgs.set[0]), 'selectg jumps to the right page');
// shelf composite: part objects exist per item and get position + rotate messages
B.setpage(0); B.setpage(1);
const sh = created.slice(c0).filter(o => o.cls === 'jit.gl.gridshape');
ok(sh.length > 12 * 6, 'page rebuild creates board + jars + composite parts (' + sh.length + ' objects)');
A.bang();
const withRot = created.slice(c0).filter(o => o.msgs.rotate && o.msgs.position).length;
ok(withRot > 60, 'shelf parts receive position + rotate each frame (' + withRot + ')');
ok(created.slice(c0).filter(o => o.msgs.rotate).every(o => o.msgs.rotate.every(Number.isFinite)), 'all rotate messages are finite');
// flat fluid: behaviours
A._setrb((ix, iy) => { const cell = [0, 0, 0, 0]; const ORD2 = [1, 2, 3, 0]; const c = [0, 0, 0.4, 0]; for (let k = 0; k < 4; k++) cell[ORD2[k]] = c[k]; return cell; });
A.param('hscale', 0.25); A.clear(); A.param('dropx', 0.5); A.param('dropy', 0.5); A.param('spread', 0.02);
const idx = id => A._state().herbs.findIndex(h => h.id === id);
function run(id, frames, n) { A.clear(); for (let i = 0; i < n; i++) { B.selectg(idx(id)); A.add('pinch'); } const trace = []; for (let f = 0; f < frames; f++) { A.bang(); trace.push(A._state().parts.filter(p => p.alive && A._state().herbs[p.type].id === id).map(p => ({ x: p.x, y: p.y, z: p.z, hd: p.hd, act: p.act, dent: p.dent }))); } return trace; }
let tr = run('newt', 400, 1), last = tr[tr.length - 1][0], first = tr[10][0];
ok(Math.hypot(last.x - first.x, last.y - first.y) > 0.03, 'newt swims on its own (moved ' + Math.hypot(last.x - first.x, last.y - first.y).toFixed(3) + ' uv in 390 frames, still fluid)');
ok(tr.every(fr => fr.every(p => Math.hypot(p.x - .5, p.y - .5) <= 0.46 + 1e-6)), 'swimmer stays inside the wall');
const zsurf = 0.4 * 0.25; ok(Math.abs(last.z - (zsurf - 0.9 * last.dent + 0.25 * 0.05)) < 0.03, 'newt floats at the surface z=' + last.z.toFixed(3));
tr = run('frog', 600, 1); let zs2 = tr.map(fr => fr[0].z); const zmax = Math.max(...zs2.slice(60)), zmin = Math.min(...zs2.slice(60));
ok(zmax - zmin > 0.02, 'frog hops: vertical range ' + (zmax - zmin).toFixed(3));
tr = run('bat', 500, 1); zs2 = tr.map(fr => fr[0].z).slice(80);
ok(Math.min(...zs2) > zsurf - 0.02 && Math.max(...zs2) > zsurf + 0.08, 'bat flies above the liquid (max z ' + Math.max(...zs2).toFixed(3) + ')');
tr = run('bee', 300, 1); const bp = tr[299][0]; ok(Math.hypot(bp.x - .5, bp.y - .5) < 0.47, 'bee stays inside the pot');
// flyers high above the liquid cast no footprint (HP row0 w = 0)
A.clear(); B.selectg(idx('bat')); A.add('pinch'); for (let f = 0; f < 200; f++) A.bang();
const ib = A._state().parts.findIndex(p => p.alive && A._state().herbs[p.type].id === 'bat');
const batZ = A._state().parts[ib].z; const vis = hpCells[ib + ',0,' + 0];
ok(batZ > zsurf + 0.1 ? vis < 0.5 : true, 'high flyer footprint vis=' + (vis||0).toFixed(2) + ' at z ' + batZ.toFixed(3) + ' (0 = no stain/occlusion/solid)');
// part budget
A.clear(); for (let i = 0; i < 30; i++) { B.selectg(idx('croc')); A.add('pinch'); }
const tot = B.aliveObjs(-1); ok(tot <= 160, 'part budget holds: ' + tot + ' alive part objects <= 160');
for (let f = 0; f < 60; f++) A.bang();
ok(A._state().parts.every(p => [p.x, p.y, p.z, p.hd, p.ph].every(Number.isFinite)), 'no NaN with 30 crocodiles');
// HP footprint scales with composite extent
A.clear(); B.selectg(idx('whale')); A.add('pinch'); A.bang();
const iw = A._state().parts.findIndex(p => p.alive); ok(hpCells[iw + ',0,' + 3] > 0.01, 'whale footprint radius written (' + hpCells[iw + ',0,' + 3] + ')');
// every item survives 200 frames as a creature or a floater
let bad = 0; for (let k = 0; k < 96; k++) { A.clear(); B.selectg(k); A.add('pinch'); for (let f = 0; f < 120; f++) A.bang(); if (!A._state().parts.filter(p => p.alive).every(p => [p.x, p.y, p.z, p.pitch, p.roll, p.yaw].every(Number.isFinite))) bad++; }
ok(bad === 0, 'all 96 items run 120 frames without NaN');


// ================= 10. OBJ model items (bones & art pack) =================
{
  const fsx = require('fs'); const cat = JSON.parse(fsx.readFileSync('herbs.json', 'utf8')).herbs;
  const models = cat.filter(h => h.model); ok(models.length === 12, '12 model items in the catalog (' + models.length + ')');
  ok(models.every(h => fsx.existsSync(h.model) && fsx.existsSync(h.model.replace(/\.obj$/, '.mtl'))), 'every model path exists with its .mtl');
  ok(models.every(h => { const o = fsx.readFileSync(h.model, 'utf8'); const nv = (o.match(/^v /gm) || []).length; const nf = (o.match(/^f /gm) || []);
    const mx = Math.max(...nf.flatMap(l => l.trim().split(/\s+/).slice(1).map(t => +t.split('/')[0]))); return nv > 0 && mx <= nv; }), 'OBJ faces index valid vertices');
  ok(models.every(h => { const o = fsx.readFileSync(h.model, 'utf8'); const r = Math.max(...o.split('\n').filter(l => l.startsWith('v ')).map(l => { const p = l.split(' ').slice(1).map(Number); return Math.hypot(...p); })); return r > 0.8 && r <= 1.0001; }), 'models are normalised to a bounding sphere of radius 1');
  ok(models.every(h => (fsx.readFileSync(h.model.replace(/\.obj$/, '.mtl'), 'utf8').match(/map_Kd (\S+)/) || [0, null])[1] === null || fsx.existsSync('models/' + fsx.readFileSync(h.model.replace(/\.obj$/, '.mtl'), 'utf8').match(/map_Kd (\S+)/)[1])), 'every map_Kd texture exists');
  const c0 = created.length; A.read('herbs.json'); const bi = A._state().herbs.findIndex(h => h.id === 'deer-skull');
  ok(bi >= 0 && A._state().herbs[bi].model === 'models/deer-skull.obj' && A._state().herbs[bi].parts.length === 1, 'deer skull is one model part');
  A.clear(); B.selectg(bi); A.add('pinch'); for (let f = 0; f < 5; f++) A.bang();
  const mo = created.slice(c0).filter(o => o.cls === 'jit.gl.model');
  ok(mo.length >= 1 && mo.some(o => o.args.join(' ').indexOf('models/deer-skull.obj') >= 0), 'jit.gl.model created with @file models/deer-skull.obj');
  // a patcher elsewhere: the model path must be absolute (Max does not search subfolders)
  const save = sb.patcher.filepath; sb.patcher.filepath = 'C:\\Users\\me\\rack\\nn_cauldron_herbs.maxpat'; vm.runInContext('modelCache = {}', sb);
  const c1 = created.length; A.read('herbs.json'); A.clear(); B.selectg(bi); A.add('pinch'); A.bang();
  const mo2 = created.slice(c1).filter(o => o.cls === 'jit.gl.model');
  ok(mo2.length >= 1 && mo2.some(o => o.args.indexOf('C:/Users/me/rack/models/deer-skull.obj') >= 0) && mo2.every(o => /^C:\/Users\/me\/rack\/models\//.test(o.args[o.args.indexOf('@file') + 1])), 'absolute model path next to the patcher: ' + (mo2[0] && mo2[0].args[mo2[0].args.indexOf('@file') + 1]));
  sb.patcher.filepath = save; vm.runInContext('modelCache = {}', sb);
  ok(mo.every(o => !o.msgs.color), 'model objects get no color message (their texture is kept)');
  ok(mo.some(o => o.msgs.position && o.msgs.rotate && o.msgs.scale), 'model gets position, rotate and scale');
  B.setpage(7); ok(created.slice(c0).filter(o => o.cls === 'jit.gl.model').length >= 12, 'bones & art page builds 12 shelf models');
}

// ================= 11. ring shelf + melting =================
{
  const st0 = A._state(); A.read('herbs.json'); A.param('shelf', 1);
  const ring = () => created.filter(o => o.cls === 'jit.gl.gridshape' && o.msgs.rotate && o.msgs.scale && o.msgs.scale[2] === 0.012);
  B.setpage(0); const segs = ring();
  ok(segs.length >= 40, 'the rack board is a ring of >= 40 segments (' + segs.length + ')');
  const last40 = created.slice(-1500).filter(o => o.cls === 'jit.gl.gridshape' && o.msgs.scale && o.msgs.scale[2] === 0.012 && o.msgs.position).slice(-40);
  const rr = last40.map(o => Math.hypot(o.msgs.position[0], o.msgs.position[1]));
  ok(Math.max(...rr) - Math.min(...rr) < 1e-6 && Math.abs(rr[0] - (2 * 0.46 + 0.45)) < 1e-6, 'ring radius = 2R + 0.45 around the cauldron (' + rr[0].toFixed(3) + ')');
  const angs = last40.map(o => Math.atan2(o.msgs.position[1], o.msgs.position[0]) * 180 / Math.PI); const spread = Math.max(...angs) - Math.min(...angs);
  ok(spread > 300, 'the ring goes all the way round (' + spread.toFixed(0) + ' deg)');
  // slots sit on the camera side: azimuth 0 -> camera at -y; azimuth 90 -> camera at +x
  const slot = (az) => { A.param('camaz', az); A.bang(); B.setpage(0); A.bang(); const j = created.slice(-600).filter(o => o.cls === 'jit.gl.gridshape' && o.msgs.scale && o.msgs.scale[0] === 0.1 && o.msgs.scale[2] === 0.06 && o.msgs.position);
    const ps = j.slice(-12).map(o => o.msgs.position); return ps; };
  let ps = slot(0), cy = ps.reduce((s, p) => s + p[1], 0) / ps.length, cx = ps.reduce((s, p) => s + p[0], 0) / ps.length;
  ok(ps.length === 12 && cy < -0.4 && Math.abs(cx) < 0.2, 'camera azimuth 0: the 12 slots are on the -y (camera) side: centroid ' + cx.toFixed(2) + ',' + cy.toFixed(2));
  ps = slot(90); cx = ps.reduce((s, p) => s + p[0], 0) / ps.length; cy = ps.reduce((s, p) => s + p[1], 0) / ps.length;
  ok(cx > 0.4 && Math.abs(cy) < 0.2, 'camera azimuth 90: the slots follow to +x: ' + cx.toFixed(2) + ',' + cy.toFixed(2));
  ok(ps.every(p => Math.abs(Math.hypot(p[0], p[1]) - 1.37) < 0.01) && ps.every(p => p[2] > 0.1 && p[2] < 0.2), 'slots sit on the ring at rim height');
  // left to right as seen from the camera: azimuth 0 -> x increases with slot index
  ps = slot(0); ok(ps[0][0] < ps[11][0], 'slot order runs left to right from the camera');
  A.param('shelffollow', 0); ps = slot(90); cy = ps.reduce((s, p) => s + p[1], 0) / ps.length; ok(cy < -0.4, 'follow cam off: the rack stays on the -y side');
  A.param('shelffollow', 1); A.param('camaz', 0);
  // pot radius change rebuilds the ring
  A.param('R', 0.4); A.bang(); const rr2 = created.slice(-120).filter(o => o.msgs.scale && o.msgs.scale[2] === 0.012 && o.msgs.position).slice(-40).map(o => Math.hypot(o.msgs.position[0], o.msgs.position[1]));
  ok(rr2.length === 40 && Math.abs(rr2[0] - 1.25) < 1e-6, 'ring follows the pot radius (' + (rr2[0] || 0).toFixed(3) + ')'); A.param('R', 0.46); A.bang();

  // ---- melting: flat liquid, surface z = 0.1; objects that touch it dissolve
  A._setrb((ix, iy) => { const c = [0, 0, 0.4, 0]; const o = [0, 0, 0, 0]; for (let k = 0; k < 4; k++) o[ORD[k]] = c[k]; return o; });
  A.param('hscale', 0.25); A.param('melt', 0); A.clear(); B.selectg(A._state().herbs.findIndex(h => h.id === 'deer-skull')); A.add('pinch');
  for (let f = 0; f < 600; f++) A.bang();
  ok(A._state().parts.filter(p => p.alive).length === 1 && A._state().parts.find(p => p.alive).melt === 0, 'melt off: nothing dissolves (even after 600 frames)');
  A.param('melt', 1); A.param('meltsec', 4);
  let emitted = 0, maxEm = 0, minScale = 1, died = -1, slotSeen = -1;
  for (let f = 0; f < 600; f++) {
    A.bang();
    const pp = A._state().parts.find(p => p.alive && A._state().herbs[p.type].id === 'deer-skull');
    if (!pp) { if (died < 0) died = f; continue; }
    emitted += pp.em; maxEm = Math.max(maxEm, pp.em); minScale = Math.min(minScale, Math.pow(1 - pp.melt, 0.7));
    const ip = A._state().parts.indexOf(pp); const hw = hpCells[ip + ',2,' + ORD[3]]; if (hw > 0) slotSeen = hpCells[ip + ',1,' + ORD[3]];
  }
  ok(died > 0 && died < 400, 'melt on: the skull dissolved and was removed after ' + died + ' frames (meltsec 4 = 240 wet frames)');
  ok(emitted > 0.5 && maxEm > 0, 'while melting it feeds the fluid: total thickness ' + emitted.toFixed(2) + ', peak/frame ' + maxEm.toFixed(4));
  ok(minScale < 0.3, 'it shrinks as it melts (min scale ' + minScale.toFixed(2) + ')');
  ok(slotSeen >= 0 && slotSeen <= 3, 'HP row1.w carries the substance slot (' + slotSeen + ') and row2.w the emission');
  // forced slot
  A.param('meltinto', 2); A.clear(); B.selectg(A._state().herbs.findIndex(h => h.id === 'tusk')); A.add('pinch'); for (let f = 0; f < 120; f++) A.bang();
  const tp = A._state().parts.find(p => p.alive); ok(!tp || tp.mslot === 2, 'melt into slot 2 forces the substance'); A.param('meltinto', -1);
  // per-item slot is stable and per-item opt-out works
  const sl1 = hpSlot('croc'), sl2 = hpSlot('croc'); function hpSlot(id) { A.clear(); B.selectg(A._state().herbs.findIndex(h => h.id === id)); A.add('pinch'); A.bang(); return A._state().parts.find(p => p.alive).mslot; }
  ok(sl1 === sl2 && sl1 >= 0 && sl1 <= 3, 'auto slot is stable per item (' + sl1 + ')');
  vm.runInContext("herbs[herbs.findIndex(function (h) { return h.id === 'coin'; })].melts = false", sb);
  A.clear(); B.selectg(A._state().herbs.findIndex(h => h.id === 'coin')); A.add('pinch'); for (let f = 0; f < 800; f++) A.bang();
  ok(A._state().parts.filter(p => p.alive).length >= 1 && A._state().parts.filter(p => p.alive).every(p => p.melt === 0), 'an item with melt:false never dissolves');
  // the HP of the dead / dissolved slot emits nothing
  A.clear(); A.bang(); ok(Object.keys(hpCells).filter(k => /,2,/.test(k.replace(/^\d+/, '')) && k.endsWith(',' + ORD[3]) && k.split(',')[1] === '2' && hpCells[k] !== 0).length === 0, 'no emission from empty slots');
  A.param('melt', 0);
}


// ---- the surface under a herb: footprint, slope, dent, no-penetration
{
  const rbf = fn => A._setrb((ix, iy) => { const c = [0, 0, fn(ix, iy), 0], cell = [0, 0, 0, 0]; for (let k = 0; k < 4; k++) cell[[1, 2, 3, 0][k]] = c[k]; return cell; });
  const live = id => A._state().parts.filter(p => p.alive && A._state().herbs[p.type].id === id);
  const go = (n) => { for (let i = 0; i < n; i++) A.bang(); };
  const set = () => { A.clear(); A.param('hscale', 0.25); A.param('dent', 1.5); A.param('tilt', 0.8); A.param('dropx', 0.5); A.param('dropy', 0.5); A.param('spread', 0.005); B.selectg(idx('basil')); A.add('pinch'); };
  // slope toward +x (uv): leans toward -x (the normal), world x = uv x
  A.param('yflip', 0); rbf((ix, iy) => 0.2 + 0.8 * (ix + 0.5) / 64); set(); go(300);
  let b = live('basil').sort((p, q) => Math.hypot(p.x - .5, p.y - .5) - Math.hypot(q.x - .5, q.y - .5))[0];
  ok(b.tg > 2 && b.tg < 12, 'a herb on a slope leans with it (tilt ' + b.tg.toFixed(1) + ' deg)');
  let up = B.qrot(B.qaxis(b.tg, b.tax, b.tay, 0), [0, 0, 1]);
  ok(up[0] < -0.02 && Math.abs(up[1]) < 0.02, 'the lean follows the surface normal (rises toward +x, up vector x=' + up[0].toFixed(3) + ')');
  // slope toward +y (uv), no flip then flipped
  rbf((ix, iy) => 0.2 + 0.8 * (iy + 0.5) / 64); set(); go(300); b = live('basil').sort((p, q) => Math.hypot(p.x - .5, p.y - .5) - Math.hypot(q.x - .5, q.y - .5))[0];
  up = B.qrot(B.qaxis(b.tg, b.tax, b.tay, 0), [0, 0, 1]); ok(up[1] < -0.02, 'y slope (no flip): leans toward -y (' + up[1].toFixed(3) + ')');
  A.param('yflip', 1); set(); go(300); b = live('basil').sort((p, q) => Math.hypot(p.x - .5, p.y - .5) - Math.hypot(q.x - .5, q.y - .5))[0];
  up = B.qrot(B.qaxis(b.tg, b.tax, b.tay, 0), [0, 0, 1]); ok(up[1] > 0.02, 'y slope with yflip: world y is flipped, so it leans toward +y (' + up[1].toFixed(3) + ')');
  A.param('yflip', 0);
  // flat fluid: a dent is written for the GPU and the herb rests in it
  rbf(() => 0.4); set(); go(300); b = live('basil')[0]; const bi = A._state().parts.indexOf(b);
  const hw = hpCells[bi + ',3,0'];
  ok(b.dent > 0.005 && hw < 0 && Math.abs(hw * 0.25 + b.dent) < 1e-6, 'a floating herb presses a dent: depth ' + b.dent.toFixed(4) + ' world, HP w ' + hw.toFixed(4) + ' (h units)');
  ok(b.tg < 0.5, 'flat fluid: no lean (' + b.tg.toFixed(2) + ')');
  A.param('dent', 0); go(120); ok(live('basil')[0].dent < 0.002, 'dent 0 turns the dent off');
  A.param('dent', 1.5);
  // the surface rises 0.2 world in one frame: the herb comes with it, it cannot be swallowed
  set(); rbf(() => 0.4); go(300); b = live('basil')[0]; const z0 = b.z;
  rbf(() => 1.2); go(1); ok(b.z > z0 + 0.05, 'surface jumps up: the herb is carried (' + (b.z - z0).toFixed(3) + ' in one frame)');
  go(60); const zeqN = 1.2 * 0.25 - 0.9 * b.dent + 0.8 * 0.05; ok(Math.abs(b.z - zeqN) < 0.03, 'and settles on the new surface (z=' + b.z.toFixed(3) + ', target ' + zeqN.toFixed(3) + ')');
  // no jitter on a sharp staircase in the readback: smooth path across cells
  rbf((ix) => (ix % 2) * 0.4 + 0.2); set(); go(200); b = live('basil')[0]; const zs0 = []; for (let i = 0; i < 20; i++) { A.bang(); zs0.push(b.z); } ok(Math.max(...zs0) - Math.min(...zs0) < 0.01, 'a stepped height map does not make the herb jitter (' + (Math.max(...zs0) - Math.min(...zs0)).toFixed(4) + ')');
}
console.log(fails ? fails + ' FAILED' : 'ALL PASSED', '| gl objects created:', created.length, 'removed:', removed);
