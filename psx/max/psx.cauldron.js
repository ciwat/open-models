// psx.cauldron.js : a cauldron you can call up in any scene. What is in it changes the scene. In [v8 psx.cauldron.js].
// The liquid is the solver of nn_cauldron.maxpat (thick, thin and yielding fluids that share one pot), run here on a coarse grid
// so that it can shape a low-polygon surface and a small texture page, both drawn with the same psx.material as everything else.
// in:  keydown / keyup <code>: B = bring the pot here, or put it away when it is beside you | 1 to 9 and 0 = pour, for as long as it is held | V = tip it out
//      fetch | away | tip | pour <number or name> [seconds] | pour off
//      stir look | auto | off      look = the spoon goes where you look (and round by itself when you look away)
//      strength 0..1               how far the brew may change the scene, 1 = all the way
//      carry 0|1                   keep the brew when the scene changes
//      report                      what is in it, and what the solver costs
//      scene <name>, view ...      from psx.scenes.js | pot x y z size | pot none   from psx.walk.js
// out: 0 mesh  1 its texture  2 psx.scenes.js  3 psx.walk.js  4 psx.sound.js  5 text for the patch  6 its own copy of psx.material  7 psx.fluid.js: brew ...
//      8 psx.hulk.js: beast pace time hits heal sight bare streaks strength, from the "hulk" entries in cauldron.json
// The ingredients, and what each does to a scene, are in cauldron.json.
autowatch = 1;
inlets = 1;
outlets = 9;

const N = 64, PAGE = 128, POT = 0.46;           // cells across, texture page, radius of the pot as a share of the grid
const VISCOUS = 5, PRESSURE = 10, BASE = 0.25, SLOSH = 0.3, CEILING = 1;

// "max" itself is Max's own name, in every script
const { min, max: larger, exp, log, sqrt, abs, pow, cos, sin, atan2, floor, hypot, PI } = Math;      // kept close: looking them up in every cell is slow

