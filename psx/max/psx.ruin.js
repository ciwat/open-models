// psx.ruin.js : things you can pull, strike and grind until they come apart, in [v8 psx.ruin.js]. Used by psx_ruin.maxpat.
// Each is a note: a bundle of strands round a simulated structure, which creaks, snaps, sheds its debris and mends while you
// leave it alone. The sound is made by gen~ (gen/ruin_*.gen); this script builds the structures, listens to your hands,
// passes failures on to the neighbours and tells the shader psx.ruin.jxs how everything is bent and torn. See docs/ruin.md.
//
// in:  bang = every frame, after psx.walk.js and psx.scenes.js
//      scene <name> | view <...> every frame, from psx.scenes.js outlet 11
//      param <name> <values> = light and fog from psx.scenes.js outlet 0, passed on to the shader
//      keydown / keyup <code> | mouse wheel and the rest stay with psx.walk.js
//      touch pull|strike|grind 1|0 = your hand on what you look at | note <pitch> <velocity> = play one from MIDI, 0 = let go | action pull|strike|grind = what notes do
//      latch 0|1 | collapse | rebuild | hush | drop = tip out a load of debris where you look
//      material <name> = what you look at is made of this now | allof <name> = everything here | form own|line|ring|grid|web|grain | invent | real
//      surface <name> | chunks same|concrete|brick|steel|timber|glass|ice|rubber | preset <name>
//      next | previous | go <n> = scenes | look <n> = face the nth object
//      set <load|brittle|repair|...> <0..1> : every name in `p` below, as in the browser version
//      rate <samplerate>
//      for psx.hulk.js, whose parts are objects that move:
//      pose <n> x y z  qx qy qz qw = foot of its middle and which way it is turned | shock <n> <load> = something hit it | nudge <n> <load> = the same, softly and only for the ear
//      heal <n> <0..1> = its own Repair | guard <n> 0|1 = out of reach | charge <0..1> = Unreality of the crystals | hurl <stuff> <size> x y z vx vy vz [hidden]
//      arm <metres> = how far you reach | handsoff 0|1
// out: 0 poly~ psx_ruinvoice  1 gen~ psx_ruinfalldsp  2 gen~ psx_ruinstreetdsp  3 psx.ruin shader  4 mesh of the objects  5 mesh of the debris
//      6 state texture  7 psx.walk.js  8 psx.scenes.js  9 label mesh (HUD)  10 text for the patch  11 controls, as <name> <value>  12 gate mesh  13 jit.gl.layer
//      14 what happens: part <n> <health> <load> | fell <n> | touch <n> pull|strike|grind|none x y z | ready <scene> | stone <param> <value> = the slab psx_hulkdsp sounds through
autowatch = 1;
inlets = 1;
outlets = 15;

const SLOTS = 64, VOICES = typeof jsarguments !== "undefined" && jsarguments.length > 1 ? Number(jsarguments[1]) || 16 : 16, SHAPE = 2100, STATE = 128;                  // objects at once; numbers for each in ruinform and ruinstate
const SERIES = ["ruin-party-wall", "ruin-bridge", "ruin-greenhouse", "ruin-linen", "ruin-city-block", "ruin-gravel-organ", "ruin-ship", "ruin-net"];
const ACTIONS = ["pull", "strike", "grind"], FORMS = ["line", "ring", "grid", "web", "grain"];
const KEYS = { 101: "pull", 114: "strike", 103: "grind" };     // E R G

// ---------- what things are made of (SI units), the same numbers as the browser version ----------
const STUFF = {
    concrete: { E: 30e9, rho: 2400, eta: 0.012, e: 0.45, crack: 9, form: 0, ring: 1, color: [0.6, 0.62, 0.6] },
    brick: { E: 14e9, rho: 1900, eta: 0.01, e: 0.4, crack: 6, form: 0, ring: 1, color: [0.66, 0.32, 0.23] },
    steel: { E: 200e9, rho: 7800, eta: 0.0007, e: 0.62, crack: 1e9, form: 1, ring: 1.8, color: [0.42, 0.47, 0.5] },
    wire: { E: 180e9, rho: 7800, eta: 0.0025, e: 0.5, crack: 1e9, form: 1, ring: 1.6, thin: 0.35, color: [0.55, 0.6, 0.63] },
    timber: { E: 11e9, rho: 600, eta: 0.016, e: 0.42, crack: 70, form: 1, ring: 1.8, color: [0.69, 0.5, 0.27] },
    glass: { E: 70e9, rho: 2500, eta: 0.0016, e: 0.5, crack: 2.2, form: 2, ring: 2.6, color: [0.62, 0.9, 0.92] },
    ice: { E: 9e9, rho: 917, eta: 0.006, e: 0.35, crack: 4, form: 0, ring: 1.5, color: [0.85, 0.94, 1] },
    rubber: { E: 2e7, rho: 1100, eta: 0.12, e: 0.84, crack: 1e9, form: 0, ring: 1, color: [0.14, 0.14, 0.16] },
    crystal: { E: 85e9, rho: 2600, eta: 0.00012, e: 0.7, crack: 3, form: 1, ring: 2.4, color: [0.74, 0.5, 1] },
    cloth: { E: 4e7, rho: 350, eta: 0.3, e: 0.05, crack: 1e9, form: 2, ring: 1, air: 1.6, color: [0.86, 0.82, 0.9] }
};
const STUFFS = Object.keys(STUFF);
// L metres at middle C, h thickness, sigma resting tension, pull = tension a full load adds, n strands; noise and tearing by material
const MATERIALS = {
    cable: { stuff: "wire", form: "line", L: 0.6, h: 0.002, sigma: 7.7e8, pull: 0, out: 1.7, n: 19, nz: 0.5, nf: 3200, nd: 0.004, rip: 0.8, creak: 0.5, thump: 0.3 },
    rebar: { stuff: "steel", form: "line", L: 0.49, h: 0.012, pull: 6e-4, out: 1.1, n: 9, nz: 0.6, nf: 2400, nd: 0.006, rip: 0.35, creak: 0.8, thump: 0.6 },
    slab: { stuff: "concrete", form: "grid", L: 0.62, h: 0.06, pull: 1e-3, irr: 0.15, out: 1.8, n: 28, nz: 1.5, nf: 700, nd: 0.022, rip: 1, creak: 0.7, thump: 1 },
    timber: { stuff: "timber", form: "line", L: 0.7, h: 0.03, pull: 1e-3, irr: 0.3, out: 1.7, n: 32, nz: 1.1, nf: 1500, nd: 0.009, rip: 0.9, creak: 1.5, thump: 0.5 },
    glass: { stuff: "glass", form: "grid", L: 0.2, h: 0.005, pull: 4e-4, out: 1, n: 13, nz: 0.8, nf: 6500, nd: 0.006, rip: 2.5, creak: 0.15, thump: 0.1 },
    sheet: { stuff: "cloth", form: "web", L: 0.35, h: 0.0006, sigma: 1.5e6, pull: 0, loose: 0.3, out: 1, n: 64, nz: 2, nf: 3600, nd: 0.005, rip: 1.6, creak: 0.3, thump: 0.1 },
    crystal: { stuff: "crystal", form: "line", L: 0.4, h: 0.02, pull: 1e-3, irr: 0.05, out: 0.9, n: 11, nz: 0.7, nf: 7800, nd: 0.012, rip: 1.4, creak: 0.6, thump: 0.2, odd: 0.45 }       // loses almost nothing, and gives some back
};
const MATS = Object.keys(MATERIALS);
// E stiffness where it is hit, e bounce, grit roughness (m), g how loudly it answers; the rest is the piece of ground that sounds
const SURFACES = {
    asphalt: { E: 3e9, e: 0.75, grit: 0.012, g: 0.7, body: { form: "grid", E: 3e9, rho: 2300, eta: 0.25, L: 1, h: 0.2, irr: 0.3, loose: 0, nl: 0 } },
    concrete: { E: 30e9, e: 1, grit: 0.006, g: 0.6, body: { form: "grid", E: 30e9, rho: 2400, eta: 0.09, L: 1, h: 0.12, irr: 0.15, loose: 0, nl: 0 } },
    steel: { E: 200e9, e: 1.15, grit: 0.02, g: 0.8, body: { form: "grid", E: 200e9, rho: 7800, eta: 0.0012, L: 0.55, h: 0.01, irr: 0.06, loose: 0, nl: 0.3 } },
    boards: { E: 9e9, e: 0.85, grit: 0.03, g: 1, body: { form: "grid", E: 11e9, rho: 600, eta: 0.035, L: 0.7, h: 0.022, irr: 0.35, loose: 0.15, nl: 0.1 } },
    car: { E: 4e9, e: 0.5, grit: 0.03, g: 1, body: { form: "grid", E: 200e9, rho: 7800, eta: 0.006, L: 0.32, h: 0.0026, irr: 0.2, loose: 0.25, nl: 1 } },
    skylight: { E: 70e9, e: 0.9, grit: 0.03, g: 0.8, body: { form: "grid", E: 70e9, rho: 2500, eta: 0.004, L: 0.42, h: 0.008, irr: 0.05, loose: 0, nl: 0.2 } },
    puddle: { E: 5e7, e: 0, grit: 0, g: 0.3, wet: 1, body: { form: "grid", E: 3e9, rho: 2300, eta: 0.3, L: 1, h: 0.15, irr: 0.3, loose: 0, nl: 0 } },
    rubble: { E: 2e9, e: 0.4, grit: 0.05, g: 0.8, body: { form: "grain", E: 2e9, rho: 1700, eta: 0.05, L: 1.2, h: 0.1, irr: 0.8, loose: 0.2, nl: 0.3 } }
};
const REAL = { stiff: 0.5, dens: 0.5, thick: 0.5, tens: 0.5, fric: 0.5, irr: 0.15, loose: 0, nl: 0.3 };
const COMMON = { load: 0.4, brittle: 0.4, repair: 0.6, tuning: 0.6, scale: 0.5, unreal: 0.1, coupling: 0.15, debris: 0.35, street: 0.4, tremor: 0, size: 0.5, height: 0.5, gravity: 0.5, crumble: 0.5, bounce: 0.5 };
const PRESETS = {
    "Party wall": { a: "pull", s: "concrete", p: { load: 0.5, brittle: 0.45, repair: 0.55, tuning: 0.5, unreal: 0.2, coupling: 0.3, debris: 0.6, size: 0.55 } },
    "Suspension bridge": { a: "pull", m: "cable", s: "puddle", p: { load: 0.35, brittle: 0.3, tuning: 0.92, unreal: 0.25, coupling: 0.25, debris: 0.25, street: 0.6, tremor: 0.1, crumble: 0.3 } },
    "Greenhouse": { a: "strike", m: "glass", s: "concrete", p: { load: 0.85, brittle: 0.9, repair: 0.7, tuning: 0.55, coupling: 0.62, debris: 0.9, street: 0.45, size: 0.6, crumble: 0.75 } },
    "Ripping linen": { a: "pull", m: "sheet", s: "boards", p: { load: 0.6, brittle: 0.12, repair: 0.75, tuning: 0.15, scale: 0.45, coupling: 0.1, debris: 0.05, street: 0.2, crumble: 0.3 } },
    "City block": { a: "pull", s: "car", p: { load: 0.62, brittle: 0.55, repair: 0.4, tuning: 0.1, scale: 0.66, unreal: 0.15, coupling: 0.8, debris: 1, street: 0.7, tremor: 0.35, size: 0.85, crumble: 0.65 } },
    "It will not fall": { a: "grind", s: "steel", c: "steel", p: { load: 0.05, brittle: 0.2, repair: 0.8, tuning: 0.8, unreal: 0.9, coupling: 0.05, debris: 0.3, street: 0.65, tremor: 0.05, size: 0.4, gravity: 0.3, crumble: 0.3, bounce: 0.8 } },
    "Wooden ship": { a: "grind", m: "timber", s: "boards", p: { load: 0.3, brittle: 0.25, repair: 0.5, tuning: 0.25, scale: 0.68, unreal: 0.45, coupling: 0.2, street: 0.5, tremor: 0.5, size: 0.65, crumble: 0.4, bounce: 0.55 } },
    "Gravel organ": { a: "grind", f: "grain", m: "rebar", s: "rubble", c: "concrete", p: { load: 0.1, tens: 0.35, irr: 0.5, nl: 0.6, unreal: 0.3, debris: 0.5, tuning: 0.8 } },
    "Lead glass": { a: "strike", f: "grid", m: "glass", s: "skylight", c: "glass", p: { load: 0.3, dens: 0.95, fric: 0.15, stiff: 0.6, irr: 0.05, street: 0.6 } },
    "Ringing rubber": { a: "pull", f: "ring", m: "timber", s: "boards", c: "rubber", p: { stiff: 0.08, fric: 0.02, thick: 0.8, nl: 0.9, tuning: 0.5 } },
    "Barbed net": { a: "grind", f: "web", m: "cable", s: "steel", c: "steel", p: { load: 0.25, loose: 0.7, irr: 0.6, nl: 0.7, tens: 0.4, coupling: 0.3 } },
    "Buckling roof": { a: "pull", f: "grid", m: "rebar", s: "car", c: "steel", p: { load: 0.45, thick: 0.12, loose: 0.55, nl: 1, fric: 0.6, tuning: 0.35, scale: 0.6 } }
};
const p = Object.assign({ volume: 0.8 }, COMMON, REAL);         // every control, 0 to 1

