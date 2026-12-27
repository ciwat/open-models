// psx.fluid.js : moving fluid in the hollows of a scene, for [v8 psx.fluid.js] and the external fluid.compute (github.com/ciwat/fluid-compute-, Windows).
// The external moves the particles and builds one surface round them on the GPU; only its triangles come back, and jit.gl.mesh draws them
// with a psx.material of its own. This script tells it the shape of the ground, fills the hollow, and passes on the scene's tides, whirlpools,
// streams and rods, and you: wade in and the fluid makes way.
// Without the external, or with fluid 0, the fluid lies still.
// in:  fluid 1|0                 move, or lie still
//      backend gpu|cpu           where it is worked out
//      refill                    from the start
//      pace 1.                   slower or faster
//      bench                     time 200 steps (the patch stands still meanwhile)
//      scene <name>, view ...    from psx.scenes.js
//      state <word> <values>     the status outlet of fluid.compute
//      (its mesh outlet, the rightmost, goes straight to jit.gl.mesh)
//      brew ... | brew off       from psx.cauldron.js: what is in the pot changes the pool too
// out: 0 jit.gl.mesh  1 its texture  2 fluid.compute  3 its own copy of psx.material  4 text for the patch  5 psx.sound.js: fluid 1|0, and cue <word> <value>
// Made for each scene by tools/build_scene.py: psx_<name>_fluid.json. See docs/fluid.md.
autowatch = 1;
inlets = 1;
outlets = 6;

// "max" itself is Max's own name, in every script
const PAGE = 128, GRAIN = 0.08, { min, max: larger, sin, cos, floor, hypot, PI } = Math;
let pool = null, on = 1, where = "gpu", rate = 1, last = 0, clock = 0, answered = 0, asked = 0, moving = 0, still = null, page = null, ground = null, ticks = 0;
let shore = [], depthat = null, sent = {}, was = null, wake = 0, splash = 0, swirling = 0, thick = 0, mix = null, painted = null;
let facts = {}, ghosts = [0], poured = 0, shown = "";

function readjson(name) {
    const f = new File(name, "read");
    let text = "";
    if (!f.isopen) return null;
    while (f.position < f.eof) { const part = f.readstring(16384); if (!part) break; text += part; }
    f.close();
    try { return JSON.parse(text); } catch (e) { post("psx.fluid: " + name + " is damaged: " + e + "\n"); return null; }
}
function tell(...a) { outlet(2, ...a); }
function say(s) { if (s !== shown) { shown = s; outlet(4, "set", s); } }

function scene(name) {
    if (pool) { tell("mesh", 0); tell("clearbodies"); }
    outlet(0, "enable", 0); outlet(5, "fluid", 0); sent = {}; was = null; wake = splash = 0; painted = null;
    pool = readjson("psx_" + name + "_fluid.json"); moving = 0; clock = 0;
    if (!pool || !pool.fluids) { pool = null; say("No fluid in this scene"); return; }
    paint(); lie();
    const S = pool.scale, m = pool.middle;
    outlet(0, "position", m[0], m[1], m[2]); outlet(0, "scale", S, S, S); outlet(0, "enable", 1); outlet(5, "fluid", 1);
    if (on) fill();
    else say("The fluid lies still: fluid 1 sets it moving");
}
const FLUID = { density: 1, viscosity: 60, flow: 1, gravity: 1, glow: 0 };
const PLAIN = { substeps: 4, separation: 0, viscosity: 60, flow_index: 1 };           // what a scene before this one may have changed
function fill() {                        // everything the external has to know about this scene
    const p = pool, t = p.terrain, b = p.mesh, own = p.fluids.map((f) => Object.assign({}, FLUID, f));
    answered = 0; asked = ticks; moving = 1; clock = 0; poured = 0; facts = {};
    tell("matrix", "none"); tell("instances", 0); tell("grid", 0);                     // or it would copy every particle back
    tell("mesh", 0); tell("pour", "off"); tell("stirrer", "off"); tell("well", "off"); tell("ghost", "off"); tell("prim", "off"); tell("clearbodies"); ghosts = [0];
    tell("backend", where);
    tell("bounds", -p.bound, p.bound);
    const set = Object.assign({}, PLAIN, { viscosity: stiff(own[0].viscosity), flow_index: own[0].flow, separation: p.separation || 0 }, p.params);
    for (const k in set) tell("param", k, set[k] + 0.0);
    tell("phases", own.length);
    if (own.length > 1) own.forEach((f, i) => tell("phase", i, f.density, stiff(f.viscosity), f.flow, f.gravity));
    if (ground) ground.freepeer();
    ground = new JitterMatrix(1, "float32", t.nx, t.nz); ground.copyarraytomatrix(Float32Array.from(t.heights));
    tell("terrain", ground.name, t.x0, t.z0, t.step);
    p.solids.forEach((q, i) => tell("prim", i, ...q));
    pull(0);
    tell("fill", p.fill || "layers");
    tell("pool", p.pool[0], p.pool[1], 0.0);
    tell("meshbox", b.x0, b.y0, b.z0, b.cell, b.nx, b.ny, b.nz, 12000); tell("meshgrain", GRAIN, 1.1); shine();
    tell("mesh", 1);
}
function refill() { if (pool && on) fill(); }
function fluid(v) {
    on = v ? 1 : 0;
    if (!pool) return;
    if (on) { fill(); return; }
    moving = 0; tell("mesh", 0); lie(); say("The fluid lies still: fluid 1 sets it moving");
}
function backend(name) { where = name == "cpu" ? "cpu" : "gpu"; if (pool && on) { tell("backend", where); facts = {}; } }
function pace(v) { rate = min(larger(v, 0), 4); }
function bench() { if (pool && moving && answered) { say("Timing 200 steps ..."); tell("bench", 200); } else say("No moving fluid to time"); }

