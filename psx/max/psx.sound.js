// psx.sound.js : what a scene sounds like from where you stand, in [v8 psx.sound.js].
// Reads psx_<scene>_sound.json and plays from psx_<scene>_sounds.wav, both written by tools/build_sound.py from sounds/scenes.
// in:  scene <name>, view <...>, time <seconds> every frame (psx.scenes.js, last outlet)
//      step walk|run, jump, land <speed>, heard <n> 0|1 (psx.walk.js, middle outlet) | loaded (the bank has been read)
//      pot x y z | pot off   the cauldron of psx.cauldron.js
//      sung <id> <from> <samples> <back> <semitones> <gain> <near> <far> x y z <name> <torn>, singing <id> <semitones> <gain> x y z <torn>, unsung <id>   a note that a doodle holds for you
//      cry <id> <from> <samples> x y z <gain> <near> <far> <name>, crying <id> x y z   a doodle of psx.doodle.js was touched, and where it is while it sounds. It is in buffer~ psxcries
//      fluid 1|0             the pool of psx.fluid.js, which also sends cues: fluidx y z (its shore nearest to you), fluidsway, fluidwade, fluidwet, fluidswirl, fluidpour, fluidthick, fluidheat, fluidsplash
//      play <name> | stop <name> | set <name> <field> <value or formula> | unset <name> | cue <word> <number>
//      mute 0|1 (or the M key) | level 0..1 | reverb 1. | solo <name>, solo = all again | report | reload
//      scramble, scramble_seed, scramble_cells, scramble_shift (psx.scenes.js): the texture scramble, done to the sound bank
//      glitch 0..1 = how much of that reaches the sound
// out: 0 poly~ psx_voice  1 gen~ psx_roomdsp  2 buffer~ psxbank  3 psx.walk.js  4 text for the patch
//      5 start <name>, stop <name>, scene <name>: hang anything you like on these
autowatch = 1;
outlets = 6;

const VOICES = 24, SPEED = 343, RATE = 22050;
const KINDS = { tone: 1, wind: 2, buzz: 3, cry: 4 };
// size, wall, damp, level
const ROOMS = { none: [0.1, 0, 4000, 0], closet: [0.04, 0.35, 2500, 0.5], room: [0.12, 0.45, 3200, 0.5], hall: [0.42, 0.66, 3600, 0.6],
                church: [0.82, 0.8, 3000, 0.7], cavern: [1, 0.84, 1700, 0.75], pipe: [0.22, 0.86, 1500, 0.65], valley: [0.95, 0.42, 1200, 0.32] };
const GLIDE = ["gain", "room", "side", "front", "cut", "speed", "freq", "color"];
const FORMULAS = ["gain", "pitch", "freq", "color", "muffle", "room"];

let bank = "", scenename = "", data = null, emitters = [], voices = [], ready = 0, waited = 0, visits = {}, cues = {}, given = {};
let picture = 0, clock = 0, last = 0, cam = null, eye = null, home = null, pace = 0, still = 0, moved = 0, mspeed = 0, mvel = [0, 0, 0], mlast = null;
let quiet = 99, hush = 0, air = 0, footsteps = 0, muted = 0, loud = 0.8, wet = 1, only = "", follow_ = 1, torn = { scramble: 0, seed: 0, cells: 16, shift: 0 }, tornsent = {}, ray = 0, talk = 0, sent = "";
for (let i = 0; i < VOICES; i++) voices.push({ n: i + 1, by: null, sent: {}, free: 0, go: 0, fresh: 0 });

// ---- small helpers ----
function readjson(file) {
    const f = new File(file, "read");
    let text = "";
    if (!f.isopen) return null;
    while (f.position < f.eof) { const part = f.readstring(16384); if (!part) break; text += part; }
    f.close();
    try { return JSON.parse(text); } catch (e) { post("psx.sound: " + file + " is damaged\n"); return null; }
}
const has = (o, k) => Object.prototype.hasOwnProperty.call(o, k);
const clamp = (v, a, b) => Math.min(b, Math.max(a, v));
const between = (v) => Array.isArray(v) ? v[0] + (v[1] - v[0]) * Math.random() : +v;
const smooth = (a, b, x) => { const u = clamp((x - a) / (b - a || 1e-6), 0, 1); return u * u * (3 - 2 * u); };
const chance = (n) => { const s = Math.sin(n * 127.1 + 311.7) * 43758.5453; return s - Math.floor(s); };
const noise = (x, k) => { const i = Math.floor(x), f = x - i, u = f * f * (3 - 2 * f), s = (k || 0) * 57; return chance(i + s) * (1 - u) + chance(i + 1 + s) * u; };

// ---- formulas: a small calculator, so a scene file can never run anything else ----
const CALLS = { sin: Math.sin, cos: Math.cos, abs: Math.abs, sqrt: (x) => Math.sqrt(Math.max(x, 0)), exp: Math.exp, floor: Math.floor, min: Math.min, max: Math.max,
                pow: Math.pow, clamp: clamp, smooth: smooth, noise: noise, pulse: (x, w) => x - Math.floor(x) < (w === undefined ? 0.5 : w) ? 1 : 0, random: () => Math.random() };