// ---------- state ----------
let things = [], place = "", sceneform = "own", chosen = "pull", chunkof = "same", ground = "concrete", sr = 48000, held = false;
let eye = [0, 1.65, 0], ahead = [0, 0, -1], rightward = [1, 0, 0], aimed = -1, aimat = [0, 0, 0], clock = 0, last = 0, seed = 7;
let queue = [], dust = 0, builds = 0, headcount = 0, fallbuilds = 0, hushes = 0, voicesent = [], fallsent = {}, streetsent = {};
let shapebuf = null, state = null, dropbuf = null, fallbuf = null, sheet = null, geo = null, fallen = null, rubble = [], sparks = [], alive = new Map();
let arm = 4.2, off = false, lamps = [], stale = 0, newest = 0, exit = null, armed = 0, fade = null, level = 1, hud = null, drawn = "", hint = 9, hands = {}, flash = 0, lastpos = null, moved = 0, dirtyshape = 0;

const clamp = (v, a, b) => Math.min(Math.max(v, a), b);
function chance() { seed = (seed * 16807) % 2147483647; return seed / 2147483647; }
const times = (v, base) => Math.pow(base, (v - 0.5) * 2);
const bigness = () => Math.pow(4, (p.scale - 0.5) * 2);           // 1/4 .. 4
const scaleof = (t) => bigness() * (t.scale || 1);
function spin(q, v) { const [x, y, z, w] = q, a = 2 * (y * v[2] - z * v[1]), b = 2 * (z * v[0] - x * v[2]), c = 2 * (x * v[1] - y * v[0]); return [v[0] + w * a + y * c - z * b, v[1] + w * b + z * a - x * c, v[2] + w * c + x * b - y * a]; }
const unspin = (q, v) => spin([-q[0], -q[1], -q[2], q[3]], v), upright = (turn) => [0, Math.sin(turn * Math.PI / 360), 0, Math.cos(turn * Math.PI / 360)];
const inside = (t, at) => unspin(t.q, [at[0] - t.pos[0], at[1] - t.pos[1], at[2] - t.pos[2]]), outside = (t, v) => spin(t.q, v).map((a, i) => a + t.pos[i]);       // a point in the object's own space, and back
const dot = (a, b) => a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
function readjson(name) {
    const f = new File(name, "read"); let text = "";
    if (!f.isopen) return null;
    while (f.position < f.eof) { const part = f.readstring(16384); if (!part) break; text += part; }
    f.close();
    try { return JSON.parse(text); } catch (e) { error("psx.ruin: " + name + " is damaged\n"); return null; }
}
function say(...a) { outlet(10, "set", a.join(" ")); }
function tell(n, k, v, always) {                                  // one param of one voice, if it changed
    const sent = voicesent[n] || (voicesent[n] = {});
    if (!always && sent[k] === v) return;
    sent[k] = v; outlet(0, "setvalue", n + 1, k, v);
}
function tellfall(k, v) { if (fallsent[k] !== v) { fallsent[k] = v; outlet(1, k, v); } }
function tellstreet(k, v) { if (streetsent[k] !== v) { streetsent[k] = v; outlet(2, k, v); } }
function rate(v) { if (v > 8000 && v !== sr) { sr = v; if (things.length) reshape(); } }

