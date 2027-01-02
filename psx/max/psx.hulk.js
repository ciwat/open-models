// psx.hulk.js : the creature of psx_hulk.maxpat, in [v8 psx.hulk.js]. Its body is the first 16 notes of psx.ruin.js 32, the city it wrecks the other 16.
// Ruin does what it always does: every part is a bundle that is heard, cracks, gives way and mends. This script only says where each part is,
// what hits it, and what the creature can still do with what is left of it. docs/hulk.md explains the rules.
//
// in:  bang (each frame, before psx.ruin.js), view ... (psx.scenes.js), keydown / keyup, steer f r up run saddle (psx.walk.js: reins),
//      part / fell / touch / ready (psx.ruin.js outlet 14)
//      side_to hunter|hulk, swap, again, power slam|volley|grab|warp, smash <part>
//      visit town|yard|works|park, freeze 0|1, safe 0|1, stats: for trying things out
//      from psx.cauldron.js: brewed <gravity> <pace>, beast ..., pot x y z | off, cue ..., potsays ...
//      cry call|roar|pain|death|grunt = its voice, set drone|scrape|cryvolume 0..1
// out: 0 psx.ruin.js   1 psx.walk.js   2 mesh: cars, shards, hunters   3 mesh: the display   4 text   5 gen~ psx_hulkdsp: what its joints do to each other, and its cry   6 psx.cauldron.js
autowatch = 1;
inlets = 1;
outlets = 7;

// ---------- the numbers to play with ----------
const params = {
    speed: 4.4,         // metres a second on two good legs
    turn: 62,           // degrees a second
    heal: 0.14,         // Repair of its parts while all three crystals live
    crystalheal: 0.05,  // and of a crystal that is only cracked. One that has broken stays broken
    reach: 17,          // how far a hunter's line goes
    reload: 0.6,        // seconds between a hunter's blows
    hunters: 4,         // how many come for you when you are the creature
    drone: 0.7,         // friction: stone that sticks and slips in its joints as they move
    scrape: 0.5,        // and the rough faces rubbing while they slip
    cryvolume: 0.8,
    temper: 1           // how soon and how often it uses its powers on you
};
const BODY = ["thighL", "shinL", "thighR", "shinR", "pelvis", "chest", "armL", "fistL", "armR", "fistR", "glassL", "glassR", "glassB", "crysL", "crysR", "crown"], BONES = BODY.length;
const at_ = {}; BODY.forEach((k, i) => { at_[k] = i; });
const CRYSTALS = [13, 14, 15], GLASS = [10, 11, 12], THIGH = 2.5, SHIN = 2.6, UPPER = 2.4, FORE = 2.9;
const HANGS = { thighL: ["shinL"], thighR: ["shinR"], armL: ["fistL"], armR: ["fistR"] };       // what falls off with what
const WAIT = { slam: 5, volley: 6, grab: 2, warp: 18 };

// ---------- small mathematics ----------
const PI = Math.PI, clamp = (v, a, b) => Math.min(Math.max(v, a), b), mix = (a, b, k) => a + (b - a) * k, ease = (s, dt) => 1 - Math.exp(-dt / s), smooth = (k) => { k = clamp(k, 0, 1); return k * k * (3 - 2 * k); };
const add = (a, b, k) => [a[0] + b[0] * (k === undefined ? 1 : k), a[1] + b[1] * (k === undefined ? 1 : k), a[2] + b[2] * (k === undefined ? 1 : k)], sub = (a, b) => [a[0] - b[0], a[1] - b[1], a[2] - b[2]];
const dot = (a, b) => a[0] * b[0] + a[1] * b[1] + a[2] * b[2], cross = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]];
const unit = (a) => { const l = Math.hypot(a[0], a[1], a[2]) || 1; return [a[0] / l, a[1] / l, a[2] / l]; }, flat = (a, b) => Math.hypot(a[0] - b[0], a[2] - b[2]), blend = (a, b, k) => a.map((v, i) => v + (b[i] - v) * k);
const wrap = (d) => (((d % 360) + 540) % 360) - 180;
function qmul(a, b) { return [a[3] * b[0] + a[0] * b[3] + a[1] * b[2] - a[2] * b[1], a[3] * b[1] - a[0] * b[2] + a[1] * b[3] + a[2] * b[0], a[3] * b[2] + a[0] * b[1] - a[1] * b[0] + a[2] * b[3], a[3] * b[3] - a[0] * b[0] - a[1] * b[1] - a[2] * b[2]]; }
function about(axis, angle) { const s = Math.sin(angle / 2), u = unit(axis); return [u[0] * s, u[1] * s, u[2] * s, Math.cos(angle / 2)]; }
function spin(q, v) { const t = cross(q, v).map((x) => 2 * x), c = cross(q, t); return [v[0] + q[3] * t[0] + c[0], v[1] + q[3] * t[1] + c[1], v[2] + q[3] * t[2] + c[2]]; }
function nlerp(a, b, k) { const s = a[0] * b[0] + a[1] * b[1] + a[2] * b[2] + a[3] * b[3] < 0 ? -1 : 1, q = a.map((v, i) => v * (1 - k) + b[i] * s * k), l = Math.hypot(...q) || 1; return q.map((v) => v / l); }
function standing(up, ahead) {                                    // the turn that puts local y along `up`, with local z as near to `ahead` as it can be
    const y = unit(up); let x = cross(y, ahead); if (Math.hypot(...x) < 1e-3) x = cross(y, [0.3, 0.1, 1]); x = unit(x); const z = cross(x, y), t = x[0] + y[1] + z[2];
    let q;
    if (t > 0) { const s = Math.sqrt(t + 1) * 2; q = [(y[2] - z[1]) / s, (z[0] - x[2]) / s, (x[1] - y[0]) / s, s / 4]; }
    else if (x[0] > y[1] && x[0] > z[2]) { const s = Math.sqrt(1 + x[0] - y[1] - z[2]) * 2; q = [s / 4, (y[0] + x[1]) / s, (z[0] + x[2]) / s, (y[2] - z[1]) / s]; }
    else if (y[1] > z[2]) { const s = Math.sqrt(1 + y[1] - x[0] - z[2]) * 2; q = [(y[0] + x[1]) / s, s / 4, (z[1] + y[2]) / s, (z[0] - x[2]) / s]; }
    else { const s = Math.sqrt(1 + z[2] - x[0] - y[1]) * 2; q = [(z[0] + x[2]) / s, (z[1] + y[2]) / s, s / 4, (x[1] - y[0]) / s]; }
    return q;
}
function joint(a, b, la, lb, way) {                               // where the knee is between a and b
    const d = sub(b, a), l = clamp(Math.hypot(...d), 0.3, (la + lb) * 0.999), u = unit(d), c = clamp((la * la + l * l - lb * lb) / (2 * la * l), -1, 1), w = unit(add(way, u, -dot(way, u)));
    return add(add(a, u, la * c), w, la * Math.sqrt(1 - c * c));
}

// ---------- state ----------
let notes = [], map = null, side = "hunter", clock = 0, last = 0, parts = [], city = [], cars = [], shots = [], rings = [], crew = [], lines = [], doom = [], clawed = {};
let eye = [0, 1.65, 0], look = [0, 0, -1], rights = [1, 0, 0], reins = { f: 0, r: 0, run: 0 }, me = { pips: 5, hurt: 0, back: 0, safe: 3, ready: 0 }, news = "", newsleft = 0, done = "", drawn = "", hudat = 0, pane = null, mesh = null, healed = {}, held = {};
let h = null;                                                     // the creature: where it is and what it is doing
function fresh() {
    const s = map.start;
    h = { pos: [s[0], 0, s[1]], yaw: s[2], v: 0, w: 0, hip: 4.6, pitch: 0.1, roll: 0, beat: 0, phase: 0, feet: [null, null], act: null, wait: { slam: 2, volley: 3, grab: 1, warp: 8 }, warp: 0, load: null, anger: 0, goal: null, route: null, routed: -9, think: 0, punch: 0, arm: 0, stuck: 0, hard: 1, q: [0, 0, 0, 1] };
    parts = BODY.map((name) => ({ name, health: 1, load: 0, off: false, on: 1, pos: [0, 0, 0], q: [0, 0, 0, 1], vy: 0, from: null }));
    for (const s of [0, 1]) h.feet[s] = { at: add(h.pos, leftward(), s ? -1.1 : 1.1), from: null, to: null, k: 1 };
}
const ahead = () => [-Math.sin(h.yaw * PI / 180), 0, -Math.cos(h.yaw * PI / 180)], leftward = () => { const f = ahead(); return [f[2], 0, -f[0]]; };
const good = (k) => { const p = parts[typeof k === "string" ? at_[k] : k]; return !p.off && p.on >= 1 && p.health > 0 ? p.health : 0; };
const hearts = () => CRYSTALS.reduce((a, i) => a + (good(i) > 0 ? 1 : 0), 0);
const leg = (s) => Math.min(good(s ? "thighR" : "thighL"), good(s ? "shinR" : "shinL")), hand = (s) => Math.min(good(s ? "armR" : "armL"), good(s ? "fistR" : "fistL"));
function able() {                                                 // what is left of it, as numbers the rest of the script goes by
    const a = leg(0), b = leg(1), hip = good("pelvis"), legs = hip > 0 ? (a > 0 ? 1 : 0) + (b > 0 ? 1 : 0) : 0, arms = [0, 1].filter((s) => hand(s) > 0).length, worn = (v) => 0.45 + 0.55 * v;
    const pace = legs === 2 ? worn((a + b) / 2) * worn(hip) : legs === 1 ? 0.36 * worn(a + b) : arms ? 0.1 + 0.08 * arms : 0;
    return { legs, arms, pace, height: legs === 2 ? 4.6 : legs === 1 ? 3.7 : 1.5, slam: arms, volley: GLASS.filter((i) => good(i) > 0.25).length, grab: [0, 1].filter((s) => good(s ? "armR" : "armL") > 0).length, warp: hearts() };
}