const LEVELS = [["||"], ["&&"], ["<", ">", "<=", ">=", "==", "!="], ["+", "-"], ["*", "/", "%"]];
const DO = {
    "||": (a, b) => a || b ? 1 : 0, "&&": (a, b) => a && b ? 1 : 0, "<": (a, b) => a < b ? 1 : 0, ">": (a, b) => a > b ? 1 : 0, "<=": (a, b) => a <= b ? 1 : 0,
    ">=": (a, b) => a >= b ? 1 : 0, "==": (a, b) => a == b ? 1 : 0, "!=": (a, b) => a != b ? 1 : 0, "+": (a, b) => a + b, "-": (a, b) => a - b,
    "*": (a, b) => a * b, "/": (a, b) => a / (b || 1e-9), "%": (a, b) => a - Math.floor(a / (b || 1e-9)) * b
};
function formula(text) {
    const words = String(text).match(/\d*\.?\d+(?:e-?\d+)?|[a-z_][a-z_0-9]*|<=|>=|==|!=|&&|\|\||\S/gi) || [];
    let at = 0;
    const take = (w) => { if (words[at] !== w) throw "expected " + w + " in: " + text; at++; };
    const choice = () => {
        const a = level(0);
        if (words[at] !== "?") return a;
        at++; const b = choice(); take(":"); const c = choice();
        return (v) => a(v) ? b(v) : c(v);
    };
    const level = (n) => {
        if (n == LEVELS.length) return single();
        let a = level(n + 1);
        while (LEVELS[n].includes(words[at])) { const f = DO[words[at++]], l = a, r = level(n + 1); a = (v) => f(l(v), r(v)); }
        return a;
    };
    const single = () => {
        const w = words[at++];
        if (w === undefined) throw "unfinished: " + text;
        if (w === "-") { const a = single(); return (v) => -a(v); }
        if (w === "!") { const a = single(); return (v) => a(v) ? 0 : 1; }
        if (w === "(") { const a = choice(); take(")"); return a; }
        if (/^[\d.]/.test(w)) { const n = +w; return () => n; }
        if (!/^[a-z_]/i.test(w)) throw "did not expect " + w + " in: " + text;
        if (words[at] !== "(") return (v) => has(v, w) ? v[w] : has(cues, w) ? cues[w] : 0;
        if (!has(CALLS, w)) throw "no function called " + w;
        const args = []; at++;
        while (words[at] !== ")") { args.push(choice()); if (words[at] === ",") at++; else if (words[at] !== ")") throw "missing ) in: " + text; }
        at++;
        return (v) => CALLS[w](...args.map((a) => a(v)));
    };
    const f = choice();
    if (at < words.length) throw "did not expect " + words[at] + " in: " + text;
    return f;
}
// a number stays a number, a string becomes a formula
function value(v, fallback, who) {
    if (v === undefined || v === null) return () => fallback;
    if (typeof v == "number") return () => v;
    try { return formula(v); } catch (e) { post("psx.sound: " + who + ": " + e + "\n"); return () => fallback; }
}

// ---- a scene arrives ----
function scene(name) {
    if (scenename) for (const e of emitters) if (e.voice) outlet(5, "stop", e.name);
    voices.forEach(release);
    scenename = name; visits[name] = (visits[name] || 0) + 1; given = {}; ready = 0; waited = 0;
    data = readjson("psx_" + name + "_sound.json"); emitters = [];
    clock = moved = still = pace = footsteps = hush = 0; quiet = 99; eye = home = mlast = null; mvel = [0, 0, 0]; mspeed = 0;
    if (data) {
        emitters = (data.emitters || []).map(emitter);
        room();
        bank = data.bank || ""; if (!bank) ready = 1;         // read a moment later, when the outgoing sounds have faded
        if (potat) potsounds();
        if (pooled) poolsounds();
    } else { outlet(1, "r_level", 0); outlet(4, "set", "No sound in this scene yet"); }
    outlet(5, "scene", name); sent = "";
}
function reload() { if (scenename) { visits[scenename]--; scene(scenename); } }
function loaded() { if (!bank) ready = 1; }
function room() {
    const r = data.room || {}, k = ROOMS[r.kind] || ROOMS.room, own = (key, i) => r[key] === undefined ? k[i] : r[key];
    outlet(1, "r_size", own("size", 0)); outlet(1, "r_wall", clamp(own("wall", 1), 0, 0.92)); outlet(1, "r_damp", own("damp", 2)); outlet(1, "r_level", own("level", 3) * wet);
    master();
}
function master() { outlet(1, "r_master", muted ? 0 : 1.6 * loud * (data && data.level !== undefined ? data.level : 1)); }

