// psx.overworld.js : travel between scenes, in [js psx.overworld.js]. Used by psx_overworld.maxpat.
// The overworld is a normal scene whose file also lists gates. Walk into one and you are taken through a few of
// its scenes, in an order shuffled from the seed. Each has a turning gate somewhere you can walk to: that leads on,
// and the last one leads back. Scenes that are not built are passed over.
// in:  bang = every frame, after psx.walk.js and psx.scenes.js
//      start | home | next (or keys O and N) | stops 3 = scenes per trip | vary 2 = that many more or fewer, chosen by what you remember | seed 1, 0 = different every time
//      go <gate name> | test 6 = show every built scene for 6 seconds each and list the slowest | stop = end that
//      w_pos x y z (hook from psx.walk.js) | gate x y z yaw (its answer to gatespot) | key <code> | chance <0 to 1> from psx.memory.js
// out: 0 psx.scenes.js  1 psx.walk.js  2 gate mesh  3 jit.gl.layer (fade)  4 text for the patch
// Speeds are written to psx_performance.csv beside the patch, one line per visit.
autowatch = 1;
outlets = 5;

var HUB = "overworld", BUILTIN = ["dungeon", "city", "mars", "hangar", "fossils", "reef", "statues", "anatomy", "colossus"];
var FADE = 0.45, HOLD = 4;              // seconds each way, frames kept dark after loading
var gates = [], built = {}, bags = {}, perTrip = 3, spread = 2, luck = -1, seedset = 1, salt = 1;
var place = "", trip = null, pos = [0, 0, 0], out = null, armed = 0, facing = 0;
var fade = null, clock = 0, last = 0, testing = null, rows = [], visit = null;

function readjson(name) {
    var f = new File(name, "read"), text = "", part;
    if (!f.isopen) return null;
    while (f.position < f.eof) { part = f.readstring(16384); if (!part) break; text += part; }
    f.close();
    try { return JSON.parse(text); } catch (e) { post("psx.overworld: " + name + " is damaged\n"); return null; }
}
function say() { outlet(4, "set", arrayfromargs(arguments).join(" ")); }

// ---- chance, the same on every machine for the same seed ----
function random(n) {                    // mulberry32
    return function () {
        n = (n + 0x6D2B79F5) | 0;
        var t = Math.imul(n ^ (n >>> 15), 1 | n);
        t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
        return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
    };
}
if (!Math.imul) Math.imul = function (a, b) { return ((a & 0xffff) * b + ((((a >>> 16) * b) & 0xffff) << 16)) | 0; };
function hash(s) { var h = 2166136261; for (var i = 0; i < s.length; i++) h = Math.imul(h ^ s.charCodeAt(i), 16777619); return h; }
function shuffled(list, r) {
    var a = list.slice(), i, j, t;
    for (i = a.length - 1; i > 0; i--) { j = Math.floor(r() * (i + 1)); t = a[i]; a[i] = a[j]; a[j] = t; }
    return a;
}
// Each gate deals its scenes like a pack of cards: all of them come up before any comes up twice.
function draw(g, count) {
    var pool = g.scenes.filter(function (n) { return built[n]; }), b, take = [], n;
    if (!pool.length) pool = BUILTIN;
    b = bags[g.name] || (bags[g.name] = { round: 0, left: [] });
    count = Math.min(count, pool.length);
    while (take.length < count) {
        if (!b.left.length) b.left = shuffled(pool, random(hash(g.name) + salt * 7919 + 104729 * b.round++));
        for (n = 0; n < b.left.length && take.indexOf(b.left[n]) >= 0; n++);
        take.push(b.left.splice(n < b.left.length ? n : 0, 1)[0]);
    }
    return take;
}