// ---------- the cauldron ----------
// What is in the pot changes this world too. Yours stands at knee height and the creature wants it gone; when you are the creature, your pot is your size.
const PLAIN = { g: 1, walk: 1, pace: 1, time: 1, hits: 1, heal: 1, sight: 1, bare: 0, streaks: 0, strength: 0 }, INGREDIENTS = [];
let B = Object.assign({}, PLAIN), vat = null, fading = 0, pottext = "", potleft = 0, aired = {}, pouring = -1, calm = 0, immune = 0;
function brewed(g, p) { B.g = g; B.walk = p; }
function beast(...v) { ["pace", "time", "hits", "heal", "sight", "bare", "streaks", "strength"].forEach((k, i) => { B[k] = v[i]; }); }
function cue() {}
function potsays(...v) { let s = v.join(" "); if (side === "hulk") s = s.replace("V tips it out", "Space kicks it over"); if (s !== pottext) { pottext = s; drawn = ""; } potleft = 5; }
function pot(x, y, z) {
    if (typeof x !== "number") { if (vat && B.strength > 0.02) fading = 1; vat = null; drawn = ""; return; }
    vat = { pos: [x, 0, z], size: vatsize }; if (fading) { fading = 0; outlet(6, "strength", 1); } drawn = "";
}
let vatsize = 1;
function cauldronkey(k, c) {
    if (k === "b") {
        if (side === "hunter") { vatsize = 1; outlet(6, "keydown", c); return; }
        if (vat && vat.size > 2) { outlet(6, "away"); return; } if (vat) outlet(6, "away");
        for (const turn of [-42, 42, -70, 70, 0, 110, -110, 180]) { const a = (h.yaw + turn) * PI / 180, q = [h.pos[0] - Math.sin(a) * 8, 0, h.pos[2] - Math.cos(a) * 8]; if (clear(h.pos, q, 2.3) && Math.abs(q[0]) < map.edge && Math.abs(q[2]) < map.edge && city.every((t) => t.down || gap(t, q) > 2.4)) { vatsize = 4.5; outlet(6, "pot", q[0], 0, q[2], vatsize); return; } }
        say("No room for the cauldron here."); return;
    }
    if (vat) { const m = INGREDIENTS[(Number(k) + 9) % 10]; pouring = (Number(k) + 9) % 10; if (m && m.hulk) say(m.name[0].toUpperCase() + m.name.slice(1) + ". " + ((w) => w[0].toUpperCase() + w.slice(1))(side === "hulk" && m.hulk.as_it || m.hulk.says) + "."); }
    outlet(6, "keydown", c);
}
function spill(how) {                                             // the brew goes with it
    if (!vat) return; const q = vat.pos.slice(), big = vat.size, k = INGREDIENTS[pouring] || { color: [0.5, 0.4, 0.3] }; q[1] = 0.5 * big;
    burst(q, 16, k.color, 3 + big); outlet(0, "hurl", "steel", 0.35 * Math.min(big, 2), q[0], q[1], q[2], 1, 2, 1); outlet(6, "tip"); outlet(6, "away"); fading = 0; outlet(6, "strength", 1); vat = null; say(how);
}
function airs(dt) {                                               // gravity and pace, from the pot and from the crystals together
    const near = side === "hunter" && h.warp > 0 && flat(eye, h.pos) < WARPED, send = (k, o, v, ...m) => { v = Math.round(v * 200) / 200; if (aired[k] !== v) { aired[k] = v; outlet(o, ...m, v); } };
    const g = B.g * (near ? 0.22 : 1), p = B.walk * (near ? 0.45 : 1), key = g.toFixed(2) + " " + p.toFixed(2); if (aired.walk !== key) { aired.walk = key; outlet(1, "brew", g, p); }
    send("g", 0, clamp(0.5 + Math.log(B.g * (h.warp > 0 ? 0.17 : 1)) / Math.log(64), 0, 1), "gravity"); send("load", 0, clamp((map.load || 0.34) * B.hits, 0, 1), "load");
    if (potleft > 0) { potleft -= dt; if (potleft <= 0) { pottext = ""; drawn = ""; } }
    if (fading > 0) { fading = Math.max(0, fading - dt / 30); send("strength", 6, fading, "strength"); if (fading === 0) { outlet(6, "tip"); outlet(6, "strength", 1); } } else delete aired.strength;       // with no pot to feed it, it boils off
    if (vat && vat.size < 2 && side === "hunter" && !done && !calm && able().legs && flat(vat.pos, h.pos) < 2.6) spill("It kicks your cauldron over.");
}

// ---------- beginning ----------
function readjson(name) { const f = new File(name, "read"); let text = ""; if (!f.isopen) return null; while (f.position < f.eof) { const part = f.readstring(16384); if (!part) break; text += part; } f.close(); return JSON.parse(text); }
function ready(name) {
    const s = readjson("psx_" + name + "_scene.json");
    map = s && s.ruin && s.ruin.hulk ? s.ruin.hulk : null; if (map && s.ruin.p) map.load = s.ruin.p.load;
    if (!INGREDIENTS.length) { const c = readjson("cauldron.json"); if (c) INGREDIENTS.push(...c.ingredients); } vat = null; B = Object.assign({}, PLAIN); aired = {}; fading = 0; if (side === "hulk") { side = "hunter"; outlet(0, "handsoff", 0); }
    notes = map ? s.ruin.notes : []; if (!map) return;
    again(1);
}
function again(quiet) {                                           // everything whole, everyone back where they started
    if (!map) return;
    if (!quiet) { outlet(0, "rebuild"); for (let n = BONES; n < notes.length; n++) solid(n, 1); }
    if (side === "hulk") outlet(1, "dismount", h.pos[0], 0, h.pos[2], 5);
    outlet(5, "c_stop", ++uttered); cried = { rank: 0, until: -9, from: -9, len: 1, open: 0 }; lonely = 6; noticed = -99; bent = {};
    fresh(); healed = {}; done = ""; rings = []; shots = []; crew = []; lines = []; doom = []; clawed = {};
    city = notes.slice(BONES).map((t, i) => ({ n: BONES + i, name: t.name, pos: t.pos, turn: t.turn * PI / 180, w: t.width, h: t.height, d: Math.max(t.depth || 0, t.material === "rebar" || t.material === "timber" ? t.width : 0.3), health: 1, down: false, hit: 0 }));
    cars = map.cars.map((c, i) => ({ q: [c[0], 0, c[1]], r: about([0, 1, 0], c[2] * PI / 180), v: [0, 0, 0], w: [0, 0, 0], how: "parked", flat: 1, big: 1, c: [[0.72, 0.24, 0.18], [0.2, 0.42, 0.5], [0.82, 0.76, 0.6], [0.3, 0.34, 0.3], [0.78, 0.6, 0.2]][i % 5] }));
    outlet(6, "tip"); outlet(6, "away"); fading = 0; outlet(6, "strength", 1); aired = {}; outlet(0, "charge", 0); outlet(0, "arm", params.reach);
    if (!quiet) outlet(1, "respawn"); me = { pips: 5, hurt: 0, back: 0, safe: 4, ready: 0 };
    take(side);
}
function solid(n, on) { const t = notes[n]; if (t.pos[1] > 1.6) return; const c = Math.abs(Math.cos(t.turn * PI / 180)), s = Math.abs(Math.sin(t.turn * PI / 180)), d = (t.depth || 0) / 2, x = c * t.width / 2 + s * d + 0.08, z = s * t.width / 2 + c * d + 0.08; if (on) outlet(1, "wall", "ruin" + n, t.pos[0] - x, t.pos[2] - z, t.pos[0] + x, t.pos[2] + z); else outlet(1, "unwall", "ruin" + n); }
function side_to(v) { if (map && v !== side) swap(); }
function take(v) {
    side = v === "hulk" ? "hulk" : "hunter"; outlet(0, "handsoff", side === "hulk" ? 1 : 0); reins = { f: 0, r: 0, run: 0 }; drawn = ""; lines = []; clawed = {};
    if (side === "hulk") { h.goal = null; h.hard = 1; crew = []; for (let i = 0; i < params.hunters; i++) enlist(2 + i * 2); say("You are the creature. Bring the city down before the hunters bring you down."); }
    else { crew = []; me.safe = 4; say("Break its 3 crystals, then its chest. Shoulder glass shields two. While a crystal lives, the rest grows back."); }
}
function swap() {
    if (!map || done) return;
    if (side === "hulk") { outlet(1, "dismount", h.pos[0], 0, h.pos[2], 6); take("hunter"); } else { me.pips = 5; take("hulk"); }
}
function say(...a) { news = a.join(" "); newsleft = 7; outlet(4, "set", news); drawn = ""; }