function emitter(d, i) {
    const who = scenename + "/" + d.name, e = { d: d, i: i, name: d.name, voice: null, f: {}, plays: 0, started: -1e9, wet: d.room, at: null, clear: 1, open: 1, was: 0, turn: 0, vel: null, r: Math.random() };
    for (const k of FORMULAS) e.f[k] = value(d[k], { gain: 1, freq: 110, color: 0.3, room: 1 }[k] || 0, who + " " + k);
    e.when = d.when === undefined ? null : value(d.when, 0, who + " when");
    if (Array.isArray(d.pos)) e.pos = d.pos.map((v) => value(v, 0, who + " pos"));
    e.sounds = [].concat(d.sound);
    e.kind = KINDS[e.sounds[0]] || 0;
    // what goes on by itself, and what is a single event
    e.steady = !d.every && !d.after && !d.notes && (e.kind > 0 || !!(data.samples[e.sounds[0]] || [])[2]);
    e.next = d.every ? clock + between(d.first === undefined ? [0, d.every[1] === undefined ? d.every : d.every[1]] : d.first) : 1e12;
    if (d.breathe) { e.phase = 3; e.until = between(d.first === undefined ? [0, between(d.breathe[3])] : d.first); }
    return e;
}

// ---- voices ----
function put(v, k, x) {                 // only what has changed is sent
    const old = v.sent[k];
    if (old === x || old !== undefined && GLIDE.includes(k) && x !== 0 && Math.abs(old - x) < 1e-3 * Math.abs(old) + 1e-5) return;
    v.sent[k] = x; outlet(0, "setvalue", v.n, "v_" + k, x);
}
function release(v) {
    if (v.by) { v.by.voice = null; v.by = null; }
    if (v.sent.gain) { put(v, "fade", 0.08); put(v, "gain", 0); put(v, "room", 0); v.free = Date.now() + 500; }
}
function claim(e) {
    const now = Date.now();
    let v = voices.find((q) => !q.by && now >= q.free);
    if (!v) {                           // all taken: the quietest gives way, if it is quieter than this
        v = voices.slice().sort((a, b) => (a.sent.gain || 0) - (b.sent.gain || 0))[0];
        if (!e || (v.sent.gain || 0) > (e.loud || 0)) return null;
        if (v.by) { v.by.voice = null; v.by = null; }
    }
    v.by = e; e.voice = v; v.go++; v.fresh = 1;
    return v;
}
function begin(e, over) {               // start a sound
    const d = e.d, o = over || {};
    let pick = 0;
    if (!ready) return;
    if (e.sounds.length > 1) {
        if (d.order == "turns") pick = e.plays % e.sounds.length;
        else { pick = Math.floor(Math.random() * (e.sounds.length - 1)); if (pick >= e.pick) pick++; }      // not the same one twice
    }
    e.pick = pick;
    e.shift = o.shift || 0;
    if (d.notes) {
        const note = d.notes[(d.order == "random" ? Math.floor(Math.random() * d.notes.length) : e.turn++) % d.notes.length];
        if (note === null) return;      // a rest
        e.shift += note;
    }
    if (d.vary) e.shift += between([-d.vary, d.vary]);
    e.spot = null; e.at = null; e.vel = null;
    if (d.around && eye) {
        const a = Math.random() * 6.2832, r = between(d.around);
        e.spot = [eye[0] + r * Math.sin(a), eye[1] - 1.6 + between(d.height || [0, 2]), eye[2] + r * Math.cos(a)];
    } else if (d.places && !e.steady) e.spot = near1(d, d.places[Math.floor(Math.random() * d.places.length)]);
    e.started = clock; e.plays++; e.push = o.gain === undefined ? 1 : o.gain;
    if (!e.voice) {
        e.here = place(e); e.loud = strength(e, e.here);
        if (e.loud < 0.0006 && !e.steady) { e.ends = clock; follow(e); return; }        // too far off to hear, but it happened
        if (!claim(e)) return;
    } else { e.voice.go++; }
    const s = data.samples[e.sounds[pick]] || [0, 0, 0], v = e.voice;
    put(v, "kind", e.kind); put(v, "fade", e.steady ? 0.25 : 0.001);
    if (d.cry) { put(v, "from", d.cry[0]); put(v, "len", d.cry[1]); put(v, "back", d.cry[2] || 0); put(v, "loop", d.cry[2] > 0 ? 1 : 0); }
    if (!e.kind) { put(v, "from", s[0]); put(v, "len", s[1]); put(v, "loop", s[2]); }
    e.ends = e.steady ? 1e12 : clock + (d.cry ? d.cry[1] / RATE / speedof(e, vars(e)) + 0.05 : e.kind ? between(d.lasts || 2) : s[1] / RATE / speedof(e, vars(e)) + 0.05);
    update(e, 0);
    if (v.fresh) { put(v, "new", v.go); v.fresh = 0; }
    put(v, "go", v.go);
    if (!e.steady) follow(e);
    outlet(5, "start", e.name);
}
function follow(e) {                    // others that answer this one
    for (const q of emitters) if (q.d.after == e.name && Math.random() < (q.d.chance === undefined ? 1 : q.d.chance)) q.next = clock + between(q.d.delay || 0);
    if (e.d.alone) hush = Math.max(hush, e.ends + between(data.silence || 0));
}
function end(e) { if (e.voice) { release(e.voice); outlet(5, "stop", e.name); } }