// ---------- what the external answers ----------
function state(word, ...v) {
    if (word == "pool") {
        answered = 1; facts.particles = v[0];
        if (v[1]) post("psx.fluid: the fluid runs over the edge of the ground here\n");
    } else facts[word] = v[0];
    if (word == "bench_ms") post("psx.fluid: " + facts.particles + " particles and their surface on the " + where + ": " + v[0].toFixed(2) + " ms a step\n");
}
function told() {
    const f = facts;
    return f.particles + " particles, " + (f.triangles || 0) + " triangles, on the " + (String(f.backend || where).indexOf("cpu") >= 0 ? "CPU" : "GPU") +
        (f.step_ms !== undefined ? ", " + f.step_ms.toFixed(1) + " ms" : "") + (f.bench_ms ? " (timed: " + f.bench_ms.toFixed(2) + " ms a step)" : "") + (pool.about ? ": " + pool.about : "");
}

// ---------- every frame ----------
// view walking  eye x y z  right x y z  up x y z  forward x y z  mover x y z
function view(...a) {
    const now = Date.now(), dt = last ? min((now - last) / 1000, 0.05) : 0;
    last = now; ticks++;
    if (!pool) return;
    whole(); settle(dt); listen(a, dt);
    if (!moving) return;
    if (!answered && ticks - asked > 60) { say("fluid.compute did not answer: is the external there, and new enough to know terrain? The fluid lies still"); moving = 0; return; }
    if (!answered || !(rate > 0) || !(dt > 0)) return;
    const at = (x, y, z) => [(x - pool.middle[0]) / pool.scale, (y - pool.middle[1]) / pool.scale, (z - pool.middle[2]) / pool.scale], M = at(a[13], a[14], a[15]);
    const go = rate * (mix ? mix.time : 1);
    clock += dt * go;
    if (!(go > 0.01)) return;
    body(0, a[0] ? at(a[1], a[2] - 1.35, a[3]) : null, 0.5 / pool.scale);               // you, from the feet to the waist
    pull(clock); swirl(M); stream(); rod();
    let left = min(dt * go, 0.06);
    const steps = floor(left / 0.0168) + 1;                                             // the external takes 1/50 s at most at a time
    tell("dt", left / steps);
    for (let i = 0; i < steps; i++) tell("bang");
    if (ticks % 45 == 0) tell("info");
    if (ticks % 15 == 0) say(told());
}
function body(i, p, r) {                 // an unseen ball that pushes the fluid aside, sent only while it is near
    const reach = pool.bound, near = p && Math.abs(p[0]) < reach && Math.abs(p[2]) < reach && p[1] < 1.5;
    if (near) tell("ghost", i, p[0], p[1], p[2], larger(r, 0.16));
    else if (ghosts[i]) tell("ghost", i, "off");
    ghosts[i] = near ? 1 : 0;
}
// All lengths are shrunk by the scale, so falling and running have to be too, or a pond would move like a puddle
function pull(t) {
    const g = 9.81 / pool.scale * (pool.pull === undefined ? 1 : pool.pull) * (mix ? mix.gravity : 1), d = pool.tide;
    if (!d) { if (!t || Math.abs(g - pulled) > 0.01) pulled = g, tell("gravity", 0.0, -g, 0.0); return; }
    const a = d.lean * PI / 180 * sin(t / d.seconds * 2 * PI), w = (d.angle || 0) * PI / 180;
    tell("gravity", g * sin(a) * sin(w), -g * cos(a), g * sin(a) * cos(w));
}
function swirl(mover) {
    const w = pool.well, S = pool.scale;
    if (!w) return;
    const k = w.breathe ? larger(sin(clock / w.breathe * 2 * PI + 0.6) * 1.4, 0) : 1, p = w.on == "mover" ? mover : [w.pos[0] / S, w.pos[1] / S, w.pos[2] / S];
    swirling = w.swirl ? min(k, 1) : 0;
    if (k > 0.01) tell("well", p[0], p[1], p[2], w.strength / S * min(k, 1), w.radius / S, (w.swirl || 0) * min(k, 1)); else tell("well", "off");
}
function stream() {
    const q = pool.pour, S = pool.scale;
    if (!q) return;
    if (!poured) { tell("pour", (q.from[0] - pool.middle[0]) / S, (q.from[1] - pool.middle[1]) / S, (q.from[2] - pool.middle[2]) / S, q.to[0] / S, q.to[1] / S, q.to[2] / S, q.radius / S); poured = 1; }
}
function rod() {                         // goes round in a slow rose
    const q = pool.stir;
    if (!q) return;
    const t = pool.terrain, wide = min(t.nx, t.nz) * t.step * 0.5 * q.reach * min(clock / 2, 1), a = clock / q.seconds * 2 * PI, r = wide * (0.62 + 0.38 * cos(a * 2.6));
    tell("stirrer", r * sin(a), r * cos(a), q.radius / pool.scale);
}
// ---------- the cauldron ----------
// brew <thick 0..1> <gravity> <glow> <time> <r> <g> <b> <tint 0..1>
function brew(...a) { mix = a[0] === "off" ? null : { thick: a[0], gravity: a[1], glow: a[2], time: a[3], color: a.slice(4, 7), tint: a[7] }; }
function stiff(v) { return min(v * (1 + 9 * thick), 420); }
let glowing = 0, pulled = 0, eased = 0;
function shine() { tell("glow", ...pool.fluids.map((f) => (f.glow || 0) + glowing)); }
function settle(dt) {                    // four times a second, the pool follows the pot
    eased += dt;
    if (eased < 0.25) return;
    eased = 0;
    const t = mix ? mix.thick : 0, g = mix ? mix.glow : 0, tint = mix ? mix.tint : 0, own = pool.fluids.map((f) => Object.assign({}, FLUID, f));
    if (Math.abs(t - thick) > 0.004 && moving) {
        thick = Math.abs(t - thick) < 0.02 ? t : thick + (t - thick) * 0.3;
        if (own.length > 1) own.forEach((f, i) => tell("phase", i, f.density, stiff(f.viscosity), f.flow, f.gravity)); else tell("param", "viscosity", stiff(own[0].viscosity));
    }
    if (Math.abs(g - glowing) > 0.01 && moving) { glowing = g; shine(); }
    const c = mix ? mix.color : [0, 0, 0], p = painted || [0, 0, 0, 0];
    if (Math.abs(tint - p[3]) > 0.02 || tint > 0.02 && c.some((v, i) => Math.abs(v - p[i]) > 0.03)) paint();
}