// ---------- its sound: stone on stone in the joints, and a voice ----------
// The joints: two legs, the waist, the arms. gen~ is told how fast the faces of each move over one another and how much weighs on them. It does the rest.
const JOINTS = [[["thighL", "pelvis"], ["shinL", "thighL"]], [["thighR", "pelvis"], ["shinR", "thighR"]], [["chest", "pelvis"]], [["armL", "chest"], ["fistL", "armL"], ["armR", "chest"], ["fistR", "armR"]]];
let bent = {}, told = {}, hipwas = 0;
function stone(k, v) { outlet(5, k, v); }
function tune(k, v, by) { if (told[k] === undefined || Math.abs(told[k] - v) >= (by || 0.004)) { told[k] = v; outlet(5, k, v); } }
function grinding(dt) {
    if (dt <= 0) return;
    JOINTS.forEach((list, j) => {
        let v = 0, crack = 0, n = 0;
        for (const [a, b] of list) {
            const p = parts[at_[a]], q = parts[at_[b]]; if (p.off || q.off || p.on < 1 || q.on < 1) { delete bent[a]; continue; }
            const r = qmul([-q.q[0], -q.q[1], -q.q[2], q.q[3]], p.q), was = bent[a]; bent[a] = r; crack += 1 - p.health; n++;
            if (was) v += 2 * Math.acos(Math.min(1, Math.abs(r[0] * was[0] + r[1] * was[1] + r[2] * was[2] + r[3] * was[3]))) / dt * 0.55;        // how fast it turns, by the radius of the joint
        }
        if (j === 2 && n) v += Math.abs(h.w) * PI / 180 * 1.1 + Math.abs(h.hip - hipwas) / dt * 0.5;                       // the whole trunk turns on the hips, and sinks into them
        if (j === 3) v *= 0.5;
        const on = j < 2 ? (h.feet[j].k >= 1 ? 1.25 : 0.55) : j === 2 ? 1 : 0.5;                                              // a leg that stands carries all of it
        tune("j_v" + j, n ? Math.round(Math.min(v, 4) * 200) / 200 : 0); tune("j_n" + j, on * (1 + 0.5 * crack / Math.max(n, 1)), 0.02);
    });
    hipwas = h.hip;
    tune("j_worn", parts.reduce((a, p) => a + 1 - p.health, 0) / BONES, 0.02); tune("s_drone", params.drone); tune("s_scrape", params.scrape); tune("s_cry", params.cryvolume); tune("c_hearts", hearts());
    const d = sub(add(h.pos, [0, h.hip + 2, 0]), eye), far = Math.hypot(...d);
    tune("v_side", clamp(dot(d, rights) / Math.max(far, 3), -1, 1), 0.02); tune("v_gain", 1.5 * 12 / (12 + Math.max(0, far - 6)), 0.01); tune("v_room", 1.1 / (1 + 0.02 * far), 0.01); tune("v_cut", Math.round(18000 * Math.exp(-far / 60) / 200) * 200);
}
// The voice: how long, the pace of the lids at the start, the height and the end, where the height is, breath, mouth, roughness
const CRIES = {
    call: { rank: 1, len: 3.8, f: [50, 92, 42], at: 0.36, push: 0.85, open: 0.8, rough: 0.1 },       // it is alone
    grunt: { rank: 1, len: 0.7, f: [95, 78, 48], at: 0.2, push: 0.9, open: 0.35, rough: 0.3 },       // it lifts
    roar: { rank: 2, len: 2.5, f: [75, 150, 56], at: 0.25, push: 1.25, open: 1, rough: 0.35 },       // it has seen you
    pain: { rank: 3, len: 1.5, f: [140, 235, 82], at: 0.14, push: 1.15, open: 1, rough: 0.3 },       // it has lost a part
    death: { rank: 4, len: 6.5, f: [125, 150, 17], at: 0.1, push: 1.15, open: 0.95, rough: 0.35 }
};
let uttered = 0, cried = { rank: 0, until: -9, from: -9, len: 1 }, lonely = 6, noticed = -99;
function cry(kind, by) {
    const c = CRIES[kind]; if (!map || !c || clock < cried.until && (c.rank < cried.rank || c.rank === cried.rank && clock < cried.from + 0.8)) return false;
    const a = 0.93 + Math.random() * 0.14, hurt_ = 1 - good("chest"), len = c.len * (0.88 + Math.random() * 0.24) * (by || 1), lost = 3 - hearts();
    const q = { c_len: len, c_f1: c.f[0] * a, c_f2: c.f[1] * a * (1 + 0.05 * lost), c_f3: c.f[2] * a, c_at: c.at, c_push: c.push, c_open: c.open, c_rough: Math.min(0.9, c.rough + 0.14 * lost + 0.15 * hurt_), c_hearts: hearts() };
    for (const k in q) { told[k] = q[k]; outlet(5, k, q[k]); } outlet(5, "c_go", ++uttered);
    cried = { kind, rank: c.rank, from: clock, until: clock + len, len, open: c.open }; lonely = 13 + Math.random() * 12;
    if (c.rank > 1 || kind === "call") { for (const i of CRYSTALS) if (good(i) > 0) outlet(0, "nudge", i, 0.08); for (const t of city) if (!t.down && notes[t.n].material === "glass" && flat(t.pos, h.pos) < 35) outlet(0, "nudge", t.n, 0.06); }       // crystal answers it, and window glass rattles
    return true;
}
const crying = () => clock < cried.until ? Math.sin(PI * Math.pow(clamp((clock - cried.from) / cried.len, 0, 1), 0.7)) * cried.open : 0;
function moods(dt) {                                              // when it has something to say by itself
    if (done) return;
    const d = flat(eye, h.pos); lonely -= dt;
    if (side === "hunter" && me.back <= 0 && me.safe <= 0 && d < 40 && h.anger > 0.25) { if (clock - noticed > 14) cry("roar"); noticed = clock; }
    if (lonely <= 0 && side === "hunter") cry("call");
}

// ---------- what Ruin reports ----------
function part(n, health, load) { if (n < BONES) { const p = parts[n]; if (p) { if (health < p.health - 0.02) { h.anger = Math.min(1.5, h.anger + (p.health - health) * 0.9); p.hit = clock; } p.health = health; p.load = load; } } else if (city[n - BONES]) city[n - BONES].health = health; }
function fell(n) {
    if (!map) return;
    if (n >= BONES) {
        const t = city[n - BONES]; if (!t || t.down) return; t.down = true; t.health = 0; drawn = ""; const left = city.filter((c) => !c.down).length;
        for (const k of notes[n].links || []) doom.push({ n: k, at: clock + 0.3 });
        thud(t.pos, 0.9, 5); if (left === 0) finish("The city is gone."); else say("Down: the " + t.name + ". " + left + " of " + city.length + " still stand.");
        return;
    }
    const p = parts[n]; if (!p || p.off) return;
    p.off = true; p.on = 0; p.vy = 0; p.health = 0; p.from = null; drawn = ""; h.anger = Math.min(1.5, h.anger + 0.5);
    for (const k of HANGS[p.name] || []) doom.push({ n: at_[k], at: clock });
    if (h.act && ((h.act.what === "slam" && !able().slam) || (h.act.what === "warp" && !hearts()))) h.act = null;
    if (h.load && !(good(h.load.s ? "armR" : "armL") > 0)) letfall();
    const a = able(), alive = hearts(), what = notes[n].name;
    if (!alive && p.name === "chest") { finish("It is down."); return; }
    if (alive || good("chest") > 0) cry("pain", p.name === "chest" || CRYSTALS.includes(n) ? 1.3 : n < 10 ? 1 : 0.7);
    say("Its " + what + " " + (GLASS.includes(n) ? "shatters" : "gives way") + ". " + (CRYSTALS.includes(n) ? (alive ? alive + " of 3 crystals left. It mends more slowly." : good("chest") > 0 ? "The last crystal. Nothing grows back now: break the chest!" : "") :
        n > 9 && !GLASS.includes(n) ? "" : GLASS.includes(n) ? (a.volley ? "" : "It has no shards left to throw.") : !a.legs && !a.arms ? "It cannot move." : !a.legs ? "It crawls." : a.legs === 1 ? "It limps." : n >= 6 && n <= 9 && !a.arms ? "It cannot slam." : ""));
    if (!alive && good("chest") <= 0 && !CRYSTALS.every((i) => i !== n)) finish("It is down.");
}
function touch(n, how, x, y, z) { if (how === "none") delete clawed[n]; else { const t = n < BONES ? parts[n] : null, q = [x, y, z]; clawed[n] = { how, at: t ? spin(t.q.map((v, i) => i < 3 ? -v : v), sub(q, t.pos)) : q, since: clock }; } }
function finish(text) {
    if (done) return; done = text; h.act = null; cry(text[3] === "i" ? "death" : "roar", text[3] === "i" ? 1 : 1.5); say(text + "  T starts again, Z changes sides.");
    if (text[3] === "i") for (let i = 0; i < BONES; i++) if (!parts[i].off) doom.push({ n: i, at: clock + Math.random() * 1.5 });
}
function anything() {}                                            // the walking script reports more than is needed here

// ---------- hitting things ----------
function hit(n, v) {                                              // blows add up: what has been beaten already gives way sooner. Left alone, a part forgets it
    const p = n < BONES ? parts[n] : city[n - BONES]; if (!p || (n < BONES ? p.off : p.down)) return;
    p.wear = (p.wear || 0) + v * 0.14; outlet(0, "shock", n, 0.36 * v * B.hits * (1 + p.wear) / Math.pow(Math.max(p.health, 0.3), 1.6));
}
function thud(q, d, v) { outlet(0, "hurl", "concrete", d, q[0], 0.3, q[2], 0, -(v || 4), 0, 1); }
const local = (t, q) => { const c = Math.cos(t.turn), s = Math.sin(t.turn), x = q[0] - t.pos[0], z = q[2] - t.pos[2]; return [x * c - z * s, q[1] - t.pos[1], x * s + z * c]; };
function gap(t, q, high) { const l = local(t, q); return Math.hypot(Math.max(0, Math.abs(l[0]) - t.w / 2), high ? Math.max(0, -l[1], l[1] - t.h) : 0, Math.max(0, Math.abs(l[2]) - t.d / 2)); }       // how far q is from it
function hurt(n, from) {
    if (side !== "hunter" || immune || me.back > 0 || me.safe > 0 || done) return;
    me.pips -= n; me.hurt = 1; me.safe = 1.1; drawn = "";
    if (me.pips <= 0) { me.pips = 0; me.back = 2.5; say("It got you. Another hunter comes up the street."); }
}
function crush(q, r, high) { for (const c of crew) if (!(c.out > 0) && flat(c.q, q) < r && (high === undefined || c.q[1] < high)) { c.out = 6 + Math.random() * 5; c.line = 0; burst(add(c.q, [0, 1, 0]), 5, [0.8, 0.5, 0.25], 3); } }
function burst(q, n, c, v) { for (let i = 0; i < n; i++) shots.push({ kind: "bit", q: q.slice(), v: [(Math.random() - 0.5) * v * 2, Math.random() * v, (Math.random() - 0.5) * v * 2], left: 0.5 + Math.random() * 0.6, s: 0.05 + Math.random() * 0.09, c }); }