// ---------- the liquid ----------
// Lengths are shares of the grid, speeds are cells a step, 60 steps a second. The original ran on 256 cells: k carries its settings over.
function Fluid(n) {
    const size = n * n, f = () => new Float64Array(size), k = n / 256;
    const S = this;
    S.n = n; S.k = k; S.vmax = 3 * k; S.a = 0.5 * k * k; S.kd = 0.05 * k * k; S.mix = 0.02 * k * k / 4; S.cool = 0.004; S.warpback = 0.004;
    S.slump = k * k / 4; S.steep = 512 / n;                     // settings that were per cell of a grid of 512
    S.vx = f(); S.vy = f(); S.p = f(); S.th = f();              // velocity, pressure, heat
    S.c = [f(), f(), f(), f()];                                 // how thick each of the four ingredients lies
    S.wu = f(); S.wv = f();                                     // where the marbling came from
    S.eta = f(); S.drag = f(); S.solid = new Uint8Array(size); S.inside = []; S.spoon = { x: 0.5, y: 0.7, a: 0, b: 0, vx: 0, vy: 0, turn: 0, n: 2 };
    S.ax = f(); S.ay = f(); S.ath = f(); S.bx = f(); S.by = f(); S.div = f(); S.d = [f(), f(), f(), f()]; S.du = f(); S.dv = f();
    S.pours = [];                                               // {x, y, radius, slot, rate, heat}
    S.slots = [null, null, null, null]; S.held = [0, 0, 0, 0]; S.total = 0;
    const cells = [], rim = [];
    for (let j = 0; j < n; j++) for (let i = 0; i < n; i++) {
        const x = (i + 0.5) / n - 0.5, y = (j + 0.5) / n - 0.5, at = j * n + i;
        S.wu[at] = x + 0.5; S.wv[at] = y + 0.5;
        if (x * x + y * y <= POT * POT) cells.push(at); else S.solid[at] = 1;
    }
    S.cells = Int32Array.from(cells);
    S.wall = S.solid.slice();
}
Fluid.prototype.clear = function () {
    for (const q of [this.vx, this.vy, this.p, this.th, ...this.c]) q.fill(0);
    this.slots = [null, null, null, null]; this.held = [0, 0, 0, 0]; this.total = 0;
};
// bilinear read at cell coordinates
const read = (q, x, y, n) => {
    x = x < 0 ? 0 : x > n - 1 ? n - 1 : x; y = y < 0 ? 0 : y > n - 1 ? n - 1 : y;
    const i = min(x | 0, n - 2), j = min(y | 0, n - 2), u = x - i, v = y - j, at = j * n + i;
    return (q[at] * (1 - u) + q[at + 1] * u) * (1 - v) + (q[at + n] * (1 - u) + q[at + n + 1] * u) * v;
};
// what a spot is like to stir: thick or thin, set or flowing
Fluid.prototype.tables = function (base) {
    const m = [...this.slots, base].map((s) => s || base), L = (v) => log(larger(v, 1e-4));
    this.m = { tau: m.map((s) => s.tau_y), K: m.map((s) => L(s.K)), n: m.map((s) => s.n), m: m.map((s) => s.m), lo: m.map((s) => L(s.eta_min)), hi: m.map((s) => L(s.eta_max)),
               ea: m.map((s) => s.Ea), drag: m.map((s) => s.drag), damp: m.map((s) => s.damp), level: m.map((s) => s.level), slope: m.map((s) => s.slope_y) };
};
Fluid.prototype.step = function () {
    const S = this, n = S.n, C = S.cells, len = C.length, { vx, vy, p, th, c, solid, ax, ay, ath, eta, drag, div, m } = S, [c0, c1, c2, c3] = c, sp = S.spoon;
    // the spoon: a blade that pushes. Everything solid is a wall that carries its own speed
    const cs = cos(sp.turn), sn = sin(sp.turn), on = sp.a > 0.001;
    for (let q = 0; q < len; q++) {
        const at = C[q];
        let is = 0;
        if (on) {
            const x = (at % n + 0.5) / n - sp.x, y = ((at / n | 0) + 0.5) / n - sp.y, u = abs(x * cs + y * sn) / sp.a, v = abs(y * cs - x * sn) / sp.b;
            if (u < 1 && v < 1 && pow(u, sp.n) + pow(v, sp.n) < 1) is = 2;
        }
        solid[at] = is;
    }
    // pouring brings heat
    for (const e of S.pours) if (e.heat) for (let q = 0; q < len; q++) {
        const at = C[q], x = (at % n + 0.5) / n - e.x, y = ((at / n | 0) + 0.5) / n - e.y;
        th[at] += e.heat * exp(-(x * x + y * y) / (e.radius * e.radius));
    }
    // carried along by itself
    for (let q = 0; q < len; q++) {
        const at = C[q], x = at % n - vx[at], y = (at / n | 0) - vy[at];
        ax[at] = read(vx, x, y, n); ay[at] = read(vy, x, y, n); ath[at] = read(th, x, y, n);
    }
    // how it resists: Herschel-Bulkley, mixed by share (thickness terms by their logarithms), softened near rest and by heat
    for (let q = 0; q < len; q++) {
        const at = C[q], tot = c0[at] + c1[at] + c2[at] + c3[at] + BASE + 1e-4, w0 = c0[at] / tot, w1 = c1[at] / tot, w2 = c2[at] / tot, w3 = c3[at] / tot, w4 = BASE / tot;
        const mixof = (t) => w0 * t[0] + w1 * t[1] + w2 * t[2] + w3 * t[3] + w4 * t[4];
        const dudx = (ax[at + 1] - ax[at - 1]) * 0.5, dvdy = (ay[at + n] - ay[at - n]) * 0.5, sh = (ax[at + n] - ax[at - n] + ay[at + 1] - ay[at - 1]) * 0.5;
        const g = larger(sqrt(2 * (dudx * dudx + dvdy * dvdy) + sh * sh), 1e-4), nn = min(larger(mixof(m.n), 0.25), 1.4);
        const lo = exp(mixof(m.lo)), hi = exp(mixof(m.hi));
        let e = exp(mixof(m.K) + (nn - 1) * log(g)) + mixof(m.tau) * (1 - exp(-mixof(m.m) * g)) / g;
        e *= exp(mixof(m.ea) * (1 / larger(1 + ath[at], 0.05) - 1));
        e = min(larger(e, lo), hi);
        const u = min(larger((e - 0.3 * hi) / (0.6 * hi), 0), 1), set = u * u * (3 - 2 * u);      // 1 = not yielding at all
        eta[at] = solid[at] ? lo : e; drag[at] = solid[at] ? 0 : mixof(m.damp) + mixof(m.drag) * e * set;
    }
    // thickness spreads motion to the neighbours
    const x = S.bx, y = S.by, h = 0.5 * S.a;
    for (let q = 0; q < len; q++) {
        const at = C[q];
        if (solid[at]) { x[at] = sp.vx; y[at] = sp.vy; } else { x[at] = ax[at]; y[at] = ay[at]; }
    }
    for (let r = 0; r < VISCOUS; r++) for (let q = 0; q < len; q++) {
        const at = C[q];
        if (solid[at]) continue;
        const e = eta[at], el = h * (e + eta[at - 1]), er = h * (e + eta[at + 1]), eb = h * (e + eta[at - n]), et = h * (e + eta[at + n]), den = 1 / (1 + el + er + eb + et + drag[at]);
        x[at] = (ax[at] + el * x[at - 1] + er * x[at + 1] + eb * x[at - n] + et * x[at + n]) * den;
        y[at] = (ay[at] + el * y[at - 1] + er * y[at + 1] + eb * y[at - n] + et * y[at + n]) * den;
    }
    // it cannot be squeezed: pressure pushes back until as much flows out of every cell as in
    for (let q = 0; q < len; q++) { const at = C[q]; div[at] = 0.5 * (x[at + 1] - x[at - 1] + y[at + n] - y[at - n]); }
    // (in place and over-relaxed: ten sweeps do more than the thirty plain ones of the original)
    for (let r = 0; r < PRESSURE; r++) for (let q = 0; q < len; q++) {
        const at = C[q];
        if (solid[at]) { p[at] = 0; continue; }
        const me = p[at], l = solid[at - 1] ? me : p[at - 1], g = solid[at + 1] ? me : p[at + 1], b = solid[at - n] ? me : p[at - n], t = solid[at + n] ? me : p[at + n];
        p[at] = me + 1.6 * ((l + g + b + t - div[at]) * 0.25 - me);
    }
    const top = S.vmax;
    for (let q = 0; q < len; q++) {
        const at = C[q], me = p[at];
        if (solid[at]) { vx[at] = sp.vx; vy[at] = sp.vy; continue; }
        const u = x[at] - 0.5 * ((solid[at + 1] ? me : p[at + 1]) - (solid[at - 1] ? me : p[at - 1])), v = y[at] - 0.5 * ((solid[at + n] ? me : p[at + n]) - (solid[at - n] ? me : p[at - n]));
        vx[at] = u > top ? top : u < -top ? -top : u; vy[at] = v > top ? top : v < -top ? -top : v;
    }
    for (let q = 0; q < len; q++) {
        const at = C[q], t = ath[at], around = (ath[at - 1] + ath[at + 1] + ath[at - n] + ath[at + n]) * 0.25;
        th[at] = min(larger((t + S.kd * (around - t)) * (1 - S.cool), -0.5), 3);
    }
    S.carry();
};
// The ingredients and the marbling ride on the flow. A sharper read than the original's keeps streaks alive on so few cells.
Fluid.prototype.carry = function () {
    const S = this, n = S.n, C = S.cells, len = C.length, { vx, vy, c, d, solid, m } = S, U = S.du, V = S.dv, back = S.warpback, sharp = S.sharp !== 0;
    for (let q = 0; q < len; q++) {
        const at = C[q], i0 = at % n, j0 = at / n | 0;
        let x = i0 - vx[at], y = j0 - vy[at];
        x = x < 1 ? 1 : x > n - 3 ? n - 3 : x; y = y < 1 ? 1 : y > n - 3 ? n - 3 : y;
        U[at] = read(S.wu, x, y, n) * (1 - back) + (i0 + 0.5) / n * back; V[at] = read(S.wv, x, y, n) * (1 - back) + (j0 + 0.5) / n * back;
        const i = x | 0, j = y | 0, u = x - i, v = y - j, o = j * n + i;
        const a0 = u * (-0.5 + u * (1 - 0.5 * u)), a1 = 1 + u * u * (-2.5 + 1.5 * u), a2 = u * (0.5 + u * (2 - 1.5 * u)), a3 = u * u * (-0.5 + 0.5 * u);
        const b0 = v * (-0.5 + v * (1 - 0.5 * v)), b1 = 1 + v * v * (-2.5 + 1.5 * v), b2 = v * (0.5 + v * (2 - 1.5 * v)), b3 = v * v * (-0.5 + 0.5 * v);
        const plain = !sharp || vx[at] * vx[at] + vy[at] * vy[at] < 1e-10;
        for (let s = 0; s < 4; s++) {
            const k = c[s];
            if (!S.slots[s]) { d[s][at] = 0; continue; }
            const p = k[o], r = k[o + 1], t = k[o + n], w = k[o + n + 1];
            if (plain) { d[s][at] = (p * (1 - u) + r * u) * (1 - v) + (t * (1 - u) + w * u) * v; continue; }
            const e = o - n, g = o + 2 * n;
            const z = b0 * (a0 * k[e - 1] + a1 * k[e] + a2 * k[e + 1] + a3 * k[e + 2]) + b1 * (a0 * k[o - 1] + a1 * p + a2 * r + a3 * k[o + 2])
                    + b2 * (a0 * k[o + n - 1] + a1 * t + a2 * w + a3 * k[o + n + 2]) + b3 * (a0 * k[g - 1] + a1 * k[g] + a2 * k[g + 1] + a3 * k[g + 2]);
            const l1 = p < r ? p : r, l2 = t < w ? t : w, h1 = p > r ? p : r, h2 = t > w ? t : w, lo = l1 < l2 ? l1 : l2, hi = h1 > h2 ? h1 : h2;
            d[s][at] = z < lo ? lo : z > hi ? hi : z;            // never more or less than what was there
        }
    }
    const [c0, c1, c2, c3] = c, held = [0, 0, 0, 0], had = [0, 0, 0, 0];
    for (let q = 0; q < len; q++) {
        const at = C[q];
        S.wu[at] = U[at]; S.wv[at] = V[at];
        if (solid[at]) continue;
        // thick things sit in a heap until it is steep enough to slump
        const tot = (o) => c0[o] + c1[o] + c2[o] + c3[o], gx = (tot(at + 1) - tot(at - 1)) * 0.5, gy = (tot(at + n) - tot(at - n)) * 0.5, sum = d[0][at] + d[1][at] + d[2][at] + d[3][at] + 1e-4;
        let lev = 0, sl = 0;
        for (let s = 0; s < 4; s++) { lev += d[s][at] / sum * m.level[s]; sl += d[s][at] / sum * m.slope[s]; }
        sl *= S.steep;
        const e = min(larger((sqrt(gx * gx + gy * gy) - sl) / (sl + 0.0005), 0), 1), move = min(lev * S.slump * e * e * (3 - 2 * e) + S.mix, 0.95);
        for (let s = 0; s < 4; s++) if (S.slots[s]) { const k = c[s]; d[s][at] += move * ((k[at - 1] + k[at + 1] + k[at - n] + k[at + n]) * 0.25 - d[s][at]); }
    }
    // nothing is lost: what the spoon pushes aside or the coarse grid smears away is put back in proportion
    for (let s = 0; s < 4; s++) if (S.slots[s]) {
        const k = c[s], w = d[s];
        let was = 0, is = 0;
        for (let q = 0; q < len; q++) { const at = C[q]; was += k[at]; if (solid[at] || !(w[at] > 0)) w[at] = 0; else if (w[at] > 2) w[at] = 2; is += w[at]; }
        had[s] = S.keep === 0 || is < 1e-6 ? 1 : min(larger(was / is, 0.9), 1.1);
    }
    for (const e of S.pours) for (let q = 0; q < len; q++) {
        const at = C[q], x = (at % n + 0.5) / n - e.x, y = ((at / n | 0) + 0.5) / n - e.y;
        if (!solid[at]) d[e.slot][at] += e.rate * exp(-(x * x + y * y) / (e.radius * e.radius)) / had[e.slot];
    }
    let all = 0;
    for (let s = 0; s < 4; s++) { const k = c[s], w = d[s], by = had[s] || 0; let sum = 0; for (let q = 0; q < len; q++) { const at = C[q]; sum += k[at] = w[at] * by; } held[s] = sum / len; all += held[s]; }
    if (all > CEILING) { const by = CEILING / all; for (let s = 0; s < 4; s++) { held[s] *= by; const k = c[s]; for (let q = 0; q < len; q++) k[C[q]] *= by; } }      // full: it runs over
    S.held = held; S.total = min(all, CEILING);             // average depth of each, and of everything poured
};