// ---------- structures: masses, links and hinges, written to ruinform ----------
function structure(q) {                                           // q: E rho h L sigma form fixed [nx ny]
    const px = [], py = [], rough = [], links = [], hinges = [], pin = (i) => { rough[i] = -1; };
    const A = q.sigma / q.rho, B = q.E * q.h * q.h / (12 * q.rho), dt2 = 1 / (sr * sr), two = q.form === "grid" ? 2 : 1;
    const a = 16 * two * B * dt2, b = 4 * two * A * dt2, k2 = a > 1e-30 ? (-b + Math.sqrt(b * b + 4 * a * 1.15)) / (2 * a) : 1.15 / b, fit = Math.floor(q.L * Math.sqrt(k2)) + 1;
    const link = (i, j, len) => { links.push([i, j, len || 1, chance(), chance(), Math.min(15, Math.floor((px[i] + px[j]) / 2 * 16))]); return links.length - 1; };
    const s = { form: q.form, links, hinges, px, py, pairs: null, two };
    if (q.form === "grid") {
        const nx = q.nx || clamp(fit, 3, 7), ny = q.ny || clamp(Math.round(nx * 0.72), 3, 5), at = (x, y) => y * nx + x, H = {}, V = {};
        for (let y = 0; y < ny; y++) for (let x = 0; x < nx; x++) { px.push(x / (nx - 1)); py.push(y / (ny - 1)); rough.push(chance()); }
        for (let y = 0; y < ny; y++) for (let x = 0; x < nx - 1; x++) H[at(x, y)] = link(at(x, y), at(x + 1, y));
        for (let y = 0; y < ny - 1; y++) for (let x = 0; x < nx; x++) V[at(x, y)] = link(at(x, y), at(x, y + 1), 0.93);
        for (let y = 0; y < ny; y++) for (let x = 1; x < nx - 1; x++) hinges.push([at(x - 1, y), at(x, y), at(x + 1, y), H[at(x - 1, y)], H[at(x, y)]]);
        for (let y = 1; y < ny - 1; y++) for (let x = 0; x < nx; x++) hinges.push([at(x, y - 1), at(x, y), at(x, y + 1), V[at(x, y - 1)], V[at(x, y)]]);
        if (q.fixed) { pin(0); pin(nx - 1); if (q.fixed > 1) { pin(at(0, ny - 1)); pin(at(nx - 1, ny - 1)); } }
        s.div = nx - 1; s.nx = nx; s.ny = ny;
    } else if (q.form === "web") {
        const N = clamp(fit, 12, 34), seen = {}, deg = Array(N).fill(0);
        for (let i = 0; i < N; i++) { px.push(chance()); py.push(chance()); rough.push(chance()); }
        px[0] = 0; px[1] = 1; px[2] = 0.5; py[0] = py[1] = 1; py[2] = 0;
        for (let i = 0; i < N; i++) {
            const gap = (j) => Math.hypot(px[j] - px[i], py[j] - py[i]), near = px.map((v, j) => j).filter((j) => j !== i).sort((m, n) => gap(m) - gap(n));
            let c = 0;
            for (const j of near) {
                if (c >= 3) break;
                const key = Math.min(i, j) * 100 + Math.max(i, j);
                if (seen[key]) { c++; continue; }
                if (deg[i] > 5 || deg[j] > 5) continue;
                seen[key] = 1; deg[i]++; deg[j]++; c++; link(i, j, 0.5 + Math.hypot(px[j] - px[i], py[j] - py[i]) * Math.sqrt(N));
            }
        }
        for (let guard = 0; guard < N; guard++) {                 // in one piece
            const part = px.map(() => -1), walk = [0]; part[0] = 1;
            while (walk.length) { const i = walk.pop(); for (const l of links) for (const [a, b] of [[l[0], l[1]], [l[1], l[0]]]) if (a === i && part[b] < 0) { part[b] = 1; walk.push(b); } }
            let best = null; for (let i = 0; i < N; i++) for (let j = 0; j < N; j++) if (part[i] > 0 && part[j] < 0) { const d = Math.hypot(px[i] - px[j], py[i] - py[j]); if (!best || d < best[2]) best = [i, j, d]; }
            if (!best) break;
            link(best[0], best[1], 0.5 + best[2] * Math.sqrt(N));
        }
        pin(0); pin(1); pin(2); s.div = Math.sqrt(N) * 1.1;
    } else {                                                      // line, ring, grain
        const grain = q.form === "grain", ring = q.form === "ring", N = clamp(fit, 5, grain ? 30 : 80);
        for (let i = 0; i < N; i++) { px.push(i / (N - 1)); py.push(0); rough.push(chance()); }
        for (let i = 0; i < N - 1; i++) link(i, i + 1);
        if (ring) link(N - 1, 0);
        if (!grain) { for (let i = 1; i < N - 1; i++) hinges.push([i - 1, i, i + 1, i - 1, i]); if (ring) { hinges.push([N - 2, N - 1, 0, N - 2, N - 1]); hinges.push([N - 1, 0, 1, N - 1, 0]); } }
        if (grain || q.fixed) { pin(0); pin(N - 1); }
        s.div = N - 1;
    }
    const N = px.length, ears = [0.23, 0.71, 0.47].map((v) => { let i = Math.floor(N * v); while (rough[i] < 0) i++; return i; });
    s.n = N; s.rough = rough; s.ears = ears; s.adrift = rough.some((v) => v < 0) ? 0 : 1;
    return s;
}
function writeshape(slot, s) {
    if (!shapebuf) shapebuf = new Buffer("ruinform");
    const a = new Array(SHAPE).fill(0);
    [s.n, s.links.length, s.hinges.length, s.ears[0], s.ears[1], s.ears[2], s.adrift].forEach((v, i) => { a[i] = v; });
    s.rough.forEach((v, i) => { a[16 + i] = v; });
    s.links.forEach((l, i) => l.forEach((v, k) => { a[200 + i * 6 + k] = v; }));
    s.hinges.forEach((h, i) => h.forEach((v, k) => { a[1220 + i * 5 + k] = v; }));
    shapebuf.poke(1, slot * SHAPE, a);
}
function formof(t) { return sceneform !== "own" ? sceneform : t.form && t.form !== "own" ? t.form : MATERIALS[t.material].form; }
function spec(t) {                                                // the object in real units, then your distortions
    const m = MATERIALS[t.material], st = STUFF[m.stuff], f = scaleof(t), oct = (t.note - 60) / 12 * p.tuning, E = st.E * times(p.stiff, 60), rho = st.rho * times(p.dens, 12);
    return { form: formof(t), E, rho, h: m.h * f * times(p.thick, 5), L: m.L * f * Math.pow(2, -oct * (m.sigma ? 1 : 0.5)), sigma: (m.sigma || E * 2e-5) * times(p.tens, 25), pull: m.pull * st.E,
        eta: Math.min(2, st.eta * times(p.fric, 40)), fixed: m.sigma ? 1 : 0, irr: Math.min(1, p.irr + (m.irr || 0)), loose: Math.min(1, p.loose + (m.loose || 0)), nl: Math.min(1, p.nl + 0.5 * p.unreal), grip: times(p.tens, 25) };
}
function bodyparams(q, s) {
    const mesh = q.form === "web" || q.form === "grain";
    return { b_tension: q.sigma / q.rho, b_pull: (q.pull || 0) / q.rho, b_bend: q.E * q.h * q.h / (12 * q.rho), b_frame: q.E / q.rho * (q.h / q.L) * (q.h / q.L), b_length: q.L, b_div: s.div, b_two: s.two, b_mesh: mesh ? 1 : 0,
        b_grain: q.form === "grain" ? 1 : 0, b_loss: q.eta, b_uneven: q.irr, b_loose: q.loose, b_stretch: q.nl, b_grip: q.grip || 1 };
}
function shapeup(n) {                                             // a new structure for object n
    const t = things[n], q = spec(t), m = MATERIALS[t.material];
    t.body = structure(q); writeshape(n, t.body); t.shaped = t.material + formof(t); t.warped = 0;
    const b = bodyparams(q, t.body); for (const k in b) tell(n, k, b[k]);
    const own = { v_id: n, m_strands: m.n, m_rip: m.rip, m_creak: m.creak, m_noise: m.nz, m_color: m.nf, m_burst: m.nd, m_thump: m.thump, m_out: m.out };
    for (const k in own) tell(n, k, own[k]);
    tell(n, "v_build", ++builds); tell(n, "v_mend", ++builds);
    t.fails = t.snaps = -1; t.health = 1; t.gate = 0;
}
function tune() {                                                 // the sliders have moved: bend what is there, without starting it again
    things.forEach((t, n) => {
        const q = spec(t), b = bodyparams(q, t.body); b.b_length *= 1 + Math.min(1, 0.14 * Math.max(t.fails, 0)) * 0.12 * Math.sin((t.note - 24) * 12.9);       // scars
        for (const k in b) tell(n, k, b[k]);
        const c = { p_load: p.load * (t.soft || 1), p_brittle: p.brittle, p_repair: t.repair === undefined ? p.repair : t.repair, p_unreal: Math.min(1, p.unreal + (MATERIALS[t.material].odd || 0) + (t.charge || 0)), p_tremor: p.tremor, p_size: scaleof(t), p_debris: p.debris };
        for (const k in c) tell(n, k, c[k]);
    });
    tellfall("p_gravity", 9.81 * times(p.gravity, 8)); tellfall("p_crumble", p.crumble); tellfall("p_bounce", p.bounce); tellfall("p_size", bigness());
    tellstreet("s_street", p.street); tellstreet("s_tremor", p.tremor); tellstreet("s_volume", p.volume);
}
function lay() {                                                  // the ground under the debris
    const g = SURFACES[ground], f = bigness(), q = Object.assign({ sigma: 2e5, fixed: 2, nx: 9, ny: 5 }, g.body, { L: g.body.L * f, h: g.body.h * f }), s = structure(q), b = bodyparams(q, s);
    writeshape(SLOTS, s); for (const k in b) if (k !== "b_pull") tellfall(k, b[k]);
    tellfall("g_hard", g.E); tellfall("g_bounce", g.e); tellfall("g_grit", g.grit); tellfall("g_loud", g.g); tellfall("g_wet", g.wet || 0);
    tellfall("f_build", ++fallbuilds);
    if (VOICES <= 16) return;                                     // for the creature: the slab that its joints grind against and its cry shakes
    const c = { form: "grid", E: 30e9, rho: 2400, eta: 0.03, L: 5, h: 0.6, sigma: 0, fixed: 0, irr: 0.35, loose: 0, nl: 0.2, nx: 7, ny: 5 }, d = structure(c), e = bodyparams(c, d);
    writeshape(SLOTS + 1, d); for (const k in e) if (k !== "b_pull") outlet(14, "stone", k, e[k]);
    outlet(14, "stone", "v_build", fallbuilds);
}
function reshape() { things.forEach((t, n) => shapeup(n)); lay(); tune(); model(); }