// ---------- its powers: each belongs to one material and goes when that is broken ----------
function power(name, at) {
    if (!map || done || h.act || h.wait[name] > 0) return false;
    const a = able(); if (!a[name]) return false;
    if (name === "grab") { if (h.load) { h.act = { what: "throw", t: 0, at }; cry("grunt"); return true; } return grab(); }
    h.act = { what: name, t: 0, at }; drawn = ""; cry(name === "warp" ? "call" : "grunt"); return true;
}
function aimed() { const f = ahead(); if (side !== "hulk") return add(eye, [0, -0.5, 0]); const d = unit([look[0], Math.max(look[1] + 0.12, -0.3), look[2]]); return add(add(h.pos, [0, h.hip + 3, 0]), Math.hypot(d[0], d[2]) > 0.2 ? d : f, 26); }
function slam(k) {                                                // concrete: a wave along the ground
    const q = add(h.pos, ahead(), 3.6); q[1] = 0; rings.push({ q, r: 0.5, far: 11 + 5 * k, power: k, hit: {} }); thud(q, 0.95, 12); thud(add(q, [0.4, 0, 0.3]), 0.6, 9);
    for (const s of [0, 1]) if (hand(s) > 0) hit(at_[s ? "fistR" : "fistL"], 0.8);          // it costs
    crush(q, 4); burst(q, 14, [0.6, 0.6, 0.56], 6);
}
function volley(at) {                                             // glass: its own panes, thrown; each throw leaves them thinner
    for (const i of GLASS) if (good(i) > 0.25) {
        const p = parts[i], from = add(p.pos, spin(p.q, [0, 1.5, 0]));
        for (let k = 0; k < 6; k++) { const d = unit(sub(add(at, [(Math.random() - 0.5) * 5, (Math.random() - 0.3) * 2, (Math.random() - 0.5) * 5]), from)); shots.push({ kind: "shard", q: from.slice(), v: d.map((v) => v * (26 + Math.random() * 6)), left: 3, s: 0.28, c: [0.62, 0.86, 0.8] }); }
        hit(i, 1.7); outlet(0, "hurl", "glass", 0.3, from[0], from[1], from[2], 0, 0, 0);
    }
}
function grab() {                                                 // rebar: pulls a car to its hand, or a lump out of the road
    const s = good("armR") >= good("armL") ? 1 : 0, f = ahead(); let best = null, d = 15;
    for (const c of cars) if (c.how === "parked" || c.how === "lift") { const e = flat(c.q, h.pos) * (dot(unit(sub(c.q, h.pos)), f) < -0.2 ? 1.6 : 1); if (e < d) { d = e; best = c; } }
    if (!best) { best = { q: add(h.pos, f, 4), r: [0, 0, 0, 1], v: [0, 0, 0], w: [0, 0, 0], how: "parked", flat: 1, big: 1, rock: true, c: [0.58, 0.58, 0.54] }; best.q[1] = -1; cars.push(best); thud(best.q, 0.7, 6); }
    best.how = "pulled"; best.t = 0; best.from = best.q.slice(); h.load = { car: best, s }; h.act = { what: "grab", t: 0 }; outlet(0, "hurl", "steel", 0.4, best.q[0], 0.6, best.q[2], 0, 2, 0); return true;
}
function letfall() { if (h.load) { Object.assign(h.load.car, { how: "fly", v: [0, 0, 0], w: [1, 0, 2], mine: 1 }); h.load = null; } }
function launch(at) {
    if (!h.load) return; const c = h.load.car, d = sub(at, c.q), far = Math.hypot(d[0], d[2]), t = clamp(far / 24, 0.35, 1.8);
    Object.assign(c, { how: "fly", v: [d[0] / t, d[1] / t + 4.9 * B.g * t, d[2] / t], w: [3 + Math.random() * 3, 1, 2], mine: 0, left: 6 }); h.load = null; hit(at_[good("armR") >= good("armL") ? "armR" : "armL"], 0.12);
}
function warp(on) {                                               // crystal: for a while, weight, size and time around it are not what they were
    h.warp = on ? 5 + 1.4 * hearts() : 0; drawn = ""; outlet(0, "charge", on ? 0.8 : 0);
    if (on) for (const i of CRYSTALS) if (good(i) > 0) outlet(0, "nudge", i, 0.2);
}
const WARPED = 19;
function powers(dt) {
    for (const k in h.wait) h.wait[k] = Math.max(0, h.wait[k] - dt);
    const a = h.act; if (a) {
        const t = a.t; a.t += dt; const passes = (s) => t < s && a.t >= s, over = { slam: 1.5, volley: 1.1, grab: 0.8, throw: 0.8, warp: 1.1, punch: 0.75 }[a.what];
        if (a.what === "slam" && passes(0.85)) slam([0, 1].reduce((v, s) => v + hand(s) / 2, 0) * 0.7 + 0.3);
        if (a.what === "volley" && passes(0.65)) volley(a.at || aimed());
        if (a.what === "throw" && passes(0.4)) launch(a.at || aimed());
        if (a.what === "warp" && passes(0.7)) warp(true);
        if (a.what === "punch" && passes(0.4) && a.n !== undefined) { const t2 = city[a.n - BONES], s = a.s; if (gap(t2, h.pos) < 5) { hit(a.n, hand(s) > 0 ? 0.75 + 0.35 * hand(s) : 0.6); if (hand(s) > 0) hit(at_[s ? "fistR" : "fistL"], 0.06); thud(t2.pos, 0.5, 6); } }
        if (a.t >= over) { if (WAIT[a.what === "throw" ? "grab" : a.what]) h.wait[a.what === "throw" ? "grab" : a.what] = WAIT[a.what === "throw" ? "grab" : a.what] * (a.what === "grab" ? 0 : 1); h.act = null; drawn = ""; }
    }
    if (h.warp > 0) { h.warp -= dt * (hearts() ? 1 : 9); if (h.warp <= 0) warp(false); }
}

// ---------- where it goes ----------
function clear(a, b, r) {                                         // nothing solid between two points on the ground
    for (const k of map.blocks) { let lo = 0, hi = 1; for (const [i, s] of [[0, 0], [2, 1]]) { const d = b[i] - a[i], p0 = k[s] - r - a[i], p1 = k[s + 2] + r - a[i]; if (Math.abs(d) < 1e-6) { if (p0 > 0 || p1 < 0) { lo = 2; break; } } else { lo = Math.max(lo, Math.min(p0 / d, p1 / d)); hi = Math.min(hi, Math.max(p0 / d, p1 / d)); } } if (lo < hi) return false; }
    return true;
}
function way(to) {                                                // straight there, or by the crossings
    if (clear(h.pos, to, 2.2)) return to;
    const S = map.streets, P = []; for (const x of S) for (const z of S) P.push([x, 0, z]);
    const cost = P.map((p) => clear(p, to, 2) ? flat(p, to) : 1e6), prev = P.map(() => -1), m = S.length;
    for (let k = 0; k < 2 * m; k++) P.forEach((p, i) => { const x = Math.floor(i / m), z = i % m; for (const [a, b] of [[x - 1, z], [x + 1, z], [x, z - 1], [x, z + 1]]) if (a >= 0 && b >= 0 && a < m && b < m) { const j = a * m + b, c = cost[j] + flat(p, P[j]); if (c < cost[i]) { cost[i] = c; prev[i] = j; } } });
    let best = -1, d = 1e9; P.forEach((p, i) => { if (!clear(h.pos, p, 2)) return; const c = cost[i] + flat(h.pos, p); if (c < d) { d = c; best = i; } });
    if (best < 0) return S.reduce((b, x) => S.reduce((c, z) => flat(h.pos, [x, 0, z]) < flat(h.pos, c) ? [x, 0, z] : c, b), [S[0], 0, S[0]]);
    return flat(h.pos, P[best]) < 2.5 && prev[best] >= 0 ? P[prev[best]] : P[best];
}
function mind(dt) {                                               // nobody rides it: it wrecks the city, and turns on whoever hurts it
    h.anger = Math.max(0, h.anger - dt * 0.05); h.think -= dt;
    const a = able(), d = flat(eye, h.pos), see = me.back <= 0 && (me.safe <= 0 || immune) && d < 46 * B.sight, angry = see && (h.anger > 0.25 || d < 12), bait = vat && vat.size < 2 && B.strength > 0.3 && flat(vat.pos, h.pos) < 80;
    if (h.think <= 0) {
        h.think = 0.45 + Math.random() * 0.3;
        if (!h.goal || h.goal.down) h.goal = city.filter((t) => !t.down && t.pos[1] < 1).sort((p, q) => flat(p.pos, h.pos) - flat(q.pos, h.pos))[0] || null;
        if (angry && !calm && !h.act && !done && Math.random() < 0.55 * params.temper + 0.25 * h.anger) {
            const fit = [], turned = Math.abs(wrap(heading(eye) - h.yaw));
            if (h.load && d > 6 && turned < 40) fit.push("grab", "grab"); if (a.warp && parts.some((p, i) => CRYSTALS.includes(i) && p.hit > clock - 4)) fit.push("warp", "warp");
            if (d < 13 && turned < 75) fit.push("slam", "slam"); if (d > 7 && d < 38 && turned < 60 && clear(h.pos, eye, 0.2)) fit.push("volley"); if (!h.load && d > 9) fit.push("grab");
            const open = fit.filter((k) => a[k] && h.wait[k] <= 0); if (open.length) { const k = open[Math.floor(Math.random() * open.length)]; power(k, k === "slam" || k === "warp" ? undefined : add(eye, [0, -0.6, 0])); }
        }
        const to = bait && h.anger < 0.8 ? vat.pos.slice() : angry ? eye.slice() : h.goal ? h.goal.pos.slice() : map.start ? [map.start[0], 0, map.start[1]] : h.pos; to[1] = 0; h.route = way(to); h.near = bait && h.anger < 0.8 ? 0.5 : angry ? 7 : 1;
    }
    if (!h.route || done || calm) return { f: 0, r: 0, run: 0 };
    const off = wrap(heading(h.route) - h.yaw + 75 * B.streaks * Math.sin(clock * 1.1)), far = flat(h.route, h.pos);
    return { f: far < h.near ? 0 : Math.abs(off) < 50 ? (angry ? 1 : 0.7) : 0.15, r: clamp(-off / 18, -1, 1), run: angry && h.anger > 0.8 ? 1 : 0 };
}
const heading = (q) => Math.atan2(-(q[0] - h.pos[0]), -(q[2] - h.pos[2])) * 180 / PI;
function walk(dt, want) {
    const a = able(), busy = h.act && h.act.what !== "punch" && h.act.what !== "grab" ? 0.25 : 1, top = done ? 0 : params.speed * a.pace * busy * (want.run && a.legs === 2 ? 1.55 : 1) * (h.warp > 0 ? 1.25 : 1) * (side === "hulk" ? 1 : B.pace);
    h.v += (top * (want.f < 0 ? 0.5 * want.f : want.f) - h.v) * ease(0.5, dt); h.w += (-want.r * params.turn * clamp(a.pace * 1.4, 0, 1) * (done ? 0 : 1) - h.w) * ease(0.25, dt);
    h.yaw += h.w * dt; h.pos = add(h.pos, ahead(), h.v * dt);
    for (const k of map.blocks) { const x = clamp(h.pos[0], k[0], k[2]), z = clamp(h.pos[2], k[1], k[3]), dx = h.pos[0] - x, dz = h.pos[2] - z, l = Math.hypot(dx, dz), r = 2.3;       // solid buildings push it back
        if (l < 1e-6) { const e = [[h.pos[0] - k[0], 0, -1], [k[2] - h.pos[0], 0, 1], [h.pos[2] - k[1], 2, -1], [k[3] - h.pos[2], 2, 1]].sort((p, q) => p[0] - q[0])[0]; h.pos[e[1]] += e[2] * (e[0] + r); } else if (l < r) { h.pos[0] += dx / l * (r - l); h.pos[2] += dz / l * (r - l); } }
    for (const i of [0, 2]) h.pos[i] = clamp(h.pos[i], -map.edge, map.edge);
    h.punch -= dt;
    for (const t of city) if (!t.down && t.pos[1] < 6) { const g = gap(t, h.pos); if (g < 2.4) {          // what can break holds it up, and is beaten for it
        const l = local(t, h.pos), c = Math.cos(t.turn), s = Math.sin(t.turn), x = l[0] - clamp(l[0], -t.w / 2, t.w / 2), z = l[2] - clamp(l[2], -t.d / 2, t.d / 2), k = Math.hypot(x, z) || 1, push = 2.4 - g;
        h.pos[0] += (x * c + z * s) / k * push; h.v = Math.min(h.v, 1); h.pos[2] += (-x * s + z * c) / k * push;
        if (want.f > 0 && !h.act && h.punch <= 0) { h.punch = side === "hulk" || h.anger > 0.5 ? 1 : 2.1; h.arm = hand(1 - h.arm) > 0 ? 1 - h.arm : h.arm; h.act = { what: "punch", t: 0, n: t.n, s: h.arm }; }
    } }
    if (vat && vat.size > 2) { const d = flat(vat.pos, h.pos) || 1, r = 4.4; if (d < r) for (const i of [0, 2]) h.pos[i] += (h.pos[i] - vat.pos[i]) / d * (r - d); }
    for (const c of cars) if (c.how === "parked" && !c.rock && a.legs && flat(c.q, h.pos) < 2.2 && Math.abs(h.v) > 1) wreckcar(c, 0.5);
}