// ---- where, how loud, how high ----
function near1(d, p) {                  // the copy of a repeating street's lamp that is closest to you
    if (!d.repeat || !eye) return p;
    return p.map((v, k) => d.repeat[k] ? v + Math.round((eye[k] - v) / d.repeat[k]) * d.repeat[k] : v);
}
function place(e) {
    const d = e.d, o = d.offset || [0, 0, 0];
    if (e.spot) return e.spot;
    if (d.on == "mover") return home ? [home[0] + o[0], home[1] + o[1], home[2] + o[2]] : null;
    if (e.pos) { const v = vars(e); return near1(d, e.pos.map((f) => f(v))); }
    if (d.places && eye) {              // one sound for many places: it comes from the nearest
        let best = null, far = 1e18;
        for (let p of d.places) { p = near1(d, p); const q = dist2(p, eye); if (q < far) { far = q; best = p; } }
        return best;
    }
    return null;
}
const dist2 = (a, b) => (a[0] - b[0]) ** 2 + (a[1] - b[1]) ** 2 + (a[2] - b[2]) ** 2;
function vars(e) {
    const p = e.here, v = world();
    v.r = e.r; v.plays = e.plays; v.since = clock - e.started;
    v.dist = 0; v.facing = 1;
    if (p && eye) {
        const r = [p[0] - eye[0], p[1] - eye[1], p[2] - eye[2]], l = Math.sqrt(r[0] * r[0] + r[1] * r[1] + r[2] * r[2]) || 1;
        v.dist = l; v.facing = (r[0] * cam.fwd[0] + r[1] * cam.fwd[1] + r[2] * cam.fwd[2]) / l;
    }
    return v;
}
let shared = null;
function world() {
    if (!shared) {
        const h = new Date();
        shared = { t: clock, now: picture, x: eye ? eye[0] : 0, y: eye ? eye[1] : 0, z: eye ? eye[2] : 0, mx: home ? home[0] : 0, my: home ? home[1] : 0, mz: home ? home[2] : 0,
                   mdist: home && eye ? Math.sqrt(dist2(home, eye)) : 1e6, mspeed: mspeed, speed: pace, still: still, moved: moved, air: air, steps: footsteps,
                   quiet: quiet, visits: visits[scenename] || 1, walking: cam ? cam.walking : 0, hour: h.getHours() + h.getMinutes() / 60 };
    }
    return Object.assign({}, shared);
}
function base(e, v) {                   // loudness at the source
    const g = Math.max(0, e.f.gain(v)) * (e.push === undefined ? 1 : e.push) * e.open;
    return only && only != e.name || !isFinite(g) ? 0 : Math.min(g, 2);
}
function reach(e, p) {                  // what is left of it here
    if (!p || !eye) return 1;
    const a = e.d.near === undefined ? 2 : e.d.near, b = e.d.far === undefined ? 30 : e.d.far;
    return clamp((b - Math.sqrt(dist2(p, eye))) / Math.max(b - a, 0.01), 0, 1) ** 2;
}
function strength(e, p) { return base(e, vars(e)) * reach(e, p); }
function speedof(e, v) { return clamp(Math.pow(2, ((e.shift || 0) + e.f.pitch(v)) / 12), 0.05, 8); }
function update(e, dt) {
    const v = e.voice, d = e.d, p = place(e), fresh = !e.at;
    e.here = p;
    if (d.cry) put(v, "torn", (e.torn || 0) * follow_);          // a call has it in its samples already
    let bend = 1, side = 0, front = 1, cut = 16000;
    if (p && eye) {
        const r = [p[0] - eye[0], p[1] - eye[1], p[2] - eye[2]], l = Math.sqrt(dist2(p, eye)) || 0.01, w = Math.min(1, l / 1.2);      // inside a metre it closes round you
        const dot = (q) => (r[0] * q[0] + r[1] * q[1] + r[2] * q[2]) / l;
        side = dot(cam.side) * w; front = 1 - (1 - dot(cam.fwd)) * w;
        // rising as it comes, falling as it goes
        if (!fresh && dt > 0 && d.doppler !== 0) {
            const rate = (l - e.dist) / dt;
            e.vel = Math.abs(rate) > 90 ? e.vel || 0 : (e.vel || 0) + (rate - (e.vel || 0)) * (1 - Math.exp(-dt / 0.08));
            bend = clamp(SPEED / Math.max(SPEED + e.vel * (d.doppler === undefined ? 1 : d.doppler), 60), 0.4, 2.5);
        }
        e.dist = l; e.at = p;
        cut = 16000 * Math.exp(-l / 90);                        // air
        e.clear += ((e.hit ? 0 : 1) - e.clear) * (1 - Math.exp(-dt / 0.15));
        if (fresh) e.clear = e.hit ? 0 : 1;
        cut *= Math.pow(0.05, 1 - e.clear);                     // a wall in the way
    }
    const q = vars(e), full = base(e, q) * (p ? 0.55 + 0.45 * e.clear : 1), left = reach(e, p), g = full * left, send = Math.max(0, e.f.room(q));
    e.loud = g;
    cut = clamp(cut * Math.pow(0.02, clamp(e.f.muffle(q), 0, 1)), 60, 16000);
    put(v, "speed", speedof(e, q) * bend);
    if (e.kind) { put(v, "freq", clamp(e.f.freq(q) * Math.pow(2, ((e.shift || 0) + e.f.pitch(q)) / 12) * bend, 0.1, 12000)); put(v, "color", clamp(e.f.color(q), 0, 1)); }
    put(v, "side", side); put(v, "front", front); put(v, "cut", cut);
    put(v, "wide", d.wide === undefined ? (p ? 0 : 1) : d.wide);
    put(v, "gain", g < 0.0002 ? 0 : g);
    put(v, "room", g < 0.0002 ? 0 : 0.6 * send * full * Math.sqrt(left));       // the room carries further than the sound itself
}