// ---------- what it sounds like ----------
function cue(word, v) { v = floor(v * 200 + 0.5) / 200; if (sent[word] !== v) { sent[word] = v; outlet(5, "cue", word, v); } }
function listen(a, dt) {
    if (!depthat || !(dt > 0)) return;
    const S = pool.scale, m = pool.middle, e = a.slice(1, 4), x = (e[0] - m[0]) / S, z = (e[2] - m[2]) / S, on_ = moving && answered ? 1 : 0;
    // how deep you stand, and how fast you go through it
    const feet = e[1] - 1.65 - m[1], deep = a[0] ? max0(min(-feet, -depthat(x, z) * S)) : 0, wet = min(deep / 0.5, 1);
    const fast = was ? min(hypot(e[0] - was[0], e[2] - was[2]) / dt, 8) : 0, fell = was ? max0((was[1] - e[1]) / dt) : 0;
    const wade = min(fast / 4, 1) * wet;
    splash = larger(splash * Math.exp(-dt * 5), was && wet > 0 && fell > 1.5 ? min(fell / 7, 1) * wet : 0, wet > 0.1 && !(was && was[3] > 0.1) ? min(0.15 + fast / 8, 0.7) : 0);
    was = [e[0], e[1], e[2], wet];
    wake = larger(wake * Math.exp(-dt / 2.5), wade * 0.8, splash);
    // how much it moves by itself
    const d = pool.tide, tide = d ? min(d.lean / 4, 1) * (0.35 + 0.65 * Math.abs(cos(clock / d.seconds * 2 * PI))) : 0, rush = min(max0((facts.max_speed || 0) - 1.2) / 4, 1);
    cue("fluidwet", wet); cue("fluidwade", wade); cue("fluidsplash", splash);
    cue("fluidsway", min(larger(wake, on_ * (0.12 + 0.6 * tide + 0.35 * rush + (pool.stir ? 0.25 : 0) + (pool.well && !pool.well.swirl ? 0.3 : 0))), 1));
    cue("fluidswirl", on_ * swirling); cue("fluidpour", on_ && pool.pour ? 1 : 0);
    cue("fluidthick", min(larger(thick, (pool.fluids[0].viscosity || 60) / 420 - 0.15), 1)); cue("fluidheat", min((pool.fluids[0].glow || 0) + glowing, 1));
    if (ticks % 6) return;
    // the shore nearest to you, or under you when you are in it
    let best = null, far = 1e9;
    for (const p of shore) { const q = (p[0] - x) ** 2 + (p[1] - z) ** 2; if (q < far) { far = q; best = p; } }
    if (best) { cue("fluidx", m[0] + best[0] * S); cue("fluidy", m[1]); cue("fluidz", m[2] + best[1] * S); }
    cue("poolx", m[0] + (pool.well && pool.well.pos ? pool.well.pos[0] : 0)); cue("pooly", m[1]); cue("poolz", m[2] + (pool.well && pool.well.pos ? pool.well.pos[2] : 0));
    if (pool.pour) { cue("pourx", pool.pour.from[0]); cue("poury", m[1] + 0.3); cue("pourz", pool.pour.from[2] + pool.pour.to[2] * 0.4); }
}
const max0 = (v) => v > 0 ? v : 0;
function whole() { outlet(3, "param", "scramble_shift", 0, 0); outlet(3, "param", "memory", 0); outlet(3, "param", "recall", 0); outlet(3, "param", "affine", 0.4); }      // the colours of the page mean which fluid it is, so it does not slide