// ---------- its skeleton: where every part belongs, from the feet up ----------
function foot(s, a) {                                             // a foot stays where it is until the body has left it behind
    const f = h.feet[s], o = h.feet[1 - s], rest = add(add(h.pos, leftward(), s ? -1.15 : 1.15), ahead(), clamp(h.v * 0.32, -1, 1.6)); rest[1] = 0;
    if (f.k < 1) {
        f.k = Math.min(1, f.k + f.rate); const k = smooth(f.k); f.to = rest; f.at = blend(f.from, f.to, k); f.at[1] = Math.sin(k * PI) * (0.5 + 0.1 * Math.abs(h.v));
        if (f.k >= 1) { f.at[1] = 0; h.beat += 0.5; thud(f.at, 0.75, 3.5 + Math.abs(h.v)); outlet(0, "nudge", at_[s ? "shinR" : "shinL"], 0.1); outlet(0, "nudge", at_[s ? "thighR" : "thighL"], 0.14); crush(f.at, 1.7); if (side === "hunter" && flat(f.at, eye) < 1.5) hurt(1); }
    } else if (flat(f.at, rest) > (Math.abs(h.v) > 0.3 ? 1.5 : 0.7) && (o.k >= 1 || o.k > 0.9 || !(leg(1 - s) > 0))) { f.k = 0; f.from = f.at.slice(); }
    f.rate = h.dt / clamp(1.9 / (Math.abs(h.v) + 1.6), 0.32, 0.8);
    return f.at;
}
function skeleton(dt) {
    const a = able(), T = BODY.map(() => null), sway = Math.sin(h.beat * 2 * PI), lame = a.legs === 1 ? (leg(0) > 0 ? -1 : 1) : 0, act = h.act, t = act ? act.t : 0; h.dt = dt;
    h.phase += dt * (0.9 + Math.abs(h.v) * 1.3);
    const dip = act && act.what === "slam" ? (t < 0.85 ? 0.25 * smooth(t / 0.6) : -1.2 * (1 - smooth((t - 0.95) / 0.5))) : 0, still = done && done[3] === "i";
    h.hip += ((still ? 1.2 : a.height + dip) - h.hip) * ease(a.legs ? 0.35 : 0.5, dt);
    h.pitch += ((a.legs === 0 ? 1.0 : a.legs === 1 ? 0.34 : 0.1 + 0.02 * h.v) + (act && act.what === "slam" ? (t < 0.75 ? -0.3 : 0.55) : 0) - (act ? 0 : 0.3 * crying()) - h.pitch) * ease(act ? 0.16 : 0.45, dt);
    h.roll += (lame * 0.26 + sway * 0.05 - h.roll) * ease(0.3, dt);
    const f = ahead(), left = leftward(), bob = Math.abs(Math.sin(h.phase)) * 0.06, hips = add(h.pos, [0, h.hip + bob + (h.warp > 0 ? 0.5 : 0), 0]), up = unit(add(add([0, 1, 0], f, Math.tan(Math.min(h.pitch, 1.2))), left, Math.tan(h.roll)));
    const q = h.q = standing(up, f), level = standing(unit(add([0, 1, 0], f, Math.tan(Math.min(h.pitch, 1.2)) * 0.4)), f), at = (x, y, z) => add(hips, spin(q, [x, y, z])), set = (k, pos, r) => { T[at_[k]] = [pos, r]; };
    set("pelvis", add(hips, spin(level, [0, -0.5, 0])), level); set("chest", at(0, 0.85, 0.1), q);
    for (const s of [0, 1]) {
        const e = s ? -1 : 1, hip = add(hips, spin(level, [e * 1.0, -0.1, 0])), ok = leg(s) > 0, F = ok ? foot(s, a) : add(add(h.pos, left, e * 1.3), f, -0.6), knee = joint(F, hip, SHIN, THIGH, add(f, left, e * 0.25));
        if (!ok) { h.feet[s].at = F.slice(); h.feet[s].k = 1; }
        set(s ? "shinR" : "shinL", F, standing(sub(knee, F), f)); set(s ? "thighR" : "thighL", knee, standing(sub(hip, knee), f));
        // an arm: what it is doing decides where the hand is, and the elbow follows
        const S = at(e * 2.5, 3.1, 0.15), swing = Math.sin(h.phase + (s ? 0 : PI)); let H = at(e * 3, -1.3 + 0.1 * swing, 0.9 + swing * Math.min(1.2, 0.25 + Math.abs(h.v) * 0.25));
        if (!a.legs) { H = add(add(h.pos, left, e * 2.7), f, 4 + 1.3 * swing); H[1] = Math.max(0, Math.cos(h.phase + (s ? 0 : PI))) * 1.1 * Math.min(1, Math.abs(h.v)); }
        if (lame === (s ? 1 : -1) * -1 && a.legs === 1) { H = add(add(h.pos, left, e * 2.4), f, 1.4 + swing); H[1] = Math.max(0, swing) * 0.5; }          // on one leg it leans on the other side's fist
        if (!act && a.legs === 2 && !h.load) H = blend(H, at(e * 4.1, 0.6, 0.2), crying() * 0.55);       // it throws its arms out to cry
        const reach = (P, k) => { H = blend(H, P, smooth(k)); };
        if (act) {
            if (act.what === "slam") { const top = at(e * 1.1, 6.2, 1.2), low = add(add(h.pos, f, 3.8), left, e * 0.9); if (t < 0.85) { reach(top, t / 0.5); reach(low, (t - 0.68) / 0.17); } else { H = low; reach(at(e * 3, -1.2, 1), (t - 1.05) / 0.45); } }
            if (act.what === "punch" && act.s === s) { const d = city[act.n - BONES]; reach(add([d.pos[0], clamp(h.hip + 0.5, 1, d.pos[1] + d.h), d.pos[2]], unit(sub(h.pos, d.pos)), d.w * 0.3), Math.sin(clamp(t / 0.75, 0, 1) * PI) * 1.2); }
            if (act.what === "volley" || act.what === "warp") reach(at(e * 4, 4.2, act.what === "warp" ? 1 : -1), Math.sin(clamp(t / 1.1, 0, 1) * PI) * 1.3);
        }
        if (h.load && h.load.s === s) { const hold = at(e * 2.2, 5.6, 0.9); if (act && act.what === "grab") { const c = h.load.car; H = blend(H, t < 0.4 ? add(c.from, [0, 1, 0]) : hold, smooth(t < 0.4 ? t / 0.4 : 1)); } else if (act && act.what === "throw") { H = hold; reach(at(e * 1.6, 3.4, 4), (t - 0.2) / 0.2); } else H = hold; }
        const d = sub(H, S), l = Math.hypot(...d); if (l > UPPER + FORE - 0.05) H = add(S, d, (UPPER + FORE - 0.05) / l);
        const elbow = joint(S, H, UPPER, FORE, add(add(f, [0, 0, 0], 1).map((v) => -v), left, e * 0.9));
        set(s ? "fistR" : "fistL", H, standing(sub(elbow, H), f)); set(s ? "armR" : "armL", elbow, standing(sub(S, elbow), f));
        set(s ? "glassR" : "glassL", at(e * 1.9, 3.5, -0.3), qmul(q, qmul(about([0, 1, 0], e * 0.9), about([0, 0, 1], -e * 0.35))));
        set(s ? "crysR" : "crysL", at(e * 1.0, 3.1, -0.9), qmul(q, qmul(about([0, 0, 1], -e * 0.3), about([1, 0, 0], -0.55))));
    }
    set("glassB", at(0, 1.2, -1.25), qmul(q, about([1, 0, 0], -0.28))); set("crown", at(0, 3.6, 0.5), qmul(q, about([1, 0, 0], 0.22)));
    parts.forEach((p, i) => {
        const [pos, r] = T[i];
        if (p.off) {                                              // broken: it lies where it fell, until enough of it has grown back
            if (p.pos[1] > 0) { p.vy -= 9.8 * B.g * dt; p.pos[1] += p.vy * dt; if (p.pos[1] <= 0) { p.pos[1] = 0; thud(p.pos, 0.6, 5); } p.q = nlerp(p.q, standing([0, 1, 0], ahead()), ease(0.25, dt)); }
            if (p.health >= 0.55 && !done) { p.off = false; p.on = 0; p.from = [p.pos.slice(), p.q.slice()]; }
        } else if (p.on < 1) {                                    // and then it is drawn back to its place, whatever weight it has
            p.on = Math.min(1, p.on + dt / 1.8); const k = smooth(p.on); p.pos = blend(p.from[0], pos, k); p.pos[1] += Math.sin(k * PI) * 1.2; p.q = nlerp(p.from[1], r, k); if (p.on >= 1) { drawn = ""; outlet(0, "nudge", i, 0.2); }
        } else { p.pos = pos; p.q = r; }
        outlet(0, "pose", i, ...p.pos, ...p.q);
    });
}
function mending() {                                              // the crystals hold it together; the glass holds the crystals out of reach
    const alive = hearts();
    parts.forEach((p, i) => {
        p.wear = p.off ? 0 : Math.max(0, (p.wear || 0) - h.dt * 0.03);
        const v = done ? 0 : CRYSTALS.includes(i) ? (p.off ? 0 : params.crystalheal) : alive ? Math.round(params.heal * (0.3 + 0.7 * alive / 3) * B.heal * (side === "hulk" ? 1 : B.time) * 200) / 200 : 0;
        if (healed[i] !== v) { healed[i] = v; outlet(0, "heal", i, v); }
        const g = B.bare > 0.5 ? 0 : i === 13 ? (good(10) > 0 ? 1 : 0) : i === 14 ? (good(11) > 0 ? 1 : 0) : 0, k = "g" + i; if (healed[k] !== g) { healed[k] = g; outlet(0, "guard", i, g); }
    });
}