// ---- settings ----
function look() {                       // what is there to visit
    var list = readjson("psx_scene_list.json") || [], i, s = readjson("psx_" + HUB + "_scene.json");
    built = {};
    for (i = 0; i < BUILTIN.length; i++) built[BUILTIN[i]] = 1;
    for (i = 0; i < list.length; i++) if (list[i] != HUB) built[list[i]] = 1;
    gates = s && s.portals || [];
    return !!s && list.indexOf(HUB) >= 0;
}
function start() {
    if (!look()) { say("The overworld is not built yet: run python tools/build_overworld.py, then click start"); return; }
    outlet(0, "keep", HUB); outlet(1, "keep", HUB);
    seed(seedset); testing = null; trip = null; place = "";
    travel(HUB, null);
}
function seed(v) { seedset = v; salt = v || (Date.now() % 1000003); bags = {}; }
function stops(v) { perTrip = Math.max(1, Math.floor(v)); }
function vary(v) { spread = Math.max(0, Math.floor(v)); }
function chance(v) { luck = v; }        // made from everything psx.memory.js remembers, so how long a trip is depends on what you have looked at
function howmany() {
    if (luck < 0) return perTrip;       // nothing remembered yet
    var least = Math.max(1, perTrip - spread), most = perTrip + spread;
    return Math.min(least + Math.floor(luck * (most - least + 1)), most);
}

// ---- going places ----
function travel(name, arrive) { if (!fade || fade.stage == "in") fade = { stage: "out", t: 1 - level, name: name, arrive: arrive }; }
function go(name) {
    for (var i = 0; i < gates.length; i++) if (gates[i].name == name) { enter(gates[i]); return; }
    post("psx.overworld: gates are " + gates.map(function (g) { return g.name; }).join(" ") + "\n");
}
function enter(g) {
    if (fade && fade.stage != "in") return;
    trip = { gate: g, list: draw(g, howmany()), at: 0 };
    travel(trip.list[0], null);
}
function next() {
    if (fade && fade.stage != "in") return;
    if (testing) { testing.until = 0; return; }
    if (!trip) return;
    if (++trip.at < trip.list.length) travel(trip.list[trip.at], null); else home();
}
function home() {
    if (fade && fade.stage != "in") return;
    var g = trip && trip.gate, a = g ? g.turn * Math.PI / 180 : 0;
    testing = null;
    // set down a few steps in front of the gate you left by, looking away from it
    travel(HUB, g ? [g.pos[0] + Math.sin(a) * 6.5, g.pos[1] + 2.2, g.pos[2] + Math.cos(a) * 6.5, g.turn + 180] : null);
    trip = null;
}
function test(seconds) {
    if (!look() && !gates.length) return;
    var names = [], n;
    for (n in built) names.push(n);
    names.push(HUB); trip = null;
    testing = { list: names, at: -1, seconds: Math.max(seconds || 6, 1), until: 0, from: rows.length };
}
function stop() { if (testing) { testing = null; home(); } }
function key(code) {
    var c = String.fromCharCode(code).toLowerCase();
    if (c == "n") next(); else if (c == "o" && place != HUB) home();
}
function w_pos(x, y, z) { pos = [x, y, z]; }
function gate(x, y, z, yaw) {
    if (place == HUB || testing) return;
    out = [x, y, z]; armed = 0; facing = yaw;
    outlet(2, "position", x, y, z); outlet(2, "rotatexyz", 0, yaw, 0); outlet(2, "enable", 1);
}