// ---------- the pot ----------
// Everything is one mesh of triangles in the layout of the scene meshes: position 3, texture 2, normal 3, baked light 4.
const RINGS = 7, SIDES = 18, STAVES = 14, RIM = 0.76, WIDE = 0.47;
const PROFILE = [[0.02, 0.15], [0.3, 0.17], [0.46, 0.26], [0.56, 0.42], [0.55, 0.6], [0.5, 0.7], [0.56, 0.74], [0.55, RIM], [0.48, RIM], [0.475, 0.5], [0.3, 0.3]];     // radius, height; the last ones go down inside
const LIQUID = SIDES * (2 * RINGS - 1), IRON = STAVES * 2 * (PROFILE.length - 1) + 3 * 6, SPOON = 8 + 12, STREAM = 4;
const COUNT = 3 * (LIQUID + IRON + SPOON + STREAM), geo = new Float32Array(COUNT * 12), still = 3 * LIQUID;
const page = new Uint8Array(PAGE * PAGE * 4);
let mesh = null, sheet = null, put = 0;
const uvat = (x, y) => [(x + 0.5) / PAGE, 1 - (y + 0.5) / PAGE];         // a texel of the page, counted from its top left
function corner(p, uv, nr, light) {
    const o = put++ * 12, s = vat ? vat.size : 1;
    geo[o] = vat.x + p[0] * s; geo[o + 1] = vat.y + p[1] * s; geo[o + 2] = vat.z + p[2] * s;
    geo[o + 3] = uv[0]; geo[o + 4] = uv[1];
    const l = hypot(nr[0], nr[1], nr[2]) || 1;
    geo[o + 5] = nr[0] / l; geo[o + 6] = nr[1] / l; geo[o + 7] = nr[2] / l;
    geo[o + 8] = light[0]; geo[o + 9] = light[1]; geo[o + 10] = light[2]; geo[o + 11] = 0;
}
function face(a, b, c, uv, light) {      // a flat triangle
    const u = [b[0] - a[0], b[1] - a[1], b[2] - a[2]], v = [c[0] - a[0], c[1] - a[1], c[2] - a[2]], nr = [u[1] * v[2] - u[2] * v[1], u[2] * v[0] - u[0] * v[2], u[0] * v[1] - u[1] * v[0]];
    corner(a, uv[0], nr, light); corner(b, uv[1], nr, light); corner(c, uv[2], nr, light);
}
function brick(at, half, uv, light) {      // twelve triangles, turned to a direction in the level
    const [ex, ez] = half.turn, q = (i, j, k) => [at[0] + ex * i * half.x - ez * k * half.z, at[1] + j * half.y, at[2] + ez * i * half.x + ex * k * half.z], t = [uv, uv, uv];
    for (const s of [-1, 1]) for (const [f, g] of [[0, 1], [1, 2], [2, 0]]) {
        const p = (a, b) => { const w = [0, 0, 0]; w[3 - f - g] = s; w[f] = a; w[g] = b; return q(...w); }, w = s > 0 ? [p(-1, -1), p(1, -1), p(1, 1), p(-1, 1)] : [p(-1, 1), p(1, 1), p(1, -1), p(-1, -1)];
        face(w[0], w[1], w[2], t, light); face(w[0], w[2], w[3], t, light);
    }
}
function iron() {                        // does not move, so it is only written when the pot is set down or its glow changes
    put = still;
    const at = (i, k) => { const a = (k % STAVES) / STAVES * 2 * PI; return [PROFILE[i][0] * sin(a), PROFILE[i][1], PROFILE[i][0] * cos(a)]; };
    for (let i = 0; i < PROFILE.length - 1; i++) {
        const d = [PROFILE[i + 1][0] - PROFILE[i][0], PROFILE[i + 1][1] - PROFILE[i][1]], lit = i >= 6 ? glowing.map((v) => 0.05 + v * 0.5) : [0.05, 0.05, 0.05];
        for (let k = 0; k < STAVES; k++) {
            const nr = (j) => { const a = j / STAVES * 2 * PI; return [d[1] * sin(a), -d[0], d[1] * cos(a)]; };
            const uv = (r, j) => uvat(66 + (k % 4 + j) * 14.5, 2 + 60 * r / (PROFILE.length - 1)), A = at(i, k), B = at(i, k + 1), C = at(i + 1, k + 1), D = at(i + 1, k);
            corner(A, uv(i, 0), nr(k), lit); corner(B, uv(i, 1), nr(k + 1), lit); corner(C, uv(i + 1, 1), nr(k + 1), lit);
            corner(A, uv(i, 0), nr(k), lit); corner(C, uv(i + 1, 1), nr(k + 1), lit); corner(D, uv(i + 1, 0), nr(k), lit);
        }
    }
    for (let k = 0; k < 3; k++) {        // three feet
        const a = (k + 0.5) / 3 * 2 * PI, o = (r, y, da) => [r * sin(a + da), y, r * cos(a + da)], t = [uvat(70, 4), uvat(80, 4), uvat(75, 30)], tip = o(0.44, 0, 0), top = [o(0.42, 0.3, -0.16), o(0.42, 0.3, 0.16), o(0.26, 0.2, 0)];
        for (let j = 0; j < 3; j++) { face(top[j], top[(j + 1) % 3], tip, t, [0.05, 0.05, 0.05]); face(top[(j + 1) % 3], top[j], tip, t, [0.05, 0.05, 0.05]); }
    }
}
const level = () => 0.545 + 0.1 * min(fluid.total / CEILING, 1);       // it fills up
function heights() {                     // the surface: what lies there, and the push of the spoon in front of it
    const c = fluid.c, p = fluid.p, by = SLOSH / (fluid.k * fluid.k), mean = fluid.total;
    for (let q = 0; q < fluid.cells.length; q++) {
        const at = fluid.cells[q], w = p[at] * by;
        lie[at] = 0.05 * (min(c[0][at] + c[1][at] + c[2][at] + c[3][at], 2) - mean) + 0.06 * larger(-0.9, min(w, 0.9));
    }
}
function surface(x, y) { return read(lie, x * N - 0.5, y * N - 0.5, N); }          // x, y as shares of the grid
function liquid() {
    put = 0;
    const base = level(), glow = glowing.map((v) => 0.1 + v), P = [], T = [], M = [];
    for (let r = 0; r <= RINGS; r++) for (let k = 0; k < SIDES; k++) {
        const a = k / SIDES * 2 * PI + (r % 2) * PI / SIDES, m = r / RINGS * (POT - 0.02), x = 0.5 + m * sin(a), y = 0.5 + m * cos(a), e = 0.03, f = 0.47 / POT;
        P.push([(x - 0.5) * f * (r == RINGS ? 1.05 : 1), base + surface(x, y), (y - 0.5) * f * (r == RINGS ? 1.05 : 1)]);
        T.push(uvat(x * N - 0.5, y * N - 0.5));
        M.push([-(surface(x + e, y) - surface(x - e, y)) / (2 * e * f) * 1.5, 1, -(surface(x, y + e) - surface(x, y - e)) / (2 * e * f) * 1.5]);
    }
    const v = (r, k) => { const i = r * SIDES + k % SIDES; corner(P[i], T[i], M[i], glow); };
    for (let r = 0; r < RINGS; r++) for (let k = 0; k < SIDES; k++) {
        const s = r % 2;                 // each ring is turned half a step, so the triangles interlock
        if (r) { v(r, k); v(r + 1, k + s); v(r, k + 1); }
        v(r, k + 1 - s); v(r + 1, k); v(r + 1, k + 1);
    }
}
function tools() {                       // the spoon, and what is being poured
    put = still + 3 * IRON;
    const sp = fluid.spoon, f = 0.47 / POT, y0 = level() - 0.03, x = (sp.x - 0.5) * f, z = (sp.y - 0.5) * f, l = hypot(x, z) || 1, wood = uvat(8 * 11 + 4, 68), w = 0.016, d = [0.05, 0.05, 0.05];
    if (sp.a > 0) {
        const lean = 0.34, top = [x + x / l * lean * l / 0.4 + 0.12, y0 + 0.62, z + z / l * lean * l / 0.4 + 0.06], c = [[-w, -w], [w, -w], [w, w], [-w, w]], t = [wood, wood, wood];
        for (let k = 0; k < 4; k++) {
            const a = c[k], b = c[(k + 1) % 4], p = (e, q) => [e[0] + q[0], e[1], e[2] + q[1]], foot = [x, y0, z];
            face(p(foot, a), p(top, a), p(top, b), t, d); face(p(foot, a), p(top, b), p(foot, b), t, d);
        }
        brick([x, y0, z], { x: sp.a * f * 0.8, y: 0.035, z: 0.012, turn: [cos(sp.turn), sin(sp.turn)] }, wood, d);
    }
    if (pouring && fluid.pours.length) {
        const e = fluid.pours[0], X = (e.x - 0.5) * f, Z = (e.y - 0.5) * f, k = cabinet.ingredients.indexOf(pouring), uv = uvat(8 * k + 4, 68), low = level() + surface(e.x, e.y) - 0.01, s = 0.022, g = [0.1, 0.1, 0.1];
        for (const [a, b] of [[s, 0], [0, s]]) {
            const A = [X - a, low, Z - b], B = [X + a, low, Z + b], C = [X + a, 1.5, Z + b], D = [X - a, 1.5, Z - b], t = [uv, uv, uv];
            face(A, B, C, t, g); face(A, C, D, t, g);
        }
    }
    geo.fill(0, put * 12);               // the rest of the triangles are folded away
}
// The page: the liquid as it lies now, cast iron, and a row of swatches. ARGB. It is marked like the pages of psx_bake.py, so the shader finds which way up it is.
function texel(x, y, r, g, b) { const o = (y * PAGE + x) * 4; page[o] = 255; page[o + 1] = r < 0 ? 0 : r > 255 ? 255 : r; page[o + 2] = g < 0 ? 0 : g > 255 ? 255 : g; page[o + 3] = b < 0 ? 0 : b > 255 ? 255 : b; }
function plate() {
    for (let y = 0; y < PAGE; y++) for (let x = 0; x < PAGE; x++) {
        const s = sin(x * 12.9898 + y * 78.233) * 43758.5453, t = sin((x >> 2) * 39.3 + (y >> 2) * 11.1) * 9631.17, v = 46 + 26 * (s - floor(s)) + 26 * (t - floor(t));
        if (y >= 64) { const k = x >> 3, m = cabinet.ingredients[k], c = m ? m.color : [0.5, 0.34, 0.19]; texel(x, y, c[0] * 255, c[1] * 255, c[2] * 255); }
        else if (x >= 64) texel(x, y, v * 0.95, v * 0.93, v); else texel(x, y, 30, 30, 34);
    }
}
function paint() {
    const S = fluid, c = S.c, m = [...S.slots.map((s) => s || cabinet.base), cabinet.base], rgb = m.map((s) => s.color), hot = m.map((s) => s.glow), gl = m.map((s) => s.spec);
    for (let q = 0; q < S.cells.length; q++) {
        const at = S.cells[q], x = at % N, y = at / N | 0, tot = c[0][at] + c[1][at] + c[2][at] + c[3][at] + BASE, w0 = c[0][at] / tot, w1 = c[1][at] / tot, w2 = c[2][at] / tot, w3 = c[3][at] / tot, w4 = BASE / tot;
        const of = (i) => w0 * rgb[0][i] + w1 * rgb[1][i] + w2 * rgb[2][i] + w3 * rgb[3][i] + w4 * rgb[4][i];
        const u = S.wu[at] - 0.5, v = S.wv[at] - 0.5, ring = floor(hypot(u, v) * 9) + floor((atan2(v, u) + PI) * 1.2732395);      // rings and spokes, stretched by the stirring
        const gx = (lie[at + 1] - lie[at - 1]) * 30, gy = (lie[at + N] - lie[at - N]) * 30, bent = larger(0, 1 - hypot(gx + 0.4, gy - 0.5) * 2.2);
        const heat = larger(S.th[at], 0) * (w0 * hot[0] + w1 * hot[1] + w2 * hot[2] + w3 * hot[3] + w4 * hot[4]);
        const lit = (ring & 1 ? 1.1 : 0.88) * (1 - 0.35 * min(hypot(gx, gy), 1)) + heat, shine = 0.5 * bent * bent * (w0 * gl[0] + w1 * gl[1] + w2 * gl[2] + w3 * gl[3] + w4 * gl[4]);
        texel(x, y, 255 * (of(0) * lit + shine), 255 * (of(1) * lit + shine), 255 * (of(2) * lit + shine));
    }
    texel(0, 0, 255, 0, 255); texel(0, PAGE - 1, 0, 255, 0);
}