// ---------- what flies ----------
function wreckcar(c, v) { if (c.flat > 0.6) { c.flat = 0.5; thud(c.q, 0.5, 5); outlet(0, "hurl", "steel", 0.5, c.q[0], 1, c.q[2], 1, 3 + v, 1); outlet(0, "hurl", "glass", 0.3, c.q[0], 1, c.q[2], -1, 2, 0); burst(add(c.q, [0, 0.8, 0]), 8, [0.7, 0.72, 0.7], 4); } }
function impact(c, n) {
    const q = c.q, v = Math.hypot(...c.v);
    for (const t of city) if (!t.down && (t.n === n || gap(t, q, 1) < 2.2)) hit(t.n, t.n === n ? 2.6 : 1.1);
    if (!c.mine && side === "hunter" && flat(q, eye) < 3 && Math.abs(q[1] - eye[1]) < 4) hurt(2);
    crush(q, 3.4); thud(q, 0.85, 8); burst(q, 10, c.rock ? c.c : [0.9, 0.6, 0.3], 6);
    if (c.rock) { for (let i = 0; i < 4; i++) outlet(0, "hurl", "concrete", 0.3 + 0.3 * Math.random(), q[0], Math.max(0.4, q[1]), q[2], (Math.random() - 0.5) * 6, 2, (Math.random() - 0.5) * 6); c.gone = true; } else { c.flat = 1; wreckcar(c, v * 0.2); }
}
function flying(dt) {
    doom = doom.filter((d) => { const p = d.n < BONES ? parts[d.n] : city[d.n - BONES]; if (d.n < BONES ? p.off : p.down) return false; if (clock >= d.at) { d.at = clock + 0.35; outlet(0, "guard", d.n, 0); outlet(0, "shock", d.n, 3 / Math.pow(Math.max(p.health, 0.2), 2)); } return true; });       // nothing stands on nothing
    for (const c of cars) {
        const slow = h.warp > 0 && flat(c.q, h.pos) < WARPED;
        if (slow && c.how === "parked" && !c.rock) { c.how = "lift"; c.w = [Math.random() - 0.5, Math.random() - 0.5, Math.random() - 0.5]; }
        c.big += ((slow && c.how === "lift" ? 1.5 : 1) - c.big) * ease(0.8, dt);
        if (c.how === "lift") {
            if (!slow) { c.how = "fly"; c.v = [0, 0, 0]; c.mine = 0; c.left = 6; continue; }
            const d = sub(c.q, h.pos), l = Math.hypot(d[0], d[2]) || 1; c.q = add(c.q, [-d[2] / l * 2.2 * dt, (3.5 + l * 0.2 - c.q[1]) * 0.7 * dt, d[0] / l * 2.2 * dt]); c.r = nlerp(c.r, qmul(about(c.w, dt), c.r), 1);
        } else if (c.how === "pulled") { const p = parts[at_[h.load && h.load.s ? "fistR" : "fistL"]], arm = parts[at_[h.load && h.load.s ? "armR" : "armL"]], to = h.load ? add(hand(h.load.s) > 0 ? p.pos : arm.pos, [0, 0.3, 0]) : c.q; c.t += dt; c.q = blend(c.q, to, c.t < 0.4 ? smooth(c.t / 0.4) * 0.3 : Math.min(1, c.t * 1.2)); c.r = nlerp(c.r, standing(add([0, 1, 0], ahead(), 0.4), leftward()), 0.1); }
        else if (c.how === "fly") {
            c.v[1] -= 9.8 * B.g * dt; c.q = add(c.q, c.v, dt); c.r = nlerp(c.r, qmul(about(c.w, Math.hypot(...c.w) * dt), c.r), 1);
            let n = -1; if (!c.mine) for (const t of city) if (!t.down && gap(t, c.q, 1) < 1.2) n = t.n;
            const block = map.blocks.some((k) => c.q[0] > k[0] && c.q[0] < k[2] && c.q[2] > k[1] && c.q[2] < k[3] && c.q[1] < 9), me_ = !c.mine && side === "hunter" && Math.hypot(...sub(c.q, eye)) < 2.2;
            if (n >= 0 || block || me_ || c.q[1] <= 0) { impact(c, n); if (c.q[1] > 0.2) { c.v = [-c.v[0] * 0.15, 0, -c.v[2] * 0.15]; c.mine = 1; if (block) c.q = add(c.q, c.v, 0.5); } else { c.q[1] = 0; c.how = "parked"; c.v = [0, 0, 0]; c.r = nlerp(c.r, standing(Math.random() < 0.4 ? [0, -1, 0] : [0, 1, 0], spin(c.r, [0, 0, 1])), 1); if (spin(c.r, [0, 1, 0])[1] < 0) c.q[1] = 1.5 * c.flat; } }
        }
    }
    cars = cars.filter((c) => !c.gone);
    shots = shots.filter((s) => {
        const k = h.warp > 0 && flat(s.q, h.pos) < WARPED ? 0.5 : 1, was = s.q; s.v[1] -= (s.kind === "shard" ? 3 : 9.8 * k) * B.g * dt; s.q = add(s.q, s.v, dt); s.left -= dt;
        if (s.kind === "bit") { if (s.q[1] < 0.02) { s.q[1] = 0.02; s.v = [s.v[0] * 0.5, Math.abs(s.v[1]) * 0.3, s.v[2] * 0.5]; } return s.left > 0; }
        let stop = s.q[1] <= 0 || map.blocks.some((b) => s.q[0] > b[0] && s.q[0] < b[2] && s.q[2] > b[1] && s.q[2] < b[3] && s.q[1] < 9);
        for (const t of city) if (!stop && !t.down && gap(t, s.q, 1) < 0.3) { hit(t.n, 0.6); stop = true; }
        if (!stop && side === "hunter") { const u = sub(s.q, was), l = dot(u, u) || 1, c = add(was, u, clamp(dot(sub(add(eye, [0, -0.6, 0]), was), u) / l, 0, 1)); if (Math.hypot(...sub(c, add(eye, [0, -0.6, 0]))) < 0.75) { hurt(1); stop = true; } }
        if (!stop) for (const c of crew) if (!(c.out > 0) && flat(c.q, s.q) < 0.9 && s.q[1] < 2.2) { crush(c.q, 0.5); stop = true; }
        if (stop && Math.random() < 0.4) outlet(0, "hurl", "glass", 0.12, s.q[0], Math.max(0.1, s.q[1]), s.q[2], 0, 1, 0);
        return !stop && s.left > 0;
    });
    rings = rings.filter((r) => {
        r.r += 15 * dt; const fade = clamp(1.15 - r.r / r.far, 0, 1);
        for (const t of city) if (!t.down && !r.hit[t.n] && t.pos[1] < 1 && gap(t, r.q) < r.r) { r.hit[t.n] = 1; hit(t.n, 2.3 * r.power * fade + 0.15); }
        for (const c of cars) if (!r.hit["c" + cars.indexOf(c)] && c.how === "parked" && flat(c.q, r.q) < r.r) { r.hit["c" + cars.indexOf(c)] = 1; if (r.r < 7) Object.assign(c, { how: "fly", v: [(c.q[0] - r.q[0]) * 0.5, 6 * fade, (c.q[2] - r.q[2]) * 0.5], w: [1, 0, 1], mine: 1 }); }
        if (vat && vat.size < 2 && !r.hit.pot && flat(vat.pos, r.q) < r.r) { r.hit.pot = 1; if (fade > 0.35) spill("The shock wave throws your cauldron over."); }
        if (side === "hunter" && !r.hit.me && Math.abs(flat(eye, r.q) - r.r) < 0.9 && r.r < r.far) { if (eye[1] - 1.65 < 0.45) hurt(r.r < 6 ? 2 : 1); r.hit.me = 1; }          // jump over it
        for (const c of crew) if (!(c.out > 0) && Math.abs(flat(c.q, r.q) - r.r) < 0.8 && Math.random() < 0.3) crush(c.q, 0.3);
        return r.r < r.far;
    });
    if (h.warp > 0 && Math.floor(clock * 2) !== Math.floor((clock - dt) * 2)) for (const t of city) if (!t.down && gap(t, h.pos) < WARPED * 0.6) { hit(t.n, 0.5); outlet(0, "nudge", t.n, 0.15); }
}