// ---------- controls ----------
function show() { for (const k in p) outlet(11, k, p[k]); outlet(11, "surface", ground); outlet(11, "chunks", chunkof); outlet(11, "form", sceneform); outlet(11, "action", chosen); }
function set(k, v) {
    if (!(k in p)) { error("psx.ruin: no control called " + k + ". There are: " + Object.keys(p).join(" ") + "\n"); return; }
    p[k] = clamp(Number(v) || 0, 0, 1);
    if (k === "stiff" || k === "dens" || k === "thick" || k === "tens" || k === "scale" || k === "tuning") dirtyshape = 1;       // once the slider rests, a mesh as fine as it can be
    if (k === "scale") lay();
    tune();
}
function preset(...words) {
    const name = words.join(" "), q = PRESETS[name];
    if (!q) { error("psx.ruin: no preset called " + name + ". There are: " + Object.keys(PRESETS).join(", ") + "\n"); return; }
    letgo(); Object.assign(p, REAL, COMMON, q.p); chosen = q.a; sceneform = q.f || "own"; ground = q.s; chunkof = q.c || "same";
    for (const t of things) t.material = q.m || t.first;
    reshape(); show(); say(name);
}
function action(v) { if (ACTIONS.includes(v)) { letgo(); chosen = v; } }
function surface(v) { if (SURFACES[v]) { ground = v; lay(); } }
function chunks(v) { if (v === "same" || STUFF[v]) chunkof = v; }
function material(v) { if (MATERIALS[v] && aimed >= 0) { things[aimed].material = v; shapeup(aimed); tune(); model(); drawn = ""; } }
function allof(v) { if (MATERIALS[v]) { for (const t of things) t.material = v; reshape(); drawn = ""; } }
function form(v) { if (v === "own" || FORMS.includes(v)) { sceneform = v; reshape(); drawn = ""; } }
function real() { Object.assign(p, REAL); sceneform = "own"; reshape(); show(); }
function invent() {
    const mid = () => 0.5 + (Math.random() + Math.random() - 1) * 0.5, low = () => Math.random() * Math.random();
    Object.assign(p, { stiff: mid(), dens: mid(), thick: mid(), tens: mid(), fric: mid() * 0.8, irr: low(), loose: low(), nl: low() });
    sceneform = FORMS[Math.floor(Math.random() * 5)]; reshape(); show(); say("A new material. Touch something, or press again for another.");
}

// ---------- your hands ----------
function keydown(code) {
    const c = code >= 65 && code <= 90 ? code + 32 : code;
    if (KEYS[c]) { touch(KEYS[c], 1); return; }
    if (c === 110) next(); else if (c === 98) previous();         // N B
    else if (c === 99) drop();                                    // C
    else if (c === 116) rebuild();                                // T
    else if (c >= 49 && c <= 54) material(MATS[c - 49]);          // 1 to 6
}
function keyup(code) { const c = code >= 65 && code <= 90 ? code + 32 : code; if (KEYS[c]) touch(KEYS[c], 0); }
function touch(how, on) {
    if (on) {
        if (hands[how] !== undefined) return;                     // a held key repeats
        if (aimed < 0 || off || how === "grind" && Math.hypot(...aimat.map((v, i) => v - eye[i])) > Math.max(4.6, arm * 0.25)) { hands[how] = -1; return; }       // a saw has no long arm
        // running at it, or moving the camera quickly, makes a harder blow
        hands[how] = aimed; hint = 0; press(aimed, how, clamp(0.72 + moved * 0.05, 0.3, 1), aimat); flash = how === "strike" ? 1 : 0;
    } else if (hands[how] !== undefined) { const n = hands[how]; delete hands[how]; if (n >= 0 && !held) release(n); }
}
function press(n, how, vel, at) {
    const t = things[n]; if (!t) return;
    if (t.tough && how !== "strike") vel /= t.tough;
    else if (t.tough) { t.worn = (t.worn || 0) * Math.exp(-(clock - t.hit) / 20); vel *= 1.9 / Math.sqrt(t.tough) * (1 + t.worn); t.worn += 0.1; }       // blows add up
    t.gate = 1; t.how = how; t.at = at ? at.slice() : null; t.local = at ? inside(t, at) : null; t.hit = clock; outlet(14, "touch", n, how, ...(at || t.pos));
    tell(n, "v_vel", vel); tell(n, "v_action", ACTIONS.indexOf(how)); tell(n, "v_node", nodeat(t, at)); tell(n, "v_gate", 1); tell(n, "v_go", ++builds);
}
function release(n) { const t = things[n]; if (t && t.gate) { t.gate = 0; outlet(14, "touch", n, "none", 0, 0, 0); tell(n, "v_gate", 0); } }
function letgo() { things.forEach((t, n) => release(n)); hands = {}; }
function nodeat(t, at) {                                          // the mass nearest to where you touch it
    const s = t.body, uv = at ? across(t, at) : [0.15, 0.4]; let best = 1, d = 9;
    for (let i = 0; i < s.n; i++) { const e = Math.hypot(s.px[i] - uv[1], s.form === "grid" || s.form === "web" ? s.py[i] - uv[0] : 0); if (s.rough[i] >= 0 && e < d) { d = e; best = i; } }
    return best;
}
function latch(v) { held = !!v; if (!held) letgo(); }
function note(pitch, vel) {
    if (!things.length) return;
    let n = things.findIndex((t) => t.note === pitch);
    if (n < 0) n = things.reduce((b, t, i) => Math.abs(t.note - pitch) % 12 < Math.abs(things[b].note - pitch) % 12 ? i : b, 0);       // nothing at this pitch: the same note in another octave, or near it
    if (vel > 0) { if (held && things[n].gate) release(n); else press(n, chosen, vel > 1 ? vel / 127 : vel, null); } else if (!held) release(n);
}
function collapse() { things.forEach((t, n) => queue.push({ at: clock + Math.random() * 1.6 + n * 0.05, n, a: 2.2, gen: 0 })); say("Everything is overloaded. It mends once the rubble settles."); }
function rebuild() { queue = []; dust = 0; things.forEach((t, n) => { t.fails = Math.max(t.fails, 0); t.scars = 0; tell(n, "v_mend", ++builds); }); rubble = []; }
function hush() { letgo(); queue = []; hushes++; things.forEach((t, n) => tell(n, "v_hush", hushes)); tellfall("f_hush", hushes); }

// ---------- debris ----------
function pour(t, count, hard, y) {                                // chunks with a weight, a size and a shape, for gen~ to let fall
    if (p.debris < 0.01 || count < 1) return;
    if (!dropbuf) dropbuf = new Buffer("ruindrop");
    const name = chunkof === "same" ? STUFF_OF(t) : chunkof, s = STUFF[name], f = bigness(), top = 0.01 * Math.pow(60, p.size) * f * Math.pow(t.scale || 1, 0.7), c = Math.sqrt(s.E / s.rho), high = Math.pow(12, (p.height - 0.5) * 2);
    for (let k = 0; k < count; k++) {
        const d = top * Math.pow(0.07, Math.pow(chance(), hard ? 0.65 : 0.3)); let h = d, m, pitch;       // many crumbs, few boulders
        if (s.form === 1) { const L = d * 2.6; h = d * (0.2 + 0.16 * chance()) * (s.thin || 1); m = s.rho * L * h * h; pitch = 1.028 * c * h / (L * L); }
        else if (s.form === 2) { h = Math.min(d * 0.3, 0.006 * f * (0.7 + 0.6 * chance())); m = s.rho * d * d * h; pitch = 0.65 * c * h / (d * d); }
        else { m = s.rho * d * d * d * 0.7; pitch = 0.45 * c / d; }
        const at = outside(t, [(chance() - 0.5) * t.width, (y === undefined ? 0.35 + 0.6 * chance() : y) * t.height, 0]), drop = Math.max(0.1, at[1] - t.floor) * high, fling = () => (chance() - 0.5) * 1.6 * Math.sqrt(f);
        dropbuf.poke(1, (headcount % 64) * 24, [0, s.E, s.rho, s.eta, s.e, s.crack, s.form, s.ring, s.air || 0, d, m, pitch * (0.94 + 0.12 * chance()), h * (0.05 + 0.4 * chance()),
            at[0], t.floor, at[2], fling(), fling(), drop, (chance() - 0.6) * 0.8, STUFFS.indexOf(name), 0, 0, 0]);
        headcount++;
    }
    tellfall("f_head", headcount);
}
function STUFF_OF(t) { return MATERIALS[t.material].stuff; }
function drop() {
    const at = [eye[0] + ahead[0] * 3, 0, eye[2] + ahead[2] * 3], floor = things.length ? things[0].floor : 0, t = aimed >= 0 ? things[aimed] : { material: things.length ? things[0].material : "slab", pos: [at[0], floor, at[2]], floor, height: 2.4, width: 1, turn: 0, q: [0, 0, 0, 1] };
    pour(t, Math.round(4 + 16 * p.debris), true, 1);
}
function failed(n, gen, top) {
    const t = things[n], m = MATERIALS[t.material];
    dust = Math.min(1.5, dust + 0.16 * m.thump + 0.05); t.fell = clock; t.worn = 0; release(n); outlet(14, "fell", n); if (t.stays) outlet(7, "unwall", "ruin" + n);
    pour(t, Math.round(3 + 20 * p.debris), true);
    const carried = top * top * Math.pow(0.93, gen), c = p.coupling;
    if (t.links) { for (const k of t.links) queue.push({ at: clock + 0.15 + 0.25 * Math.random(), n: k, a: 2.6 / Math.pow(Math.max(things[k].health, 0.3), 2), gen: 9 }); return; }       // what hangs on it comes down with it
    if (c > 0.01 && !t.part) things.forEach((o, k) => {
        if (o.part) return;                      // its load goes to whatever stands nearest, like to like in a row
        const d = Math.hypot(o.pos[0] - t.pos[0], o.pos[2] - t.pos[2]) / t.reach;
        if (k !== n && d < 3.2) queue.push({ at: clock + (0.03 + 0.09 * Math.random()) * Math.sqrt(Math.max(d, 1) * bigness()), n: k, a: carried * c * 1.5 * Math.pow(0.6, Math.max(d, 1) - 1) * (0.7 + 0.6 * Math.random()), gen: gen + 1 });
    });
}