// ---- every frame ----
function scramble(v) { torn.scramble = v; }
function scramble_seed(v) { torn.seed = v; }
function scramble_cells(v) { torn.cells = v; }
function scramble_shift(x, y) { torn.shift = x + (y || 0) / 16; }
function glitch(v) { follow_ = clamp(v, 0, 1); }
function tear() {                       // the same amount, seed and cell size as the picture: 4 cells = half a second at a time, 64 = crumbs
    const now = { scramble: torn.scramble * follow_, seed: torn.seed % 1024, block: Math.max(64, Math.round(2 * RATE / Math.max(torn.cells, 1))), slide: torn.shift % 1, total: data ? data.length || 0 : 0 };
    for (const k in now) if (tornsent[k] !== now[k] && (k != "slide" || now.scramble > 0)) { tornsent[k] = now[k]; outlet(0, "setvalue", 0, "v_" + k, now[k]); }
}
function time(t) { picture = t; }       // the picture's clock ("now"), for sounds tied to something that moves by it. Everything else keeps real time
function view() {
    const a = arrayfromargs(arguments), now = Date.now(), dt = last ? Math.min((now - last) / 1000, 0.25) : 0, was = eye, unit = (v) => { const l = Math.sqrt(v[0] * v[0] + v[1] * v[1] + v[2] * v[2]) || 1; return v.map((x) => x / l); };
    last = now; shared = null;
    cam = { walking: a[0], side: unit(a.slice(4, 7)), fwd: unit(a.slice(10, 13)) };
    eye = a.slice(1, 4); home = a[14] > -900 ? a.slice(13, 16) : null;
    if (!data) return;
    if (!ready) {
        waited += dt;
        if (bank && waited > 0.25) { outlet(2, "replace", bank); bank = ""; }
        if (waited > 4) ready = 1;
        return;
    }
    tear();
    clock += dt; quiet += dt;
    if (was && dt > 0) {
        const go = Math.sqrt((eye[0] - was[0]) ** 2 + (eye[2] - was[2]) ** 2);
        if (go < 60 * dt + 0.5) { pace += (go / dt - pace) * (1 - Math.exp(-dt / 0.15)); moved += go; }
        still = pace < 0.15 ? still + dt : 0;
        if (home && mlast) { const m = Math.sqrt(dist2(home, mlast)) / dt; if (m < 90) mspeed += (m - mspeed) * (1 - Math.exp(-dt / 0.2)); }
    }
    mlast = home;
    for (const e of emitters) run(e, dt);
    if (emitters.some((e) => e.d.cry && !e.voice)) hushed((e) => e.d.cry && !e.voice);
    // one line of sight a frame, taken in turns
    const placed = emitters.filter((e) => e.voice && e.at && e.d.walls !== 0 && e.d.walls !== false);
    if (placed.length) { const e = placed[ray++ % placed.length]; outlet(3, "hear", e.i, eye[0], eye[1], eye[2], e.at[0], e.at[1], e.at[2], e.d.reach || 0.7); }
    talk += dt;
    if (talk > 0.25) { talk = 0; tell(); }
}
function run(e, dt) {
    const d = e.d;
    let open = 1;
    e.here = place(e);
    if (e.when) {
        const on = e.when(vars(e)) ? 1 : 0;
        if (e.steady) {                                          // a bed that comes and goes with it
            const f = d.ease || [1.5, 3];
            e.gate = clamp((e.gate || 0) + dt / Math.max(on ? f[0] : f[1], 0.001) * (on ? 1 : -1), 0, 1);
            open *= smooth(0, 1, e.gate);
        } else if (!d.every && !d.after) {                       // the moment it becomes true, and again now and then if it says so
            const due = !e.was ? e.plays == 0 || !d.again || clock - e.started >= [].concat(d.again)[0] : d.again && clock >= e.again;
            if (on && due && !(d.once && e.plays) && allowed(e)) { begin(e); e.again = clock + between(d.again || 0); }
            else if (on && !e.was) e.wait = 1;
        } else if (!on && e.next < clock + dt) e.next = clock + (d.notes ? 0 : 0.25);                 // hold the clock until it is allowed
        e.held = e.wait; e.wait = 0;
        e.was = e.held ? 0 : on;
        e.may = on;
    } else e.may = 1;
    if (d.breathe && e.steady) {                                 // comes, stays, goes, and is away for a while
        while (clock >= e.until) { e.phase = (e.phase + 1) % 4; e.since = e.until; e.until += Math.max(0.05, between(d.breathe[e.phase])); }
        const u = clamp((clock - (e.since || 0)) / (e.until - (e.since || 0)), 0, 1);
        open *= [smooth(0, 1, u), 1, 1 - smooth(0, 1, u), 0][e.phase];
    }
    e.open = open;
    if (e.steady) {
        const g = e.open > 0 ? strength(e, place(e)) : 0;
        e.loud = g;
        if (!e.voice && g > 0.002 && given[e.name] !== 0) begin(e);
        else if (e.voice && g < 0.0008) { e.low = (e.low || 0) + dt; update(e, dt); if (e.low > 1.5) end(e); return; }
        e.low = 0;
    } else {
        if (e.voice && clock >= e.ends) end(e);
        if (clock >= e.next && e.may) {
            if (!allowed(e)) e.next = Math.max(hush, clock) + between(d.alone ? [0.5, 6] : 0);
            else {
                // music keeps its beat: count from when it should have played, not from this frame
                const due = clock - e.next < 0.2 ? e.next : clock;
                if (Math.random() < (d.chance === undefined || d.after ? 1 : d.chance)) begin(e);
                e.next = d.every ? due + Math.max(0.03, between(d.every)) : 1e12;
            }
        }
    }
    if (e.voice) { if (!e.steady) quiet = 0; update(e, dt); }
}
function allowed(e) { return !e.d.alone || clock >= hush; }
function heard(i, seen) { if (emitters[i]) emitters[i].hit = seen ? 0 : 1; }