// ---------- the others who hunt it, when you are it ----------
function enlist(wait) { const S = map.streets, a = S[Math.floor(Math.random() * 4)], b = Math.random() < 0.5 ? -54 : 54; crew.push({ q: Math.random() < 0.5 ? [a, 0, b] : [b, 0, a], out: wait || 0.1, aim: 1 + Math.random(), line: 0, part: -1, face: 0, c: [[0.85, 0.45, 0.15], [0.9, 0.8, 0.3], [0.3, 0.55, 0.65]][crew.length % 3] }); }
function posse(dt) {
    if (side !== "hulk" || done) { lines = []; return; }
    const want = params.hunters + Math.floor(city.filter((t) => t.down).length / 3); while (crew.length < want) enlist(3);
    for (const c of crew) {
        if (c.out > 0) { c.out -= dt; if (c.out <= 0) { const S = map.streets, far = S.flatMap((x) => S.map((z) => [x, 0, z])).filter((p) => flat(p, h.pos) > 30); c.q = far[Math.floor(Math.random() * far.length)].slice(); } continue; }
        const slow = h.warp > 0 && flat(c.q, h.pos) < WARPED ? 0.35 : 1, d = flat(c.q, h.pos), keep = (B.sight < 0.6 ? 6 : 9) + (crew.indexOf(c) % 3) * 2, to = unit([h.pos[0] - c.q[0], 0, h.pos[2] - c.q[2]]), free = clear(c.q, h.pos, 0.4), go = free ? (d > keep + 1.5 ? 1 : d < keep - 2 ? -1 : 0) : 1;
        let dir = to; if (!free) { const keep_ = h.pos; h.pos = c.q; const w = way(keep_); h.pos = keep_; dir = unit([w[0] - c.q[0], 0, w[2] - c.q[2]]); }
        const side_ = [to[2], 0, -to[0]], m = add(dir.map((v) => v * go), side_, go ? 0.2 : 0.5 * Math.sin(clock * 0.7 + crew.indexOf(c) * 2)); c.q = add(c.q, m, 4.6 * slow * B.walk * B.pace * B.time * dt); c.run = Math.hypot(...m) > 0.3; c.face = Math.atan2(to[0], to[2]);
        for (const k of map.blocks) { const r = 0.4; if (c.q[0] > k[0] - r && c.q[0] < k[2] + r && c.q[2] > k[1] - r && c.q[2] < k[3] + r) { const e = [[c.q[0] - k[0], 0, -1], [k[2] - c.q[0], 0, 1], [c.q[2] - k[1], 2, -1], [k[3] - c.q[2], 2, 1]].sort((p, q) => p[0] - q[0])[0]; c.q[e[1]] += e[2] * (e[0] + r); } }
        c.line = Math.max(0, c.line - dt);
        if (free && d < Math.max(8, 16 * B.sight)) { c.aim -= dt * slow * B.time; if (c.aim <= 0) {                            // a harpoon: into the crystals if they can be got at, or else whatever is lowest
            const open = parts.map((p, i) => i).filter((i) => !parts[i].off && parts[i].on >= 1 && !healed["g" + i]), w = open.flatMap((i) => Array(CRYSTALS.includes(i) ? 3 : i < 4 ? 3 : GLASS.includes(i) ? 2 : 1).fill(i));
            c.aim = 1.7 + Math.random() * 1.5; if (w.length) { c.part = w[Math.floor(Math.random() * w.length)]; c.line = 0.5; hit(c.part, 1.35); }
        } }
    }
}

// ---------- the picture: everything here is made of boxes, for the same shader as the debris ----------
const ROOM = 560 * 36; let verts = new Float32Array(ROOM * 12), count = 0;
function cube(q, half, r, c, glow) {
    if (count + 36 > ROOM) return;
    const X = spin(r, [1, 0, 0]), Y = spin(r, [0, 1, 0]), Z = spin(r, [0, 0, 1]), A = [X, Y, Z];
    for (let k = 0; k < 3; k++) for (const s of [-1, 1]) { const N = A[k], U = A[(k + 1) % 3], V = A[(k + 2) % 3], a = half[k] * s, b = half[(k + 1) % 3], d = half[(k + 2) % 3];
        for (const [x, y] of [[-1, -1], [1, -1], [1, 1], [-1, -1], [1, 1], [-1, 1]]) { let o = count++ * 12; for (let i = 0; i < 3; i++) verts[o + i] = q[i] + N[i] * a + U[i] * b * x + V[i] * d * y; verts[o + 3] = glow || 0; verts[o + 4] = -1; for (let i = 0; i < 3; i++) verts[o + 5 + i] = N[i] * s; verts[o + 8] = c[0]; verts[o + 9] = c[1]; verts[o + 10] = c[2]; verts[o + 11] = 1; } }
}
const STILL = [0, 0, 0, 1];
function rod(a, b, w, c, glow) { const d = sub(b, a); cube(blend(a, b, 0.5), [w, Math.hypot(...d) / 2, w], standing(d, [0.1, 0.2, 1]), c, glow); }
function car(c) {
    const k = c.big, f = c.flat, P = (x, y, z) => add(c.q, spin(c.r, [x * k, y * k * f, z * k])), b = (x, y, z, hx, hy, hz, col, g) => cube(P(x, y, z), [hx * k, hy * k * f, hz * k], c.r, col, g);
    if (c.rock) { cube(c.q, [1, 0.8, 0.9], c.r, c.c); cube(add(c.q, spin(c.r, [0.5, 0.3, 0.3])), [0.6, 0.7, 0.8], qmul(c.r, about([1, 1, 0], 0.7)), c.c.map((v) => v * 0.85)); return; }
    b(0, 0.62, 0, 0.9, 0.3, 2.05, c.c); b(0, 1.14, -0.2, 0.78, 0.26, 1.1, [0.13, 0.17, 0.2]); b(0, 1.44, -0.2, 0.74, 0.05, 1.0, c.c.map((v) => v * 0.9));
    for (const x of [-0.8, 0.8]) for (const z of [-1.3, 1.3]) b(x, 0.32, z, 0.16, 0.32, 0.34, [0.08, 0.08, 0.09]);
    b(0, 0.66, 2.06, 0.7, 0.09, 0.03, [1, 0.9, 0.6], f > 0.6 ? 1 : 0); b(0, 0.66, -2.06, 0.7, 0.07, 0.03, [0.8, 0.12, 0.08], f > 0.6 ? 1 : 0);
}
function draw() {
    const was = count; count = 0;
    for (const c of cars) if (flat(c.q, eye) < 125) car(c);
    for (const s of shots) { const r = standing(s.v, [0, 1, 0.2]); cube(s.q, s.kind === "shard" ? [s.s * 0.35, s.s * 1.5, 0.02] : [s.s, s.s, s.s], r, s.c, s.kind === "shard" ? 1 : 0); }
    for (const r of rings) for (let i = 0; i < 40; i++) { const a = i * PI / 20, k = clamp(1.2 - r.r / r.far, 0, 1), y = (0.35 + 0.4 * ((i * 7) % 5) / 5) * k + 0.05; cube([r.q[0] + Math.sin(a) * r.r, y, r.q[2] + Math.cos(a) * r.r], [0.09 * r.r, y, 0.28], about([0, 1, 0], a), [0.62, 0.6, 0.55]); }
    if (h.warp > 0) for (let i = 0; i < 26; i++) { const a = i * 2.4 + clock * (0.3 + 0.02 * i), r = 4 + (i * 1.9) % 14, y = 1 + ((i * 2.7 + clock * 0.8) % 9); cube([h.pos[0] + Math.sin(a) * r, y, h.pos[2] + Math.cos(a) * r], [0.07, 0.3 + 0.2 * (i % 3), 0.07], about([1, 0.4, i % 3], clock + i), [0.55 + 0.4 * Math.sin(i), 0.45, 0.95], 1); }
    for (const c of crew) if (!(c.out > 0)) { const r = about([0, 1, 0], c.face), P = (x, y, z) => add(c.q, spin(r, [x, y, z])), g = c.run ? Math.sin(clock * 11 + c.aim) * 0.35 : 0; cube(P(0, 1.1, 0), [0.24, 0.34, 0.15], r, c.c); cube(P(0, 1.62, 0), [0.14, 0.15, 0.14], r, [0.85, 0.66, 0.5]); cube(P(0.12, 0.4, g * 0.6), [0.09, 0.4, 0.1], r, [0.2, 0.22, 0.28]); cube(P(-0.12, 0.4, -g * 0.6), [0.09, 0.4, 0.1], r, [0.2, 0.22, 0.28]); cube(P(-0.3, 1.2, 0.3), [0.05, 0.05, 0.5], r, [0.3, 0.3, 0.32]); if (c.line > 0 && c.part >= 0) { const p = parts[c.part]; rod(P(-0.3, 1.2, 0.7), add(p.pos, spin(p.q, [0, 1.2, 0])), 0.03, [1, 0.85, 0.5], 1); } }
    if (side === "hunter") for (const n in clawed) { const k = clawed[n], p = n < BONES ? parts[n] : null, to = p ? add(p.pos, spin(p.q, k.at)) : k.at; if (k.how === "strike" && clock - k.since > 0.18) continue; rod(add(add(add(eye, rights, 0.5), [0, -0.5, 0]), look, 1.1), to, k.how === "strike" ? 0.03 : 0.012, k.how === "strike" ? [1, 0.9, 0.7] : [0.75, 0.72, 0.65], 1); }
    if (count < was) verts.fill(0, count * 12, was * 12);
    if (!mesh) mesh = new JitterMatrix(12, "float32", ROOM); mesh.copyarraytomatrix(verts); outlet(2, "jit_matrix", mesh.name);
}