// ---------- scenes ----------
function scene(name) {
    place = name; letgo(); hushall(); things = []; queue = []; rubble = []; sparks = []; alive.clear(); dust = 0;
    stale = clock; newest = Math.max(0, ...(fallbuf ? fallbuf.peek(1, 0, 768).filter((v, i) => i % 8 === 0) : []));        // chunks numbered up to here fell in the scene before, and gen~ has yet to clear them
    aimed = -1; exit = null; armed = 0; drawn = ""; hint = 9; arm = 4.2; off = false;
    outlet(7, "clearwalls"); outlet(12, "enable", 0);
    const s = readjson("psx_" + name + "_scene.json"), r = s && s.ruin;
    if (!r) { model(); say("Nothing to pull here. Pick one of the ruin scenes."); return; }
    things = r.notes.slice(0, VOICES).map((t) => Object.assign({ width: 0.5, height: 2.4, turn: 0, floor: 0, gate: 0, health: 1, load: 0, hum: 0, fell: -9, hit: -9, gen: 0, top: 1, scars: 0, told: -1, toldload: 0 }, t, { first: t.material, q: t.q || upright(t.turn || 0) }));
    if (r.notes.length > VOICES) error("psx.ruin: only the first " + VOICES + " of " + r.notes.length + " notes are used\n");
    for (const t of things) { let d = 99; for (const o of things) if (o !== t) d = Math.min(d, Math.hypot(o.pos[0] - t.pos[0], o.pos[2] - t.pos[2])); t.reach = clamp(d, 0.4, 6); }
    things.forEach((t, n) => {                                    // solid, as far as your feet are concerned
        const a = t.turn * Math.PI / 180, c = Math.abs(Math.cos(a)), e = Math.abs(Math.sin(a)), deep = (t.depth || 0) / 2, x = c * t.width / 2 + e * deep + 0.08, z = e * t.width / 2 + c * deep + 0.08;
        if (t.pos[1] - t.floor < 1.6 && !t.part) outlet(7, "wall", "ruin" + n, t.pos[0] - x, t.pos[2] - z, t.pos[0] + x, t.pos[2] + z);
    });
    for (let n = things.length; n < VOICES; n++) tell(n, "v_gain", 0);
    lamps = (s.lights || []).map((l) => ({ q: l.pos, r: l.radius, c: l.color.map((v) => v * (l.strength === undefined ? 1 : l.strength)), flicker: !!l.flicker }));
    exit = r.exit || null;
    if (exit) { outlet(12, "position", exit[0], exit[3] || 0, exit[1]); outlet(12, "rotatexyz", 0, exit[2] || 0, 0); outlet(12, "enable", 1); }
    Object.assign(p, REAL, COMMON, r.p || {}); chosen = r.action || "pull"; ground = SURFACES[r.surface] ? r.surface : "concrete"; chunkof = r.chunks || "same"; sceneform = "own";
    reshape(); show(); say((r.title || name) + ": " + (r.hint || "")); outlet(14, "ready", name);
}
function hushall() { hushes++; for (let n = 0; n < VOICES; n++) { tell(n, "v_gate", 0); tell(n, "v_hush", hushes); } tellfall("f_hush", hushes); }
function start() { go(0); }
function travel(name) { if (!fade || fade.stage === "in") fade = { stage: "out", t: 1 - level, name }; }       // to any scene, by its name
function go(n) { if (!fade || fade.stage === "in") fade = { stage: "out", t: 1 - level, name: SERIES[((n % SERIES.length) + SERIES.length) % SERIES.length] }; }
function next() { if (SERIES.includes(place)) go(SERIES.indexOf(place) + 1); }
function previous() { if (SERIES.includes(place)) go(SERIES.indexOf(place) - 1); }
function look(n) { const t = things[n]; if (!t) return; const a = t.turn * Math.PI / 180; outlet(7, "teleport", t.pos[0] + Math.sin(a) * 2.6, t.floor + 1.65, t.pos[2] + Math.cos(a) * 2.6, t.turn, 0); }
function crossing(dt) {
    if (!fade) return;
    const LONG = 0.4;
    if (fade.stage === "out") { fade.t += dt / LONG; level = Math.max(0, 1 - fade.t); if (fade.t >= 1) fade.stage = "load"; }
    else if (fade.stage === "load") { outlet(8, "scene", fade.name); fade = { stage: "wait", n: 4 }; }
    else if (fade.stage === "wait") { if (--fade.n <= 0) fade = { stage: "in", t: 0 }; }
    else { fade.t += dt / LONG; level = Math.min(1, fade.t); if (fade.t >= 1) fade = null; }
    outlet(13, "color", level, level, level, 1);
}

// ---------- looking ----------
function view(walking, px, py, pz, rx, ry, rz, ux, uy, uz, fx, fy, fz) {
    eye = [px, py, pz]; const r = Math.hypot(rx, ry, rz) || 1; rightward = [rx / r, ry / r, rz / r]; ahead = [fx, fy, fz];
}
// where a point lies on an object: along its length (0 foot, 1 head for upright things) and across its width, 0 to 1
function across(t, at) {
    const l = inside(t, at), over = clamp(l[0] / t.width + 0.5, 0, 1), up = clamp(l[1] / t.height, 0, 1);
    return tall(t) ? [over, up] : [up, over];
}
function tall(t) { const f = formof(t); return f === "line" || f === "grain"; }          // what these are made of runs upwards; in plates, rings and nets it runs across
function aim() {
    let best = -1, near = arm, at = null;
    if (off) { aimed = -1; return; }
    things.forEach((t, n) => {                                    // a box round each, a little larger than it is
        if (t.guard) return;
        const o = inside(t, eye), d = unspin(t.q, ahead), half = [t.width / 2 + 0.12, t.height / 2 + 0.1, (t.depth || 0.1) / 2 + 0.12], mid = [0, t.height / 2, 0]; let a = 0.15, b = near;
        for (let i = 0; i < 3; i++) { const e = o[i] - mid[i]; if (Math.abs(d[i]) < 1e-6) { if (Math.abs(e) > half[i]) return; } else { const u = (-half[i] - e) / d[i], v = (half[i] - e) / d[i]; a = Math.max(a, Math.min(u, v)); b = Math.min(b, Math.max(u, v)); } }
        if (a > b || a >= near) return;
        near = a; best = n; at = ahead.map((v, i) => eye[i] + v * a);
    });
    aimed = best; if (at) aimat = at;
}