// ---- your own feet ----
let feet = 0;
function foot(gain, shift) {
    const s = data && ready && data.steps;
    if (!s || muted) return;
    const names = Object.keys(data.samples).filter((n) => n.indexOf("step-" + s.kind + "-") == 0);
    if (!names.length) return;
    let pick = Math.floor(Math.random() * (names.length - 1)); if (pick >= feet) pick++;
    feet = pick;
    const e = { name: "", d: {}, loud: 9, voice: null }, v = claim(e), smp = data.samples[names[pick]];
    if (!v) return;
    v.by = null; v.free = Date.now() + 450; v.fresh = 0;                   // nothing to follow: it is always at your feet
    const g = gain * (1 - 0.75 * (cues.fluidwet || 0)) * (s.gain === undefined ? 0.3 : s.gain) * between([0.8, 1.1]);
    const all = { kind: 0, fade: 0.001, from: smp[0], len: smp[1], loop: 0, speed: Math.pow(2, (shift + between([-1.2, 1.2])) / 12), side: footsteps % 2 ? 0.14 : -0.14, front: 1, cut: 9000, wide: 0, gain: g, room: g * (s.room === undefined ? 1 : s.room), new: v.go, go: v.go };
    for (const k in all) put(v, k, all[k]);
}
function step(how) { footsteps++; foot(how == "run" ? 1.5 : 1, how == "run" ? 0.7 : 0); }
function jump() { air = 1; foot(0.7, 2); }
function land(force) { air = 0; foot(clamp(0.8 + force * 0.12, 0.8, 2.4), -3); }