// ---- every frame ----
var level = 1;
function shade(v) { level = v; outlet(3, "color", v, v, v, 1); }
function bang() {
    var now = Date.now(), ms = last ? now - last : 0, dt = Math.min(ms, 100) / 1000;
    last = now; clock += dt;
    if (out) outlet(2, "rotatexyz", 0, facing + 50 * Math.sin(clock * 0.8), 0);      // turns to and fro, so it never shows only its edge
    if (fade) step(dt, now);
    else {
        if (visit) { visit.times.push(ms); visit.sum += ms; }
        if (testing) { if (now >= testing.until) advance(); }
        else if (place == HUB) atgates();
        else if (out) atexit();
    }
}
function step(dt, now) {
    if (fade.stage == "out") {
        fade.t += dt / FADE; shade(Math.max(0, 1 - fade.t));
        if (fade.t >= 1) fade.stage = "load";                   // one fully dark frame is drawn before the wait
    } else if (fade.stage == "load") {
        leave();
        var t0 = Date.now();
        arrive(fade.name, fade.arrive);
        fade.stage = "hold"; fade.frames = 0; fade.t0 = t0;
    } else if (fade.stage == "hold") {
        if (++fade.frames >= HOLD) { visit.load = now - fade.t0; fade.stage = "in"; fade.t = 0; }
    } else {
        fade.t += dt / FADE; shade(Math.min(1, fade.t));
        if (fade.t >= 1) { fade = null; if (testing) testing.until = now + testing.seconds * 1000; }
    }
}
function arrive(name, at) {
    place = name; out = null; armed = 0;
    outlet(2, "enable", 0);
    outlet(0, "scene", name);
    outlet(0, "walk", testing ? 0 : 1);
    if (!testing) {
        if (at) outlet(1, "teleport", at[0], at[1], at[2], at[3], 0);
        if (name != HUB) outlet(1, "gatespot", 24);
    }
    visit = { name: name, times: [], sum: 0, load: 0, size: size(name) };
    if (testing) say("Testing", testing.at + 1, "of", testing.list.length + ":", name);
    else if (name == HUB) say("The overworld. Walk into a painting or a gate.");
    else if (trip) say(trip.gate.title + ",", trip.at + 1, "of", trip.list.length + ":", name + ".  Find the turning gate, or N = next, O = back");
    else say(name);
}
function near(p, r) { var x = pos[0] - p[0], z = pos[2] - p[2], y = pos[1] - p[1]; return x * x + z * z < r * r && y > -1 && y < 9; }
function atgates() {
    var hit = null, i;
    for (i = 0; i < gates.length; i++) if (near(gates[i].pos, gates[i].radius || 2.4)) hit = gates[i];
    if (!hit) armed = 1; else if (armed) enter(hit);             // leave the gate you were put down by first
}
function atexit() {
    if (!near(out, 1.15)) armed = 1; else if (armed) next();
}

// ---- how fast was it ----
function size(name) {                   // triangles, from the size of the mesh file
    var f = new File("psx_" + name + ".jxf", "read"), n = f.isopen ? Math.floor(f.eof / 144) : 0;
    f.close(); return n;
}
function leave() {
    var v = visit; visit = null;
    if (!v || v.times.length < 10) return;
    var t = v.times.slice().sort(function (a, b) { return a - b; }), mean = v.sum / t.length;
    rows.push({ name: v.name, triangles: v.size, load: v.load, seconds: v.sum / 1000, fps: 1000 / mean, slow: t[Math.floor(t.length * 0.99)], worst: t[t.length - 1] });
    write();
}
function write() {
    var folder = "", f;
    try { folder = String(this.patcher.filepath || "").replace(/[^\/\\]*$/, ""); } catch (e) {}
    f = new File(folder + "psx_performance.csv", "write", "TEXT");
    if (!f.isopen) { post("psx.overworld: could not write psx_performance.csv\n"); return; }
    f.eof = 0; f.writeline("order,scene,triangles,load_ms,seconds,fps,slowest_1_percent_ms,worst_ms");
    for (var i = 0; i < rows.length; i++) {
        var r = rows[i]; f.writeline([i + 1, r.name, r.triangles, r.load, r.seconds.toFixed(1), r.fps.toFixed(1), r.slow, r.worst].join(","));
    }
    f.close();
}
function advance() {
    if (++testing.at < testing.list.length) { travel(testing.list[testing.at], null); return; }
    var from = testing.from;
    leave(); report(from); testing = null; trip = null; place = ""; travel(HUB, null);
}
function report(from) {
    var r = rows.slice(from), i;
    if (!r.length) return;
    post("psx.overworld: " + r.length + " scenes tested. Slowest:\n");
    r.sort(function (a, b) { return a.fps - b.fps; });
    for (i = 0; i < Math.min(8, r.length); i++) post("   " + r[i].fps.toFixed(1) + " fps  " + r[i].name + "  (" + r[i].triangles + " triangles, " + r[i].load + " ms to load)\n");
    say("Tested", r.length, "scenes. Slowest:", r[0].name, "at", r[0].fps.toFixed(1), "fps. All are in psx_performance.csv");
}