// ---------- the brew, and what it does to the scene ----------
let cabinet = null, fluid = null, lie = new Float64Array(N * N), vat = null, pouring = null, until = 0, holding = 0, glowing = [0, 0, 0];
let stirring = "look", reachk = 1, keepbrew = 0, scenename = "", eye = null, walking = 0, last = 0, spare = 0, around = 0, ticks = 0, cost = 0, sentcue = {}, asked = 0;
let now = null, mood = {}, sentmood = "", uneven = 0;
// how each effect is put together: "times" multiplies, "plus" adds up
const TIMES = ["fog", "light", "lamps", "snap", "gravity", "pace", "time"], PLUS = ["flicker", "stars", "silhouette", "scramble", "sway", "coarse", "smooth"];
function open() {
    if (cabinet) return true;
    const f = new File("cauldron.json", "read");
    let text = "";
    if (f.isopen) { while (f.position < f.eof) { const part = f.readstring(16384); if (!part) break; text += part; } f.close(); }
    try { cabinet = JSON.parse(text); } catch (e) { say("cauldron.json is missing or damaged: put it next to the patch"); cabinet = null; return false; }
    fluid = new Fluid(N); fluid.tables(cabinet.base);
    mesh = new JitterMatrix(12, "float32", COUNT); sheet = new JitterMatrix(4, "char", PAGE, PAGE);
    plate(); calm();
    return true;
}
function say(s) { outlet(5, "set", s); }
function calm() { mood = { r: 0, g: 0, b: 0, tint: 0 }; for (const k of TIMES) mood[k] = 1; for (const k of PLUS) mood[k] = 0; }
function shares() { return fluid ? fluid.slots.map((m, s) => m ? { m, v: fluid.held[s] } : null).filter((q) => q && q.v > 0.002) : []; }
// 1 = every ingredient lies by itself, 0 = stirred to one colour
function streaks() {
    const all = shares(), sum = all.reduce((a, q) => a + q.v, 0);
    if (all.length < 2) return 0;
    const best = 1 - all.reduce((a, q) => a + (q.v / sum) ** 2, 0), c = fluid.c;
    let got = 0, weight = 0;
    for (let q = 0; q < fluid.cells.length; q += 2) {
        const at = fluid.cells[q], t = c[0][at] + c[1][at] + c[2][at] + c[3][at];
        if (t < 0.01) continue;
        got += t - (c[0][at] ** 2 + c[1][at] ** 2 + c[2][at] ** 2 + c[3][at] ** 2) / t; weight += t;
    }
    return weight ? min(larger(1 - got / weight / best, 0), 1) * min(best / 0.4, 1) : 0;
}
function recipe() {                      // what the scene should become
    const all = shares(), sum = all.reduce((a, q) => a + q.v, 0), amount = reachk * (1 - exp(-sum / 0.22)), out = { r: 0, g: 0, b: 0, tint: 0 };
    for (const k of TIMES) out[k] = 0;
    for (const k of PLUS) out[k] = 0;
    for (const q of all) {
        const w = q.v / sum * amount, d = q.m.scene, a = d.air || q.m.color, t = w * (d.tint === undefined ? 0.8 : d.tint);
        out.r += a[0] * t; out.g += a[1] * t; out.b += a[2] * t; out.tint += t;
        for (const k of TIMES) if (d[k]) out[k] += w * log(d[k]);
        for (const k of PLUS) if (d[k]) out[k] += w * d[k];
    }
    if (out.tint > 0) { out.r /= out.tint; out.g /= out.tint; out.b /= out.tint; }
    for (const k of TIMES) out[k] = exp(out[k]);
    out.scramble += (cabinet.unmixed === undefined ? 0.45 : cabinet.unmixed) * uneven * amount;       // a brew that has not come together: neither has the scene
    return out;
}
// what the brew does to the creature of psx_hulk.maxpat: products like TIMES above, but "bare" adds up
const BEAST = ["pace", "time", "hits", "heal", "sight"];
let beastly = { pace: 1, time: 1, hits: 1, heal: 1, sight: 1, bare: 0, streaks: 0, strength: 0 }, sentbeast = "";
function tobeast(ease) {
    const all = shares(), sum = all.reduce((t, q) => t + q.v, 0), amount = sum ? reachk * (1 - exp(-sum / 0.22)) : 0, to = { bare: 0, streaks: uneven * amount, strength: amount };
    for (const k of BEAST) to[k] = exp(all.reduce((t, q) => t + q.v / sum * amount * log((q.m.hulk || {})[k] || 1), 0));
    for (const q of all) to.bare += q.v / sum * amount * ((q.m.hulk || {}).bare || 0);
    for (const k in to) { beastly[k] += (to[k] - beastly[k]) * ease; if (abs(beastly[k] - to[k]) < 2e-3) beastly[k] = to[k]; }
    const list = [...BEAST, "bare", "streaks", "strength"].map((k) => round(beastly[k])), text = list.join(" ");
    if (text !== sentbeast) { sentbeast = text; outlet(8, "beast", ...list); }
}
const round = (v) => floor(v * 1000 + 0.5) / 1000;
function change(dt) {                    // the scene follows the pot, a little behind
    const to = recipe(), ease = 1 - exp(-dt / 0.9), first = mood.tint < 0.004;
    for (const k in to) {
        if ("rgb".includes(k)) { if (to.tint > 0) mood[k] = first ? to[k] : mood[k] + (to[k] - mood[k]) * ease; }
        else { mood[k] += (to[k] - mood[k]) * ease; if (abs(mood[k] - to[k]) < 2e-4) mood[k] = to[k]; }
    }
    const off = mood.tint == 0 && TIMES.every((k) => mood[k] == 1) && PLUS.every((k) => mood[k] == 0);
    const list = off ? ["off"] : [mood.r, mood.g, mood.b, mood.tint, mood.fog, mood.light, mood.lamps, mood.snap, mood.flicker, mood.stars, mood.silhouette, mood.scramble, mood.sway, mood.coarse, mood.smooth, mood.time].map(round);
    topool(); tobeast(ease);
    const text = list.join(" ") + "/" + round(mood.gravity) + " " + round(mood.pace);
    if (text == sentmood) return;
    sentmood = text;
    outlet(2, "brew", ...list); outlet(3, "brew", round(mood.gravity), round(mood.pace));
}
// the pool of the scene, if it has one, turns towards the brew: as thick, as light, as slow and as hot
let sentpool = "";
function topool() {
    const all = shares(), sum = all.reduce((a, q) => a + q.v, 0), k = min(mood.tint / 0.5, 1), of = (f) => sum ? all.reduce((a, q) => a + f(q.m) * q.v, 0) / sum : 0;
    const list = !(k > 0.01) ? ["off"] : [of((m) => min(m.eta_max / 60, 1)) * k, mood.gravity, of((m) => m.glow || 0) * 0.5 * k, mood.time, mood.r, mood.g, mood.b, min(mood.tint, 1)].map(round), text = list.join(" ");
    if (text !== sentpool) { sentpool = text; outlet(7, "brew", ...list); }
}
function cue(word, v) { v = round(v); if (sentcue[word] !== v) { sentcue[word] = v; outlet(4, "cue", word, v); } }