// ---------- every frame ----------
function bang() {
    const now = Date.now(), dt = last ? clamp((now - last) / 1000, 0, 0.1) : 0;
    last = now; clock += dt; crossing(dt);
    const step = lastpos ? Math.hypot(eye[0] - lastpos[0], eye[2] - lastpos[2]) : 0; lastpos = eye.slice(); moved += ((dt > 0 && step < 2 ? step / dt : 0) - moved) * 0.2;
    if (!things.length) { heads(); return; }
    aim(); for (const how in hands) { const t = things[hands[how]]; if (t && Math.hypot(...outside(t, [0, t.height / 2, 0]).map((v, i) => v - eye[i])) > arm * 1.35 + t.height) { release(hands[how]); hands[how] = -1; } }       // the line has run out
    if (dirtyshape && ++dirtyshape > 20) { dirtyshape = 0; remesh(); }
    dust *= Math.exp(-dt / 5); flash = Math.max(0, flash - dt * 4); hint += dt;
    for (let i = queue.length - 1; i >= 0; i--) if (queue[i].at <= clock) { const q = queue.splice(i, 1)[0], t = things[q.n]; if (t && t.health > 0) { t.gen = q.gen; tell(q.n, "v_shock", q.a); tell(q.n, "v_shocks", ++builds); } }
    listen(); whereabouts(); tellstreet("s_dust", Math.round(dust * 100) / 100);
    upload(); lighting(); falling(dt); heads();
    if (exit && !fade) { const d = Math.hypot(eye[0] - exit[0], eye[2] - exit[1]); if (d > 2) armed = 1; else if (armed && d < 1) { armed = 0; next(); } }
}
function remesh() {                                               // the same objects, cut as finely as the new setting allows; nobody notices when it is quiet
    things.forEach((t, n) => { if (!t.gate && t.hum < 0.002 && t.health >= 1) { const q = spec(t), s = structure(q); if (s.n !== t.body.n) { t.body = s; writeshape(n, s); const b = bodyparams(q, s); for (const k in b) tell(n, k, b[k]); tell(n, "v_build", ++builds); } } });
    model();
}
function listen() {                                               // what gen~ says has happened
    if (!state) state = new Buffer("ruinstate");
    things.forEach((t, n) => {
        const a = state.peek(1, n * STATE, STATE), was = t.snaps;
        if (!a || a.length < STATE || !(a[6] > 0)) return;
        t.seen = a; t.load = a[1]; t.hum = a[2];
        if (was >= 0 && a[4] > was) { const k = Math.min(a[4] - was, 6); t.snap = clock; if (Math.random() < 0.25 * p.debris * k) pour(t, 1, false); for (let i = 0; i < k; i++) spark(t, MATERIALS[t.material].stuff === "steel" || MATERIALS[t.material].stuff === "wire" ? 3 : 1, 1); }
        if (t.fails >= 0 && a[3] > t.fails) { failed(n, t.gen, t.top); t.gen = 0; t.top = 0; t.scars++; } else t.top = a[0] > t.health ? Math.max(t.top, a[0]) : Math.max(t.top, a[0]);
        if (Math.abs(a[0] - t.told) > 0.004 || Math.abs(a[1] - t.toldload) > 0.05) { t.told = a[0]; t.toldload = a[1]; outlet(14, "part", n, a[0], a[1]); }
        t.health = a[0]; t.snaps = a[4]; if (a[3] !== t.fails) { t.fails = a[3]; tune(); }
        if (t.gate && t.how === "grind" && t.health > 0 && Math.random() < 0.5) spark(t, 1, 0.5);
    });
}
function whereabouts() {                                               // and where you hear it from
    things.forEach((t, n) => {
        const d = outside(t, [0, t.height / 2, 0]).map((v, i) => v - eye[i]), far = Math.hypot(...d), r2 = (v) => Math.round(v * 200) / 200;
        tell(n, "v_side", r2(clamp((d[0] * rightward[0] + d[2] * rightward[2]) / Math.max(far, 0.6), -1, 1)));
        tell(n, "v_gain", r2((t.loud || 1) * 1.5 / (1.5 + 0.22 * Math.max(0, far - 1)))); tell(n, "v_room", r2((t.loud || 1) / (1 + 0.05 * far))); tell(n, "v_cut", Math.round(18000 * Math.exp(-far / 45) / 100) * 100);
    });
    const r1 = (v) => Math.round(v * 20) / 20;
    tellfall("l_x", r1(eye[0])); tellfall("l_y", r1(eye[1])); tellfall("l_z", r1(eye[2])); tellfall("l_rx", Math.round(rightward[0] * 50) / 50); tellfall("l_rz", Math.round(rightward[2] * 50) / 50);
}