// ---------- what is drawn ----------
// The page: across is how much of fluid 2, down is how much of fluid 3, both is fluid 4. It has to read the same way as the mesh's texture coordinates:
// near an edge it is all one fluid, with a grain, since the coordinates wander there. Marked like the pages of psx_bake.py, so the shader finds which way up it is.
function paint() {
    painted = mix ? mix.color.concat(mix.tint) : [0, 0, 0, 0];
    if (!page) page = new JitterMatrix(4, "char", PAGE, PAGE);
    const c = [0, 1, 2, 3].map((i) => (pool.fluids[i] || pool.fluids[i & 1] || pool.fluids[0]).color).map((q) => mix ? q.map((v, k) => v + (mix.color[k] - v) * 0.75 * min(mix.tint, 1)) : q), px = new Uint8Array(PAGE * PAGE * 4);
    const ease = (x) => { x = min(larger((x - 2 * GRAIN - 0.01) / (0.98 - 4 * GRAIN), 0), 1); return x * x * (3 - 2 * x); }, rnd = (x, y) => { const s = sin(x * 12.9898 + y * 78.233) * 43758.5453; return s - floor(s); };
    for (let y = 0; y < PAGE; y++) for (let x = 0; x < PAGE; x++) {
        const u = ease((x + 0.5) / PAGE), v = ease(1 - (y + 0.5) / PAGE), o = (y * PAGE + x) * 4, wave = sin((x + 2.5 * sin(y * 0.7)) * 0.62) * sin((y + 2.5 * sin(x * 0.5)) * 0.55);
        const lit = 0.9 + 0.13 * wave + (wave > 0.72 ? 0.32 : 0) + 0.1 * (rnd(x >> 1, y >> 1) - 0.5);
        px[o] = 255;
        for (let i = 0; i < 3; i++) px[o + 1 + i] = min(255 * lit * ((c[0][i] * (1 - u) + c[1][i] * u) * (1 - v) + (c[2][i] * (1 - u) + c[3][i] * u) * v), 255);
    }
    const mark = (y, r, g, b) => { const o = y * PAGE * 4; px[o + 1] = r; px[o + 2] = g; px[o + 3] = b; };
    mark(0, 255, 0, 255); mark(PAGE - 1, 0, 255, 0);
    page.copyarraytomatrix(px); outlet(1, "jit_matrix", page.name);
}
const wander = (x) => { const t = x / 1.1; return 4 * Math.abs(t - floor(t) - 0.5) - 1; };
function lie() {                         // the surface at rest: a flat sheet over every tile with ground below the level
    const t = pool.terrain, out = [], H = (i, k) => t.heights[k * t.nx + i], seen = new Uint8Array(t.nx * t.nz), glow = pool.fluids[0].glow || 0;
    const todo = [[Math.round((pool.pool[0] - t.x0) / t.step), Math.round((pool.pool[1] - t.z0) / t.step)]];
    while (todo.length) {
        const [i, k] = todo.pop();
        if (i < 0 || k < 0 || i >= t.nx || k >= t.nz || seen[k * t.nx + i] || H(i, k) >= 0) continue;
        seen[k * t.nx + i] = 1; todo.push([i + 1, k], [i - 1, k], [i, k + 1], [i, k - 1]);
    }
    for (let k = 0; k < t.nz - 1; k++) for (let i = 0; i < t.nx - 1; i++) {
        if (!(seen[k * t.nx + i] || seen[k * t.nx + i + 1] || seen[(k + 1) * t.nx + i] || seen[(k + 1) * t.nx + i + 1])) continue;
        for (const [a, b] of [[0, 0], [0, 1], [1, 1], [0, 0], [1, 1], [1, 0]]) {
            const x = t.x0 + (i + a) * t.step, z = t.z0 + (k + b) * t.step;
            out.push(x, 0, z, 0.01 + GRAIN * (1 + wander(x)), 0.01 + GRAIN * (1 + wander(z)), 0, 1, 0, glow, glow, glow, 0);
        }
    }
    shore = [];                          // where it meets the land, for the sound
    for (let k = 1; k < t.nz - 1; k++) for (let i = 1; i < t.nx - 1; i++) if (seen[k * t.nx + i] && !(seen[k * t.nx + i + 1] && seen[k * t.nx + i - 1] && seen[(k + 1) * t.nx + i] && seen[(k - 1) * t.nx + i])) shore.push([t.x0 + i * t.step, t.z0 + k * t.step]);
    if (shore.length > 160) { const every = shore.length / 160; shore = Array.from({ length: 160 }, (_, n) => shore[floor(n * every)]); }
    depthat = (x, z) => { const i = Math.round((x - t.x0) / t.step), k = Math.round((z - t.z0) / t.step); return i < 0 || k < 0 || i >= t.nx || k >= t.nz || !seen[k * t.nx + i] ? 0 : H(i, k); };
    if (still) still.freepeer();
    still = new JitterMatrix(12, "float32", larger(out.length / 12, 3)); still.copyarraytomatrix(Float32Array.from(out));
    outlet(0, "jit_matrix", still.name);
}
function anything() {}