// ---------- the display ----------
let cells = [];
function glyph(c) { const n = c.charCodeAt(0); return n < 32 || n > 126 ? 33 : n - 30; }
function square(x, y, w, hh, c, a, g) { g = g === undefined ? 1 : g; const u = g % 32 * 8, v = Math.floor(g / 32) * 16; for (const [i, j] of [[0, 0], [1, 0], [1, 1], [0, 0], [1, 1], [0, 1]]) cells.push([x + w * i, y + hh * j, 0, (u + i * 8) / 256, (v + j * 16) / 256, 0, 0, 0, c[0], c[1], c[2], a === undefined ? 1 : a]); }
function words(s, x, y, c, a) { for (let i = 0; i < s.length; i++) if (s[i] !== " ") square(x + i * 8, y, 8, 16, c, a, glyph(s[i])); }
const FIGURE = { thighL: [44, 62, 9, 16], shinL: [43, 79, 11, 17], thighR: [25, 62, 9, 16], shinR: [24, 79, 11, 17], pelvis: [26, 52, 26, 9], chest: [22, 27, 34, 24], armL: [58, 29, 7, 16], fistL: [57, 46, 11, 18], armR: [13, 29, 7, 16], fistR: [10, 46, 11, 18], glassL: [58, 10, 9, 17], glassR: [11, 10, 9, 17], glassB: [32, 31, 14, 16], crysL: [47, 10, 8, 15], crysR: [23, 10, 8, 15], crown: [34, 2, 10, 23] };
const INK = (i) => CRYSTALS.includes(i) ? [0.78, 0.52, 1] : GLASS.includes(i) ? [0.5, 0.86, 0.8] : [0, 2, 6, 8].includes(i) ? [0.86, 0.5, 0.28] : [0.72, 0.72, 0.68];
function display(dt) {
    if (newsleft > 0) { newsleft -= dt; if (newsleft <= 0 && !done) { news = ""; drawn = ""; } }
    me.hurt = Math.max(0, me.hurt - dt * 1.6); hudat -= dt; if (hudat > 0) return; hudat = 0.08;
    const a = able(), P = [["E", "slam", "fists"], ["R", "volley", "glass"], ["G", "grab", "rebar"], ["Q", "warp", "crystals"]];
    const key = [side, vat ? 1 : 0, pottext, me.pips, Math.ceil(me.hurt * 6), news, h.load ? 1 : 0, ...parts.map((p) => Math.ceil(p.health * 8) + (p.off ? "x" : "") + (p.on < 1 ? "<" : "") + (clock - (p.hit || -9) < 0.15 ? "!" : "")), ...P.map((q) => a[q[1]] ? Math.ceil(h.wait[q[1]] * 2) : "n"), city.filter((t) => t.down).length].join();
    if (key === drawn) return; drawn = key; cells = [];
    const dim = [0.62, 0.62, 0.66], white_ = [1, 1, 1], red = [1, 0.35, 0.22];
    if (me.hurt > 0) square(0, 0, 640, 360, [0.7, 0.05, 0.02], me.hurt * 0.35); if (me.back > 0) square(0, 0, 640, 360, [0, 0, 0], 0.6);
    const ox = 12, oy = 246; square(ox - 4, oy - 4, 88, 110, [0.02, 0.02, 0.04], 0.5);
    for (const name of ["glassB", ...BODY.filter((k) => k !== "glassB")]) { const i = at_[name], [x, y, w, t] = FIGURE[name], p = parts[i], c = INK(i), v = p.off ? 0 : p.health; square(ox + x, oy + y, w, t, p.off ? [0.4, 0.08, 0.05] : c.map((k) => k * 0.28), 0.9); if (v > 0) square(ox + x, oy + y + t * (1 - v), w, t * v, clock - (p.hit || -9) < 0.15 ? white_ : c, p.on < 1 ? 0.5 : 1); }
    square(104, 286, 190, 68, [0.02, 0.02, 0.04], 0.5);
    P.forEach((q, i) => { const on = a[q[1]], w = h.wait[q[1]], c = !on ? [0.5, 0.16, 0.12] : w > 0 ? dim : white_; words((side === "hulk" ? q[0] + " " : "") + (q[1] === "grab" && h.load ? "throw" : q[1]) + (on ? "" : "  no " + q[2]), 110, 288 + i * 16, c); });
    const left = city.filter((t) => !t.down).length, top = "CITY " + left + "/" + city.length; square(640 - 10 - top.length * 8, 6, top.length * 8 + 6, 18, [0.02, 0.02, 0.04], 0.5); words(top, 640 - 8 - top.length * 8, 7, white_);
    if (side === "hunter") { for (let i = 0; i < 5; i++) square(520 + i * 22, 338, 18, 10, i < me.pips ? red : [0.2, 0.2, 0.22], 0.9); }
    else { for (const [x, y, w, t] of [[314, 179, 5, 2], [321, 179, 5, 2], [319, 174, 2, 5], [319, 181, 2, 5]]) square(x, y, w, t, white_, 0.7); }
    const help = side === "hunter" ? "E pull  R strike  G saw  B cauldron  Z be it" : "WASD walk  V cry  B cauldron  Z get off"; square(640 - 10 - help.length * 8, 316, help.length * 8 + 6, 18, [0.02, 0.02, 0.04], 0.4); words(help, 640 - 8 - help.length * 8, 317, dim);
    if (vat) { square(8, 6, 228, 34, [0.02, 0.02, 0.04], 0.55); INGREDIENTS.forEach((m, i) => { square(12 + i * 22, 9, 18, 9, m.color.map((v) => Math.min(1, v * 1.15 + 0.06))); words(String((i + 1) % 10), 17 + i * 22, 21, white_); }); }
    if (pottext) { const s = pottext.slice(0, 60); square(8, 42, s.length * 8 + 8, 18, [0.02, 0.02, 0.04], 0.5); words(s, 12, 43, dim); }
    if (news) { const rows = [""]; for (const w of news.split(" ")) if ((rows[rows.length - 1] + w).length > 60) rows.push(w + " "); else rows[rows.length - 1] += w + " "; rows.forEach((s, i) => { s = s.trim(); square(320 - s.length * 4 - 4, 62 + i * 18, s.length * 8 + 8, 18, [0.02, 0.02, 0.04], 0.55); words(s, 320 - s.length * 4, 63 + i * 18, done ? [1, 0.85, 0.5] : white_); }); }
    const old = pane; pane = new JitterMatrix(12, "float32", cells.length); cells.forEach((v, i) => pane.setcell1d(i, ...v)); outlet(3, "jit_matrix", pane.name); outlet(3, "enable", 1); if (old) old.freepeer();
}

// ---------- keys, the view, and every frame ----------
function view(walking, ...v) { if (v.length < 12) return; eye = v.slice(0, 3); rights = unit(v.slice(3, 6)); look = v.slice(9, 12); }
function steer(f, r, up, run) { if (f === "off") reins = { f: 0, r: 0, run: 0 }; else reins = { f, r, run }; }
function keydown(code) {
    const c = code >= 65 && code <= 90 ? code + 32 : code, k = String.fromCharCode(c); if (!map || held[k]) return; held[k] = 1;
    if (k === "z") swap(); else if (k === "t") again(); else if (k === "n") outlet(0, "travel", map.next || "hulk-city"); else if (k === "b" || k >= "0" && k <= "9") cauldronkey(k, c);
    else if (side === "hunter" && k === "v") outlet(6, "keydown", c); else if (side === "hulk" && c === 32) { if (vat) spill("You kick the cauldron over."); }
    else if (side === "hunter") { if (k === "r") { if (clock < me.ready) return; me.ready = clock + params.reload; } if ("erg".includes(k) && me.back <= 0) outlet(0, "keydown", c); }
    else if (k === "e") power("slam"); else if (k === "r") power("volley"); else if (k === "g") power("grab"); else if (k === "q") power("warp"); else if (k === "v") cry(Math.abs(h.v) > 3 || crew.some((c) => !(c.out > 0) && flat(c.q, h.pos) < 22) ? "roar" : "call");
}
function keyup(code) { const c = code >= 65 && code <= 90 ? code + 32 : code, k = String.fromCharCode(c); delete held[k]; if (k >= "0" && k <= "9") outlet(6, "keyup", c); if ("erg".includes(k)) outlet(0, "keyup", c); }
// ---------- for trying things out ----------
function visit(name) {
    const z = map && (map.zones || {})[name]; if (!z) { if (map) say("This map has no place called " + name + "."); return; }
    if (side === "hunter") { outlet(1, "teleport", z[0], 1.65, z[1], z[2] || 0, 0); me.safe = 4; } h.pos = [z[3], 0, z[4]]; h.hard = 1; h.goal = null; h.route = null; for (const s of [0, 1]) h.feet[s] = { at: add(h.pos, leftward(), s ? -1.1 : 1.1), from: null, to: null, k: 1 }; bent = {};
}
function freeze(v) { calm = v ? 1 : 0; say(calm ? "It stands still." : "It moves again."); }
function safe(v) { immune = v ? 1 : 0; say(immune ? "Nothing hurts you." : "You can be hurt."); }
let spent = 0;
function stats() { const s = "frame " + spent.toFixed(2) + " ms here, " + city.filter((t) => !t.down).length + " of " + city.length + " standing, " + cars.length + " cars, speed " + Math.abs(h.v).toFixed(1) + " m/s, brew " + Math.round(B.strength * 100) + "%"; post("psx.hulk: " + s + "\n"); say(s); return s; }
function smash(name) { const i = at_[name]; if (i !== undefined && !parts[i].off) doom.push({ n: i, at: clock }); }
function set(k, v) { if (k in params) params[k] = v; }
function bang() {
    const now = Date.now(), dt = last ? clamp((now - last) / 1000, 0, 0.05) : 0; last = now; if (!map || !h) return; clock += dt;
    me.safe = Math.max(0, me.safe - dt); if (side === "hunter" && !(me.hurt > 0) && me.pips > 0 && me.pips < 5) { me.rest = (me.rest || 0) + dt; if (me.rest > 11) { me.rest = 0; me.pips++; } }
    if (me.back > 0) { me.back -= dt; if (me.back <= 0) { me.pips = 5; me.safe = 4; outlet(1, "respawn"); } }
    const t = side === "hulk" ? dt : dt * B.time; airs(dt); powers(t); walk(t, side === "hulk" ? reins : mind(t)); skeleton(t); grinding(dt); moods(dt); mending(); flying(t); posse(dt);       // a brew can slow the other side down, and you not
    if (side === "hulk") { const q = add(h.pos, [0, h.hip + 2.4, 0]); outlet(1, "ride", q[0], q[1], q[2], 0, h.yaw, 8.5, h.v, h.beat, h.hard, 0); h.hard = 0; }
    draw(); display(dt); spent += (Date.now() - now - spent) * 0.03;
}