// ---------- the picture: geometry once, then a small texture of numbers every frame ----------
// A vertex: where it is on the object in its own space (x across, y up, z outwards), u along the structure, v = which strand + how soon it snaps,
// colour = object / 255, mass a / 255, mass b / 255, how far between them. See psx.ruin.jxs.
let shapeout = [];
function corner(q, n, uv, a, b, k) { shapeout.push(q[0], q[1], q[2], uv[0], uv[1], n[0], n[1], n[2], shapeslot / 255, a / 255, b / 255, k); }
let shapeslot = 0;
// one strand: a bar with four sides along a path. at(s) -> centre, size(s) -> half width and half depth, mass(s) -> [a, b, between]
function strand(at, side, out, half, steps, id, order, mass, u, ends) {
    const pts = [];
    for (let i = 0; i <= steps; i++) { const s = i / steps, c = at(s), h = half(s), S = side(s), O = out(s); pts.push([[-1, -1], [1, -1], [1, 1], [-1, 1]].map(([x, z]) => c.map((v, k) => v + S[k] * x * h[0] + O[k] * z * h[1]))); }
    if (ends) for (const i of [0, steps]) { const s = i / steps, e = at(Math.min(1, s + 0.01)).map((v, k) => v - at(Math.max(0, s - 0.01))[k]), l = (Math.hypot(...e) || 1) * (i ? 1 : -1), n = e.map((v) => v / l), m = mass(s), q = pts[i]; for (const k of [0, 1, 2, 0, 2, 3]) corner(q[k], n, [u ? u(s) : s, id + order * 0.98 + 0.01], m[0], m[1], m[2]); }
    for (let i = 0; i < steps; i++) for (let f = 0; f < 4; f++) {
        const g = (f + 1) % 4, s0 = i / steps, s1 = (i + 1) / steps, sm = (s0 + s1) / 2, S = side(sm), O = out(sm), n = f === 0 ? O.map((v) => -v) : f === 1 ? S : f === 2 ? O : S.map((v) => -v), v = id + order * 0.98 + 0.01;
        const A = [pts[i][f], s0], B = [pts[i][g], s0], C = [pts[i + 1][g], s1], D = [pts[i + 1][f], s1];
        for (const [q, s] of [A, B, C, A, C, D]) { const m = mass(s); corner(q, n, [u ? u(s) : s, v], m[0], m[1], m[2]); }
    }
}
function model() {
    shapeout = [];
    things.forEach((t, n) => { shapeslot = n; build(t); });
    if (!shapeout.length) for (let i = 0; i < 36; i++) shapeout.push(0);
    if (geo) geo.freepeer();
    geo = new JitterMatrix(12, "float32", shapeout.length / 12); geo.copyarraytomatrix(Float32Array.from(shapeout)); outlet(4, "jit_matrix", geo.name);
    shapeout = [];
}
function build(t) {
    const s = t.body, W = t.width, H = t.height, f = formof(t), m = t.material, rnd = ((k) => () => { k = (k * 16807) % 2147483647; return k / 2147483647; })(t.note * 7919 + 13);
    const X = () => [1, 0, 0], Z = () => [0, 0, 1], between = (v) => { const q = clamp(v, 0, 1) * (s.n - 1), a = Math.min(s.n - 2, Math.floor(q)); return [a, a + 1, q - a]; };
    const order = (k) => { const a = []; for (let i = 0; i < k; i++) a.push((i + 0.5) / k); for (let i = k - 1; i > 0; i--) { const j = Math.floor(rnd() * (i + 1)); [a[i], a[j]] = [a[j], a[i]]; } return a; };
    if (m === "crystal" && f !== "grid" && f !== "web") {        // a cluster of spikes that grow from one root
        const count = 7, o = order(count);
        for (let i = 0; i < count; i++) {
            const a0 = i * 2.4 + t.note, lean = i ? 0.1 + 0.22 * rnd() : 0, tall_ = i ? H * (0.4 + 0.4 * rnd()) : H, w = W * (i ? 0.1 + 0.08 * rnd() : 0.2), c = [Math.cos(a0), Math.sin(a0)], turn = rnd() * 3;
            strand((v) => [c[0] * (W * 0.12 * (i ? 1 : 0) + lean * v * tall_), v * tall_, c[1] * (W * 0.12 * (i ? 1 : 0) + lean * v * tall_)], () => [Math.cos(turn), 0, Math.sin(turn)], () => [-Math.sin(turn), 0, Math.cos(turn)], (v) => { const k = v < 0.15 ? 0.7 + v * 2 : v < 0.7 ? 1 : Math.max(0.02, (1 - v) / 0.3); return [w * k, w * k]; }, 8, i, o[i], between);
        }
    } else if (f === "line") {
        const count = t.rods || { cable: 12, rebar: 5, timber: 9, glass: 6, sheet: 11, slab: 6 }[m] || 6, o = order(count), twist = m === "cable" ? 9 : m === "rebar" ? 0.6 : 0;
        for (let i = 0; i < count; i++) {
            const a0 = i / count * 2 * Math.PI, r = W * (m === "timber" || m === "sheet" ? 0.5 : 0.3), flat = m === "timber" || m === "sheet" || m === "slab" || m === "glass";
            const at = flat ? (v) => [((i + 0.5) / count - 0.5) * W, v * H, 0] : (v) => [Math.cos(a0 + v * twist) * r, v * H, Math.sin(a0 + v * twist) * r];
            const w = flat ? W / count * 0.48 : m === "cable" ? W * 0.085 : W * 0.1, d = flat ? (m === "sheet" ? 0.008 : 0.05 + 0.05 * rnd()) : w;
            strand(at, flat ? X : (v) => [Math.cos(a0 + v * twist), 0, Math.sin(a0 + v * twist)], flat ? Z : (v) => [-Math.sin(a0 + v * twist), 0, Math.cos(a0 + v * twist)], () => [w, d], m === "cable" ? 20 : 16, i, o[i], between);
        }
    } else if (f === "grain") {
        const o = order(s.n); let y = 0; const sizes = o.map(() => 0.7 + 0.6 * rnd()), all = sizes.reduce((a, b) => a + b);
        for (let i = 0; i < s.n; i++) {                           // a column of stones, each sitting on the next
            const h = sizes[i] / all * H, y0 = y, off = (rnd() - 0.5) * W * 0.2, off2 = (rnd() - 0.5) * W * 0.2, w = W * (0.34 + 0.16 * rnd()), d = W * (0.34 + 0.14 * rnd()), yaw = rnd() * 3; y += h;
            strand((v) => [off, y0 + v * h * 0.985, off2], () => [Math.cos(yaw), 0, Math.sin(yaw)], () => [-Math.sin(yaw), 0, Math.cos(yaw)], (v) => { const k = Math.sqrt(Math.max(0.62, 1 - Math.pow(Math.abs(2 * v - 1), 5))); return [w * k, d * k]; }, 4, i, o[i], () => [i, i, 0], () => (i + 0.5) / s.n);
        }
    } else if (f === "ring") {
        const count = 7, o = order(count), R = Math.min(W, H) / 2;
        for (let i = 0; i < count; i++) {
            const r = R * (0.82 + 0.18 * (i % 3) / 2), z = ((i % 4) - 1.5) * 0.035, w = m === "timber" ? 0.03 : 0.018, C = (v) => [Math.sin(v * 2 * Math.PI), Math.cos(v * 2 * Math.PI), 0];
            strand((v) => { const c = C(v); return [c[0] * r, H / 2 + c[1] * r, z]; }, C, Z, () => [w, w], 28, i, o[i], between);
        }
    } else if (f === "web") {
        const o = order(s.links.length), cloth = m === "sheet", at = (i) => [(s.px[i] - 0.5) * W, s.py[i] * H, 0];
        if (cloth) {                                              // the net is the thread; the sheet hangs over it in strips
            const count = 15, q = order(count), nearest = (x, y) => { let b = 0, d = 9; for (let i = 0; i < s.n; i++) { const e = Math.hypot(s.px[i] - x, s.py[i] - y); if (e < d) { d = e; b = i; } } return b; };
            for (let i = 0; i < count; i++) { const x = (i + 0.5) / count; strand((v) => [(x - 0.5) * W, v * H, 0.05 * Math.sin(x * 15 + t.note)], X, Z, () => [W / count * 0.505, 0.006], 16, i, q[i], (v) => { const a = nearest(x, v), b = nearest(x, v + 0.08); return [a, b, 0.5]; }); }
        } else s.links.forEach((l, i) => {
            const a = at(l[0]), b = at(l[1]), d = b.map((v, k) => v - a[k]), len = Math.hypot(...d) || 1, D = [-d[1] / len, d[0] / len, 0];
            const u = () => (s.px[l[0]] + s.px[l[1]]) / 2;
            for (const w of [-1, 1]) strand((v) => a.map((q, k) => q + d[k] * v + D[k] * w * 0.016 * Math.sin(v * 12) + (k === 2 ? w * 0.016 * Math.cos(v * 12) : 0)), () => D, Z, () => [0.013, 0.013], 6, i, o[i], (v) => [l[0], l[1], v], u);
            for (let b = 0.2; b < 0.95; b += 0.3) { const e = rnd() * 3; strand((v) => a.map((q, k) => q + d[k] * b + (v - 0.5) * 0.17 * (D[k] * Math.cos(e) + (k === 2 ? Math.sin(e) : 0))), () => [d[0] / len, d[1] / len, 0], Z, (v) => [0.011 * (1.2 - Math.abs(2 * v - 1)), 0.011], 2, i, o[i], () => [l[0], l[1], b], u); }        // barbs
        });
    } else {                                                      // a plate: panes that part along the cracks
        const nx = 12, ny = 9, cells = nx * ny, o = order(cells), d = t.depth ? t.depth / 2 : m === "glass" ? 0.012 : m === "sheet" ? 0.006 : m === "slab" ? 0.07 : 0.025;
        const mass = (x, y) => { const gx = clamp(x, 0, 1) * (s.nx - 1), gy = Math.round(clamp(y, 0, 1) * (s.ny - 1)), a = Math.min(s.nx - 2, Math.floor(gx)); return [gy * s.nx + a, gy * s.nx + a + 1, gx - a]; };
        for (let j = 0; j < ny; j++) for (let i = 0; i < nx; i++) {
            const k = j * nx + i, x0 = i / nx, x1 = (i + 1) / nx, y = (j + 0.5) / ny;
            strand((v) => [(x0 + (x1 - x0) * v - 0.5) * W, y * H, 0], () => [0, -1, 0], Z, () => [H / ny / 2, d], 1, k, o[k], (v) => mass(x0 + (x1 - x0) * v, y), (v) => x0 + (x1 - x0) * v, !!t.depth);
        }
    }
}
function upload() {                                               // 32 x 64 x 4 numbers: one row for each object
    if (!sheet) sheet = new JitterMatrix(4, "float32", 32, SLOTS);
    const a = new Float32Array(32 * SLOTS * 4);
    things.forEach((t, n) => {
        const o = n * 128, q = t.seen, hot = aimed === n ? 1 : 0, r = t.turn * Math.PI / 180;
        let pull = 0, px = 0, pz = 1;
        if (t.gate && t.how === "pull") { pull = Math.min(1, t.load); const d = inside(t, eye), l = Math.hypot(...d) || 1; px = d[0] / l; pz = d[2] / l; }
        const at = t.at ? across(t, t.at)[tall(t) ? 1 : 1] : 0.5;
        a.set([t.health, t.load, Math.min(1, t.hum * 6), clock - t.fell], o);
        a.set([n + 1, MATS.indexOf(t.material), FORMS.indexOf(formof(t)), hot + (clock - t.hit < 0.12 ? 2 : 0)], o + 4);
        a.set([t.pos[0], t.pos[1], t.pos[2], r], o + 8);
        a.set([t.width, t.height, t.pos[1] - t.floor, Math.min(t.scars, 7)], o + 12);
        a.set([pull * px, pull * pz, at, t.body.n], o + 16);
        a.set(t.q, o + 120); a.set([t.big || 1, t.glow || 0, t.stays ? 1 : 0, 0], o + 124);
        for (let i = 0; i < 16; i++) a[o + 20 + i] = q ? q[8 + i] : 1;
        for (let i = 0; i < 84; i++) a[o + 36 + i] = q ? Math.min(1, q[24 + i] * 2.5) : 0;
    });
    for (let i = 0; i < a.length; i += 4) { const w = a[i + 3]; a[i + 3] = a[i + 2]; a[i + 2] = a[i + 1]; a[i + 1] = a[i]; a[i] = w; }       // a matrix is ARGB, and the shader reads RGBA
    sheet.copyarraytomatrix(a); outlet(6, "jit_matrix", sheet.name); outlet(3, "param", "ruin_time", clock % 1000); outlet(3, "param", "dust", Math.min(dust, 1));
}
const LIT = { fog_color: 1, fog_range: 1, fog_amount: 1, fog_radial: 1, ambient: 1, sun_dir: 1, sun_color: 1, snap: 1, bits: 1, dither: 1, silhouette: 1, scramble: 1, scramble_seed: 1,
    l0_pos: 1, l1_pos: 1, l2_pos: 1, l3_pos: 1, l0_color: 1, l1_color: 1, l2_color: 1, l3_color: 1 };
function param(name, ...v) { if (LIT[name] && !(lamps.length && /^l[123]_/.test(name))) outlet(3, "param", name, ...v); }
function lighting() {                                             // lamps are baked into the scene itself, but these move: the three that are nearest to you light them
    const far = (l) => Math.hypot(l.q[0] - eye[0] - ahead[0] * 2, l.q[1] - eye[1], l.q[2] - eye[2] - ahead[2] * 2) - l.r * 0.5;
    lamps.slice().sort((a, b) => far(a) - far(b)).slice(0, 3).forEach((l, i) => {
        const k = l.flicker ? 0.8 + 0.2 * Math.sin(clock * 9 + i) * Math.sin(clock * 5.3) : 1;
        outlet(3, "param", "l" + (i + 1) + "_pos", l.q[0], l.q[1], l.q[2], l.r); outlet(3, "param", "l" + (i + 1) + "_color", l.c[0] * k, l.c[1] * k, l.c[2] * k);
    });
}