// ---- by hand, or from other patches ----
function find(name) { const e = emitters.find((q) => q.name == name); if (!e && data) post("psx.sound: no sound called " + name + " here: " + emitters.map((q) => q.name).join(" ") + "\n"); return e; }
function play(name, gain, shift) { const e = find(name); if (e) { delete given[name]; begin(e, { gain: gain, shift: shift }); } }
function stop(name) { if (name === undefined) { emitters.forEach(end); return; } const e = find(name); if (e) { if (e.steady) given[name] = 0; end(e); } }
function set(name, field, ...rest) {
    const e = find(name), v = rest.length > 1 || typeof rest[0] != "number" ? rest.join(" ") : rest[0];
    if (!e) return;
    if (FORMULAS.includes(field)) e.f[field] = value(v, 0, name + " " + field);
    else if (field == "when") e.when = value(v, 0, name + " when");
    else if (field == "pos") { e.pos = rest.map((q) => value(q, 0, name + " pos")); e.spot = null; delete e.d.on; delete e.d.places; }
    else if (["near", "far", "doppler", "chance", "wide"].includes(field)) e.d[field] = +rest[0];
    else if (field == "every") e.d.every = rest.length > 1 ? rest.map(Number) : +rest[0];
    else post("psx.sound: can set " + FORMULAS.concat("when", "pos", "near", "far", "doppler", "chance", "wide", "every").join(" ") + "\n");
}
function unset(name) { if (emitters.some((q) => q.pool && q.name == name)) { emitters.filter((q) => q.pool).forEach(end); poolsounds(); return; } const i = emitters.findIndex((q) => q.name == name); if (i >= 0 && !emitters[i].pot) { end(emitters[i]); const f = readjson("psx_" + scenename + "_sound.json"); if (f) emitters[i] = emitter(f.emitters[i], i); } }
// ---- the cauldron: made here rather than read from the bank, so it sounds the same in every scene ----
let potat = null;
const POTSOUNDS = [
    { name: "pot-stir", sound: "wind", freq: "150 + 520*potstir*(1.1 - potthick)", color: 0.75, gain: "0.28*potstir*potstir + 0.04*potstir", near: 1, far: 13, room: 0.6, reach: 0.9 },
    { name: "pot-pour", sound: "wind", freq: "620 + 260*noise(t*9)", color: 0.6, gain: "0.16*potpour", near: 1, far: 12, room: 0.8, reach: 0.9 },
    { name: "pot-bubble", sound: "tone", every: [0.12, 0.9], when: "potheat > 0.05", freq: 210, vary: 9, lasts: 0.09, gain: "0.1 + 0.2*potheat", near: 1, far: 12, room: 1, reach: 0.9 }
];
function potsounds() { emitters = emitters.filter((e) => !e.pot || e.pool).concat(POTSOUNDS.map((d, k) => { const e = emitter(Object.assign({ pos: potat }, d), 0); e.pot = 1; return e; })); emitters.forEach((e, i) => { e.i = i; }); }
function pot(x, y, z) {
    if (x === "off") { potat = null; emitters.filter((e) => e.pot && !e.pool).forEach(end); emitters = emitters.filter((e) => !e.pot || e.pool); emitters.forEach((e, i) => { e.i = i; }); return; }
    potat = [x, y, z];
    if (data) { emitters.filter((e) => e.pot && !e.pool).forEach(end); potsounds(); }
}
// ---- moving fluid: made here too. Each scene can turn it down with "fluid": 0.5 in its sound file, or set each
// sound: "fluid": {"level": 0.8, "lap": {"near": 1, "far": 30, "level": 1.5}}. By hand: set fluid-lap far 30. The same cues work in a scene's own formulas ----
let pooled = 0;
const LOW = "*(1 - 0.6*fluidthick)";        // thick fluid sounds lower
const POOLSOUNDS = [
    { name: "fluid-lap", sound: "wind", pos: ["fluidx", "fluidy", "fluidz"], freq: "(260 + 380*fluidsway + 160*noise(t*1.7))" + LOW, color: 0.55, gain: "fluidsway*(0.05 + 0.2*noise(t*0.9)*noise(t*2.3, 3))", near: 1.5, far: 20, doppler: 0 },
    { name: "fluid-ripple", sound: "wind", pos: ["fluidx", "fluidy", "fluidz"], freq: "(900 + 700*noise(t*3.1, 5))" + LOW, color: 0.7, gain: "fluidsway*0.16*pow(noise(t*1.3, 7), 3)*(1 - 0.8*fluidthick)", near: 1, far: 14, doppler: 0 },
    { name: "fluid-wade", sound: "wind", pos: ["x", "fluidy", "z"], freq: "(380 + 520*fluidwade + 260*noise(t*5))" + LOW, color: 0.6, gain: "fluidwade*(0.07 + 0.16*noise(t*3.7, 2))", near: 3, far: 12, doppler: 0 },
    { name: "fluid-splash", sound: "wind", pos: ["x", "fluidy", "z"], freq: "(500 + 1500*fluidsplash + 300*noise(t*11, 4))" + LOW, color: 0.45, gain: "0.5*fluidsplash", near: 3, far: 16, room: 1.6, doppler: 0 },
    { name: "fluid-swirl", sound: "wind", pos: ["poolx", "pooly", "poolz"], freq: "(120 + 260*fluidswirl + 60*sin(t*2.1))" + LOW, color: 0.75, gain: "0.26*fluidswirl*(0.7 + 0.3*sin(t*2.1))", near: 3, far: 24, doppler: 0 },
    { name: "fluid-pour", sound: "wind", pos: ["pourx", "poury", "pourz"], freq: "(700 + 300*noise(t*9))" + LOW, color: 0.55, gain: "0.2*fluidpour", near: 1.5, far: 20, doppler: 0 },
    { name: "fluid-bubble", sound: "tone", pos: ["fluidx", "fluidy", "fluidz"], every: [0.15, 1.1], when: "fluidheat + fluidthick*fluidsway > 0.15", freq: 190, vary: 10, lasts: 0.1, gain: "0.06 + 0.16*min(fluidheat + 0.4*fluidthick, 1)", near: 2, far: 18, doppler: 0 }
];
function poolsounds() {
    const own = data.fluid === undefined ? {} : typeof data.fluid == "object" ? data.fluid : { level: +data.fluid }, much = own.level === undefined ? 1 : +own.level;
    emitters = emitters.filter((e) => !e.pool);
    if (much > 0) emitters = emitters.concat(POOLSOUNDS.map((d) => { const o = Object.assign({}, own[d.name.slice(6)]), k = much * (o.level === undefined ? 1 : o.level); delete o.level; const e = emitter(Object.assign({ walls: false }, d, o, { gain: k + "*(" + d.gain + ")" }), 0); e.pool = e.pot = 1; return e; }));
    emitters.forEach((e, i) => { e.i = i; });
}
function fluid(v) {
    pooled = v ? 1 : 0;
    emitters.filter((e) => e.pool).forEach(end);
    if (pooled && data) poolsounds(); else { emitters = emitters.filter((e) => !e.pool); emitters.forEach((e, i) => { e.i = i; }); }
}
// ---- the voices of doodles: made by psx.doodle.js, placed here like everything else ----
function hushed(f) { emitters.filter(f).forEach(end); emitters = emitters.filter((e) => !f(e)); emitters.forEach((e, i) => { e.i = i; }); }
function cry(id, from, len, x, y, z, gain, near, far, name) {
    if (!data || !ready) return;
    hushed((e) => e.d.cry && e.id === id);                                   // touched again: it starts over
    const e = emitter({ name: name || "doodle", sound: "cry", cry: [from, len], gain: gain, near: near, far: far, room: 1, vary: 0.3, pos: [x, y, z] }, emitters.length);
    e.id = id; e.steady = false;
    emitters.push(e); begin(e);
}
function crying(id, x, y, z) { const e = emitters.find((q) => q.d.cry && q.id === id); if (e) e.pos = [() => x, () => y, () => z]; }
// a note held for as long as you play it: from, samples and where it goes round (0 = it rings out), then semitones and loudness, which singing changes
function sung(id, from, len, back, shift, gain, near, far, x, y, z, name, share) {
    if (!data || !ready) return;
    hushed((e) => e.d.cry && e.id === id);
    const e = emitter({ name: name || "doodle", sound: "cry", cry: [from, len, back], near: near, far: far, room: 1, doppler: 0, pos: [x, y, z] }, emitters.length);
    e.id = id; e.steady = false; e.f.pitch = () => shift; e.f.gain = () => gain; e.torn = share || 0;
    emitters.push(e); begin(e);
    if (back > 0) e.ends = 1e12;
    if (e.voice) put(e.voice, "fade", 0.03);
}
function singing(id, shift, gain, x, y, z, share) { const e = emitters.find((q) => q.d.cry && q.id === id); if (e) { e.f.pitch = () => shift; e.f.gain = () => gain; e.pos = [() => x, () => y, () => z]; e.torn = share || 0; } }
function unsung(id) { hushed((e) => e.d.cry && e.id === id); }
function cue(word, v) { cues[word] = v === undefined ? 1 : v; }
function mute(v) { muted = v ? 1 : 0; master(); sent = ""; }
function keydown(code) { if (code == 109 || code == 77) mute(!muted); }
function level(v) { loud = clamp(v, 0, 1); master(); }
function reverb(v) { wet = clamp(v, 0, 2); if (data) room(); }
function solo(name) { only = name || ""; }
function anything() {}
function report() {
    post("psx.sound: " + (data ? scenename + ", " + clock.toFixed(0) + " s, " + voices.filter((v) => v.by).length + " voices in use" : scenename + " has no sounds") + "\n");
    for (const e of emitters) post("   " + e.name + ": " + (e.voice ? "sounding, " + (e.loud || 0).toFixed(3) + (e.at ? ", " + e.dist.toFixed(1) + " away" + (e.hit ? ", behind something" : "") : ", all round") : e.next < 1e11 ? "next in " + Math.max(0, e.next - clock).toFixed(0) + " s" : "quiet") + ", played " + e.plays + "\n");
}
function tell() {
    const now = emitters.filter((e) => e.voice && e.loud > 0.003).sort((a, b) => b.loud - a.loud).slice(0, 8).map((e) => e.name + " " + e.loud.toFixed(2));
    const s = muted ? "Muted: press M" : (now.length ? now.join("   ") : "silence");
    if (s != sent) { sent = s; outlet(4, "set", s); }
}
