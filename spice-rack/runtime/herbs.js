// herbs.js : herb rack + floating herb instancer for nn_cauldron_herbs.maxpat   (Max 9 `js`, ES5)
//
// inlet 0 messages
//   bang                 one frame tick (call every frame, BEFORE the HP matrix is pushed to the GPU)
//   jit_matrix <name>    64x64 readback from the GPU: planes (vx, vy, surface h, spoon mask)
//   read <file>          search <file> (default herbs.json) for a list of objects and rebuild the rack
//   reload               read the same file again
//   select <i>           choose a herb
//   add pinch|shake      drop a few / a burst
//   pour <0|1>           continuous stream while 1
//   clear                remove all herbs from the pot
//   param <name> <v>     numeric parameters (see P below), same message the sliders send
//   planes argb|rgba     plane order of float matrices (default argb)
//   shelf <0|1>          show / hide the 3D shelf
//   reroll               new random key for every herb's mixing effects (fxseed + 1)
//   melt 0|1             objects that touch the liquid shrink and dissolve into it (param meltsec, meltamt, meltinto)
//   setpage <n> | nextpage | prevpage    the shelf shows 12 items per page, any number of pages
//   selectg <i>          select by global index (umenu), jumps to that item's page
// A herb can be one primitive (shape + squash) or an articulated creature/object: "parts" [...], each
//   {s:shape, o:[x,y,z] hinge, k:[sx,sy,sz] radii, c:color, r:[rx,ry,rz] deg, arm:[x,y,z] hinge->centre,
//    osc:{a:[x,y,z],amp,f,ph} rotation about the hinge, wave:{ax:"y"|"z",amp,k,f,ph} travelling body wave}
//   in units of the herb radius, local frame +x forward, +z up.
// and a behaviour: "float" (default) | "swim" | "skate" | "hop" | "fly" with speed, beat, alt, drag.
// outlet 0: bang after each tick (the patch then pushes the HP matrix to its texture)
// outlet 1: status text for a comment box

autowatch = 1;
inlets = 1;
outlets = 2;

var NH = 48;                 // max simultaneous herbs (ring buffer)
var NRB = 64;                // readback resolution
var CTX = "cauldron";        // jit.gl context name
var MAXSLOTS = 12;           // shelf buttons in the presentation UI (one page)
var GLBUDGET = 160;          // max live GL part objects in the pot
var P = {
  amount: 1.0, spread: 0.05, dropx: 0.5, dropy: 0.5, droph: 0.55, sizex: 1.0,
  grav: 1.0, carry: 1.0, hscale: 0.25, bh: 0.25, slosh: 0.3, R: 0.46, pdepth: 0.7, sim: 256,
  yflip: 0, hbump: 1.0, hocc: 0.8, shelf: 1, markers: 1, occl: 1.0, stain: 1.0, fxseed: 0,
  melt: 0, meltsec: 12, meltamt: 1.0, meltinto: -1,        // melting: on/off, seconds to melt, substance amount, target slot (-1 = per item)
  dent: 1.5, tilt: 0.8,                                      // herbs press a dent (with a raised rim) into the surface; they tilt to its slope
  camaz: 0, shelfspan: 220, shelffollow: 1                  // shelf ring: camera azimuth (deg), arc of the 12 slots (deg), follow the camera
};
var ORD = [1, 2, 3, 0];      // texture channel c lives in matrix plane ORD[c] (ARGB matrices)
var ZT = 0.12;               // pot rim height (world), matches the generator

var herbs = [];              // normalised herb definitions
var sel = 0;
var page = 0;
var parts = [];
var nextIdx = 0;
var pouring = 0, pourAcc = 0;
var shakeLeft = 0, shakeType = 0;
var rb = null;               // JitterMatrix on the last readback
var hp = null;               // JitterMatrix cd_hp (4 planes, NH x 4)
var he = null;               // JitterMatrix cd_he (4 planes, NH x 4): keyed mixing effects per herb
var jsonName = "herbs.json";
var shelfObjs = [];
var hpDirty = true;
var clock = 0;
var dbgCount = 0;

var SHAPES = { sphere: 1, cube: 1, torus: 1, cylinder: 1, cone: 1, opencylinder: 1, plane: 1, circle: 1 };

function clamp(v, a, b) { return v < a ? a : (v > b ? b : v); }
function say(s) { post("herbs: " + s + "\n"); outlet(1, "set", s); }