// ---------- what has fallen ----------
function spark(t, k, big) {
    const at = t.at && t.gate ? t.at : outside(t, [(Math.random() - 0.5) * t.width, Math.random() * t.height, 0]);
    const metal = t.material === "rebar" || t.material === "cable", c = metal ? [1, 0.75, 0.3] : STUFF[MATERIALS[t.material].stuff].color;
    for (let i = 0; i < k && sparks.length < 90; i++) sparks.push({ q: at.slice(), v: [(Math.random() - 0.5) * 3, Math.random() * 2.4, (Math.random() - 0.5) * 3], left: 0.3 + Math.random() * 0.5, s: (metal ? 0.012 : 0.02) * (0.6 + big) * (t.big || 1), c, glow: metal ? 1 : 0, floor: t.floor });
}
function falling(dt) {
    if (!fallbuf) fallbuf = new Buffer("ruinchunks");
    const a = fallbuf.peek(1, 0, 768), now = new Map(), out = [];
    if (a && a.length >= 768) for (let i = 0; i < 96; i++) { const o = i * 8, id = a[o]; if (id > newest) now.set(id, { q: [a[o + 1], a[o + 2], a[o + 3]], d: a[o + 4], k: a[o + 5], f: a[o + 6], up: a[o + 7], spin: (alive.get(id) || { spin: id * 1.7 }).spin + (a[o + 7] > 0.01 ? dt * 7 : 0) }); }
    for (const [id, c] of alive) if (!now.has(id) && c.up < 0.4 && ground !== "puddle") { c.left = 14 + (id % 9); c.q[1] -= c.up; c.up = 0; rubble.push(c); }
    if (rubble.length > 160) rubble.splice(0, rubble.length - 160);
    if (newest && clock > stale + 1) newest = 0;
    alive = now; rubble = rubble.filter((c) => (c.left -= dt) > 0);
    sparks = sparks.filter((s) => { s.v[1] -= 9.8 * dt; for (let i = 0; i < 3; i++) s.q[i] += s.v[i] * dt; if (s.q[1] < s.floor) { s.q[1] = s.floor; s.v[1] *= -0.3; } return (s.left -= dt) > 0; });
    const f = 1 / bigness();
    for (const c of now.values()) lump(out, c, f, 1);
    for (const c of rubble) lump(out, c, f, Math.min(1, c.left / 3));
    for (const s of sparks) cuboid(out, s.q, [s.s, s.s, s.s], s.left * 9, s.c, s.glow);
    const need = Math.max(36, out.length / 12), size = Math.ceil(need / 3072) * 3072;
    if (!fallen || fallen.dim[0] !== size && fallen.dim !== size) { if (fallen) fallen.freepeer(); fallen = new JitterMatrix(12, "float32", size); }
    const all = new Float32Array(size * 12); all.set(out); fallen.copyarraytomatrix(all); outlet(5, "jit_matrix", fallen.name);
}
function lump(out, c, f, k) {
    if (c.k < 0) return;                                          // heard, not seen: a footfall
    const s = STUFF[STUFFS[c.k]] || STUFF.concrete, d = clamp(c.d * (f > 1 ? 1 : f) * 1.3, 0.02, 0.9) * k, h = c.f === 1 ? [d * 1.3, d * 0.16, d * 0.16] : c.f === 2 ? [d * 0.5, 0.008, d * 0.42] : [d * 0.5, d * 0.4, d * 0.44];
    cuboid(out, [c.q[0], c.q[1] + h[1], c.q[2]], h, c.spin, s.color, 0);
}
function cuboid(out, q, h, a, c, glow) {                             // turned about two axes, lit by the shader like everything else
    const ca = Math.cos(a), sa = Math.sin(a), cb = Math.cos(a * 0.6), sb = Math.sin(a * 0.6), R = (v) => { const y = v[1] * cb - v[2] * sb, z = v[1] * sb + v[2] * cb; return [v[0] * ca + z * sa, y, z * ca - v[0] * sa]; };
    for (let k = 0; k < 3; k++) for (const s of [-1, 1]) {
        const n = [0, 0, 0]; n[k] = s; const N = R(n), i = (k + 1) % 3, j = (k + 2) % 3, P = (x, y) => { const v = [0, 0, 0]; v[k] = s * h[k]; v[i] = x * h[i]; v[j] = y * h[j]; const w = R(v); return [q[0] + w[0], q[1] + w[1], q[2] + w[2]]; };
        for (const [x, y] of [[-1, -1], [1, -1], [1, 1], [-1, -1], [1, 1], [-1, 1]]) { const v = P(x, y); out.push(v[0], v[1], v[2], glow, -1, N[0], N[1], N[2], c[0], c[1], c[2], 1); }
    }
}

// ---------- words on the screen: the font and shader of the credits ----------
let cells = [];
function glyph(c) { const n = c.charCodeAt(0); return n < 32 || n > 126 ? 33 : n - 30; }       // glyph 1 is a full square
function square(x, y, w, h, g, c, a, tag) {
    const u = g % 32 * 8, v = Math.floor(g / 32) * 16;
    for (const [i, j] of [[0, 0], [1, 0], [1, 1], [0, 0], [1, 1], [0, 1]]) cells.push([x + w * i, y + h * j, 0, (u + i * 8) / 256, (v + j * 16) / 256, tag || 0, 0, 0, c[0], c[1], c[2], a]);
}
function words(s, x, y, c, a) { for (let i = 0; i < s.length; i++) if (s[i] !== " ") square(x + i * 8, y, 8, 16, glyph(s[i]), c, a === undefined ? 1 : a); }
const PITCH = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"];
function heads() {
    if (off) { if (drawn !== "off") { drawn = "off"; outlet(9, "enable", 0); } return; }
    const t = things[aimed], on = t && t.gate, key = [place, aimed, t ? t.material + formof(t) + Math.ceil(t.health * 20) + (on ? t.how : "") + (t.health <= 0) : "", hint > 7 ? 1 : 0, Object.keys(hands).join()].join("/");
    if (key === drawn) return;
    drawn = key; cells = [];
    const dim = [0.75, 0.75, 0.8], red = [1, 0.35, 0.22], c = on ? red : t ? [1, 1, 1] : [0.6, 0.6, 0.66], g = t ? 7 : 4;
    if (t) square(320 - 62, 201, 124, 30, 1, [0.02, 0.02, 0.04], 0.5);
    if (hint > 7 && !on && SERIES.includes(place)) square(320 - 152, 329, 304, 22, 1, [0.02, 0.02, 0.04], 0.45);
    for (const [x, y, w, h] of [[-g - 4, -1, 5, 2], [g, -1, 5, 2], [-1, -g - 4, 2, 5], [-1, g, 2, 5]]) square(320 + x, 180 + y, w, h, 1, c, 0.9);
    if (t) {
        const name = t.name ? t.name.toUpperCase() : t.material.toUpperCase() + "  " + PITCH[t.note % 12] + (Math.floor(t.note / 12) - 1), x = 320 - name.length * 4, n = 18;
        words(name, x, 204, c);
        for (let i = 0; i < n; i++) square(320 - n * 3 + i * 6, 224, 5, 4, 1, i < Math.ceil(t.health * n) ? c : [0.3, 0.3, 0.34], i < Math.ceil(t.health * n) ? 1 : 0.7);
    }
    if (hint > 7 && !on) { const s = "E pull   R strike   G grind   N next"; if (SERIES.includes(place)) words(s, 320 - s.length * 4, 332, dim, 0.9); }
    const old = hud; hud = new JitterMatrix(12, "float32", cells.length); cells.forEach((v, i) => hud.setcell1d(i, ...v)); outlet(9, "jit_matrix", hud.name); outlet(9, "enable", 1); if (old) old.freepeer();
}

// ---------- for psx.hulk.js ----------
function pose(n, x, y, z, a, b, c, d) { const t = things[n]; if (!t) return; t.pos = [x, y, z]; t.q = [a, b, c, d]; if (t.gate && t.local) t.at = outside(t, t.local); }
function shock(n, v) { const t = things[n]; if (t && !t.guard) queue.push({ at: clock, n, a: v, gen: 9 }); }
function nudge(n, v) { const t = things[n]; if (t && t.health > 0) { tell(n, "v_shock", Math.min(v, 0.25)); tell(n, "v_shocks", ++builds); } }
function heal(n, v) { const t = things[n]; if (t && t.repair !== v) { t.repair = v; tell(n, "p_repair", v); } }
function guard(n, v) { const t = things[n]; if (t) t.guard = !!v; }
function charge(v) { things.forEach((t, n) => { if (t.part && t.material === "crystal") { t.charge = v; t.glow = v; tell(n, "p_unreal", Math.min(1, p.unreal + MATERIALS.crystal.odd + v)); } }); }
function handsoff(v) { off = !!v; if (off) letgo(); drawn = ""; }
function setarm(v) { arm = Math.max(1, v || 4.2); }
function hurl(name, d, x, y, z, vx, vy, vz, hidden) {             // one chunk, thrown
    const s = STUFF[name]; if (!s) return; if (!dropbuf) dropbuf = new Buffer("ruindrop");
    const c = Math.sqrt(s.E / s.rho), h = s.form === 1 ? d * 0.28 : s.form === 2 ? Math.min(d * 0.3, 0.02) : d, m = s.form === 1 ? s.rho * d * 2.6 * h * h : s.form === 2 ? s.rho * d * d * h : s.rho * d * d * d * 0.7;
    const pitch = s.form === 1 ? 1.028 * c * h / (d * d * 6.76) : s.form === 2 ? 0.65 * c * h / (d * d) : 0.45 * c / d;
    dropbuf.poke(1, (headcount % 64) * 24, [0, s.E, s.rho, s.eta, hidden ? 0.05 : s.e, hidden ? 1e9 : s.crack, s.form, hidden ? 0.4 : s.ring, 0, d, m, pitch, h * 0.2, x, 0, z, vx || 0, vz || 0, Math.max(0.02, y), vy || 0, hidden ? -1 : STUFFS.indexOf(name), 0, 0, 0]);
    headcount++; tellfall("f_head", headcount);
}

// any control by its own name, such as "load 0.5"
function anything(...v) {
    if (messagename === "arm") setarm(v[0]);
    else if (messagename in p) set(messagename, v[0]);
    else error("psx.ruin: doesn't understand " + messagename + "\n");
}