// ---------- hands ----------
function find(what) {
    if (!open()) return null;
    const list = cabinet.ingredients;
    if (typeof what == "number") return list[(floor(what) + 9) % 10] || null;
    const w = String(what).toLowerCase().replace(/_/g, " ");
    return list.find((m) => m.name == w) || null;
}
function pour(what, seconds) {
    if (what === undefined || what === "off") { pouring = null; until = 0; return; }
    const m = find(what);
    if (!m) { if (cabinet) post("psx.cauldron: no ingredient called " + what + ". There are: " + cabinet.ingredients.map((q) => q.name).join(", ") + "\n"); return; }
    if (!vat) { say("Bring the cauldron first: B"); return; }
    let s = fluid.slots.indexOf(m);
    if (s < 0) s = fluid.slots.indexOf(null);
    if (s < 0) {                         // four at a time: the one there is least of gives way
        s = fluid.held.indexOf(min(...fluid.held)); fluid.c[s].fill(0); fluid.held[s] = 0;
    }
    if (fluid.slots[s] !== m) { fluid.slots[s] = m; fluid.tables(cabinet.base); }
    pouring = m; until = seconds > 0 ? Date.now() + seconds * 1000 : 0;
    const a = s * PI / 2 + 0.6;
    fluid.pours = [{ x: 0.5 + 0.22 * sin(a), y: 0.5 + 0.22 * cos(a), radius: 0.09, slot: s, rate: m.rate || 0.05, heat: m.heat || 0 }];
}
function tip() { if (fluid) { fluid.clear(); fluid.tables(cabinet.base); pouring = null; uneven = 0; if (vat) say("Tipped out"); } }
function fetch() {
    if (!open()) return;
    if (!walking) { say("The cauldron needs you on foot: turn on walk first"); return; }
    outlet(3, "unwall", "cauldron"); asked = 1; outlet(3, "potspot");
}
function away() { if (!vat) return; vat = null; pouring = null; outlet(0, "enable", 0); outlet(3, "unwall", "cauldron"); outlet(4, "pot", "off"); for (const w in sentcue) cue(w, 0); }
function pot(x, y, z, size) {
    asked = 0;
    if (!open()) return;
    if (typeof x != "number") { say("No level ground for the cauldron here: try a few steps away"); return; }
    vat = { x, y, z, size: size || 1 };
    const w = 0.45 * vat.size;
    outlet(3, "wall", "cauldron", x - w, z - w, x + w, z + w); outlet(4, "pot", x, y + 0.6 * vat.size, z);
    fluid.spoon.x = 0.5; fluid.spoon.y = 0.3; fluid.spoon.vx = fluid.spoon.vy = 0;
    draw(1); outlet(0, "enable", 1);
    say("1 to 9 and 0 pour, look into the pot to stir, V tips it out, B puts it away");
}
function stir(how) { stirring = String(how); }
function strength(v) { reachk = min(larger(v, 0), 1); }
function carry(v) { keepbrew = v ? 1 : 0; }
let mounted = 0;
function riding(v) { if (v && holding) keyup(holding); mounted = v ? 1 : 0; }          // psx.doodle.js: the numbers are notes now
function keydown(code) {
    if (mounted && code >= 48 && code <= 57) return;
    if (code >= 48 && code <= 57) { if (holding == code) return; holding = code; if (vat) pour(code == 48 ? 10 : code - 48); return; }        // a held key repeats
    if (code == 98 || code == 66) { if (vat && eye && hypot(eye[0] - vat.x, eye[2] - vat.z) < 3.5 * vat.size) away(); else fetch(); }
    else if (code == 118 || code == 86) tip();
}
function keyup(code) { if (code == holding) { holding = 0; if (!until) pouring = null; } }
function scene(name) {
    scenename = name; away(); holding = 0; asked = 0;
    if (!keepbrew && fluid) { tip(); calm(); }
    sentmood = ""; sentpool = ""; sentbeast = "";
    if (fluid) change(0);
}
function anything() {}
function report() {
    if (!open()) return;
    post("psx.cauldron: " + told() + "; solver " + cost.toFixed(2) + " ms a step, " + COUNT / 3 + " triangles\n");
}
function told() {
    const all = shares(), sum = all.reduce((a, q) => a + q.v, 0);
    if (!all.length) return "empty";
    return all.sort((a, b) => b.v - a.v).map((q) => q.m.name + " " + floor(100 * q.v / sum + 0.5) + "%").join(", ") + ", " + floor(100 * sum / CEILING + 0.5) + "% full" + (all.length > 1 ? uneven > 0.5 ? ", in streaks" : uneven > 0.15 ? ", coming together" : ", mixed" : "");
}