// ------------------------------------------------------------------ JSON search
function dirOfPatcher() {
  var fp = "";
  try { fp = this.patcher.filepath || ""; } catch (e) { fp = ""; }
  var k = Math.max(fp.lastIndexOf("/"), fp.lastIndexOf("\\"));
  return k >= 0 ? fp.substring(0, k + 1) : "";
}
function readText(path) {
  var f = null;
  try { f = new File(path, "read"); } catch (e) { return null; }
  if (!f || !f.isopen) return null;
  var n = f.eof, s = "";
  while (s.length < n) {
    var chunk = f.readstring(Math.min(4096, n - s.length));
    if (!chunk || !chunk.length) break;
    s += chunk;
  }
  f.close();
  return s;
}
function isObjList(a) {
  return a && typeof a === "object" && a.length > 0 && a[0] && typeof a[0] === "object" && !(a[0] instanceof Array);
}
// find the object list inside arbitrary JSON: top-level array, preferred keys, then any nested array of objects
function findList(j, depth) {
  if (depth === undefined) depth = 0;
  if (isObjList(j)) return j;
  if (!j || typeof j !== "object" || depth > 4) return null;
  var pref = ["herbs", "objects", "spices", "items", "rack", "list", "shelf"], i, k, r;
  for (i = 0; i < pref.length; i++) { if (j[pref[i]] !== undefined) { r = findList(j[pref[i]], depth + 1); if (r) return r; } }
  for (k in j) { if (j.hasOwnProperty(k)) { r = findList(j[k], depth + 1); if (r) return r; } }
  return null;
}
function parseColor(c) {
  if (c instanceof Array && c.length >= 3) return [+c[0], +c[1], +c[2]];
  if (typeof c === "string" && /^#?[0-9a-fA-F]{3}$/.test(c)) { c = c.replace("#", ""); c = c.charAt(0) + c.charAt(0) + c.charAt(1) + c.charAt(1) + c.charAt(2) + c.charAt(2); }
  if (typeof c === "string" && /^#?[0-9a-fA-F]{6}$/.test(c)) {
    c = c.replace("#", "");
    return [parseInt(c.substr(0, 2), 16) / 255, parseInt(c.substr(2, 2), 16) / 255, parseInt(c.substr(4, 2), 16) / 255];
  }
  return [0.6, 0.6, 0.6];
}
function num(v, d) { v = +v; return (v === v) ? v : d; }
function n3(v, d) { return (v instanceof Array && v.length >= 3) ? [num(v[0], d[0]), num(v[1], d[1]), num(v[2], d[2])] : [d[0], d[1], d[2]]; }
function normPart(q) {
  var os = null, wv = null, a, l;
  if (q.osc) { a = n3(q.osc.a, [0, 1, 0]); l = Math.sqrt(a[0] * a[0] + a[1] * a[1] + a[2] * a[2]) || 1; os = { a: [a[0] / l, a[1] / l, a[2] / l], amp: num(q.osc.amp, 20), f: num(q.osc.f, 1), ph: num(q.osc.ph, 0) }; }
  if (q.wave) wv = { ax: q.wave.ax === "z" ? "z" : "y", amp: num(q.wave.amp, 0.2), k: num(q.wave.k, 1.2), f: num(q.wave.f, 1), ph: num(q.wave.ph, 0) };
  return { s: SHAPES[q.s] ? q.s : "sphere", o: n3(q.o, [0, 0, 0]), k: n3(q.k, [1, 1, 1]), r: n3(q.r, [0, 0, 0]), arm: n3(q.arm, [0, 0, 0]),
           c: q.c ? parseColor(q.c) : null, osc: os, wave: wv };
}
var BEHAVE = { float: 1, swim: 1, skate: 1, hop: 1, fly: 1 };
function normHerb(e, i) {
  var cnt = e.count || {};
  var sq = (e.squash instanceof Array && e.squash.length >= 3) ? e.squash : [1, 1, 1];
  var shape = SHAPES[e.shape] ? e.shape : "sphere";
  var behave = BEHAVE[e.behave] ? e.behave : "float";
  var color = parseColor(e.color), ps = [], j, q, fp = 0, ext;
  if (e.parts instanceof Array && e.parts.length && !e.model) {
    for (j = 0; j < e.parts.length && j < 14; j++) if (e.parts[j] && typeof e.parts[j] === "object") ps.push(normPart(e.parts[j]));
  }
  if (!ps.length) ps.push(normPart({ s: shape, k: [num(sq[0], 1), num(sq[1], 1), num(sq[2], 1)] }));
  for (j = 0; j < ps.length; j++) { q = ps[j]; ext = Math.sqrt(q.o[0] * q.o[0] + q.o[1] * q.o[1]) + Math.max(q.k[0], q.k[1]); if (ext > fp) fp = ext; }
  return {
    id: String(e.id || e.name || e.label || ("herb" + i)),
    label: String(e.label || e.name || e.id || ("herb " + (i + 1))),
    cat: e.cat ? String(e.cat) : "",
    shape: shape, model: e.model ? String(e.model) : null,
    parts: ps, multi: ps.length > 1,
    size: clamp(num(e.size, 0.03), 0.004, 0.2),
    squash: [num(sq[0], 1), num(sq[1], 1), num(sq[2], 1)],
    fp: clamp(e.parts ? fp * 0.7 : Math.max(num(sq[0], 1), num(sq[1], 1)), 0.4, 3),
    color: color,
    buoyancy: clamp(num(e.buoyancy, 0.3), -1.5, 1.5),
    drag: clamp(num(e.drag, 1), 0, 3), spin: num(e.spin, 1), lay: num(e.lay, 0),
    behave: behave, speed: clamp(num(e.speed, 0.002), 0, 0.012), beat: clamp(num(e.beat, 0.2), 0.02, 0.8),
    alt: clamp(num(e.alt, 4), 0.5, 20), hop: clamp(num(e.hop, 0.014), 0.004, 0.04), wander: clamp(num(e.wander, 0.06), 0, 0.4),
    tumble: (e.tumble !== undefined) ? num(e.tumble, 1) : (behave === "float" ? 1 : 0),
    melts: e.melt !== false, meltsec: clamp(num(e.meltsec, 1), 0.1, 20), meltsub: (e.meltsub !== undefined) ? clamp(Math.floor(num(e.meltsub, 0)), 0, 3) : -1,
    bump: clamp(num(e.bump, 0.5), 0, 3), occlusion: clamp(num(e.occlusion, 0.6), 0, 1), stain: clamp(num(e.stain, 0.1), 0, 1),
    count: { pinch: num(cnt.pinch, 4), shake: num(cnt.shake, 14), pour: num(cnt.pour, 4) },
    fxkey: (e.fxkey !== undefined && e.fxkey !== null) ? e.fxkey : null, fxdef: e.fx, fx: null
  };
}
function loadList(j) {
  var l = findList(j, 0);
  if (!l) return false;
  herbs = [];
  for (var i = 0; i < l.length && herbs.length < 160; i++) if (l[i] && typeof l[i] === "object") herbs.push(normHerb(l[i], i));
  genFx();
  return herbs.length > 0;
}
function searchAndLoad(name) {
  var d = dirOfPatcher();
  var cands = [d + name, name, d + "herbs/" + name, d + "../" + name];
  for (var i = 0; i < cands.length; i++) {
    var t = readText(cands[i]);
    if (t === null || t.length === 0) continue;
    var j = null;
    try { j = JSON.parse(t); } catch (e) { say("bad JSON in " + cands[i] + ": " + e); continue; }
    if (loadList(j)) { say("loaded " + herbs.length + " herbs from " + cands[i]); return true; }
    say("no object list found in " + cands[i]);
  }
  return false;
}
function builtin() {
  loadList({ herbs: [
    { id: "basil", label: "Basil", shape: "sphere", size: 0.05, squash: [1.6, 1.1, 0.22], color: [0.18, 0.55, 0.15], buoyancy: 0.8 },
    { id: "pepper", label: "Pepper", shape: "sphere", size: 0.016, color: [0.06, 0.05, 0.045], buoyancy: -0.3, count: { pinch: 8, shake: 30, pour: 8 } },
    { id: "cinnamon", label: "Cinnamon", shape: "cylinder", size: 0.05, squash: [0.2, 0.2, 1.6], color: [0.55, 0.3, 0.13], lay: 90 }
  ] });
}


// ------------------------------------------------------------------ keyed random mixing effects
// Every herb loaded into the shelf gets a profile of 3-4 effects chosen and scaled by a PRNG keyed on (herb id, fxseed),
// so a given rack always reproduces, and `reroll` (or a new fxseed, or "fxkey" in the json) reshuffles them.
//   mix    local substance diffusion up (+) / down (-)      sharp  anti-diffusion (interfaces stay crisp)
//   visc   viscosity scale  K * e^(1.1 v)                    shear  shear-thinning shift of the exponent n (+ thickens at speed)
//   yield  yield stress offset                               swirl  tangential push (vorticity), sign = direction
//   radial radial push out (+) / pull in (-)                 heat   local heating (+) / cooling (-), acts through thermal viscosity
//   aniso  direction-dependent drag along the herb's axis (a viscous-stress tensor field)     react  boosts slot0+slot1 -> slot2
var FXNAMES = ["mix", "sharp", "visc", "shear", "yield", "swirl", "radial", "heat", "aniso", "react"];
var FXPOS = { sharp: 1, aniso: 1, react: 1 };
function hashStr(str) {
  var h = 2166136261 >>> 0, i;
  for (i = 0; i < str.length; i++) {
    h = (h ^ str.charCodeAt(i)) >>> 0;
    h = ((((h & 0xffff) * 16777619) >>> 0) + ((((h >>> 16) * 16777619) & 0xffff) << 16)) >>> 0;
  }
  return h >>> 0;
}
function mkRng(seed) {
  var st = (seed >>> 0) || 0x9e3779b9;
  return function () { st ^= st << 13; st >>>= 0; st ^= st >>> 17; st ^= st << 5; st >>>= 0; return st / 4294967296; };
}
function fmt(v) { return (v >= 0 ? "+" : "") + (Math.round(v * 100) / 100); }
function makeFx(d) {
  var key = hashStr(String(d.fxkey !== null ? d.fxkey : (d.id + ":" + P.fxseed)));
  var r = mkRng(key), k, name, idx, mag, sg;
  r(); r(); r();
  var fx = { key: key, mix: 0, sharp: 0, visc: 0, shear: 0, yield: 0, swirl: 0, radial: 0, heat: 0, aniso: 0, react: 0, angle: r() * 3.14159265, rmul: 2 + 3 * r() };
  if (d.fxdef !== false) {
    var pool = FXNAMES.slice(), n = 3 + (r() < 0.5 ? 1 : 0);
    for (k = 0; k < n; k++) {
      idx = Math.floor(r() * pool.length); name = pool.splice(idx, 1)[0];
      mag = 0.35 + 0.65 * r(); sg = FXPOS[name] ? 1 : (r() < 0.5 ? -1 : 1);
      fx[name] = sg * mag;
    }
    if (d.fxdef && typeof d.fxdef === "object") {         // explicit values in the json win
      for (k = 0; k < FXNAMES.length; k++) if (d.fxdef[FXNAMES[k]] !== undefined) fx[FXNAMES[k]] = clamp(num(d.fxdef[FXNAMES[k]], 0), -1, 1);
      if (d.fxdef.radius !== undefined) fx.rmul = clamp(num(d.fxdef.radius, fx.rmul), 1, 8);
      if (d.fxdef.angle !== undefined) fx.angle = num(d.fxdef.angle, 0) * 0.0174533;
    }
  }
  var parts_ = [];
  for (k = 0; k < FXNAMES.length; k++) if (Math.abs(fx[FXNAMES[k]]) > 0.001) parts_.push(FXNAMES[k] + fmt(fx[FXNAMES[k]]));
  fx.text = "fx#" + ("0000" + (key & 0xffff).toString(16).toUpperCase()).slice(-4) + (parts_.length ? ": " + parts_.join(" ") : ": none");
  return fx;
}
function genFx() { for (var i = 0; i < herbs.length; i++) herbs[i].fx = makeFx(herbs[i]); }
function reroll() { P.fxseed = Math.floor(P.fxseed) + 1; genFx(); refreshUI(); say("fx seed " + P.fxseed + ": " + (herbs[sel] ? herbs[sel].fx.text : "")); }


// ------------------------------------------------------------------ quaternions (x y z w) for articulated parts
var D2R = Math.PI / 180, R2D = 180 / Math.PI;
function qmul(a, b) {
  return [a[3] * b[0] + a[0] * b[3] + a[1] * b[2] - a[2] * b[1], a[3] * b[1] - a[0] * b[2] + a[1] * b[3] + a[2] * b[0],
          a[3] * b[2] + a[0] * b[1] - a[1] * b[0] + a[2] * b[3], a[3] * b[3] - a[0] * b[0] - a[1] * b[1] - a[2] * b[2]];
}
function qaxis(deg, ax, ay, az) { var h = deg * D2R * 0.5, s = Math.sin(h); return [ax * s, ay * s, az * s, Math.cos(h)]; }
function qeuler(rx, ry, rz) { return qmul(qaxis(rz, 0, 0, 1), qmul(qaxis(ry, 0, 1, 0), qaxis(rx, 1, 0, 0))); }
function qrot(q, v) {                       // v + 2w(q x v) + 2 q x (q x v)
  var tx = 2 * (q[1] * v[2] - q[2] * v[1]), ty = 2 * (q[2] * v[0] - q[0] * v[2]), tz = 2 * (q[0] * v[1] - q[1] * v[0]);
  return [v[0] + q[3] * tx + (q[1] * tz - q[2] * ty), v[1] + q[3] * ty + (q[2] * tx - q[0] * tz), v[2] + q[3] * tz + (q[0] * ty - q[1] * tx)];
}
function qaa(q) {                           // -> [angle deg, ax, ay, az] for the jit.gl "rotate" attribute
  var w = clamp(q[3], -1, 1), s = Math.sqrt(1 - w * w);
  if (s < 1e-6) return [0, 0, 0, 1];
  return [2 * Math.acos(w) * R2D, q[0] / s, q[1] / s, q[2] / s];
}
function angdiff(a, b) { var d = a - b; while (d > Math.PI) d -= 6.2831853; while (d < -Math.PI) d += 6.2831853; return d; }

// ------------------------------------------------------------------ particles
function mkPart() { return { alive: 0, type: 0, x: 0.5, y: 0.5, z: 1, vx: 0, vy: 0, vz: 0, pitch: 0, roll: 0, yaw: 0, tp: 0, tr: 0,
                              hd: 0, ph: 0, cd: 0, dive: 0, act: 0, circ: 0, melt: 0, mslot: 0, em: 0, zs: NaN, dent: 0, sx: 0, sy: 0, tg: 0, tax: 0, tay: 0, kind: "", objs: [], shown: 0 }; }
function initParts() { parts = []; for (var i = 0; i < NH; i++) parts.push(mkPart()); }
function rnd() { return Math.random(); }
function rsym() { return rnd() * 2 - 1; }
function worldZTop() { return ZT + P.droph; }
function hashStr(s) { var h = 5381, i; s = String(s); for (i = 0; i < s.length; i++) h = ((h * 33) + s.charCodeAt(i)) % 1000003; return h; }
function meltSlot(d) { return P.meltinto >= 0 ? Math.min(3, Math.floor(P.meltinto)) : (d.meltsub >= 0 ? d.meltsub : hashStr(d.id) % 4); }
function aliveObjs(skip) {
  var n = 0, i, d;
  for (i = 0; i < parts.length; i++) if (i !== skip && parts[i].alive) { d = herbs[parts[i].type]; if (d) n += d.parts.length; }
  return n;
}
function spawn(type, x, y, vx, vy) {
  var d = herbs[type]; if (!d) return;
  var idx = nextIdx; nextIdx = (nextIdx + 1) % NH;
  var k, j, guard = 0;
  while (aliveObjs(idx) + d.parts.length > GLBUDGET && guard++ < NH) {   // part budget: retire the oldest creatures first
    for (k = 1; k < NH; k++) { j = (idx + k) % NH; if (parts[j].alive) { parts[j].alive = 0; break; } }
    if (k >= NH) break;
  }
  var p = parts[idx];
  p.alive = 1; p.type = type; p.x = x; p.y = y; p.z = worldZTop() + rnd() * 0.05;
  p.vx = vx; p.vy = vy; p.vz = -0.002 * rnd();
  p.pitch = rnd() * 360 * d.tumble; p.roll = rnd() * 360 * d.tumble; p.yaw = rnd() * 360;
  p.tp = rsym() * 9 * d.tumble; p.tr = rsym() * 9 * d.tumble;
  p.hd = rnd() * 6.2831853; p.ph = rnd() * 6.2831853; p.cd = 20 + rnd() * 50; p.dive = 0; p.act = 0;
  p.circ = (rnd() < 0.5 ? -1 : 1) * (0.006 + rnd() * 0.012);
  p.melt = 0; p.em = 0; p.mslot = meltSlot(d); p.zs = NaN; p.dent = 0; p.sx = 0; p.sy = 0; p.tg = 0;
  hpDirty = true;
}
function ringPoint(spread) {
  var a = rnd() * 6.2831853, r = spread * Math.sqrt(rnd());
  return [P.dropx + r * Math.cos(a), P.dropy + r * Math.sin(a)];
}
function addBurst(type, n, spread) {
  for (var i = 0; i < n; i++) { var q = ringPoint(spread); spawn(type, q[0], q[1], rsym() * 0.0004, rsym() * 0.0004); }
}
function add(mode) {
  var d = herbs[sel]; if (!d) return;
  var n = Math.max(1, Math.round((d.count[mode] || 3) * P.amount));
  if (mode === "pinch") addBurst(sel, n, P.spread * 0.35);
  else if (mode === "shake") { shakeLeft += n; shakeType = sel; }
  else if (mode === "pour") { pouring = 1; }
}
function pour(v) { pouring = v ? 1 : 0; if (!pouring) pourAcc = 0; }
function clear() {
  for (var i = 0; i < parts.length; i++) parts[i].alive = 0;
  shakeLeft = 0; pouring = 0; hpDirty = true;
}

// ------------------------------------------------------------------ readback sampling (nearest cell, cached per tick)
var cache = {};
function cell(ix, iy) {
  ix = clamp(ix, 0, NRB - 1); iy = clamp(iy, 0, NRB - 1);
  var key = ix * 100 + iy;
  var c = cache[key];
  if (c) return c;
  var out = [0, 0, P.bh, 0];
  if (rb) {
    var v = rb.getcell(ix, iy);
    if (v && v.length >= 4) out = [v[ORD[0]], v[ORD[1]], v[ORD[2]], v[ORD[3]]];
  }
  cache[key] = out;
  return out;
}
function at(u, v) { return cell(Math.floor(u * NRB), Math.floor(v * NRB)); }
// surface height at (x, y): bilinear between readback cell centres (the readback is 64x64, so nearest-cell sampling steps)
function hbil(u, v) {
  var gx = u * NRB - 0.5, gy = v * NRB - 0.5, ix = Math.floor(gx), iy = Math.floor(gy), fx = gx - ix, fy = gy - iy;
  var a = cell(ix, iy)[2], b = cell(ix + 1, iy)[2], c = cell(ix, iy + 1)[2], e = cell(ix + 1, iy + 1)[2];
  return (a * (1 - fx) + b * fx) * (1 - fy) + (c * (1 - fx) + e * fx) * fy;
}
// the herb rests on a footprint, not a point: centre + four taps on its rim, and the slope across them (h-units per uv)
function surface(x, y, ru) {
  var q = Math.max(ru * 0.9, 0.75 / NRB);
  var c = hbil(x, y), e = hbil(x + q, y), w = hbil(x - q, y), n = hbil(x, y + q), s = hbil(x, y - q);
  return { h: 0.4 * c + 0.15 * (e + w + n + s), gx: (e - w) / (2 * q), gy: (n - s) / (2 * q) };
}
// fluid velocity (cells/frame), surface height (h units), spoon mask, plus ring-based swirl and mask gradient
function field(x, y, ru) {
  var c = at(x, y);
  var dl = Math.max(ru * 1.6, 1.5 / NRB);
  var e = at(x + dl, y), w = at(x - dl, y), n = at(x, y + dl), s = at(x, y - dl);
  var vx = 0.25 * (e[0] + w[0] + n[0] + s[0]);
  var vy = 0.25 * (e[1] + w[1] + n[1] + s[1]);
  var curl = ((e[1] - w[1]) - (n[0] - s[0])) / (2 * dl * P.sim);
  return { vx: vx, vy: vy, h: c[2], spf: c[3], gx: e[3] - w[3], gy: n[3] - s[3], curl: curl, vxc: c[0], vyc: c[1] };
}

// ------------------------------------------------------------------ physics (one tick = one frame)
var GRAV = 0.0016, KZ = 0.07, CZ = 0.22;
function worldXY(x, y) { return [2 * x - 1, 2 * (y + P.yflip * (1 - 2 * y)) - 1]; }
function stepPart(p) {
  var d = herbs[p.type]; if (!d) { p.alive = 0; return; }
  var B = d.behave;
  var rw = d.size * P.sizex;          // world radius
  var ru = rw * 0.5 * Math.max(0.8, d.fp * 0.6);   // uv radius
  var f = field(p.x, p.y, ru);
  var sf = surface(p.x, p.y, ru);
  var zraw = sf.h * P.hscale;         // world z of the liquid surface under the footprint (readback is a few frames old)
  p.zs = (p.zs !== p.zs) ? zraw : p.zs + (zraw - p.zs) * 0.55;       // NaN = just spawned
  var zs = p.zs;
  var zsq = (d.behave === "fly") ? zs : zs - p.dent * 0.9;           // it rests in its own dent
  var zeq = zsq + d.buoyancy * rw;    // where this herb floats
  var zfloor = ZT - P.pdepth + rw * 0.8;
  var dx = p.x - 0.5, dy = p.y - 0.5, r = Math.sqrt(dx * dx + dy * dy), lim = P.R - ru * 1.05;
  var cs, sn, des, sp;

  p.cd -= 1;
  if (B === "fly") {                  // hover above the surface, orbit, now and then dive onto it
    if (p.dive > 0) { p.dive -= 1; zeq = zs + rw * 0.7; }
    else {
      zeq = zs + 0.06 + d.alt * rw + 0.02 * Math.sin(p.ph * 0.4);
      if (p.cd <= 0) { if (rnd() < 0.5) p.dive = 55; p.cd = 160 + rnd() * 260; }
    }
    p.vz += (zeq - p.z) * 0.05 - p.vz * 0.22;
  } else {
    p.vz -= GRAV * P.grav;
    if (p.z < zeq) p.vz += (zeq - p.z) * KZ - p.vz * CZ;
  }
  if (p.z < zs + rw) p.vz *= (B === "fly" ? 1 : 0.90);   // viscous drag once wet
  p.z += p.vz;
  if (B !== "fly") { var zmin = zeq - 0.4 * rw; if (p.z < zmin) { p.z = zmin; if (p.vz < 0) p.vz = 0; } }   // the surface rising cannot swallow it
  if (p.z < zfloor) { p.z = zfloor; if (p.vz < 0) p.vz = 0; }

  var air = clamp((p.z - zs) / (rw * 3 + 0.03), 0, 1);       // 1 = in the air, 0 = on the surface
  var k = clamp(0.14 * P.carry * d.drag * (1 - air), 0, 0.5);
  var tx = f.vx / P.sim, ty = f.vy / P.sim;
  p.vx += (tx - p.vx) * k; p.vy += (ty - p.vy) * k;
  p.vx *= 0.985; p.vy *= 0.985;

  if (B !== "float") {                // ---- self propulsion: steer (wall, spoon, wander) then thrust
    p.hd += rsym() * d.wander;
    if (B === "fly") p.hd += p.circ * 0.5;
    if (r > P.R - 0.16 && r > 0) p.hd += angdiff(Math.atan2(-dy, -dx), p.hd) * 0.07;
    if ((Math.abs(f.gx) + Math.abs(f.gy)) > 0.04 && (B !== "fly" || p.z < zs + rw * 3)) p.hd += angdiff(Math.atan2(-f.gy, -f.gx), p.hd) * 0.22;
    cs = Math.cos(p.hd); sn = Math.sin(p.hd);
    if (B === "swim") {
      var pulse = 0.65 + 0.35 * Math.sin(p.ph);
      var g = 0.07 * (1 - air); p.vx += (cs * d.speed * pulse - p.vx) * g; p.vy += (sn * d.speed * pulse - p.vy) * g;
    } else if (B === "skate") {
      var q = Math.sin(p.ph * 0.5); q = q > 0 ? q * q * 2 : 0.05;
      p.vx += (cs * d.speed * q - p.vx) * 0.09 * (1 - air); p.vy += (sn * d.speed * q - p.vy) * 0.09 * (1 - air);
    } else if (B === "hop") {
      if (p.cd <= 0 && air < 0.25) {
        p.hd += rsym() * 1.1; cs = Math.cos(p.hd); sn = Math.sin(p.hd);
        p.vz = d.hop * (0.8 + 0.4 * rnd()); p.vx += cs * d.speed; p.vy += sn * d.speed;
        p.cd = 40 + rnd() * 80;
      }
    } else if (B === "fly") {
      var cr = 1.0; p.vx += (cs * d.speed * cr - p.vx) * 0.06; p.vy += (sn * d.speed * cr - p.vy) * 0.06;
    }
  }

  if (f.spf > 0.35 && (B !== "fly" || p.z < zs + rw * 2)) {      // the spoon: ride its velocity and get shoved out of the blade
    p.vx = f.vxc / P.sim; p.vy = f.vyc / P.sim;
    p.x -= f.gx * (ru + 0.012) * 0.8; p.y -= f.gy * (ru + 0.012) * 0.8;
  }
  var vm = 0.02; sp = Math.sqrt(p.vx * p.vx + p.vy * p.vy);
  if (sp > vm) { p.vx *= vm / sp; p.vy *= vm / sp; }
  p.x += p.vx; p.y += p.vy;

  dx = p.x - 0.5; dy = p.y - 0.5; r = Math.sqrt(dx * dx + dy * dy);
  if (r > lim && r > 0) {            // iron wall
    var nx = dx / r, ny = dy / r;
    p.x = 0.5 + nx * lim; p.y = 0.5 + ny * lim;
    var vn = p.vx * nx + p.vy * ny;
    if (vn > 0) { p.vx -= 1.3 * vn * nx; p.vy -= 1.3 * vn * ny; }
    if (B !== "float") p.hd += angdiff(Math.atan2(-dy, -dx), p.hd) * 0.4;
  }
  // the dent it presses into the surface (with a raised rim, drawn by the GPU), and the tilt it takes from the slope
  var rwm = rw * Math.pow(1 - p.melt, 0.7);
  var wg = clamp(1 - Math.abs(p.z - zs) / (rwm * 1.5 + 0.02), 0, 1);
  p.dent += (P.dent * rwm * (0.30 + 0.35 * (1 - clamp(d.buoyancy, 0, 1))) * wg - p.dent) * 0.25;
  var swx = P.hscale * sf.gx * 0.5, swy = P.hscale * sf.gy * 0.5 * (P.yflip ? -1 : 1);   // surface slope in world x / y
  p.sx += (swx - p.sx) * 0.3; p.sy += (swy - p.sy) * 0.3;
  var sm = Math.sqrt(p.sx * p.sx + p.sy * p.sy);
  if (sm > 1e-5) {
    p.tg = Math.min(35, Math.atan(sm) * R2D * P.tilt * clamp(1 - air, 0, 1)); p.tax = p.sy / sm; p.tay = -p.sx / sm;   // axis = z x normal
  } else p.tg = 0;
  // melting: anything touching the liquid shrinks, sinks a little and dissolves into the substance below it
  p.em = 0;
  if (P.melt > 0.5 && d.melts) {
    var wet = clamp(1 - (p.z - zs - rw * 0.15) / (rw * 1.3 + 0.01), 0, 1);
    if (wet > 0.02) {
      var dm = wet / (Math.max(0.5, P.meltsec * d.meltsec) * 60.0);
      dm = Math.min(dm, 1 - p.melt);
      p.melt += dm;
      p.em = P.meltamt * dm * 2.0 * Math.pow(rw / 0.04, 2);      // thickness added at the herb's centre this frame (the pass spreads it over its footprint)
      p.mslot = meltSlot(d);
      if (p.melt >= 0.995) { p.alive = 0; p.em = 0; hpDirty = true; return; }
    }
  }
  // orientation
  if (B === "float") {               // tumble in the air, settle on the surface, swirl with the flow
    p.pitch += p.tp * air; p.roll += p.tr * air;
    p.pitch += (d.lay - p.pitch) * 0.12 * (1 - air);
    p.roll += (0 - p.roll) * 0.12 * (1 - air);
    p.yaw += clamp(f.curl * 28.6 * d.spin, -6, 6) * (1 - air);
    p.pitch = p.pitch % 360; p.roll = p.roll % 360;
    p.act = 0;
  } else {                           // creatures face their heading, nose follows the vertical motion
    p.yaw = p.hd * R2D;
    p.pitch += (d.lay - p.pitch) * 0.2;
    p.roll += (clamp(-p.vz * 900, -30, 30) - p.roll) * 0.2;
    var spd = Math.sqrt(p.vx * p.vx + p.vy * p.vy) / Math.max(d.speed, 1e-4);
    var a = (B === "hop") ? (air > 0.15 ? 1 : 0.15) : (B === "fly" ? 1 : clamp(0.25 + 0.75 * spd, 0, 1));
    p.act += (a - p.act) * 0.15;
  }
  p.ph += d.beat * (0.25 + 0.75 * p.act);
}
function separate() {                // soft herb-herb spacing
  var i, j, a, b, da, db, dx, dy, d2, rr, d, push;
  for (i = 0; i < parts.length; i++) {
    a = parts[i]; if (!a.alive) continue; da = herbs[a.type]; if (!da) continue;
    for (j = i + 1; j < parts.length; j++) {
      b = parts[j]; if (!b.alive) continue; db = herbs[b.type]; if (!db) continue;
      dx = b.x - a.x; dy = b.y - a.y; d2 = dx * dx + dy * dy;
      rr = (da.size + db.size) * P.sizex * 0.5 * 0.85;
      if (d2 < rr * rr && d2 > 1e-10 && Math.abs(a.z - b.z) < (da.size + db.size) * P.sizex) {
        d = Math.sqrt(d2); push = (rr - d) * 0.22;
        a.x -= dx / d * push; a.y -= dy / d * push; b.x += dx / d * push; b.y += dy / d * push;
      }
    }
  }
}

// ------------------------------------------------------------------ GL instances (one jit.gl object per part)
// jit.gl.model does not search subfolders ("can't find models\\x.obj"), so hand it an absolute path next to the patcher
var modelCache = {};
function modelFile(rel) {
  if (modelCache[rel]) return modelCache[rel];
  var dir = dirOfPatcher().replace(/\\/g, "/"), r = String(rel).replace(/\\/g, "/");
  var base = r.substring(r.lastIndexOf("/") + 1);
  var cands = dir ? [dir + r, dir + base] : [r, base], i, f, hit = null;   // never a bare relative path when the patcher folder is known
  for (i = 0; i < cands.length && !hit; i++) {
    try { f = new File(cands[i], "read"); if (f && f.isopen) { hit = cands[i]; f.close(); } } catch (e) {}
  }
  if (!hit) { hit = dir + r; post("herbs: model not found: " + rel + " (looked in " + dir + ")\n"); }
  modelCache[rel] = hit;
  return hit;
}
function glKind(d) { return d.id + "#" + d.parts.length + (d.model ? ":" + d.model : ""); }
function killObjs(p) { for (var i = 0; i < p.objs.length; i++) { try { this.patcher.remove(p.objs[i].o); } catch (e) {} } p.objs = []; p.kind = ""; p.shown = 0; }
function mkGl(part, d, x, y) {
  var o = null;
  try {
    if (d.model) o = this.patcher.newdefault(x, y, "jit.gl.model", CTX, "@file", modelFile(d.model), "@lighting_enable", 1, "@smooth_shading", 1, "@enable", 0);
    else o = this.patcher.newdefault(x, y, "jit.gl.gridshape", CTX, "@shape", part.s, "@dim", 14, 14, "@lighting_enable", 1, "@smooth_shading", 1, "@enable", 0);
  } catch (e) { say("could not create GL object: " + e); }
  return o;
}
function partColor(part, d) { return part.c || d.color; }
function ensureObjs(p) {
  var d = herbs[p.type]; if (!d) return false;
  var kind = glKind(d), i, o, c, ix = parts.indexOf(p);
  if (p.objs.length && p.kind !== kind) killObjs(p);
  if (!p.objs.length) {
    for (i = 0; i < d.parts.length; i++) {
      o = mkGl(d.parts[i], d, 30 + (ix % 12) * 20, 400 + Math.floor(ix / 12) * 24);
      if (!o) { killObjs(p); return false; }
      if (!d.model) { c = partColor(d.parts[i], d); o.message("color", c[0], c[1], c[2], 1); }   // OBJ models keep their own texture
      p.objs.push({ o: o, sr: -1 });
    }
    p.kind = kind; p.shown = 0;
  }
  return true;
}
// place all parts of a creature: position (wx wy wz), particle orientation quaternion qp, beat phase ph, activity act, radius r
function placeParts(objs, d, wx, wy, wz, qp, ph, act, r) {
  var i, q, e, o, lat, tilt, ow, arm, qb, qo, cen, qw, aa, arg, amp, sc;
  for (i = 0; i < objs.length && i < d.parts.length; i++) {
    q = d.parts[i]; e = objs[i]; o = q.o; lat = 0; tilt = 0; arm = q.arm;
    qb = qeuler(q.r[0], q.r[1], q.r[2]);
    if (q.wave) {
      amp = q.wave.amp * (0.3 + 0.7 * act);
      arg = ph * q.wave.f - q.wave.k * o[0] + q.wave.ph;
      lat = amp * Math.sin(arg);
      tilt = Math.atan(-amp * q.wave.k * Math.cos(arg)) * R2D;
      if (q.wave.ax === "y") qb = qmul(qaxis(tilt, 0, 0, 1), qb); else qb = qmul(qaxis(-tilt, 0, 1, 0), qb);
    }
    if (q.osc) {
      qo = qaxis(q.osc.amp * Math.sin(ph * q.osc.f + q.osc.ph) * (0.2 + 0.8 * act), q.osc.a[0], q.osc.a[1], q.osc.a[2]);
      arm = qrot(qo, arm); qb = qmul(qo, qb);
    }
    ow = [o[0] + arm[0], o[1] + arm[1] + (q.wave && q.wave.ax === "y" ? lat : 0), o[2] + arm[2] + (q.wave && q.wave.ax === "z" ? lat : 0)];
    cen = qrot(qp, [ow[0] * r, ow[1] * r, ow[2] * r]);
    aa = qaa(qmul(qp, qb));
    e.o.message("position", wx + cen[0], wy + cen[1], wz + cen[2]);
    e.o.message("rotate", aa[0], aa[1], aa[2], aa[3]);
    if (e.sr !== r) { e.sr = r; e.o.message("scale", r * q.k[0], r * q.k[1], r * q.k[2]); }
  }
}
function pushGl(p) {
  var d = herbs[p.type], i;
  if (!p.alive || !d) { if (p.objs.length && p.shown) { for (i = 0; i < p.objs.length; i++) p.objs[i].o.message("enable", 0); p.shown = 0; } return; }
  if (!ensureObjs(p)) return;
  var w = worldXY(p.x, p.y), rw = d.size * P.sizex * Math.pow(1 - p.melt, 0.7);
  if (!p.shown) { for (i = 0; i < p.objs.length; i++) p.objs[i].o.message("enable", 1); p.shown = 1; }
  var yaw = P.yflip ? -p.yaw : p.yaw;
  var qp = qeuler(p.pitch, p.roll, yaw);
  if (p.tg > 0.3) qp = qmul(qaxis(p.tg, p.tax, p.tay, 0), qp);        // lean with the surface
  placeParts(p.objs, d, w[0], w[1], p.z - p.melt * d.size * P.sizex * 0.4, qp, p.ph, p.act, rw);
}

// ------------------------------------------------------------------ HP table for the GPU (NH x 4 texels, planes are texture channels)
function setTex(x, y, a, b, c, dd) {
  var v = [a, b, c, dd];
  for (var ch = 0; ch < 4; ch++) hp.setplane2d(x, y, ORD[ch], v[ch]);
}
function writeHP() {
  if (!hp) { try { hp = new JitterMatrix("cd_hp"); } catch (e) { return; } }
  var i, p, d, r, rad, amp, vis;
  for (i = 0; i < NH; i++) {
    p = parts[i]; d = herbs[p.type];
    if (!p.alive || !d) { setTex(i, 0, 0.5, 0.5, 0.001, 0); setTex(i, 1, 0, 0, 0, 0); setTex(i, 2, 0, 0, 0, 0); setTex(i, 3, 0, 0, 0, 0); continue; }
    r = d.size * P.sizex * Math.pow(1 - p.melt, 0.7);
    rad = r * 0.5 * d.fp;
    amp = d.bump * r * 4.0 * clamp(0.5 + 0.5 * d.buoyancy, 0.2, 1.0);
    vis = clamp(1.2 - Math.max(0, (herbsSurfaceZ(p) - p.z)) / (r * 2 + 0.02), 0, 1);
    vis *= clamp(1 - (p.z - herbsSurfaceZ(p) - r * 1.5) / 0.10, 0, 1);      // flyers high above the liquid cast nothing on it
    setTex(i, 0, p.x, p.y, rad, vis);
    setTex(i, 1, d.color[0], d.color[1], d.color[2], p.mslot);     // w = substance slot that melting feeds
    setTex(i, 2, amp, d.occlusion * P.occl, d.stain * P.stain, p.em);   // w = melt emission this frame
    setTex(i, 3, p.vx * P.sim, p.vy * P.sim, 1, -p.dent / Math.max(P.hscale, 0.01));   // w = dent depth in h units (negative = down)       // cells/frame: used as the herb's solid velocity
  }
}
function writeHE() {
  if (!he) { try { he = new JitterMatrix("cd_he"); } catch (e) { return; } }
  var i, p, d, fx, z;
  function put(x, y, a, b, c, dd) { var v = [a, b, c, dd]; for (var ch = 0; ch < 4; ch++) he.setplane2d(x, y, ORD[ch], v[ch]); }
  for (i = 0; i < NH; i++) {
    p = parts[i]; d = herbs[p.type]; fx = d && d.fx;
    if (!p.alive || !fx) { put(i, 0, 0, 0, 0, 0); put(i, 1, 0, 0, 0, 0); put(i, 2, 0, 0, 0, 1); continue; }
    put(i, 0, fx.mix, fx.sharp, fx.visc, fx.shear);
    put(i, 1, fx.swirl, fx.radial, fx.heat, fx.yield);
    put(i, 2, fx.aniso, fx.angle, fx.react, fx.rmul);
  }
}
function herbsSurfaceZ(p) { return (p.zs !== p.zs) ? at(p.x, p.y)[2] * P.hscale : p.zs; }

// ------------------------------------------------------------------ shelf (3D) + presentation rack
function clearShelf() {
  var i, j, e;
  for (i = 0; i < shelfObjs.length; i++) {
    e = shelfObjs[i];
    try { if (e.o) this.patcher.remove(e.o); } catch (er) {}
    if (e.objs) for (j = 0; j < e.objs.length; j++) { try { this.patcher.remove(e.objs[j].o); } catch (er2) {} }
  }
  shelfObjs = [];
}
// ---- the rack is a ring around the cauldron; the 12 slots of the page sit on the arc nearest the camera
var SZB = 0.10;                                   // ring board height (just under the pot rim)
var NSEG = 40, shelfR = 1.4, shelfBuiltR = -1;
function ringRadius() { return 2 * P.R + 0.45; }
function camTheta() {                             // direction (deg, from +x, counter-clockwise from above) from the pot to the camera
  var a = P.shelffollow ? P.camaz * D2R : 0;
  return Math.atan2(-Math.cos(a), Math.sin(a)) * R2D;
}
function slotAngle(i) { return camTheta() + (i - (MAXSLOTS - 1) * 0.5) * (P.shelfspan / (MAXSLOTS - 1)); }
function slotPos(i) { var t = slotAngle(i) * D2R; return [shelfR * Math.cos(t), shelfR * Math.sin(t), t * R2D]; }
function npages() { return Math.max(1, Math.ceil(herbs.length / MAXSLOTS)); }
function pageCount() { return Math.max(0, Math.min(MAXSLOTS, herbs.length - page * MAXSLOTS)); }
function buildShelf() {
  clearShelf();
  shelfR = ringRadius(); shelfBuiltR = shelfR;
  var n = pageCount(), i, j, o, d, e, c, a, seg = shelfR * Math.sin(Math.PI / NSEG) * 1.12;
  for (i = 0; i < NSEG; i++) {                    // the ring: short boards laid end to end
    a = i * 360 / NSEG;
    o = this.patcher.newdefault(30 + (i % 20) * 14, 520 + Math.floor(i / 20) * 20, "jit.gl.gridshape", CTX, "@shape", "cube", "@lighting_enable", 1, "@color", 0.26, 0.17, 0.11, 1, "@enable", P.shelf);
    o.message("position", shelfR * Math.cos(a * D2R), shelfR * Math.sin(a * D2R), SZB);
    o.message("scale", seg, 0.14, 0.012);
    o.message("rotate", a + 90, 0, 0, 1);
    shelfObjs.push({ o: o, role: "board", i: -1 });
  }
  if (n === 0) return;
  for (i = 0; i < n; i++) {
    d = herbs[page * MAXSLOTS + i];
    o = this.patcher.newdefault(30 + i * 20, 550, "jit.gl.gridshape", CTX, "@shape", "cylinder", "@dim", 16, 4, "@lighting_enable", 1, "@color", 0.55, 0.62, 0.66, 1, "@enable", P.shelf);
    o.message("scale", 0.1, 0.1, 0.06);
    shelfObjs.push({ o: o, role: "jar", i: i });
    e = { objs: [], role: "herb", i: i };
    for (j = 0; j < d.parts.length; j++) {
      var h = null;
      try {
        if (d.model) h = this.patcher.newdefault(30 + i * 20, 580, "jit.gl.model", CTX, "@file", modelFile(d.model), "@lighting_enable", 1, "@enable", P.shelf);
        else h = this.patcher.newdefault(30 + i * 20, 580, "jit.gl.gridshape", CTX, "@shape", d.parts[j].s, "@dim", 12, 12, "@lighting_enable", 1, "@enable", P.shelf);
      } catch (er) { h = null; }
      if (!h) break;
      if (!d.model) { c = partColor(d.parts[j], d); h.message("color", c[0], c[1], c[2], 1); }
      e.objs.push({ o: h, sr: -1 });
    }
    if (e.objs.length) shelfObjs.push(e);
  }
  var mk = this.patcher.newdefault(30, 610, "jit.gl.gridshape", CTX, "@shape", "torus", "@dim", 16, 16, "@lighting_enable", 0, "@color", 1, 0.85, 0.3, 1, "@enable", P.shelf * P.markers);
  shelfObjs.push({ o: mk, role: "marker", i: -1 });
}
function shelfRadius(d) { return Math.min(1.4 * d.size, d.multi ? 0.05 : 0.06); }
function animateShelf() {
  if (shelfBuiltR >= 0 && Math.abs(ringRadius() - shelfBuiltR) > 0.002) { buildShelf(); }
  var i, e, d, bob, w, on, qp, ph, sp, rs, yaw;
  for (i = 0; i < shelfObjs.length; i++) {
    e = shelfObjs[i];
    if (e.role === "herb") {
      d = herbs[page * MAXSLOTS + e.i]; sp = slotPos(e.i); on = (page * MAXSLOTS + e.i === sel); rs = shelfRadius(d);
      bob = on ? 0.03 + 0.012 * Math.sin(clock * 0.1) : 0;
      yaw = on ? clock * 2.0 : sp[2];             // the chosen item turns; the rest face the camera side
      qp = qeuler(0, 0, yaw);
      ph = on ? clock * d.beat : 1.0;
      placeParts(e.objs, d, sp[0], sp[1], SZB + 0.012 + 0.12 + rs + bob, qp, ph, on ? 1 : 0.0, rs);
    } else if (e.role === "jar") {
      sp = slotPos(e.i); on = (page * MAXSLOTS + e.i === sel);
      e.o.message("position", sp[0], sp[1], SZB + 0.012 + 0.06);
      e.o.message("color", on ? 0.95 : 0.55, on ? 0.85 : 0.62, on ? 0.45 : 0.66, 1);
    } else if (e.role === "marker") {
      w = worldXY(P.dropx, P.dropy);
      e.o.message("position", w[0], w[1], worldZTop());
      e.o.message("scale", 0.05 + P.spread, 0.05 + P.spread, 0.01);
    }
  }
}
function setShelfEnable() {
  var i, j, e;
  for (i = 0; i < shelfObjs.length; i++) {
    e = shelfObjs[i];
    if (e.objs) { for (j = 0; j < e.objs.length; j++) e.objs[j].o.message("enable", P.shelf); }
    else e.o.message("enable", e.role === "marker" ? P.shelf * P.markers : P.shelf);
  }
}
function uiName(n) { try { return this.patcher.getnamed(n); } catch (e) { return null; } }
function refreshUI() {
  var i, b, d, g;
  for (i = 0; i < MAXSLOTS; i++) {
    b = uiName("herb_lbl_" + i); if (!b) continue;
    g = page * MAXSLOTS + i; d = herbs[g];
    if (d) {
      b.message("set", d.label);
      var on = (g === sel), c = d.color;
      b.message("bgcolor", clamp(c[0] * 0.6 + (on ? 0.4 : 0.2), 0, 1), clamp(c[1] * 0.6 + (on ? 0.4 : 0.2), 0, 1), clamp(c[2] * 0.6 + (on ? 0.4 : 0.2), 0, 1), 1);
      b.message("textcolor", 0.05, 0.05, 0.08, 1);
    } else { b.message("set", ""); b.message("bgcolor", 0.82, 0.83, 0.86, 1); }
  }
  var m = uiName("herb_menu");
  if (m) { m.message("clear"); for (i = 0; i < herbs.length; i++) m.message("append", (herbs[i].cat ? herbs[i].cat.substring(0, 10) + " / " : "") + herbs[i].label); m.message("set", sel); }
  var sl = uiName("herb_sel");
  if (sl && herbs[sel]) { var q = herbs[sel]; sl.message("set", "selected: " + q.label + " (" + (q.multi ? q.parts.length + " parts, " + q.behave : (q.model ? "model" : q.shape)) + ")   " + (q.fx ? q.fx.text : "")); }
  var pg = uiName("herb_page");
  if (pg) { var f0 = herbs[page * MAXSLOTS]; pg.message("set", "page " + (page + 1) + "/" + npages() + (f0 && f0.cat ? "  -  " + f0.cat : "") + "   (" + herbs.length + " items)"); }
}

// ------------------------------------------------------------------ message API
function loadbang() {            // wait for the jit.world / render context to exist before creating GL objects
  if (typeof Task !== "undefined") { var t = new Task(function () { read(jsonName); }, this); t.schedule(1200); }
  else read(jsonName);
}
function read(name) {
  if (name) jsonName = String(name);
  if (!parts.length) initParts();
  if (!searchAndLoad(jsonName)) { say("could not find a list in " + jsonName + ", using 3 built-in herbs"); builtin(); }
  if (sel >= herbs.length) sel = 0;
  if (page >= npages()) page = 0;
  buildShelf(); refreshUI();
}
function reload() { read(jsonName); }
function select(i) { i = page * MAXSLOTS + Math.floor(+i); if (i >= 0 && i < herbs.length) { sel = i; refreshUI(); } }     // slot on the current page
function selectg(i) { i = Math.floor(+i); if (i >= 0 && i < herbs.length) { sel = i; setpage(Math.floor(i / MAXSLOTS)); } }     // global index
function setpage(n) {
  n = clamp(Math.floor(+n), 0, npages() - 1);
  if (n === page && shelfObjs.length) { refreshUI(); return; }
  page = n; buildShelf(); refreshUI();
}
function nextpage() { setpage((page + 1) % npages()); }
function prevpage() { setpage((page + npages() - 1) % npages()); }
function param(name, v) {
  if (name === "sim" || P[name] !== undefined) { P[name] = +v; }
  if (name === "shelf" || name === "markers") setShelfEnable();
  if (name === "fxseed" && herbs.length) { P.fxseed = Math.floor(P.fxseed); genFx(); refreshUI(); }
}
function planes(m) { ORD = (String(m) === "rgba") ? [0, 1, 2, 3] : [1, 2, 3, 0]; }
function shelf(v) { P.shelf = v ? 1 : 0; setShelfEnable(); }
function jit_matrix(name) {
  if (!rb || rb.name !== name) { try { rb = new JitterMatrix(name); } catch (e) { rb = null; } }
}
function anything() {
  var a = arrayfromargs(messagename, arguments);
  if (a[0] === "add") add(String(a[1]));
}

// ------------------------------------------------------------------ the frame tick
function bang() {
  clock++;
  if (!parts.length) initParts();
  cache = {};
  if (shakeLeft > 0) {                         // a shake = a burst spread over ~14 frames
    var per = Math.max(1, Math.ceil(shakeLeft / 12)), m = Math.min(per, shakeLeft);
    addBurst(shakeType, m, P.spread); shakeLeft -= m;
  }
  if (pouring && herbs[sel]) {                 // a pour = a steady narrow stream
    pourAcc += (herbs[sel].count.pour * P.amount) / 60.0;
    while (pourAcc >= 1) { pourAcc -= 1; addBurst(sel, 1, P.spread * 0.25); }
  }
  var i;
  for (i = 0; i < NH; i++) if (parts[i].alive) stepPart(parts[i]);
  separate();
  for (i = 0; i < NH; i++) pushGl(parts[i]);
  animateShelf();
  writeHP();
  writeHE();
  outlet(0, "bang");
}

// exposed for tests
function _state() { return { parts: parts, herbs: herbs, P: P, sel: sel }; }
function _setrb(fn) { rb = { name: "test", getcell: fn }; }