// ---------- every frame ----------
function view(...a) {
    const t = Date.now(), dt = last ? min((t - last) / 1000, 0.1) : 0;
    last = t; walking = a[0]; eye = a.slice(1, 4);
    if (!fluid) return;
    if (vat && !walking) away();
    if (vat && hypot(eye[0] - vat.x, eye[2] - vat.z) < 14 * vat.size) {
        if (until && t > until) { pouring = null; until = 0; }
        if (!pouring) fluid.pours = [];
        spare = min(spare + dt * 60, 2.5);
        const steps = min(floor(spare), 2), from = Date.now();
        for (let i = 0; i < steps; i++) { spoon(a.slice(10, 13), dt); fluid.step(); spare--; ticks++; }
        if (steps) { cost += ((Date.now() - from) / steps - cost) * 0.05; draw(0); }
        if (ticks % 6 < steps) uneven = streaks();
        const all = shares(), total = fluid.total + BASE;
        cue("potstir", min(hypot(fluid.spoon.vx, fluid.spoon.vy) / fluid.vmax, 1));
        cue("potthick", all.reduce((s, q) => s + min(q.m.eta_max / 60, 1) * q.v, 0) / total);
        cue("potheat", all.reduce((s, q) => s + (q.m.heat ? 1 : 0) * q.v, 0) / total);
        cue("potpour", pouring ? 1 : 0);
        if (ticks % 20 < steps && fluid.total > 0.002) say(told());
    }
    if (vat) whole();
    change(dt);
}
// The pot has a material of its own that hears everything the scene's does. These come after, so the pot stays whole and lit while the scene comes apart
function whole() { outlet(6, "param", "scramble", 0); outlet(6, "param", "scramble_shift", 0, 0); outlet(6, "param", "silhouette", 0); outlet(6, "param", "recall", 0); }
function spoon(fwd, dt) {                // to where you look, if that is in the pot and within arm's reach
    const sp = fluid.spoon, s = vat.size;
    if (stirring == "off") { sp.a = 0; sp.vx = sp.vy = 0; return; }
    let gx, gy, fast = 0.011;
    const y = vat.y + level() * s, l = hypot(...fwd) || 1, d = fwd.map((v) => v / l), far = d[1] < -0.05 ? (y - eye[1]) / d[1] : -1, k = POT / 0.47 / s;
    if (stirring != "auto" && far > 0 && far < 3.2 * s) {
        gx = 0.5 + (eye[0] + d[0] * far - vat.x) * k; gy = 0.5 + (eye[2] + d[2] * far - vat.z) * k;
        if (hypot(gx - 0.5, gy - 0.5) > POT * 1.25) gx = undefined;
        else { around += 0.07; gx += 0.14 * sin(around); gy += 0.14 * cos(around); }       // round and round that spot
    }
    if (gx === undefined) { around += 0.03; const w = 0.19 + 0.1 * sin(around * 0.23); gx = 0.5 + w * sin(around); gy = 0.5 + w * cos(around); fast = 0.008; }
    const r = hypot(gx - 0.5, gy - 0.5), edge = POT - 0.13;
    if (r > edge) { gx = 0.5 + (gx - 0.5) * edge / r; gy = 0.5 + (gy - 0.5) * edge / r; }
    let vx = (gx - sp.x) * 0.25, vy = (gy - sp.y) * 0.25;
    const v = hypot(vx, vy);
    if (v > fast) { vx *= fast / v; vy *= fast / v; }
    vx = sp.vx / N * 0.7 + vx * 0.3; vy = sp.vy / N * 0.7 + vy * 0.3;
    sp.x += vx; sp.y += vy; sp.vx = vx * N; sp.vy = vy * N; sp.a = 0.1; sp.b = 0.045;
    if (v > 5e-4) {                      // the blade turns broadside to its path
        let to = atan2(vy, vx) + PI / 2 - sp.turn;
        to -= Math.round(to / PI) * PI;
        sp.turn += to * 0.12;
    }
}
function draw(all) {
    const hot = [0, 0, 0];
    for (const q of shares()) for (let i = 0; i < 3; i++) hot[i] += q.m.color[i] * q.m.glow * q.v / (fluid.total + BASE) * 0.35;
    const moved = hot.some((v, i) => abs(v - glowing[i]) > 0.01);
    if (moved || all) { glowing = hot; iron(); }
    heights(); liquid(); tools(); paint();
    mesh.copyarraytomatrix(geo); sheet.copyarraytomatrix(page);
    outlet(1, "jit_matrix", sheet.name); outlet(0, "jit_matrix", mesh.name);
}
