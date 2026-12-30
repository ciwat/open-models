// psx.doodle.js : draw an outline, get a solid, jointed, moving part. In [v8 psx.doodle.js]. Used by psx_doodle.maxpat.
// A drawn outline is cut into triangles and its skeleton is found, as in Teddy (Igarashi, Matsuoka and Tanaka, SIGGRAPH 1999).
// Where the skeleton forks there is a hub; every stretch between is covered with a few evenly spaced ribs. The ribs keep it
// low-poly, and hubs and ribs together are already the rig: a hub is where chains of bones part, a rib belongs to one bone.
// The form of a part says how it swells, its kind says what it is: joints, movement and what it is good for. Both are in anatomy.json.
// in:  bang = every frame | mouse x y button ... from jit.world | mousewheel | viewsize 1280 720 | windowsize <w> <h> (jit.world answers getsize)
//      draw 1|0                 1 = the mouse draws, 0 = it lives, and dragging looks round it
//      kind creature.leg        what the next line will be | form auto|round|tube|fin|blade|shell|bowl|slab|block | ink 0..13 | pair auto|0|1
//      from side|front|top      which side you draw from: what you see is what the line hangs on
//      grow auto|none|sprout|whorl|spiral|tuft|pascal|carpet|sponge|cantor|collatz|gcd [order 1..5] | order 0..5, 0 = its own | modulo 2..7 (for pascal)
//      metres 5                 how tall it is, in metres: 0.1 to 60
//      undo | redo | clear | go 0|1 = walk or stand | touch = pluck strings, press keys, open doors, and hear it
//      detail 2..5              half the sides of a rib | fork 1.7 = how long a side shoot must be, against its width, to become a limb of its own
//      savefile <name> | load <name>   doodle_<name>.json beside the patch: the lines you drew, not the mesh
//      sketches [1|0] = your own doodles on the screen, kept in my_doodles.json | rename <name> = the chosen or nearest one | forget (twice) = the chosen one
//      register 1|0 = MIDI notes go to the octave of its size, or stay where you play them
//      befriend 0..1 = set how well the nearest knows you | octavespan 1|2|3
//      note <pitch> <velocity> (notein): while you ride, it tries to sing it. 1 to 0 do the same, spread evenly over octaves 1|2|3 (- and +)
//      talk [1|0] = whether they speak with each other of their own accord (J)
//      feel curiosity 5         change its nature | ground 0|1 | light 0|1 = set the light of the material too | report
// in a scene (scene <name> and view ... come from psx.scenes.js, tread n y free from psx.walk.js):
//      call [name] | dismiss [all] | stay | bigger | smaller | easel 1|0 = draw in the air in front of you
//      ride = get on the nearest, or off | reins forward right up run saddle   from psx.walk.js while you ride
//      keydown <code>: R ride, G call the next one, L list your own (comma, full stop, Enter, Backspace), H send the nearest home, K stay here or come along, [ ] smaller and bigger, T touch, J whether they talk, P draw (then: comma and full stop = part, < and > = family, I and shift I = ink, F = shape, G = growth, V = side, Z = undo), and P again to bring it to life
//      scramble 0..1, scramble_seed, scramble_cells (psx.scenes.js): each doodle takes it as its attributes let it | burst 1 = the same, once, in its own patch
//                      while drawing: Z undo, V side, front, top, comma and full stop change the part
// out: 0 mesh  1 its texture  2 jit.gl.camera  3 its own copy of psx.material  4 text for the patch  5 trait <name> <value>, type <name>, speed <v>, touch <kind>
//      6 psx.walk.js  7 the material of the scene (a lit doodle is a lamp)  8 sound: cry ... for psx.sound.js, or in its own patch level <v> and play <from> <to> <ms> of buffer~ psxcries
//      9 psx.works.js: what is where, and who drew it, and the cards on the screen  10 a umenu of your own doodles: clear, append <name>  11 psx.cauldron.js: riding 0|1  12 jit.world: getsize
autowatch = 1;
inlets = 1;
outlets = 13;

const PAGE = 128, CAP = 6000, ALL = 16000, FOV = 50, SHEET = 4.66, FAR = 18, INKLINE = 220;      // texture page, most triangles in one doodle and in all of them, lens, height of the drawing sheet and how far off it is, most pieces of a line being drawn
const { min, max: larger, abs, sqrt, sin, cos, atan2, hypot, floor, pow, PI, exp, tan } = Math;
const clampto = (v, a, b) => v < a ? a : v > b ? b : v, mix = (a, b, u) => a + (b - a) * u, ease3 = (u) => u * u * (3 - 2 * u);

// ---------- 1. a line of the hand becomes an outline ----------
const gap = (a, b) => hypot(a[0] - b[0], a[1] - b[1]);
function area(p) { let s = 0; for (let i = 0, j = p.length - 1; i < p.length; j = i++) s += p[j][0] * p[i][1] - p[i][0] * p[j][1]; return s / 2; }
function inside(p, x, y) {
    let odd = false;
    for (let i = 0, j = p.length - 1; i < p.length; j = i++)
        if (p[i][1] > y !== p[j][1] > y && x < (p[j][0] - p[i][0]) * (y - p[i][1]) / (p[j][1] - p[i][1]) + p[i][0]) odd = !odd;
    return odd;
}
function edgedist(p, x, y) {             // distance to the outline, negative inside
    let d = 1e9;
    for (let i = 0, j = p.length - 1; i < p.length; j = i++) {
        const ax = p[j][0], ay = p[j][1], bx = p[i][0] - ax, by = p[i][1] - ay, t = clampto(((x - ax) * bx + (y - ay) * by) / (bx * bx + by * by || 1), 0, 1);
        d = min(d, hypot(x - ax - bx * t, y - ay - by * t));
    }
    return inside(p, x, y) ? -d : d;
}
function along(p, closed, n) {           // n points at equal steps
    const q = closed ? [...p, p[0]] : p, at = [0], out = [];
    for (let i = 1; i < q.length; i++) at.push(at[i - 1] + gap(q[i], q[i - 1]));
    const total = at[at.length - 1];
    for (let k = 0, i = 1; k < n; k++) {
        const s = total * k / (closed ? n : n - 1);
        while (i < q.length - 1 && at[i] < s) i++;
        const u = (s - at[i - 1]) / (at[i] - at[i - 1] || 1);
        out.push([mix(q[i - 1][0], q[i][0], u), mix(q[i - 1][1], q[i][1], u)]);
    }
    return out;
}
const turnof = (a, b, c) => (b[0] - a[0]) * (c[1] - a[1]) - (b[1] - a[1]) * (c[0] - a[0]);
function crosses(a, b, c, d) { return turnof(a, b, c) * turnof(a, b, d) < 0 && turnof(c, d, a) * turnof(c, d, b) < 0; }
function untangle(p) {                   // a line that crosses itself: keep the bigger loop, until none is left
    for (let guard = 0; guard < 40; guard++) {
        let hit = null;
        const n = p.length;
        for (let i = 0; i < n && !hit; i++) for (let j = i + 2; j < n; j++) {
            if (i === 0 && j === n - 1) continue;
            if (crosses(p[i], p[i + 1], p[j], p[(j + 1) % n])) { hit = [i, j]; break; }
        }
        if (!hit) return p;
        const [i, j] = hit, a = p.slice(i + 1, j + 1), b = [...p.slice(j + 1), ...p.slice(0, i + 1)];
        p = b.length < 3 || a.length > 2 && abs(area(a)) > abs(area(b)) ? a : b;
        if (p.length < 4) return p;
    }
    return p;
}
function outline(line) {                 // evenly spaced and smoothed, but sharp corners stay
    let p = untangle(along(line, true, 160));
    if (p.length < 5) return null;
    const size = abs(area(p)), n0 = p.length;
    let round = 0;
    for (let i = 0; i < n0; i++) round += gap(p[i], p[(i + 1) % n0]);
    if (size < 0.004) return null;
    if (area(p) < 0) p.reverse();
    p = along(p, true, 160);
    const bend = p.map((q, i) => {
        const a = p[(i + 156) % 160], b = p[(i + 4) % 160], c = abs(atan2(turnof(a, q, b), (q[0] - a[0]) * (b[0] - q[0]) + (q[1] - a[1]) * (b[1] - q[1])));
        return c;
    }), corners = [];
    for (let i = 0; i < 160; i++) {
        if (bend[i] < 0.85) continue;
        let top = true;
        for (let k = -6; k <= 6; k++) { const o = bend[(i + k + 160) % 160]; if (o > bend[i] || o === bend[i] && k < 0) top = false; }
        if (top) corners.push(i);
    }
    const want = clampto(round / clampto(2 * size / round * 0.7, 0.04, 0.14), 16, 72), out = [], sharp = [];
    const from = corners.length ? corners : [0];
    from.forEach((a, k) => {
        const b = from[(k + 1) % from.length], len = ((b - a + 160) % 160) || 160, steps = larger(1, Math.round(len / 160 * want));
        for (let s = 0; s < steps; s++) {
            const f = a + len * s / steps, i = floor(f), u = f - i, A = p[i % 160], B = p[(i + 1) % 160];
            out.push([mix(A[0], B[0], u), mix(A[1], B[1], u)]); sharp.push(corners.length > 0 && s === 0);
        }
    });
    const n = out.length, soft = out.map((q, i) => sharp[i] ? q : [0, 1].map((k) => out[(i + n - 1) % n][k] * 0.25 + q[k] * 0.5 + out[(i + 1) % n][k] * 0.25));
    const done = untangle(soft);
    return done.length === n ? { p: soft, sharp } : done.length > 4 ? { p: done, sharp: done.map(() => false) } : null;
}
function simpler(p, off) {               // Douglas-Peucker round a closed outline: only the points that matter
    let a = 0, b = 0;
    p.forEach((q, i) => { if (q[0] < p[a][0]) a = i; });
    p.forEach((q, i) => { if (gap(q, p[a]) > gap(p[b], p[a])) b = i; });
    const n = p.length, half = (i, j) => {
        const len = (j - i + n) % n;
        let far = 0, at = -1;
        for (let k = 1; k < len; k++) {
            const q = p[(i + k) % n], l = gap(p[i], p[j]), d = l < 1e-6 ? gap(q, p[i]) : abs(turnof(p[i], p[j], q)) / l;
            if (d > far) { far = d; at = (i + k) % n; }
        }
        return far > off ? [...half(i, at), ...half(at, j)] : [i];
    };
    const keep = [...half(a, b), ...half(b, a)].map((i) => p[i]);
    return keep.length < 3 || untangle(keep).length !== keep.length ? p : keep;
}

// ---------- 2. triangles inside the outline, and its skeleton (Teddy) ----------
function triangulate(p) {                // ears cut off one by one, then flipped until Delaunay. p runs anticlockwise
    const left = p.map((q, i) => i), tris = [];
    while (left.length > 3) {
        const n = left.length;
        let best = -1, score = -1e9;
        for (let k = 0; k < n; k++) {
            const a = p[left[(k + n - 1) % n]], b = p[left[k]], c = p[left[(k + 1) % n]], t = turnof(a, b, c);
            if (t <= 1e-10) continue;
            let clear = true;
            for (const i of left) { const q = p[i]; if (q !== a && q !== b && q !== c && turnof(a, b, q) >= 0 && turnof(b, c, q) >= 0 && turnof(c, a, q) >= 0) { clear = false; break; } }
            const s = t / (gap(a, c) ** 2 + 1e-9);
            if (clear && s > score) { score = s; best = k; }
        }
        if (best < 0) best = left.reduce((m, _, k) => { const t = (j) => abs(turnof(p[left[(j + n - 1) % n]], p[left[j]], p[left[(j + 1) % n]])); return t(k) < t(m) ? k : m; }, 0);      // nothing but flat corners left
        tris.push([left[(best + n - 1) % n], left[best], left[(best + 1) % n]]); left.splice(best, 1);
    }
    tris.push(left);
    const n = p.length, side = new Map(), note = (q, t) => { for (let e = 0; e < 3; e++) side.set(q[e] * n + q[(e + 1) % 3], t); };
    tris.forEach(note);
    for (let guard = 0, moved = true; moved && guard < 60; guard++) {
        moved = false;
        for (let t = 0; t < tris.length; t++) for (let e = 0; e < 3; e++) {
            const a = tris[t][e], b = tris[t][(e + 1) % 3], c = tris[t][(e + 2) % 3], o = side.get(b * n + a);
            if (o === undefined) continue;                      // an edge of the outline
            const d = tris[o].find((i) => i !== a && i !== b);
            if (turnof(p[c], p[a], p[d]) <= 1e-10 || turnof(p[c], p[d], p[b]) <= 1e-10 || !circled(p[a], p[b], p[c], p[d])) continue;
            side.delete(a * n + b); side.delete(b * n + a);
            tris[t] = [c, a, d]; tris[o] = [c, d, b]; note(tris[t], t); note(tris[o], o); moved = true;
        }
    }
    return tris;
}
function circled(a, b, c, d) {           // is d inside the circle through a, b, c?
    const A = a[0] - d[0], B = a[1] - d[1], C = b[0] - d[0], D = b[1] - d[1], E = c[0] - d[0], F = c[1] - d[1];
    return (A * A + B * B) * (C * F - E * D) - (C * C + D * D) * (A * F - E * B) + (E * E + F * F) * (A * D - C * B) > 1e-9;
}
// Where does it fork? A triangle with no edge on the outline is a junction. It is a hub if all three ways out lead somewhere:
// Teddy's test is a half circle over the way out; here a shoot has to reach "fork" times as far as that.
function skeleton(p, fork) {
    const n = p.length, tris = triangulate(p), across = new Map();
    tris.forEach((q, t) => { for (let e = 0; e < 3; e++) across.set(q[e] * n + q[(e + 1) % 3], t); });
    const next = (a, b) => across.get(b * n + a), hub = tris.map(() => false);           // the triangle on the far side of a to b
    const reach = (a, b) => {
        const m = [(p[a][0] + p[b][0]) / 2, (p[a][1] + p[b][1]) / 2];
        let far = 0;
        for (let i = (a + 1) % n; i !== b; i = (i + 1) % n) far = larger(far, gap(p[i], m));
        return far;
    };
    const holds = (a, b) => {
        const t = next(a, b);
        if (t === undefined) return false;
        if (hub[t]) return true;
        const q = tris[t], k = q.indexOf(a), c = q[(k + 1) % 3];           // seen from the far side the edge runs b, a, so c follows a
        return holds(a, c) || holds(c, b);
    };
    const counts = (a, b) => next(a, b) !== undefined && (reach(a, b) > fork * gap(p[a], p[b]) / 2 && reach(a, b) > 0.12 || holds(a, b));
    for (let again = true; again;) {
        again = false;
        tris.forEach((q, t) => { if (!hub[t] && [0, 1, 2].every((e) => counts(q[e], q[(e + 1) % 3]))) { hub[t] = true; again = true; } });
    }
    // from one way out to the end of the limb, noting every edge that is crossed: l and r are its left and right end
    const follow = (a, b) => {
        const path = [{ l: b, r: a }];
        for (;;) {
            const t = next(a, b), q = tris[t];
            if (hub[t]) return { path, hub: t, a: b, b: a };
            const c = q[(q.indexOf(a) + 1) % 3], ways = [[a, c], [c, b]].filter(([u, v]) => next(u, v) !== undefined);
            if (!ways.length) return { path, tip: c };
            if (ways.length > 1) ways.sort((u, v) => (counts(...v) - counts(...u)) || reach(...v) - reach(...u));
            [a, b] = ways[0];
            path.push({ l: b, r: a });
        }
    };
    return { tris, hub, follow, next };
}

// ---------- 3. the outline becomes a solid: ribs between hubs ----------
// A part has points, triangles, and stations: places along its skeleton that points belong to and bones are cut at.
let coarse = false;                      // parts that are repeated many times make do with fewer ribs
function solid(shape, form, sides, fork) {
    const made = { v: [], owner: [], f: [], st: [], size: 0 };
    if (shape.wire) { wire(made, shape.wire, shape.width, form, sides); return finish(made); }
    const p = shape.p, n = p.length, sk = skeleton(p, fork), at = [0];
    for (let i = 0; i < n; i++) at.push(at[i] + gap(p[i], p[(i + 1) % n]));
    const total = at[n], ahead = (i, j) => (((j - i) % total) + total) % total;       // from one place to another, going round
    const spot = (s) => {                // a place on the outline by distance
        s = ((s % total) + total) % total;
        let i = 0; while (i < n - 1 && at[i + 1] < s) i++;
        const u = (s - at[i]) / (at[i + 1] - at[i] || 1), a = p[i], b = p[(i + 1) % n];
        return [mix(a[0], b[0], u), mix(a[1], b[1], u)];
    };
    const weld = {}, arcs = {}, hubst = {}, done = {};
    made.shape = p; made.sk = sk; made.ribs = [];
    if (form.cut) made.v.length = 0;
    const hubs = sk.tris.map((q, t) => t).filter((t) => sk.hub[t]);
    const swell = (w) => form.cut ? 0.01 : w / 2 * form.depth;
    const arcof = (l, r, st) => {        // the half ovals over and under one edge of a hub, from right to left
        const k = l + "," + r, m = r + "," + l;
        if (arcs[k]) return arcs[k];
        if (arcs[m]) return arcs[k] = { front: arcs[m].front.slice().reverse(), back: arcs[m].back.slice().reverse() };
        return arcs[k] = arc(made, p[l], p[r], swell(gap(p[l], p[r])), form, sides, st, weld, l, r);
    };
    for (const t of hubs) {
        const q = sk.tris[t], c = [0, 1].map((k) => (p[q[0]][k] + p[q[1]][k] + p[q[2]][k]) / 3), h = swell(larger(gap(p[q[0]], p[q[1]]), gap(p[q[1]], p[q[2]]), gap(p[q[2]], p[q[0]])) * 1.03);
        hubst[t] = station(made, c, h, 2 * min(gap(c, p[q[0]]), gap(c, p[q[1]]), gap(c, p[q[2]])), true);
    }
    for (const t of hubs) {
        const q = sk.tris[t], s = hubst[t], c = made.st[s].at, top = point(made, [c[0], c[1], made.st[s].h], s), low = point(made, [c[0], c[1], -made.st[s].h * (form.back === undefined ? 1 : form.back)], s);
        for (let e = 0; e < 3; e++) {
            const a = q[e], b = q[(e + 1) % 3], w = arcof(b, a, s);
            for (let j = 0; j < sides; j++) { made.f.push([top, w.front[j], w.front[j + 1]], [low, w.back[j + 1], w.back[j]]); }
        }
    }
    for (const t of hubs) for (let e = 0; e < 3; e++) {
        const q = sk.tris[t], a = q[e], b = q[(e + 1) % 3], limb = sk.follow(a, b);
        if (done[t + ":" + a + "," + b]) continue;
        if (limb.hub !== undefined) done[limb.hub + ":" + limb.a + "," + limb.b] = 1;
        if (limb.hub !== undefined && limb.path.length === 1) { join(made, hubst[t], hubst[limb.hub]); continue; }
        run(limb.path, false, limb.hub === undefined, { arc: arcof(b, a, hubst[t]), st: hubst[t] }, limb.hub === undefined ? null : { arc: arcof(limb.path[limb.path.length - 1].l, limb.path[limb.path.length - 1].r, hubst[limb.hub]), st: hubst[limb.hub] });
    }
    if (!hubs.length && !slices()) {     // no fork: ribs from one end to the other, along the longest way through
        let best = null, long = -1;
        for (const q of sk.tris) {
            const e = [0, 1, 2].filter((k) => sk.next(q[k], q[(k + 1) % 3]) !== undefined);
            if (e.length !== 1) continue;
            const w = sk.follow(q[e[0]], q[(e[0] + 1) % 3]);
            let l = 0;
            for (let i = 1; i < w.path.length; i++) l += gap(midof(w.path[i]), midof(w.path[i - 1]));
            if (l > long) { long = l; best = w.path; }
        }
        run(best, true, true, null, null);
    }
    if (form.cut) cutout(made, p, form);
    return finish(made);

    function midof(e) { return [(p[e.l][0] + p[e.r][0]) / 2, (p[e.l][1] + p[e.r][1]) / 2]; }
    // Where a limb ends: the middle of whatever lies furthest out beyond its last edges, not just any corner there
    function endof(l, r, m, back) {
        const d = [m[0] - back[0], m[1] - back[1]], out = [], len = ahead(r, l);
        for (let i = 0; i < n; i++) if (ahead(r, at[i]) <= len) out.push([ahead(r, at[i]), p[i][0] * d[0] + p[i][1] * d[1]]);
        const top = out.reduce((a, q) => larger(a, q[1]), -1e9), near = out.filter((q) => q[1] > top - 0.1 * gap(spot(l), spot(r)) * hypot(...d)).map((q) => q[0]);
        return r + (near.length ? (min(...near) + larger(...near)) / 2 : len / 2);
    }
    // Chunky things have no skeleton to speak of: they are sliced straight across their longer axis, if every slice is one piece
    function slices() {
        const c = centre(p);
        let xx = 0, yy = 0, xy = 0;
        for (let k = 0; k < 200; k++) { const q = spot(total * k / 200), x = q[0] - c[0], y = q[1] - c[1]; xx += x * x; yy += y * y; xy += x * y; }
        let g = atan2(2 * xy, xx - yy) / 2;
        const grid = Math.round(g / (PI / 2)) * PI / 2, uneven = hypot(xx - yy, 2 * xy) / (xx + yy);
        if (uneven < 0.12) g = PI / 2; else if (abs(g - grid) < 0.2) g = grid;           // no longer axis: upright
        const u = [cos(g), sin(g)], on = (q) => (q[0] - c[0]) * u[0] + (q[1] - c[1]) * u[1], off = (q) => (q[1] - c[1]) * u[0] - (q[0] - c[0]) * u[1];
        const a = p.map(on), lo = min(...a), hi = larger(...a), wide = larger(...p.map(off)) - min(...p.map(off));
        if ((hi - lo) / wide > 2.4) return false;
        const cuts = (s) => { const w = []; for (let i = 0; i < n; i++) { const j = (i + 1) % n; if (a[i] < s !== a[j] < s) w.push(at[i] + (at[i + 1] - at[i]) * (s - a[i]) / (a[j] - a[i])); } return w; };
        const count = clampto(Math.round((hi - lo) / (wide * 0.3)), 4, 8), path = [];
        for (let k = 1; k <= count; k++) {
            const w = cuts(mix(lo, hi, (1 - cos(PI * k / (count + 1))) / 2));
            if (w.length !== 2) return false;
            path.push(off(spot(w[0])) > off(spot(w[1])) ? { l: w[0], r: w[1] } : { l: w[1], r: w[0] });
        }
        const mids = path.map((q) => (off(spot(q.l)) + off(spot(q.r))) / 2);
        if (larger(...mids) - min(...mids) > 0.22 * wide) return false;           // it bends: the skeleton knows better
        const e = path[count - 1], s = path[0], m = (q, k) => { const x = spot(q.l), y = spot(q.r); return [(x[0] + y[0]) / 2 + k * u[0], (x[1] + y[1]) / 2 + k * u[1]]; };
        ribs(path, endof(s.r, s.l, m(s, -1), m(s, 0)), endof(e.l, e.r, m(e, 1), m(e, 0)), null, null);
        return true;
    }
    // One limb. The edges the skeleton crossed say which place on the left bank lies opposite which on the right;
    // that pairing is smoothed and read at even steps, which gives square ribs where the triangles alone would zigzag.
    function run(edges, open0, open1, before, after) {
        let path = edges.map((e) => ({ l: at[e.l], r: at[e.r], m: midof(e), w: gap(p[e.l], p[e.r]) })), from = null, to = null;
        const wide = path.map((e) => e.w).sort((a, b) => a - b)[floor(path.length * 0.6)], back = (list) => { const e = list[0].m, far = list.find((q) => gap(q.m, e) > wide * 1.3) || list[list.length - 1], near = list.find((q) => gap(q.m, e) > wide * 0.5) || list[0]; return [near.m, gap(near.m, far.m) > 1e-6 ? far.m : null]; };
        const cross0 = path[0], cross1 = path[path.length - 1];
        if (open1) {
            let [m, b] = back(path.slice().reverse());
            if (!b) b = before ? made.st[before.st].at : [2 * m[0] - p[0][0], 2 * m[1] - p[0][1]];
            const e = path.slice().reverse().find((q) => q.m === m); to = endof(e.l, e.r, m, b);
            path = path.filter((q) => ahead(cross0.r, q.r) <= ahead(cross0.r, to) && ahead(q.l, cross0.l) <= ahead(to, cross0.l));
        }
        if (open0) {
            const [m, b] = back(path), e = path.find((q) => q.m === m); from = endof(e.r, e.l, m, b || [2 * m[0] - p[0][0], 2 * m[1] - p[0][1]]);
            path = path.filter((q) => ahead(q.r, cross1.r) <= ahead(from, cross1.r) && ahead(cross1.l, q.l) <= ahead(cross1.l, from));
        }
        const l0 = from === null ? path[0].l : from, r0 = from === null ? path[0].r : from, T = [], L = [], R = [];
        let last = null, t = 0;
        const put = (l, r) => { const a = spot(l), b = spot(r), m = [(a[0] + b[0]) / 2, (a[1] + b[1]) / 2]; if (last) t += gap(m, last); last = m; T.push(t); L.push(ahead(l, l0)); R.push(ahead(r0, r)); };
        if (from !== null) put(from, from);
        for (const e of path) put(e.l, e.r);
        if (to !== null) put(to, to);
        for (let i = 1; i < T.length; i++) { L[i] = larger(L[i], L[i - 1]); R[i] = larger(R[i], R[i - 1]); }
        const look = (list, s) => { let i = 1; while (i < T.length - 1 && T[i] < s) i++; return T.length < 2 ? list[0] : mix(list[i - 1], list[i], clampto((s - T[i - 1]) / (T[i] - T[i - 1] || 1), 0, 1)); };
        const tips = (from !== null) + (to !== null), list = [];
        const count = clampto(Math.round(t / larger(wide * 0.7, 0.05)), tips === 2 ? 4 : 2, coarse ? 4 : 9), slim = clampto((t / (wide || 1) - 1.5) / 3, 0, 0.8), soft = t / count * 0.8;
        const even = (list, s) => { const h = min(soft, s, t - s); let sum = 0; for (let k = -3; k <= 3; k++) sum += look(list, s + h * k / 3); return sum / 7; };
        for (let k = 1; k <= count; k++) {
            const u = k / (count + 1), v = mix(tips === 2 ? (1 - cos(PI * u)) / 2 : tips ? sin(PI * u / 2) : u, u, slim), s = t * v;      // closer together at round ends
            list.push({ l: l0 - even(L, s), r: r0 + even(R, s) });
        }
        ribs(list, from, to, before, after);
    }
    function ribs(list, from, to, before, after) {
        const tip = (s) => { const q = spot(s), st = station(made, q, 0, 0); return { tip: point(made, [q[0], q[1], 0], st), st }; };
        let prev = before || tip(from);
        for (const e of list) {
            const a = spot(e.l), b = spot(e.r), w = gap(a, b);
            if (w < 0.004) continue;
            const st = station(made, [(a[0] + b[0]) / 2, (a[1] + b[1]) / 2], swell(w), w), here = { arc: arc(made, a, b, swell(w), form, sides, st), st };
            made.ribs.push([a, b]); strip(prev, here); prev = here;
        }
        strip(prev, after || tip(to));
    }
    function strip(a, b) { bridge(made, a, b, sides); }
}
function station(made, at, h, w, hub) { made.st.push({ at, h, w, hub: !!hub, near: [] }); return made.st.length - 1; }
function join(made, a, b) { made.st[a].near.push(b); made.st[b].near.push(a); }
function point(made, v, st) { made.v.push(v); made.owner.push(st); return made.v.length - 1; }
function arc(made, l, r, h, form, sides, st, weld, li, ri) {
    const m = [(l[0] + r[0]) / 2, (l[1] + r[1]) / 2], a = [(r[0] - l[0]) / 2, (r[1] - l[1]) / 2], pw = 2 / (form.power || 2), front = [], back = [], under = form.back === undefined ? 1 : form.back;
    const end = (q, i) => weld ? weld[i] === undefined ? weld[i] = point(made, [q[0], q[1], 0], st) : weld[i] : point(made, [q[0], q[1], 0], st);
    for (let j = 0; j <= sides; j++) {
        if (j === 0) { front.push(end(r, ri)); back.push(front[0]); continue; }
        if (j === sides) { front.push(end(l, li)); back.push(front[j]); continue; }
        const g = PI * j / sides, c = cos(g), u = abs(c) < 1e-9 ? 0 : (c < 0 ? -1 : 1) * pow(abs(c), pw), z = h * pow(sin(g), pw);
        front.push(point(made, [m[0] + a[0] * u, m[1] + a[1] * u, z], st)); back.push(point(made, [m[0] + a[0] * u, m[1] + a[1] * u, -z * under], st));
    }
    return { front, back };
}
function bridge(made, a, b, sides) {     // skin between two ribs, or between a rib and a tip
    join(made, a.st, b.st);
    if (a.tip !== undefined && b.tip !== undefined) return;
    for (let j = 0; j < sides; j++) {
        if (a.tip !== undefined) made.f.push([a.tip, b.arc.front[j], b.arc.front[j + 1]], [a.tip, b.arc.back[j + 1], b.arc.back[j]]);
        else if (b.tip !== undefined) made.f.push([a.arc.front[j], b.tip, a.arc.front[j + 1]], [b.tip, a.arc.back[j], a.arc.back[j + 1]]);
        else {
            const A = a.arc, B = b.arc;
            made.f.push([A.front[j], B.front[j], B.front[j + 1]], [A.front[j], B.front[j + 1], A.front[j + 1]], [B.back[j], A.back[j], B.back[j + 1]], [B.back[j + 1], A.back[j], A.back[j + 1]]);
        }
    }
}
function wire(made, line, width, form, sides) {          // a line that was not closed: a rod along it
    const n = clampto(Math.round(line.length), 4, 10), p = along(line, false, n + 2), round = Object.assign({}, form, { cut: 0, depth: 1, back: 1, power: 2 });
    made.shape = null; made.ribs = []; made.line = p;
    const tip = (q) => { const st = station(made, q, 0, 0); return { tip: point(made, [q[0], q[1], 0], st), st }; };
    let prev = tip(p[0]);
    for (let k = 1; k <= n; k++) {
        const d = [p[k + 1][0] - p[k - 1][0], p[k + 1][1] - p[k - 1][1]], l = hypot(...d) || 1, w = width / 2, a = [p[k][0] - d[1] / l * w, p[k][1] + d[0] / l * w], b = [p[k][0] + d[1] / l * w, p[k][1] - d[0] / l * w];
        const st = station(made, p[k], w, width), here = { arc: arc(made, a, b, w, round, min(sides, 3), st), st };
        made.ribs.push([a, b]); bridge(made, prev, here, min(sides, 3)); prev = here;
    }
    bridge(made, prev, tip(p[n + 1]), min(sides, 3));
}
function cutout(made, p, form) {         // flat-sided things are cut out like a biscuit: the triangles of the outline, twice, and a wall round them
    const q = simpler(p, 0.022), n = q.length, tris = triangulate(q);
    let round = 0;
    for (let i = 0; i < n; i++) round += gap(q[i], q[(i + 1) % n]);
    const h = form.share ? form.cut * abs(area(q)) / round * 2 : form.cut / 2;
    made.v = []; made.owner = []; made.f = [];
    const near = (a) => made.st.reduce((m, s, i) => gap(s.at, a) < gap(made.st[m].at, a) ? i : m, 0);
    for (const z of [h, -h]) for (const a of q) point(made, [a[0], a[1], z], near(a));
    for (const [a, b, c] of tris) made.f.push([a, b, c], [a + n, c + n, b + n]);
    for (let i = 0; i < n; i++) { const j = (i + 1) % n; made.f.push([i, i + n, j + n], [i, j + n, j]); }
    made.st.forEach((s) => { s.h = h; }); made.plain = q; made.thick = h;
}
function finish(made) {                  // how much of it there is
    let vol = 0;
    for (const [a, b, c] of made.f) { const A = made.v[a], B = made.v[b], C = made.v[c]; vol += (A[0] * (B[1] * C[2] - B[2] * C[1]) - A[1] * (B[0] * C[2] - B[2] * C[0]) + A[2] * (B[0] * C[1] - B[1] * C[0])) / 6; }
    made.volume = abs(vol);
    made.area = made.shape ? abs(area(made.shape)) : made.line.reduce((s, q, i) => i ? s + gap(q, made.line[i - 1]) * made.st[1].w : 0, 0);
    let far = [0, 0], best = 0;          // the longest way through the skeleton: from anywhere to the far end, and back from there
    for (let k = 0; k < 2; k++) { const d = distances(made, far[k ? 1 : 0]); best = larger(...d); far[1] = d.indexOf(best); }
    made.length = best;
    return made;
}
function distances(made, from) {
    const d = made.st.map(() => -1), todo = [from];
    d[from] = 0;
    while (todo.length) { const s = todo.shift(); for (const o of made.st[s].near) if (d[o] < 0) { d[o] = d[s] + gap(made.st[s].at, made.st[o].at); todo.push(o); } }
    return d;
}

// ---------- 4. parts are hung on each other, and bones are cut ----------
let book = null, KINDS = {};
let size = 1.7, tall = 1, mid = 0, foot = 0.3, low0 = 0;     // height in metres; height, middle, width near the ground and lowest point as drawn
let parts = [], bones = [], skin = { v: [], n: [], bone: [], f: [] }, gone = [];
let nature = null, seed = 1, scores = {}, kindof = "", used = 0, stride = { length: 0, legs: 0, speed: 0, way: "still" };
let sidesn = 3, forkn = 1.7;

function surface(made, x, y) {           // how thick a part is above a place on its drawing
    if (made.thick) return made.thick;
    let s = made.st[0], d = 1e9;
    for (const q of made.st) { const e = hypot(q.at[0] - x, q.at[1] - y) / (q.w + 0.05); if (q.h > 0 && e < d) { d = e; s = q; } }
    const u = min(hypot(s.at[0] - x, s.at[1] - y) / (s.w / 2 || 1), 0.95);
    return s.h * sqrt(1 - u * u);
}
function hold(made, x, y) { return made.shape ? edgedist(made.shape, x, y) : made.line.reduce((d, q) => min(d, gap(q, [x, y])), 1e9); }
function formof(r) { return book.forms[r.form && r.form !== "auto" ? r.form : KINDS[r.kind].form] || book.forms.round; }
function assemble() {                    // from the lines to everything else. Always the whole creature: it is quick, and cannot drift
    parts = []; bones = [{ parent: -1, at: [0, 0, 0], motor: "root", part: -1, k: 0, n: 1, side: 1 }];
    skin = { v: [], bone: [], f: [], uv: [], flat: [] };
    let legs = 0;
    for (const r of recipe) {
        const kind = KINDS[r.kind];
        if (!kind || !r.shape) continue;
        const fm = formof(r), rule = RULES[r.grow || kind.grow] ? r.grow || kind.grow : "";
        coarse = !!rule;
        let made = solid(r.shape, fm, rule ? 2 : sidesn, forkn); const part = { rule, recipe: r, kind, made, form: fm, copies: [], shadows: {}, index: parts.length, turn: 0 };
        // what does it hang on? The part it lies over the most, or else the nearest; and by the place that reaches furthest in
        let host = null, root = 0, best = -1e9;
        const both = r.pair === undefined || r.pair === "auto" ? !!kind.pair : !!r.pair;
        let from = VIEWS[r.view] ? r.view : "side", seen = from !== "side" ? sighted(made, from) : null, limb = false;
        if (from === "quarter") {
            limb = !!seen.host && slanted(part, seen, both);
            if (!limb && !(seen.host && seen.within)) { part.made = made = solid(inthemiddle(r.shape), fm, rule ? 2 : sidesn, forkn); from = "side"; seen = null; }
        }
        if (seen) { host = seen.host; root = seen.root; }
        for (const o of seen ? [] : parts) {
            if (o.kind.leaf) continue;
            let deep = 1e9, at = 0, over = 0;
            made.st.forEach((s, i) => { const d = (o.seen ? outline3(o, "side", s.at) : hold(o.made, s.at[0], s.at[1])) + (s.w ? 0 : 0.02); if (d < deep) { deep = d; at = i; } if (d < 0) over -= d * (s.w + 0.02); });
            const score = over > 0 ? over : -deep;
            if (score > best) { best = score; host = o; root = at; }
        }
        if (kind.at === "centre" || !host) {
            const c = [0, 1].map((k) => made.st.reduce((s, q) => s + q.at[k] * (q.w + 0.01), 0) / made.st.reduce((s, q) => s + q.w + 0.01, 0));
            const middle = made.st.reduce((m, q, i) => gap(q.at, c) < gap(made.st[m].at, c) ? i : m, 0);
            if (kind.at === "centre" || from === "top") root = middle; else root = made.st.reduce((m, q, i) => q.at[1] < made.st[m].at[1] ? i : m, 0);      // the first thing stands on its lowest end
        }
        const pivot = kind.at === "centre" && kind.bones < 2 && made.shape ? centre(made.shape) : made.st[root].at;
        const over = host && !both && kind.pair && !seen && made.st.reduce((n, q) => n + (hold(host.made, q.at[0], q.at[1]) < 0 ? 1 : 0), 0) > 0.6 * made.st.length;      // one arm drawn over the body is on the side you see
        const lift = host && (both || kind.front || over) ? surface(host.made, pivot[0], pivot[1]) * (kind.seat === undefined ? 0.7 : kind.seat) : host || !both ? 0 : 0.3;
        const far = made.st.reduce((m, q) => gap(q.at, pivot) > gap(m.at, pivot) ? q : m, made.st[root]), lean = both && kind.splay && from === "side" ? kind.splay * PI / 180 * (far.at[1] < pivot[1] ? -1 : 1) : 0;
        if (rule) { const v = made.v.map((q) => q[0]), w = made.v.map((q) => q[1]), z = made.v.map((q) => q[2]); part.lo = [min(...v), min(...w), min(...z)]; part.hi = [larger(...v), larger(...w), larger(...z)]; }
        part.root = root; part.pivot = pivot; part.host = host; part.lean = lean; part.lift = lift; part.reach = gap(far.at, pivot); part.view = from;
        const twins = seen || host && host.seen ? lodge(part, seen, both, limb && far.at) : both;
        if (kind.motor === "walk") part.turn = (legs++ % 2) * 0.5;
        part.clones = grown(part);
        if (part.seen) { hang(part, part.on, 1); const other = host && host.copies.find((h) => h !== part.on); if (other || twins) hang(part, other || part.on, -1); }
        else for (const h of host ? host.copies : [null]) for (const s of both && !(host && host.copies.length > 1) ? [1, -1] : [1]) hang(part, h, s);
        parts.push(part);
    }
    let hi = -1e9, wl = 1e9, wh = -1e9;
    low0 = 1e9; foot = 0;
    for (const v of skin.v) { low0 = min(low0, v[1]); hi = larger(hi, v[1]); wl = min(wl, v[0]); wh = larger(wh, v[0]); }
    tall = skin.v.length ? larger(hi - low0, 0.05) : 1; mid = skin.v.length ? (wl + wh) / 2 : 0; if (!skin.v.length) low0 = 0;
    for (const v of skin.v) if (v[1] < low0 + 0.2 * tall) foot = larger(foot, abs(v[0] - mid), abs(v[2]));
    measure(); motion();
}
function centre(p) { let x = 0, y = 0, a = 0; for (let i = 0, j = p.length - 1; i < p.length; j = i++) { const c = p[j][0] * p[i][1] - p[i][0] * p[j][1]; a += c; x += (p[i][0] + p[j][0]) * c; y += (p[i][1] + p[j][1]) * c; } return [x / (3 * a), y / (3 * a)]; }
// ---------- 4a. drawn from the front or from above ----------
// A part remembers which side you drew it from. Its drawing is then turned to face that way, and hangs on what you saw under the
// line, as deep in the picture as that is. The rows of a view say where right, up and towards you on the sheet lie on the body.
const VIEWS = { side: [1, 0, 0, 0, 1, 0, 0, 0, 1], front: [0, 0, 1, 0, 1, 0, -1, 0, 0], top: [1, 0, 0, 0, 0, 1, 0, -1, 0], quarter: slanting(40, 24) };
function slanting(a, e) { a *= PI / 180; e *= PI / 180; return [cos(a), -sin(a) * sin(e), sin(a) * cos(e), 0, cos(e), sin(e), -sin(a), -cos(a) * sin(e), cos(a) * cos(e)]; }
const across = (m) => [m[0], m[3], m[6], m[1], m[4], m[7], m[2], m[5], m[8]], onsheet = (v, p) => apply3(across(VIEWS[v]), p);
function shadow(o, copy, v) {            // a finished part as it is seen from there: its triangles, and the edges round it
    const key = v + o.copies.indexOf(copy);
    if (o.shadows[key]) return o.shadows[key];
    const p = [], tris = [], once = new Map(), edge = [];
    for (let i = copy.v0; i < copy.v1; i++) p.push(onsheet(v, skin.v[i]));
    for (let i = copy.f0; i < copy.f1; i++) {
        const t = skin.f[i].map((k) => k - copy.v0), [a, b, c] = t.map((k) => p[k]), turn = (b[0] - a[0]) * (c[1] - a[1]) - (b[1] - a[1]) * (c[0] - a[0]);
        if (abs(turn) > 1e-9) tris.push([a, b, c, turn]);
        for (let k = 0; k < 3; k++) { const m = t[k], n = t[(k + 1) % 3], id = m < n ? m * 65536 + n : n * 65536 + m, was = once.get(id); if (was === undefined) once.set(id, turn > 0); else if (was !== turn > 0) edge.push([p[m], p[n]]); }
    }
    return o.shadows[key] = { p, tris, edge };
}
function sound(sh, x, y) {               // how far it is from the edge, negative inside, and how near and how far off its skin is there
    let near = -1e9, far = 1e9, d = 1e9;
    for (const [a, b, c, turn] of sh.tris) {
        const u = ((b[0] - x) * (c[1] - y) - (b[1] - y) * (c[0] - x)) / turn, w = ((c[0] - x) * (a[1] - y) - (c[1] - y) * (a[0] - x)) / turn;
        if (u < 0 || w < 0 || u + w > 1) continue;
        const z = u * a[2] + w * b[2] + (1 - u - w) * c[2]; near = larger(near, z); far = min(far, z);
    }
    for (const [a, b] of sh.edge) { const ex = b[0] - a[0], ey = b[1] - a[1], t = clampto(((x - a[0]) * ex + (y - a[1]) * ey) / (ex * ex + ey * ey || 1), 0, 1); d = min(d, hypot(x - a[0] - ex * t, y - a[1] - ey * t)); }
    if (near > -1e8) return { d: -d, near, far };
    const q = sh.p.reduce((m, e) => hypot(e[0] - x, e[1] - y) < hypot(m[0] - x, m[1] - y) ? e : m, sh.p[0]);
    return { d, near: q[2], far: q[2] };
}
function outline3(o, v, at) { return o.copies.reduce((d, c) => min(d, sound(shadow(o, c, v), at[0], at[1]).d), 1e9); }
function sighted(made, v) {              // the part you see under most of the line, and where the line reaches furthest into it
    const all = [];
    for (const o of parts) if (!o.kind.leaf) for (const c of o.copies) all.push({ o, c, sh: shadow(o, c, v), over: 0, deep: 1e9, root: 0 });
    let within = 0, whole = 0;
    made.st.forEach((s, i) => {
        let front = null, z = -1e9;
        for (const q of all) { const e = sound(q.sh, s.at[0], s.at[1]); if (e.d < 0 && e.near > z) { z = e.near; front = q; } if (e.d < q.deep) { q.deep = e.d; q.root = i; } }
        whole += s.w; if (front) { front.over += s.w + 0.02; within += s.w; }
    });
    const best = all.reduce((m, q) => !m || q.over > m.over || q.over === m.over && q.deep < m.deep ? q : m, null);
    return { host: best && best.o, on: best && best.c, root: best ? best.root : 0, within: within > 0.6 * whole };
}
// Three quarters: a line there could lie at any depth, so what it is decides. Mostly over a part, it sits on the skin you see, as from the
// other sides. A limb that has a twin starts on that skin and reaches out, away from the twin. The rest, such as a tail or a head, belongs in the middle.
function slanted(part, seen, both) {     // does it reach out from the side you see?
    const { made, kind } = part, a = kind.pair && kind.at !== "centre" && !kind.front, on = seen.on;
    let lo = 1e9, hi = -1e9;
    for (let i = on.v0; i < on.v1; i++) { lo = min(lo, skin.v[i][2]); hi = larger(hi, skin.v[i][2]); }
    if (!made.shape) { const ends = [0, made.st.length - 1].filter((i) => sound(shadow(seen.host, on, "quarter"), ...made.st[i].at).d < 0); if (ends.length) seen.root = ends[0]; }       // it starts where you began it
    if (lo >= 0 || hi <= 0) return a || !seen.within;                        // on something that is itself to one side
    if (both) return a || !seen.within;
    if (!a) return false;
    const p = made.st[seen.root].at, e = sound(shadow(seen.host, on, "quarter"), p[0], p[1]);
    return seen.within || abs(apply3(VIEWS.quarter, [p[0], p[1], e.near])[2]) > 0.35 * larger(hi, -lo);           // a single one: near the middle it is in the middle
}
function inthemiddle(shape) {            // the same line as from the side, in the plane where left meets right. A solid keeps its size, a rod gets its true length
    const m = VIEWS.quarter, at = (p) => { const z = -(m[6] * p[0] + m[7] * p[1]) / m[8]; return [m[0] * p[0] + m[1] * p[1] + m[2] * z, m[3] * p[0] + m[4] * p[1] + m[5] * z]; };
    if (shape.wire) return Object.assign({}, shape, { wire: shape.wire.map(at) });
    const c = centre(shape.p), d = at(c); return Object.assign({}, shape, { p: shape.p.map((p) => [p[0] + d[0] - c[0], p[1] + d[1] - c[1]]) });
}
function outward(part, far) {            // how steeply a limb comes towards you: as little as keeps it clear of its twin
    const m = VIEWS[part.view], x = far[0] - part.pivot[0], y = far[1] - part.pivot[1], l = hypot(x, y) || 1, d = [x / l, y / l], z = m[6] * d[0] + m[7] * d[1];
    let t = 0;
    if (part.kind.motor === "walk") t = -0.55 * (m[0] * d[0] + m[1] * d[1]) / m[2];                             // legs stand, rather than reach forward
    while (abs(t) < 1.8 && part.hand * (z + t * m[8]) < 0.3 * hypot(1, t)) t += 0.05 * part.hand;
    return { d, t: clampto(t, -1.8, 1.8), thick: hypot(1, t) };
}
function lodge(part, seen, both, limb) {       // how deep it lies, and whether it has a twin on the other side
    const { host, kind, pivot, view, made } = part;
    let on = seen && seen.on, near = -1e9;
    part.seen = true; part.lift = 0;
    if (host) {
        if (!on) for (const c of host.copies) { const e = sound(shadow(host, c, view), pivot[0], pivot[1]); if (e.near > near) { near = e.near; on = c; } }
        const e = sound(shadow(host, on, view), pivot[0], pivot[1]), out = kind.front || limb || (seen ? seen.within : both), m = (e.near + e.far) / 2;
        part.lift = m + (out ? (e.near - m) * (kind.seat === undefined ? 0.7 : kind.seat) : 0);        // on the skin if it lies over it, through the middle if it sticks out
    }
    part.on = on || null;
    let lo = 1e9, hi = -1e9, a = 1e9, b = -1e9;
    for (const v of made.v) { const z = apply3(VIEWS[view], [v[0], v[1], v[2] + part.lift])[2]; lo = min(lo, z); hi = larger(hi, z); }
    part.hand = lo + hi < 0 ? -1 : 1;
    if (on) for (let i = on.v0; i < on.v1; i++) { a = min(a, skin.v[i][2]); b = larger(b, skin.v[i][2]); }
    if (limb) {
        const q = VIEWS[view], z = apply3(q, [pivot[0], pivot[1], part.lift])[2], way = q[6] * (limb[0] - pivot[0]) + q[7] * (limb[1] - pivot[1]);
        part.hand = (abs(z) < 0.3 * larger(b, -a) && a < 0 && b > 0 ? way : z) < 0 ? -1 : 1;            // begun near the middle, it goes to the side it is drawn to
        if (kind.pair || !made.shape) part.tilt = outward(part, limb);
    }
    if (host && part.rule === "whorl") part.spots = host.made.st.map((s) => { const q = onsheet(view, on.place([s.at[0], s.at[1], 0])); return [q[0], q[1], q[2] - part.lift]; });
    if (kind.motor === "spin" && view !== "side") part.axis = view === "top" ? "y" : "x";       // it turns about the way you looked at it
    if (kind.motor === "touch" && view === "front") part.axis = "z";
    return both && (view === "side" || limb || abs(lo + hi) > 0.3 * (hi - lo)) && (!on || a < 0 && b > 0);     // drawn across the middle it already has both sides
}
function hang(part, h, s) {
    const { made, kind, pivot, lean, lift, tilt } = part, c = cos(lean), n = sin(lean);
    const own = (v) => { const y = v[1] - pivot[1], z = v[2], q = [v[0], pivot[1] + y * c - z * n, (y * n + z * c + lift) * (part.seen ? 1 : s)]; if (!part.seen) return h ? h.place(q) : q; if (tilt) q[2] = lift + z * tilt.thick + tilt.t * ((v[0] - pivot[0]) * tilt.d[0] + (v[1] - pivot[1]) * tilt.d[1]); const p = apply3(VIEWS[part.view], q); p[2] *= s; return p; };
    const side = s * (part.seen ? part.hand : h ? h.side : 1), copy = { place: own, side, flip: part.seen ? s : side, bone: made.st.map(() => 0), root: bones.length, v0: skin.v.length, f0: skin.f.length };
    part.copies.push(copy);
    // the bone it hangs on is that of the nearest station of the other part
    let up = 0;
    const o = h && part.host.made;
    if (h && part.seen) { const p = own([pivot[0], pivot[1], 0]), off = o.st.map((q) => { const e = h.place([q.at[0], q.at[1], 0]); return hypot(e[0] - p[0], e[1] - p[1], e[2] - p[2]); }); up = h.bone[off.indexOf(min(...off))]; }
    else if (h) up = h.bone[o.st.reduce((m, q, i) => gap(q.at, pivot) < gap(o.st[m].at, pivot) ? i : m, 0)];
    const d = distances(made, part.root), long = larger(...d) || 1, seg = long / larger(kind.bones || 1, 1), whole = part.rule && !RULES[part.rule].chain;
    if (whole) { bones.push({ parent: up, at: own([pivot[0], pivot[1], 0]), motor: "hold", part: part.index, k: 0, n: 1, i: 0, side: copy.side, len: 0.1, to: [0, 1, 0] }); up = bones.length - 1; copy.bone.fill(up); }
    const lo = [1e9, 1e9], hi = [-1e9, -1e9];
    for (const v of made.v) for (let k = 0; k < 2; k++) { lo[k] = min(lo[k], v[k]); hi[k] = larger(hi[k], v[k]); }
    const span = larger(hi[0] - lo[0], hi[1] - lo[1]) || 1, eye = kind.page === "eye", sets = [];
    const uv = (cell) => made.v.map((v) => swatch(cell, (v[0] - lo[0]) / (eye ? hi[0] - lo[0] || 1 : span), (v[1] - lo[1]) / (eye ? hi[1] - lo[1] || 1 : span))), uvs = {};
    part.clones.forEach((q, i) => {
        const put = (v) => own(moved(q, v)), mine = made.st.map(() => 0), from = bones.length, first = skin.v.length;
        const on = q.up >= 0 ? sets[q.up][q.tip] : q.station !== undefined && h ? h.bone[q.station] : up, root = whole ? q.c : pivot;
        const add = (parent, at, k) => { bones.push({ parent, at: put([at[0], at[1], 0]), motor: kind.motor, part: part.index, k, n: 1, i, side: copy.side, len: 0, to: null }); return bones.length - 1; };
        const walk = (st, came, bone, start, k) => {
            mine[st] = bone;
            const e = made.st[st], tip = put([e.at[0], e.at[1], 0]), b = bones[bone], l = hypot(tip[0] - b.at[0], tip[1] - b.at[1], tip[2] - b.at[2]);
            if (l > b.len) { b.len = l; b.to = [(tip[0] - b.at[0]) / l, (tip[1] - b.at[1]) / l, (tip[2] - b.at[2]) / l]; }
            const next = e.near.filter((o) => o !== came), split = kind.bones > 1 && (e.hub && next.length > 1 && st !== part.root || e.hub && st === part.root && d.some((v) => v > seg));
            for (const o of next) {
                const cut = split && !made.st[o].hub || kind.bones > 1 && d[st] - start >= seg * 0.98 && long - d[st] > seg * 0.3;
                if (cut) walk(o, st, add(bone, e.at, k + 1), d[st], k + 1); else walk(o, st, bone, start, k);
            }
        };
        if (whole) mine.fill(add(on, root, 0)); else walk(part.root, -1, add(on, root, 0), 0, 0);
        sets.push(mine);
        const chain = bones.slice(from), deep = larger(...chain.map((b) => b.k)) + 1;
        chain.forEach((b) => { b.n = deep; if (!b.to) { b.to = [0, 1, 0]; b.len = part.reach * q.s[1]; } });
        const cell = eye ? 14 : (part.recipe.ink + (q.ink || 0)) % 14, tex = uvs[cell] || (uvs[cell] = uv(cell));
        made.v.forEach((v, j) => { skin.v.push(put(v)); skin.bone.push(mine[made.owner[j]]); skin.uv.push(tex[j]); });
        const how = (part.form.flat ? 1 : 0) + (kind.glow ? 2 : 0) + (kind.page === "hub" ? 4 : 0);
        for (const [a, b, e] of made.f) { skin.f.push(copy.flip > 0 ? [a + first, b + first, e + first] : [a + first, e + first, b + first]); skin.flat.push(how); }
        if (!i) { copy.first = first; if (!whole) copy.bone = mine; }
    });
    copy.v1 = skin.v.length; copy.f1 = skin.f.length;
}
// ---------- 4b. growth: a part repeated by a rule. You draw one piece, arithmetic does the rest ----------
// A clone is a moved, turned and shrunk copy of the drawing: c goes to at. "up" is the clone it sits on, by the station "tip".
// Rules with chain grow out of each other; the others fill the place of the drawing with small copies of it.
const GOLDEN = PI * (3 - sqrt(5)), FIB = [5, 8, 13, 21, 34, 55, 89], MODULO = 2;
const moved = (q, v) => { const p = apply3(q.m, [(v[0] - q.c[0]) * q.s[0], (v[1] - q.c[1]) * q.s[1], (v[2] - (q.c[2] || 0)) * q.s[2]]); return [q.at[0] + p[0], q.at[1] + p[1], q.at[2] + p[2]]; };
function round3(u, g) { const [x, y, z] = u, c = cos(g), s = sin(g), t = 1 - c; return [t * x * x + c, t * x * y - s * z, t * x * z + s * y, t * x * y + s * z, t * y * y + c, t * y * z - s * x, t * x * z - s * y, t * y * z + s * x, t * z * z + c]; }
function luck(i, k) { const v = sin(i * 127.1 + k * 311.7) * 43758.5453; return v - floor(v); }
const gcd = (a, b) => b ? gcd(b, a % b) : a, each = (v) => [v, v, v];
const RULES = {
    // every tip carries a smaller copy of the whole drawing: what you draw is the rule
    sprout: { chain: 1, make(q, order, most) {
        const st = q.made.st, tips = st.map((e, i) => i).filter((i) => i !== q.root && st[i].near.length === 1), hub = st.findIndex((e) => e.hub), far = hub >= 0 && hub !== q.root ? st[hub].at : tips.length ? st[tips[0]].at : [q.pivot[0], q.pivot[1] + 1];
        const u = unit([far[0] - q.pivot[0], far[1] - q.pivot[1]]), out = [self(q)], ratio = q.kind.shrink || 0.58;
        const ways = tips.map((i) => { let e = i, from = -1; for (let k = 0; k < 2; k++) { const n = st[e].near.find((o) => o !== from); if (n === undefined) break; from = e; e = n; } const w = unit([st[i].at[0] - st[e].at[0], st[i].at[1] - st[e].at[1]]); return { i, g: atan2(w[1], w[0]) - atan2(u[1], u[0]) }; });
        for (let n = 1, from = 0; n <= order; n++) { const to = out.length; for (let k = from; k < to; k++) for (const w of ways) { if (out.length >= most) return out; const p = out[k], s = p.s[0] * ratio; out.push({ c: q.pivot, s: each(s), m: times(times(p.m, turned("z", w.g)), round3([u[0], u[1], 0], q.kind.twist === undefined ? 1.3 : q.kind.twist)), at: moved(p, [...st[w.i].at, 0]), up: k, tip: w.i }); } from = to; }
        return out;
    } },
    // round a stem, each the golden angle on from the last
    whorl: { chain: 1, make(q, order, most) {
        if (!q.host) return RULES.spiral.make(q, order, most);
        const o = q.host.made, d = distances(o, q.host.root), far = d.indexOf(larger(...d)), way = [far], n = min(FIB[order], most), out = [];
        while (d[way[0]] > 0) { const e = o.st[way[0]].near.find((k) => d[k] < d[way[0]]); if (e === undefined) break; way.unshift(e); }
        const spots = q.spots || o.st.map((e) => [e.at[0], e.at[1], 0]), a = spots[way[0]], b = spots[far], u = unit([b[0] - a[0], b[1] - a[1], b[2] - a[2]]);
        for (let i = 0; i < n; i++) {
            const f = 0.22 + 0.74 * (i + 0.5) / n, l = f * d[far]; let k = 1; while (k < way.length - 1 && d[way[k]] < l) k++;
            const A = spots[way[k - 1]], B = spots[way[k]] || A, g = clampto((l - d[way[k - 1]]) / (d[way[k]] - d[way[k - 1]] || 1), 0, 1);
            out.push({ c: q.pivot, s: each(1.15 - 0.7 * f), m: round3(u, i * GOLDEN), at: [mix(A[0], B[0], g), mix(A[1], B[1], g), mix(A[2], B[2], g)], up: -1, station: way[k] });
        }
        return out;
    } },
    tuft: { chain: 1, make(q, order, most) {
        const n = min([7, 13, 24, 40, 60][order - 1], most), out = [], w = (q.hi[1] - q.lo[1]) * 0.12 * sqrt(n);
        for (let i = 0; i < n; i++) { const e = w * sqrt((i + 0.5) / n), g = i * GOLDEN; out.push({ c: q.pivot, s: each(0.55 + 0.45 * luck(i, 1)), m: times(turned("y", g + luck(i, 2)), turned("z", -0.5 * (i + 0.5) / n - 0.25 * luck(i, 3))), at: [q.pivot[0] + e * cos(g), q.pivot[1], -e * sin(g)], up: -1 }); }
        return out;
    } },
    // 1 at the root; every number n carries 2n, and (n - 1) / 3 where that is a whole odd number: all ways back to 1
    collatz: { chain: 1, make(q, order, most) {
        const st = q.made.st, d = distances(q.made, q.root), tip = d.indexOf(larger(...d)), u = unit([st[tip].at[0] - q.pivot[0], st[tip].at[1] - q.pivot[1]]), out = [Object.assign(self(q), { s: each(0.45), n: 1 })];
        for (let deep = 1, from = 0; deep <= 5 + 3 * order; deep++) { const to = out.length; for (let k = from; k < to; k++) { const p = out[k], next = [[p.n * 2, 0.16]]; if (p.n % 6 === 4 && p.n > 4) next.push([(p.n - 1) / 3, -0.75]); for (const [n, g] of next) { if (out.length >= most) return out; out.push({ n, c: q.pivot, s: each(p.s[0] * 0.95), m: times(times(p.m, turned("z", g)), round3([u[0], u[1], 0], 0.5)), at: moved(p, [...st[tip].at, 0]), up: k, tip, ink: n % 2 && n > 1 ? 1 : 0 }); } } from = to; }
        return out;
    } },
    // the seeds of a sunflower
    spiral: { make(q, order, most) {
        const n = min(FIB[order + 1], most), w = larger(q.hi[0] - q.lo[0], q.hi[1] - q.lo[1]), out = [], c = middle(q);
        for (let i = 0; i < n; i++) { const f = sqrt((i + 0.5) / n), g = i * GOLDEN; out.push({ c, s: each(1.5 / sqrt(n) * (0.6 + 0.5 * f)), m: turned("z", g), at: [c[0] + 0.5 * w * f * cos(g), c[1] + 0.5 * w * f * sin(g), 0.12 * w * (1 - f * f)], up: -1 }); }
        return out;
    } },
    // Pascal's triangle, leaving out what the modulus divides. Modulo 2 it is Sierpinski's; the rest of the division is the ink
    pascal: { make(q, order, most, mod) {
        const rows = [2, 3, 5, 7].includes(mod) ? min(pow(mod, order), 27) : min(4 * order, 20), out = [], c = middle(q), w = q.hi[0] - q.lo[0], h = q.hi[1] - q.lo[1];
        let row = [1];
        for (let r = 0; r < rows; r++) {
            row.forEach((v, k) => { if (v % mod && out.length < most) out.push({ c, s: [1 / rows, 1 / rows, larger(1 / rows, 0.2)], m: ID, at: [c[0] + (k - r / 2) * w / rows, q.hi[1] - (r + 0.5) * h / rows, 0], up: -1, ink: mod > 2 ? v % mod - 1 : 0 }); });
            row = [1, ...row.slice(1).map((v, k) => (v + row[k]) % mod), 1];
        }
        return out;
    } },
    // numbers in base three: out goes every place where both digits are 1, or in a line, where one is
    carpet: { make(q, order, most) {
        const n = pow(3, min(order, 3)), out = [], c = middle(q), w = q.hi[0] - q.lo[0], h = q.hi[1] - q.lo[1];
        for (let y = 0; y < n; y++) for (let x = 0; x < n; x++) { let a = x, b = y, ok = true; while (a || b) { if (a % 3 === 1 && b % 3 === 1) ok = false; a = floor(a / 3); b = floor(b / 3); } if (ok && out.length < most) out.push({ c, s: [1 / n, 1 / n, larger(1 / n, 0.2)], m: ID, at: [q.lo[0] + (x + 0.5) * w / n, q.lo[1] + (y + 0.5) * h / n, 0], up: -1 }); }
        return out;
    } },
    sponge: { make(q, order, most) {
        const n = order > 1 && most >= 400 ? 9 : 3, out = [], c = middle(q), w = q.hi[0] - q.lo[0], h = q.hi[1] - q.lo[1], t = q.hi[2] - q.lo[2], deep = larger(w, 0.01);
        for (let z = 0; z < n; z++) for (let y = 0; y < n; y++) for (let x = 0; x < n; x++) { let a = x, b = y, e = z, ok = true; for (let k = 0; k < 2; k++) { if ((a % 3 === 1) + (b % 3 === 1) + (e % 3 === 1) > 1) ok = false; a = floor(a / 3); b = floor(b / 3); e = floor(e / 3); } if (ok) out.push({ c, s: [1 / n, 1 / n, deep / t / n], m: ID, at: [q.lo[0] + (x + 0.5) * w / n, q.lo[1] + (y + 0.5) * h / n, ((z + 0.5) / n - 0.5) * deep], up: -1 }); }
        return out;
    } },
    cantor: { make(q, order, most) {
        const out = [], c = middle(q), w = q.hi[0] - q.lo[0], h = q.hi[1] - q.lo[1];
        for (let g = 0; g <= order; g++) for (let i = 0; i < 1 << g; i++) { let x = 0; for (let b = 0; b < g; b++) if (i >> b & 1) x += 2 / pow(3, g - b); if (out.length < most) out.push({ c, s: [pow(3, -g), 0.75 / (order + 1), larger(pow(3, -g), 0.15)], m: ID, at: [q.lo[0] + (x + pow(3, -g) / 2) * w, q.lo[1] + (g + 0.5) * h / (order + 1), 0], up: -1 }); }
        return out;
    } },
    // a town on a square grid: the tower at x, z is as high as the greatest number that divides both
    gcd: { make(q, order, most) {
        const n = min(2 * order + 2, 12, floor(sqrt(most))), out = [], c = [(q.lo[0] + q.hi[0]) / 2, q.lo[1], 0], w = q.hi[0] - q.lo[0], t = q.hi[2] - q.lo[2];
        for (let z = 1; z <= n; z++) for (let x = 1; x <= n; x++) { const g = gcd(x, z); out.push({ c, s: [0.86 / n, g / n, 0.86 * w / t / n], m: ID, at: [q.lo[0] + (x - 0.5) * w / n, q.lo[1], (0.5 - (z - 0.5) / n) * w], up: -1, ink: g > 1 ? g - 1 : 0 }); }
        return out;
    } }
};
function unit(v) { const l = hypot(...v) || 1; return v.map((x) => x / l); }
function self(q) { return { c: q.pivot, s: [1, 1, 1], m: ID, at: [q.pivot[0], q.pivot[1], 0], up: -1 }; }
function middle(q) { return [(q.lo[0] + q.hi[0]) / 2, (q.lo[1] + q.hi[1]) / 2, 0]; }
function grown(part) {
    if (!part.rule) return [self(part)];
    const r = part.recipe, k = part.kind, n = larger(1, floor((CAP - skin.f.length) * 0.9 / part.made.f.length / (part.host ? part.host.copies.length : 1)));
    return RULES[part.rule].make(part, clampto(r.order || k.order || 2, 1, 5), n, clampto(r.modulo || k.modulo || MODULO, 2, 7));
}

// ---------- 5. what it is good for ----------
function measure() {
    const sum = {}, lean = { attack: 0, magic: 0, guard: 0 }, colors = {}, sorts = {};
    let weight = 0;
    used = 0;
    for (const k in book.traits) sum[k] = 0;
    for (const q of parts) {
        const n = q.copies.length, all = (f) => q.clones.reduce((s, e) => s + f(e.s), 0) * n, m = { count: n, area: q.made.area * all((e) => e[0] * e[1]), volume: q.made.volume * all((e) => e[0] * e[1] * e[2]), length: q.made.length * all((e) => e[1]) };
        used += q.made.area * n;       // ink is for what you draw: what grows from it is free
        weight += m.volume; lean[book.inks[q.recipe.ink].leans] += m.area; colors[q.recipe.ink] = 1; sorts[q.recipe.kind] = 1;
        for (const k in q.kind.gives || {}) sum[k] += m[q.kind.gives[k][0]] * q.kind.gives[k][1];
    }
    if (parts.length) {
        const ink = lean.attack + lean.magic + lean.guard;
        for (const k in lean) sum[k] += lean[k] / ink * sqrt(used) * 0.6;
        sum.scramble_resistance += lean.guard / ink * sqrt(used) * 0.25; sum.scramble_heal += lean.magic / ink * sqrt(used) * 0.25;
        sum.hp += weight; sum.charm += 0.08 * Object.keys(colors).length + 0.05 * Object.keys(sorts).length;
        for (const k in book.traits) { if (book.traits[k].per === "weight") sum[k] /= 0.35 + weight; sum[k] *= pow(size / 1.7, book.traits[k].size || 0); }
    }
    scores = {};
    for (const k in sum) scores[k] = Math.round(99 * sum[k] / (1 + sum[k]));         // twice as much is never twice as good
    kindof = parts.length ? Object.keys(lean).reduce((a, b) => lean[b] > lean[a] ? b : a) : "";
    if (!nature && parts.length) birth();
    for (const k in scores) outlet(5, "trait", k, scores[k]);
    for (const k in nature || {}) outlet(5, "trait", k, nature[k]);
    outlet(5, "type", kindof || "none");
}
function birth() {                       // its nature comes from the first line drawn, so the same drawing is always the same character
    let h = 2166136261;
    for (const c of JSON.stringify(recipe[0].line)) h = Math.imul(h ^ c.charCodeAt(0), 16777619);
    const roll = (k) => { let t = Math.imul(h ^ k * 0x9E3779B1, 0x85EBCA6B); t ^= t >>> 13; t = Math.imul(t, 0xC2B2AE35); return ((t ^ (t >>> 16)) >>> 0) / 4294967296; };
    nature = { curiosity: 20 + floor(roll(1) * 60), calm: 20 + floor(roll(2) * 60), loyalty: 10 + floor(roll(3) * 40) };
}
function feel(what, by) { if (nature && nature[what] !== undefined) { nature[what] = clampto(nature[what] + (by || 0), 0, 99); outlet(5, "trait", what, nature[what]); } }

// ---------- 6. movement: a kind names a motor, never a clip, so it fits whatever was drawn ----------
const STANCE = 0.6, SWINGUP = 0.42;
let clock = 0, gait = 0, travel = 0, going = 1, pace = 0, touched = -9, last = 0;
function motion() {                      // how does it get about?
    const has = (m) => parts.filter((q) => q.kind.motor === m), legs = has("walk"), wheels = has("roll"), rooted = parts.length && parts[0].kind.rooted;
    const mean = (l) => l.reduce((s, q) => s + q.reach, 0) / (l.length || 1);
    stride = { length: mean(legs), legs: legs.length, speed: 0, way: "still", every: 1 };
    if (!parts.length || rooted && !legs.length && !wheels.length) return outlet(5, "speed", 0);       // give a house legs and it goes
    if (legs.length) { stride.way = "walk"; stride.every = 1.15 * sqrt(larger(stride.length, 0.1)); stride.speed = 2 * stride.length * sin(SWINGUP) / (STANCE * stride.every); }      // as far as a foot moves while it is down
    else if (wheels.length) { stride.way = "roll"; stride.speed = 1.3; }
    else if (has("flap").length || has("spin").some((q) => q.kind.axis === "y")) { stride.way = "fly"; stride.speed = 1; }
    else if (parts.some((q) => q.kind.gives && q.kind.gives.swim)) { stride.way = "swim"; stride.speed = 0.7; }
    outlet(5, "speed", stride.speed);
}
const ID = [1, 0, 0, 0, 1, 0, 0, 0, 1];
function times(a, b) { const m = new Array(9); for (let i = 0; i < 3; i++) for (let j = 0; j < 3; j++) m[i * 3 + j] = a[i * 3] * b[j] + a[i * 3 + 1] * b[3 + j] + a[i * 3 + 2] * b[6 + j]; return m; }
function turned(axis, g) { const c = cos(g), s = sin(g); return axis === "x" ? [1, 0, 0, 0, c, -s, 0, s, c] : axis === "y" ? [c, 0, s, 0, 1, 0, -s, 0, c] : [c, -s, 0, s, c, 0, 0, 0, 1]; }
const apply3 = (m, v) => [m[0] * v[0] + m[1] * v[1] + m[2] * v[2], m[3] * v[0] + m[4] * v[1] + m[5] * v[2], m[6] * v[0] + m[7] * v[1] + m[8] * v[2]];
const MOTORS = {                         // b = the bone: k = how far down the chain, n = bones in the chain. Returns turn, slide and scale
    root: () => null, hold: () => null,
    breathe: (b, q, t) => ({ scale: 1 + q.amp * sin(t * 2), turn: b.k ? ["z", 0.06 * sin(t * 1.7 + b.k + b.at[0] * 3)] : null }),
    pulse: (b, q, t) => ({ scale: 1 + q.amp * larger(0, sin(t * PI * 2 * q.rate)) ** 3 }),
    rattle: (b, q, t) => ({ slide: [0, q.amp * sin(t * 41) * (0.4 + pace), 0] }),
    wave: (b, q, t) => ({ slide: [0, 0, q.amp * sin(t * 1.4 - b.at[0] * 1.7 - b.at[1] * 1.1)] }),
    look: (b, q, t) => ({ turn: ["y", q.amp * sin(t * 0.7) * sin(t * 0.31 + 1) * (1 - 0.7 * min(abs(heed) * 3, 1)) + heed], then: ["z", 0.3 * q.amp * sin(t * 1.1)] }),
    swing: (b, q, t) => ({ turn: ["z", (b.k ? 0.35 : 1) * q.amp * sin((pace > 0.05 && stride.legs ? gait * 2 * PI : t * 2.2) + (b.side > 0 ? 0 : PI)) * (b.k ? 1 : 0.6 + 0.4 * pace)] }),
    sway: (b, q, t) => ({ turn: [q.axis, q.amp * (0.5 + b.k / b.n) * sin(t * 1.9 - b.k * 0.75 + b.part + b.i * 0.9)] }),
    ripple: (b, q, t) => ({ turn: [q.axis, q.amp * (b.k ? 1 : 0.4) * sin(t * 3 - b.k * 1.1 + b.part + b.i * 0.9) * (q.axis === "z" ? 1 : b.side)] }),
    grip: (b, q, t) => b.k ? { turn: ["y", q.amp * (0.5 + 0.5 * sin(t * 1.3)) * (b.to[0] < 0 ? 1 : -1)], then: ["x", q.amp * (0.5 + 0.5 * sin(t * 1.3)) * (b.to[1] < 0 ? -1 : 1) * abs(b.to[1])] } : null,
    flap: (b, q, t) => ({ turn: ["x", -b.side * q.amp * (b.k ? 0.45 : 1) * sin(t * 5.2 - b.k * 0.9)] }),
    spin: (b, q, t) => ({ turn: [q.axis, t * 2 * PI * q.rate * (q.axis === "z" ? -1 : 1)] }),
    roll: (b, q) => ({ turn: ["z", -travel / larger(q.reach, 0.05)] }),
    pump: (b, q, t) => { const s = q.amp * (0.5 + 0.5 * sin(t * 2 * PI * q.rate + b.part)) * larger(b.len, 0.2); return { slide: b.to.map((v) => v * s) }; },
    hinge: (b, q, t) => { const s = larger(ease3(clampto(1.4 * sin(t * 0.8 + b.part) - 0.4, 0, 1)), 1 - min(abs(t - touched - 0.8), 1)); return { turn: [q.axis, -q.amp * s * (q.axis === "y" ? (b.to[0] < 0 ? -1 : 1) : 1)] }; },
    touch: (b, q, t) => ({ turn: ["x", q.amp * larger(0, 1 - (t - touched - 0.08 * b.part % 0.6) * 4) * (t - touched - 0.08 * b.part % 0.6 > 0)] }),
    pluck: (b, q, t) => { const s = t - touched - 0.06 * (b.part % 6), a = s > 0 ? exp(-s * 2.2) : 0, here = (g) => sin(PI * g / b.n); return { slide: [0, 0, q.amp * a * sin(s * 46) * (here(b.k + 0.5) - (b.k ? here(b.k - 0.5) : 0))] }; },
    walk: (b, q) => {                    // while a foot is down it moves back at an even speed, then it is lifted and swings forward
        const g = gait + q.turn + (b.side < 0 ? 0.5 : 0), u = g - floor(g), down = u < STANCE, s = down ? 0 : (u - STANCE) / (1 - STANCE), hip = (down ? SWINGUP * (1 - 2 * u / STANCE) : mix(-SWINGUP, SWINGUP, ease3(s))) * pace, knee = 0.95 * sin(PI * s) * (down ? 0 : 1) * pace;
        return { turn: ["z", b.k === 0 ? hip + knee * 0.35 : b.k === 1 ? -knee : knee * 0.5] };
    }
};
function pose(still) {
    const V = skin.v, out = new Float32Array(V.length * 3);
    for (const b of bones) {
        const q = b.part < 0 ? null : parts[b.part], set = q && { amp: q.kind.amp || 0.1, axis: q.axis || q.kind.axis || "z", rate: q.kind.rate || 1, reach: q.reach, turn: q.turn };
        const m = still || !q ? null : (MOTORS[b.motor] || MOTORS.hold)(b, set, clock), up = b.parent < 0 ? null : bones[b.parent];
        const base = up ? up.m : ID, off = up ? [b.at[0] - up.at[0], b.at[1] - up.at[1], b.at[2] - up.at[2]] : b.at, slide = m && m.slide && q.view !== "side" && /wave|pluck/.test(b.motor) ? apply3(VIEWS[q.view], m.slide) : m && m.slide;
        const p = apply3(base, slide ? [off[0] + slide[0], off[1] + slide[1], off[2] + slide[2]] : off);
        b.pos = up ? [up.pos[0] + p[0], up.pos[1] + p[1], up.pos[2] + p[2]] : p;
        b.m = m && m.turn ? times(base, turned(m.turn[0], m.turn[1])) : base;
        if (m && m.then) b.m = times(b.m, turned(m.then[0], m.then[1]));
        b.scale = m && m.scale || 1;
    }
    let low = 1e9;
    for (let i = 0; i < V.length; i++) {
        const b = bones[skin.bone[i]], v = V[i], x = (v[0] - b.at[0]) * b.scale, y = (v[1] - b.at[1]) * b.scale, z = (v[2] - b.at[2]) * b.scale, m = b.m;
        out[i * 3] = b.pos[0] + m[0] * x + m[1] * y + m[2] * z; out[i * 3 + 1] = b.pos[1] + m[3] * x + m[4] * y + m[5] * z; out[i * 3 + 2] = b.pos[2] + m[6] * x + m[7] * y + m[8] * z;
        if (!(b.part >= 0 && parts[b.part].kind.sunk)) low = min(low, out[i * 3 + 1]);
    }
    return { out, low: low < 1e9 ? low : 0 };
}

// ---------- 7. triangles for jit.gl.mesh, in the layout of the scene meshes: position 3, texture 2, normal 3, baked light 4 ----------
let tagged = 1, rip = 0, mesh = null, swatches = null, room = 0, geo = null, put = 0, posed = null, lifted = 0, still = false, tileis = 1;
function swatch(cell, u, v) { const pad = 0.1; return [(cell % 4 + pad + u * (1 - 2 * pad)) / 4, 1 - (floor(cell / 4) + pad + (1 - v) * (1 - 2 * pad)) / 4]; }
function corner(x, y, z, uv, nx, ny, nz, light) {
    const o = put++ * 12, l = hypot(nx, ny, nz) || 1;
    geo[o] = x; geo[o + 1] = y; geo[o + 2] = z; geo[o + 3] = uv[0] + rip; geo[o + 4] = uv[1]; geo[o + 5] = nx / l * tagged; geo[o + 6] = ny / l * tagged; geo[o + 7] = nz / l * tagged;     // 1 + its number, for the outlines of the credits
    geo[o + 8] = geo[o + 9] = geo[o + 10] = light; geo[o + 11] = 0;
}
function begin(tris) {
    const need = tris * 3;
    if (need > room || !mesh || need < room / 4 && room > 6144) { room = larger(768, (floor(need / 768) + 1) * 768); geo = new Float32Array(room * 12); mesh = new JitterMatrix(12, "float32", room); }
    put = 0;
}
function show() { geo.fill(0, put * 12); mesh.copyarraytomatrix(geo); outlet(0, "jit_matrix", mesh.name); }
// the doodle that is in hand, moved by at, turned by the rows of m and scaled by k
function emit(at, m, k, bare) {
    const P = posed.out, N = new Float32Array(P.length), all = skin.f.length > CAP ? skin.f.slice(0, CAP) : skin.f;
    for (let i = 0; i < P.length; i += 3) { const x = P[i] * k, y = P[i + 1] * k, z = P[i + 2] * k; P[i] = at[0] + m[0] * x + m[1] * y + m[2] * z; P[i + 1] = at[1] + m[3] * x + m[4] * y + m[5] * z; P[i + 2] = at[2] + m[6] * x + m[7] * y + m[8] * z; }
    const flat = all.map((f) => { const a = f[0] * 3, b = f[1] * 3, c = f[2] * 3, ux = P[b] - P[a], uy = P[b + 1] - P[a + 1], uz = P[b + 2] - P[a + 2], vx = P[c] - P[a], vy = P[c + 1] - P[a + 1], vz = P[c + 2] - P[a + 2]; return [uy * vz - uz * vy, uz * vx - ux * vz, ux * vy - uy * vx]; });
    all.forEach((f, t) => { for (const i of f) for (let j = 0; j < 3; j++) N[i * 3 + j] += flat[t][j]; });
    all.forEach((f, t) => {
        const how = skin.flat[t], light = how & 2 ? 0.45 : how & 4 && t % 2 ? 0.35 : bare;       // wheels are streaked, to show them turning
        for (const i of f) { const j = i * 3; if (how & 1) corner(P[j], P[j + 1], P[j + 2], skin.uv[i], flat[t][0], flat[t][1], flat[t][2], light); else corner(P[j], P[j + 1], P[j + 2], skin.uv[i], N[j], N[j + 1], N[j + 2], light); }
    });
}
const hover = () => stride.way === "fly" ? 0.5 + 0.12 * sin(clock * 5.2) : stride.way === "swim" ? 0.5 + 0.08 * sin(clock * 1.4) : 0;
function brush(at, m, k) {               // the line being drawn, just in front of everything
    const every = larger(1, stroke.length / INKLINE), uv = swatch(inkno, 0.5, 0.5), w = 0.022, z = 0.9, near = (FAR - z) / FAR;
    for (let i = every; i < stroke.length; i += every) {
        const a = stroke[floor(i - every)], b = stroke[floor(i)], l = gap(a, b) || 1, x = -(b[1] - a[1]) / l * w, y = (b[0] - a[0]) / l * w, c = m === ID ? near : 1 - z * k / HANG;
        const q = [[a[0] * c + x, a[1] * c + y], [b[0] * c + x, b[1] * c + y], [b[0] * c - x, b[1] * c - y], [a[0] * c - x, a[1] * c - y]].map((e) => apply3(m, [e[0] * k, e[1] * k, z * k]));
        for (const j of [0, 1, 2, 0, 2, 3]) corner(at[0] + q[j][0], at[1] + q[j][1], at[2] + q[j][2], uv, m[2], m[5], m[8], 0.4);
    }
}
const DASHES = 14;
function guide(at, m, k) {               // from the front and from above: the middle, where left meets right
    if (facing === "side") return;
    if (facing === "quarter") { seam(at, m, k); return; }
    const uv = swatch(8, 0.5, 0.5), w = 0.018, z = 0.88, c = m === ID ? (FAR - z) / FAR : 1 - z * k / HANG, long = facing === "top" ? SHEET * W / H : SHEET;
    for (let i = 0; i < DASHES; i++) {
        const a = ((i + 0.25) / DASHES - 0.5) * long * c, b = a + long * c / DASHES / 2, q = (facing === "top" ? [[a, w], [a, -w], [b, -w], [b, w]] : [[-w, a], [w, a], [w, b], [-w, b]]).map((e) => apply3(m, [e[0] * k, e[1] * k, z * k]));
        for (const j of [0, 1, 2, 0, 2, 3]) corner(at[0] + q[j][0], at[1] + q[j][1], at[2] + q[j][2], uv, m[2], m[5], m[8], 0.4);
    }
}
const SEAM = 220;
let seamed = null;
function seam(at, m, k) {                // from three quarters the middle runs over the body, so it is drawn there
    if (!seamed || seamed.of !== skin) {
        const out = [], z0 = 0.003, all = skin.f.length;
        for (let i = 0; i < all && out.length < 4000; i++) {
            const t = skin.f[i].map((j) => skin.v[j]), hit = [];
            for (let j = 0; j < 3; j++) { const a = t[j], b = t[(j + 1) % 3]; if (a[2] < z0 !== b[2] < z0) { const u = (z0 - a[2]) / (b[2] - a[2]); hit.push([mix(a[0], b[0], u), mix(a[1], b[1], u), 0]); } }
            if (hit.length < 2) continue;
            const p = t.map((v) => onsheet("quarter", v)); if ((p[1][0] - p[0][0]) * (p[2][1] - p[0][1]) - (p[1][1] - p[0][1]) * (p[2][0] - p[0][0]) > 0) out.push(hit.map((v) => onsheet("quarter", v)));
        }
        seamed = { of: skin, lines: out.length > SEAM ? out.filter((q, i) => i % Math.ceil(out.length / SEAM) === 0) : out };
    }
    const uv = swatch(8, 0.5, 0.5), w = 0.014, z = 0.88, c = m === ID ? (FAR - z) / FAR : 1 - z * k / HANG;
    for (const [a, b] of seamed.lines) {
        const l = gap(a, b) || 1, x = -(b[1] - a[1]) / l * w, y = (b[0] - a[0]) / l * w, q = [[a[0] * c + x, a[1] * c + y], [b[0] * c + x, b[1] * c + y], [b[0] * c - x, b[1] * c - y], [a[0] * c - x, a[1] * c - y]].map((e) => apply3(m, [e[0] * k, e[1] * k, z * k]));
        for (const j of [0, 1, 2, 0, 2, 3]) corner(at[0] + q[j][0], at[1] + q[j][1], at[2] + q[j][2], uv, m[2], m[5], m[8], 0.4);
    }
}
function flattened() {                   // turned to be drawn on, and pressed flat: the lens would make what is near you too big for your line
    if (facing === "side") return { m: ID, z: 0 };
    const t = across(VIEWS[facing]);
    let lo = 1e9, hi = -1e9;
    for (const v of skin.v) { const z = apply3(t, v)[2]; lo = min(lo, z); hi = larger(hi, z); }
    if (hi < lo) return { m: t, z: 0 };
    const f = min(1, 1.2 / (hi - lo || 1));
    return { m: [...t.slice(0, 6), t[6] * f, t[7] * f, t[8] * f], z: -(lo + hi) / 2 * f };
}
function build() {                       // by itself, in its own patch: on a floor of tiles
    still = drawing; posed = pose(still);
    const up = drawing ? 0 : hover() - posed.low, floors = flooring && !drawing;
    begin(min(skin.f.length, CAP) + (floors ? 2 * 14 * 10 + 24 : 0) + 2 * min(stroke.length, INKLINE) + 2 * SEAM);
    lifted = up;
    const flat = drawing ? flattened() : { m: ID, z: 0 };
    rip = drawing ? 0 : Math.round(torn * 64); emit([0, up, flat.z], flat.m, 1, 0); rip = 0;
    if (floors) {                        // a tile is 1 metre, or 10, or 0.1; the post beside it is as tall as you
        const metre = tall / size, wide = larger(...skin.v.map((v) => abs(v[0])), 0.5) * 2;
        let tile = metre; tileis = 1;
        while (tile < wide / 14) { tile *= 10; tileis *= 10; } while (tile > wide * 1.2) { tile /= 10; tileis /= 10; }
        const x0 = -7 * tile - (travel % tile), A = swatch(15, 0, 0), B = swatch(15, 1, 0), C = swatch(15, 1, 1), D = swatch(15, 0, 1);
        for (let i = 0; i < 14; i++) for (let j = 0; j < 10; j++) {
            const x = x0 + i * tile, z = (j - 5) * tile, e = tile;
            corner(x, 0, z + e, A, 0, 1, 0, 0); corner(x + e, 0, z + e, B, 0, 1, 0, 0); corner(x + e, 0, z, C, 0, 1, 0, 0);
            corner(x, 0, z + e, A, 0, 1, 0, 0); corner(x + e, 0, z, C, 0, 1, 0, 0); corner(x, 0, z, D, 0, 1, 0, 0);
        }
        const h = 1.7 * metre, px = wide / 2 + 0.35 * metre + 0.1 * tall;
        if (size > 0.25) for (const [y0, y1, w, c] of [[0, 0.82, 0.13, 6], [0.84, 1, 0.075, 12]]) for (let g = 0; g < 4; g++) {
            const a = g * PI / 2 + PI / 4, b = a + PI / 2, n = [sin(a + PI / 4), 0, cos(a + PI / 4)], q = (e, y) => [px + sin(e) * w * h, y * h, cos(e) * w * h], uv = swatch(c, 0.5, 0.5);
            for (const v of [q(a, y0), q(b, y0), q(b, y1), q(a, y0), q(b, y1), q(a, y1)]) corner(...v, uv, ...n, 0.1);
        }
    }
    if (drawing) guide([0, 0, 0], ID, 1);
    brush([0, 0, 0], ID, 1);
    show();
}
function paint() {                       // sixteen swatches of crayon. ARGB, marked like the pages of psx_bake.py so the shader finds which way up it is
    const b = new Uint8Array(PAGE * PAGE * 4), put4 = (x, y, r, g, l) => { const o = (y * PAGE + x) * 4; b[o] = 255; b[o + 1] = clampto(r, 0, 255); b[o + 2] = clampto(g, 0, 255); b[o + 3] = clampto(l, 0, 255); };
    const noise = (x, y) => { const s = sin(x * 12.9898 + y * 78.233) * 43758.5453; return s - floor(s); };
    for (let y = 0; y < PAGE; y++) for (let x = 0; x < PAGE; x++) {
        const c = floor(x / 32) + 4 * floor(y / 32), u = x % 32, v = y % 32, g = 0.86 + 0.12 * noise((x + y) >> 1, (x - y + 128) >> 3) + 0.08 * noise(x, y);
        if (c < 14) { const i = book.inks[c] || book.inks[0]; put4(x, y, i.rgb[0] * g, i.rgb[1] * g, i.rgb[2] * g); }
        else if (c === 14) { const d = hypot(u - 18, v - 15.5), s = hypot(u - 20, v - 12); if (s < 2) put4(x, y, 255, 255, 255); else if (d < 7) put4(x, y, 24, 20, 32); else put4(x, y, 244, 240, 226); }
        else { const e = u < 5 || v > 26 ? 0.86 : 1; put4(x, y, 196 * g * e, 188 * g * e, 172 * g * e); }
    }
    put4(0, 0, 255, 0, 255); put4(0, PAGE - 1, 0, 255, 0);
    if (!swatches) swatches = new JitterMatrix(4, "char", PAGE, PAGE);
    swatches.copyarraytomatrix(b); outlet(1, "jit_matrix", swatches.name); outlet(3, "param", "own", 1);
}

// ---------- 8. drawing ----------
let recipe = [], stroke = [], drawing = 1, chosen = "creature.body", facing = "side", formed = "auto", paired = "auto", growing = "auto", orders = 0, moduli = 0, inkno = 5, name = "", maker = "";
let W = 1280, H = 720, yaw = 0.5, pitch = 0.22, zoom = 1, held = null, flooring = 1, lighting = 1, frames = 0;
function open() {
    if (book) return true;
    const got = readjson("anatomy.json");
    if (!got) { say("anatomy.json is missing or damaged: put it next to the patch"); return false; }
    book = got; KINDS = {};
    for (const a in book.anatomies) for (const k in book.anatomies[a]) KINDS[a + "." + k] = book.anatomies[a][k];
    assemble(); paint(); readmine();
    return true;
}
function say(s) { outlet(4, "set", s); }
function readjson(file) {
    const f = new File(file, "read");
    let text = "";
    if (!f.isopen) return null;
    while (f.position < f.eof) { const part = f.readstring(16384); if (!part) break; text += part; }
    f.close();
    try { return JSON.parse(text); } catch (e) { return null; }
}
function shapeof(line) {                 // closed, or a rod?
    const p = [];
    for (let i = 0; i < line.length; i += 2) p.push([line[i] / 100, line[i + 1] / 100]);
    let long = 0;
    for (let i = 1; i < p.length; i++) long += gap(p[i], p[i - 1]);
    if (long < 0.15 || p.length < 3) return null;
    if (gap(p[0], p[p.length - 1]) > 0.3 * long) return { wire: along(p, false, clampto(Math.round(long / 0.16), 4, 10)), width: 0.07 };
    const o = outline(p);
    return o && { p: o.p, sharp: o.sharp };
}
function add(entry) {
    entry.shape = shapeof(entry.line);
    if (!entry.shape) return false;
    recipe.push(entry);
    return true;
}
function ended() {                       // the hand is lifted
    let long = 0;
    for (let i = 1; i < stroke.length; i++) long += gap(stroke[i], stroke[i - 1]);
    const line = long > 0.15 ? along(stroke, false, clampto(Math.round(long / 0.06), 8, 72)).flat().map((v) => Math.round(v * 100)) : null;
    stroke = [];
    if (!line) return;
    const entry = { kind: chosen, ink: inkno, line };
    if (growing !== "auto") entry.grow = growing;
    if (facing !== "side") entry.view = facing;
    if (orders) entry.order = orders;
    if (moduli) entry.modulo = moduli;
    if (formed !== "auto") entry.form = formed;
    if (paired !== "auto") entry.pair = paired;
    if (!add(entry)) { say("That line is too small or too tangled: try again"); return; }
    try { assemble(); } catch (e) { recipe.pop(); assemble(); post("psx.doodle: could not build that part: " + e + "\n"); say("Could not make a solid of that line: try again"); return; }
    if (used > book.budget) { recipe.pop(); assemble(); say("Not enough ink left for that"); return; }
    gone = []; if (maker === "AI") maker = "";
    if (skin.f.length > CAP) say("More than " + CAP + " triangles: some are left out"); else say(told());
}
const SAYS = { side: "", front: ", from the front", top: ", from above", quarter: ", from three quarters" };
function from(v) { if (Object.keys(VIEWS).includes(v)) { if (stroke.length) ended(); if (v === "quarter" && !parts.length) { say("Three quarters is for adding to something: draw a body first"); return; } facing = v; if (drawing) say("Draw: " + chosen.replace(".", " ") + (SAYS[v] || ", from the side")); } }
function told() {
    const q = parts[parts.length - 1];
    if (!q) return "Draw a body";
    return q.recipe.kind.replace(".", " ") + (q.copies.length > 1 ? " x " + q.copies.length : "") + (q.host ? " on " + q.host.recipe.kind.split(".")[1] : "") + (SAYS[q.recipe.view] || "") + ". " + skin.f.length + " triangles, " + (bones.length - 1) + " bones, ink " + used.toFixed(1) + " of " + book.budget;
}
const onpaper = (x, y) => { const k = SHEET / H; return [(x - W / 2) * k, (H / 2 - y) * k]; };
// The picture fills the window, whatever its size: the mouse is counted in the window, so it has to be told.
let windowed = [0, 0];
function framed(w, h) { if (w > 0 && h > 0) { W = 4 * w; H = 4 * h; } }          // psx.screen.js: the picture has another shape
function cards(v) { if (v && duet) duet.idle = 0; }          // psx.screen.js: they are shown again, so show one
function windowsize(w, h) { if (w > 0 && h > 0) windowed = [w, h]; }
function mouse(x, y, down) {
    if (!book || inscene && !easeled) return;
    if (down && !stroke.length && !held) outlet(12, "getsize");
    if (windowed[0]) { x *= W / windowed[0]; y *= H / windowed[1]; }
    if (drawing) {
        if (down) { const p = onpaper(x, y), q = stroke[stroke.length - 1]; if (!q || gap(p, q) > 0.012) stroke.push(p); }
        else if (stroke.length) ended();
        return;
    }
    if (down && held) { yaw -= (x - held[0]) * 0.008; pitch = clampto(pitch + (y - held[1]) * 0.006, -0.1, 1.3); }
    held = down ? [x, y] : null;
}
function mousewheel(...a) { if (a.length && !drawing) zoom = clampto(zoom * exp(-clampto(a[a.length - 1], -5, 5) * 0.08), 0.4, 3); }
function viewsize(w, h) { if (w > 0 && h > 0) { W = w; H = h; } }
function draw(v) { if (stroke.length) ended(); drawing = v ? 1 : 0; held = null; if (v) say("Draw: " + chosen.replace(".", " ")); }
function kind(k) { if (open() && KINDS[k]) { if (k !== chosen && flipped) { flipped = false; paired = "auto"; } chosen = k; say("Draw: " + k.replace(".", " ") + ". Close the line for a solid, leave it open for a rod"); } else if (book) post("psx.doodle: no kind called " + k + ". There are: " + Object.keys(KINDS).join(", ") + "\n"); }
function anatomy(a, k) { kind(a + "." + k); }
function form(f) { formed = f; }
function grow(how, order) { growing = how === "auto" || how === "none" || RULES[how] ? how : "auto"; orders = order > 0 ? clampto(floor(order), 1, 5) : 0; }
function order(v) { orders = v > 0 ? clampto(floor(v), 1, 5) : 0; }
function modulo(v) { moduli = v > 1 ? clampto(floor(v), 2, 7) : 0; }
function ink(v) { inkno = clampto(floor(v), 0, 13); }
function ground(v) { flooring = v ? 1 : 0; }
let flipped = false;                     // T: only for the part you draw with now. The next one has its own habit again
const twinsnow = () => (paired === "auto" ? KINDS[chosen].pair : paired) ? "pair" : "single";
function twins() { if (!open()) return; paired = twinsnow() === "pair" ? 0 : 1; flipped = true; say("Draw: " + chosen.replace(".", " ") + (paired ? ", with a twin on the other side" : ", just the one")); }
function pair(v) { flipped = false; paired = v === "auto" ? "auto" : v ? 1 : 0; }
function anotherink(by) { if (!open()) return; ink((inkno + by + 14) % 14); say("Ink: " + book.inks[inkno].name); }
function anothershape(by) { const l = ["auto", ...Object.keys(book.forms)]; form(l[(larger(l.indexOf(formed), 0) + by + l.length) % l.length]); say("Shape: " + shapenow()); }
function anothergrowth(by) { const l = ["auto", "none", ...Object.keys(RULES)]; grow(l[(larger(l.indexOf(growing), 0) + by + l.length) % l.length], orders); say("Growth: " + growthnow()); }
const shapenow = () => formed === "auto" ? "auto (" + KINDS[chosen].form + ")" : formed, growthnow = () => growing === "auto" ? "auto (" + (KINDS[chosen].grow || "none") + ")" : growing;
function anotherpart(by) { const l = Object.keys(KINDS); kind(l[(l.indexOf(chosen) + by + l.length) % l.length]); }
function family(by) { const l = Object.keys(book.anatomies), a = l[(l.indexOf(chosen.split(".")[0]) + by + l.length) % l.length]; kind(a + "." + Object.keys(book.anatomies[a])[0]); }
function undo() { if (recipe.length) { gone.push(recipe.pop()); if (!recipe.length) { nature = null; if (facing === "quarter") facing = "side"; } assemble(); say(told()); } }
function redo() { if (gone.length) { recipe.push(gone.pop()); assemble(); say(told()); } else say("Nothing to bring back"); }
function clear() { recipe = []; gone = []; nature = null; name = maker = ""; size = 1.7; stroke = []; facing = "side"; if (open()) assemble(); travel = torn = 0; picked = null; say("Draw a body"); }
function go(v) { going = v ? 1 : 0; }
function touch(b) {                      // it answers with a sound of its own, and what can move on it does
    if (inscene && !b) { const q = nearest(); if (q && q.pos) withdoodle(q, () => touch(q)); return; }
    touched = clock; for (const q of parts) if (/pluck|touch|hinge/.test(q.kind.motor)) outlet(5, "touch", q.recipe.kind, q.made.length);
    cry(b);
    if (b) { if (was - (b.petted || 0) > 6000) { b.petted = was; closer(b.s, 0.015); } overheard(b); }
}
function ofsize(v) { size = clampto(+v || 1.7, 0.1, 60); }
const LADDER = [0.15, 0.4, 0.9, 1.7, 3, 5, 9, 16, 28, 45];
function step(by) { const at = LADDER.reduce((m, v, i) => abs(v - size) < abs(LADDER[m] - size) ? i : m, 0); ofsize(LADDER[clampto(at + by, 0, LADDER.length - 1)]); measure(); say(size + " m tall"); }
function detail(v) { sidesn = clampto(floor(v), 2, 5); if (book) assemble(); }
function fork(v) { forkn = clampto(v, 1, 4); if (book) assemble(); }
function light(v) { lighting = v ? 1 : 0; }
function report() { if (open()) post("psx.doodle: " + told() + "; " + Object.keys(scores).map((k) => k + " " + scores[k]).join(", ") + "; " + stride.way + " " + stride.speed.toFixed(2) + "\n"); }
function metres(v) { ofsize(v); if (book) measure(); }
function anything() {}
function pack() { return { doodle: 1, name, ...(maker ? { by: maker } : {}), size, nature, parts: recipe.map((r) => { const q = { kind: r.kind, ink: r.ink, line: r.line }; for (const k of ["view", "form", "grow", "order", "modulo"]) if (r[k]) q[k] = r[k]; if (r.pair !== undefined) q.pair = r.pair; return q; }) }; }
function unpack(d) {
    if (!d || !Array.isArray(d.parts) || !open()) return false;
    recipe = []; gone = []; travel = torn = 0; picked = null; facing = "side"; name = String(d.name || ""); maker = String(d.by || "").slice(0, 60); ofsize(d.size); nature = d.nature ? { curiosity: +d.nature.curiosity || 0, calm: +d.nature.calm || 0, loyalty: +d.nature.loyalty || 0 } : null;
    for (const q of d.parts.slice(0, 64)) if (KINDS[q.kind] && Array.isArray(q.line) && q.line.length <= 400 && q.line.every(Number.isFinite)) {
        const e = { kind: q.kind, ink: clampto(floor(+q.ink || 0), 0, 13), line: q.line.map((v) => clampto(v, -900, 900)) };
        if (q.view !== "side" && Object.keys(VIEWS).includes(q.view)) e.view = q.view;
        if (book.forms[q.form]) e.form = q.form;
        if (q.grow === "none" || RULES[q.grow]) e.grow = q.grow;
        if (q.order > 0) e.order = clampto(floor(q.order), 1, 5);
        if (q.modulo > 1) e.modulo = clampto(floor(q.modulo), 2, 7);
        if (q.pair !== undefined) e.pair = q.pair ? 1 : 0;
        add(e);
    }
    assemble(); say((name ? name + ": " : "") + told());
    return true;
}
function load(n) { if (open() && !unpack(found(n))) say("There is no doodle called " + n); }
function savefile(n) {                   // a file for this one alone
    if (!recipe.length && herd.length) { const b = nearest(), own = b.s.name; keep(sheet); inhand(b.s); savefile(n); name = own; keep(b.s); inhand(sheet); return; }
    if (!n) n = name;
    if (!n || !recipe.length) { say("savefile needs a name, and something drawn"); return; }
    name = tidy(n);
    const text = JSON.stringify(pack());
    if (!write("doodle_" + name + ".json", text)) { say("Could not write doodle_" + name + ".json"); return; }
    if (!saved.includes(name)) saved.push(name);
    say("Saved as doodle_" + name + ".json, " + text.length + " bytes");
}
function folder() { try { return String(this.patcher.filepath || "").replace(/[^\/\\]*$/, ""); } catch (e) { return ""; } }
function write(file, text) {
    const f = new File(folder() + file, "write", "TEXT");
    if (!f.isopen) return false;
    f.eof = 0;
    for (let i = 0; i < text.length; i += 16000) f.writestring(text.slice(i, i + 16000));
    f.close(); return true;
}

// ---------- your own: everything drawn in the air is kept in one file beside the patch ----------
const MINE = "my_doodles.json", SPARE = "my_doodles_backup.json";
let mine = [], listed = -1, sure = "";
const tidy = (n) => String(n).trim().replace(/\s+/g, "_").replace(/[^\w-]/g, "").slice(0, 40);
const found = (n) => mine.find((d) => d.name === n) || readjson("doodle_" + n + ".json");
function readmine() {                    // fresh from the disk each time: another patch may have added to it
    const get = (f) => readjson(folder() + f), good = (d) => d && Array.isArray(d.doodles), d = get(MINE), e = good(d) ? d : get(SPARE);
    if (good(e)) { mine = e.doodles.filter((q) => q && q.name && Array.isArray(q.parts)); others = e.ready_made && typeof e.ready_made === "object" && !Array.isArray(e.ready_made) ? e.ready_made : {}; }
    outlet(10, "clear"); for (const q of mine) outlet(10, "append", q.name);
}
let others = {};                         // what the ready-made ones remember, by name
function writemine() {                   // the one before stays as the backup, unless it was damaged
    const lines = (l) => l.length ? "\n" + l.join(",\n") + "\n" : "", text = (l, o) => '{"about": "Doodles drawn in the overworld, for psx.doodle.js. One on each line. ready_made: what the others remember.", "doodles": [' + lines(l.map((q) => JSON.stringify(q))) + '], "ready_made": {' + lines(Object.keys(o || {}).map((k) => JSON.stringify(k) + ": " + JSON.stringify(o[k]))) + "}}\n", old = readjson(folder() + MINE);
    if (old && Array.isArray(old.doodles)) write(SPARE, text(old.doodles, old.ready_made));
    const ok = write(MINE, text(mine, others));
    outlet(10, "clear"); for (const q of mine) outlet(10, "append", q.name);
    return ok;
}
function newname(want, but) {            // one that is free
    const taken = (n) => n !== but && (mine.some((d) => d.name === n) || (book.called || []).includes(n) || saved.includes(n));
    let n = want, i = 2;
    while (taken(n)) n = want + "_" + i++;
    return n;
}
function remember() {                    // the doodle in hand
    readmine();
    const ink = {}, sort = {};
    for (const q of parts) { ink[q.recipe.ink] = (ink[q.recipe.ink] || 0) + q.made.area; const a = q.recipe.kind.split(".")[0]; sort[a] = (sort[a] || 0) + q.made.area; }
    const most = (o) => Object.keys(o).reduce((a, b) => o[b] > o[a] ? b : a);
    name = newname(book.inks[most(ink)].name + "_" + most(sort));
    const d = new Date(), two = (v) => String(v).padStart(2, "0");
    mine.push({ ...pack(), drawn: d.getFullYear() + "-" + two(d.getMonth() + 1) + "-" + two(d.getDate()) });
    return writemine();
}
function resized(s) {                    // one of yours keeps the size you give it
    if (s.maker || !mine.some((d) => d.name === s.name)) return;
    readmine(); const d = mine.find((q) => q.name === s.name);
    if (d) { d.size = s.size; writemine(); }
}
function rename(...n) {                  // the one chosen in the list, or else the nearest
    if (!open()) return;
    readmine();
    const b = listed < 0 && herd.length ? nearest() : null, was8 = b ? (b.s.maker ? "" : b.s.name) : (mine[listed] || {}).name, d = mine.find((q) => q.name === was8), want = tidy(n.join(" "));
    if (!d || !want) { say(want ? "Only doodles of your own can be renamed" : "rename needs a name"); return; }
    d.name = newname(want, was8);
    for (const q of [...mine, ...Object.values(others), ...herd.map((h) => h.s)]) if (q.friends && was8 in q.friends && was8 !== d.name) { q.friends[d.name] = q.friends[was8]; delete q.friends[was8]; }
    for (const q of herd) if (!q.s.maker && q.s.name === was8) { q.s.name = d.name; q.card = null; }
    say(writemine() ? was8 + " is now called " + d.name : "Could not write " + MINE); if (listed >= 0) showlist();
}
function forget() {                      // twice, to be sure. One that is out stays out, but is no longer kept
    const d = mine[listed];
    if (!d) { say("Open the list with L and choose the one to forget"); return; }
    if (sure !== d.name) { sure = d.name; say("Press again to forget " + d.name + " for good"); showlist(); return; }
    readmine(); mine = mine.filter((q) => q.name !== d.name); sure = "";
    say(writemine() ? d.name + " is forgotten" : "Could not write " + MINE);
    listed = mine.length ? min(listed, mine.length - 1) : -1; showlist();
}
function sketches(v) {                     // the list on the screen: open, or closed again
    if (!open() || easeled) return;
    if (v === undefined ? listed >= 0 : !v) { listed = -1; sure = ""; showlist(); say(""); return; }
    readmine();
    if (!mine.length) { say("Nothing of your own yet: P draws something"); outlet(9, "sketches", "YOUR DOODLES", "none yet: P draws one", -1); listed = -1; noted = 3; return; }
    listed = mine.length - 1; showlist(); say("Your doodles: comma and full stop choose, Enter calls, Backspace forgets, L closes");
}
let noted = 0;                           // seconds until the empty list goes by itself
function choose(by) { listed = (listed + by + mine.length) % mine.length; sure = ""; showlist(); }
function showlist() {
    noted = 0;
    if (listed < 0) { outlet(9, "sketches", 0); return; }
    const from = clampto(listed - 4, 0, larger(0, mine.length - 9)), rows = mine.slice(from, from + 9);
    outlet(9, "sketches", "YOUR DOODLES  " + (listed + 1) + " of " + mine.length, sure ? "Backspace again = forget for good" : ", . choose  Enter call  Backspace forget  L close", listed - from,
        ...rows.flatMap((d) => { const q = d.parts[0], c = (book.inks[q && q.ink] || book.inks[0]).rgb; return [d.name.replace(/_/g, " "), +(+d.size || 0).toFixed(1) + " m, " + d.parts.length + (d.parts.length > 1 ? " parts" : " part") + (d.drawn ? ", " + d.drawn : ""), ...c.map((v) => v / 255)]; }));
}

// big things move slowly, as a long pendulum does
const tempo = () => clampto(sqrt(1.7 / size), 0.22, 2.2);
// ---------- every frame ----------
function bang() {
    if (!open()) return;
    const now = Date.now(), dt = last ? min((now - last) / 1000, 0.1) : 0;
    last = now; tick(dt);
}
function tick(dt) {
    if (!drawing) {
        pace += ((going && stride.speed ? 1 : 0) - pace) * (1 - exp(-dt / 0.3));
        const t = dt * tempo(); clock += t; gait += t / stride.every * pace; travel += t * stride.speed * pace;
    }
    calm(dt); rehearse(); build(); lens();
    if (frames++ % 60 === 0) { if (lighting) lamps(); outlet(1, "jit_matrix", swatches.name); }
}
let eye = [0, 0, 5], aim = [0, 0, 0];
function lens() {
    if (drawing) { eye = [0, 0, FAR]; aim = [0, 0, 0]; }      // from far away through a long lens, so what you draw lies on what you see
    else {
        let lo = 0, hi = 1, wide = 0.8;
        for (const v of skin.v) { lo = min(lo, v[1]); hi = larger(hi, v[1]); wide = larger(wide, abs(v[0])); }
        const tall = skin.v.length ? hi - lo : 1.5, r = larger(tall * 0.62, wide * 0.8, 0.8) / tan(FOV * PI / 360) * 1.25 / zoom, y = tall * 0.45 + (stride.way === "fly" || stride.way === "swim" ? 0.4 : 0);
        aim = [0, y, 0]; eye = [r * sin(yaw) * cos(pitch), larger(0.15, y + r * sin(pitch)), r * cos(yaw) * cos(pitch)];
    }
    outlet(2, "lens_angle", drawing ? atan2(SHEET / 2, FAR) * 360 / PI : FOV); outlet(2, "position", ...eye); outlet(2, "lookat", ...aim);
}
function lamps() {
    const set = (k, ...v) => outlet(3, "param", k, ...v);
    set("ambient", 0.5, 0.48, 0.56); set("sun_dir", 0.45, 0.8, 0.6); set("sun_color", 0.62, 0.58, 0.48); set("fog_color", 0.62, 0.72, 0.84); set("fog_range", 9, 22); set("fog_amount", drawing ? 0 : 1); set("fog_radial", 1); set("baked", 1);
}

// ---------- 9. in a scene: they come when they are called, and go where you go ----------
// Everything above works on the doodle in hand. In a scene there are several: each is put in hand for its turn.
const HANG = 3, MOSTOF = 6;              // how far in front of you the easel hangs, how many may be out at once
let herd = [], sheet = {}, you = null, place = "", inscene = false, easeled = false, nextcall = 0, answer = null, saved = [], was = 0, serial = 1, showing = false;
function keep(s) { Object.assign(s, { parts, bones, skin, gone, nature, scores, kindof, used, stride, recipe, name, maker, size, tall, mid, foot, low0, clock, gait, travel, pace, touched, posed, torn, picked }); return s; }
function inhand(s) { ({ parts, bones, skin, gone, nature, scores, kindof, used, stride, recipe, name, maker, size, tall, mid, foot, low0, clock, gait, travel, pace, touched, posed, torn, picked } = s); }
function fresh() { facing = "side"; recipe = []; gone = []; nature = null; name = maker = ""; size = 1.7; clock = gait = travel = pace = torn = 0; picked = null; touched = -9; assemble(); }
function withdoodle(b, f) { keep(sheet); inhand(b.s); try { return f(); } finally { keep(b.s); inhand(sheet); } }
const present = () => herd.filter((b) => b.scene === place);
function nearest() { if (ridden) return ridden; return present().reduce((m, b) => !m || away(b) < away(m) ? b : m, null) || herd[0]; }
function away(b) { return b.pos && you ? hypot(b.pos[0] - you.at[0], b.pos[2] - you.at[2]) - b.s.size * 0.3 : 1e9; }
// is there room at x, z for something this big, and how high is the floor? psx.walk.js knows, and answers with tread
function ask(b, x, y, z) {
    const s = b.s.size, r = clampto(b.s.foot * s / b.s.tall * 0.7, 0.15, 1.5);
    answer = null;
    outlet(6, "tread", b.id, x, y, z, r, clampto(s * 0.9, 0.3, 30), larger(0.45, s * 0.22));
    const a = answer || b.heard || { y, free: 1 };
    b.heard = a;
    return a;
}
function tread(id, y, free) { answer = { y, free }; const b = herd.find((q) => q.id === id); if (b) b.heard = answer; }
function call(what) {
    if (!open()) return;
    if (!inscene || !you || !you.walking) { say("Calling one needs a scene, and you on foot: turn on walk first"); return; }
    const list = [...(book.called || []), ...saved, ...mine.map((d) => d.name)], n = what === undefined || what === "" ? list[nextcall++ % larger(list.length, 1)] : String(what), d = found(n);
    if (!d) { say("There is no doodle called " + n); return; }
    keep(sheet); const s = {};
    clock = gait = travel = pace = 0; touched = -9;
    const ok = unpack(d);
    if (ok) { keep(s); remembered(s, diary(s)); }
    inhand(sheet);
    if (ok) arrive(s);
}
function arrive(s) {
    const here = present(), tris = here.reduce((n, b) => n + b.s.skin.f.length, 0);
    if (here.length >= MOSTOF || tris + s.skin.f.length > ALL) { const old = here.filter((b) => b !== ridden).reduce((m, b) => !m || b.id < m.id ? b : m, null); if (old) send(old); }
    const b = { id: serial++, s, scene: place, pos: null, yaw: 0, stay: !s.stride.speed, stuck: 0, lean: 0, y: 0, hurry: 1 };
    herd.push(b); settle(b); withdoodle(b, () => { tape(b.s); });      // worked out now, so the key answers at once
    say(answer9 = (s.name || "It") + " is here: " + s.size + " m tall, " + s.skin.f.length + " triangles" + (b.stay ? ". It stays where it is" : ". It comes along"));
}
function settle(b) {                     // a place near you, in front if there is room
    const s = b.s.size, d = 2.2 + s * 1.25, h = atan2(you.fwd[0], you.fwd[2]);
    let got = null;
    b.heard = null;
    for (const k of [1, 1.5, 0.75]) for (const g of [s > 10 ? 0.12 : 0.35, -0.35, 0.8, -0.8, 1.4, -1.4, 2.2, -2.2, PI]) {
        if (got) break;
        const x = you.at[0] + sin(h + g) * d * k, z = you.at[2] + cos(h + g) * d * k, a = ask(b, x, you.at[1] - 1.2, z);
        if (a.free && !present().some((o) => o !== b && o.pos && hypot(o.pos[0] - x, o.pos[2] - z) < (o.s.size + s) * 0.3)) got = [x, a.y, z];
    }
    if (!got) { const x = you.at[0] + sin(h) * d, z = you.at[2] + cos(h) * d; got = [x, ask(b, x, you.at[1] - 1.2, z).y, z]; }
    b.pos = got; b.y = got[1]; b.scene = place; b.stuck = 0;
    b.yaw = atan2(you.at[0] - got[0], you.at[2] - got[2]) + 0.35;        // as it was drawn, a little turned
    fence(b);
}
function fence(b) {                      // you can't walk through what stands still
    const w = b.s.foot * b.s.size / b.s.tall * 0.8, on = b.stay && b !== ridden && b.scene === place && b.pos;
    outlet(6, "unwall", "doodle" + b.id);
    if (on && w > 0.1) outlet(6, "wall", "doodle" + b.id, b.pos[0] - w, b.pos[2] - w, b.pos[0] + w, b.pos[2] + w);
}
function send(b) { if (b === ridden) getoff(); befriended([b]); outlet(6, "unwall", "doodle" + b.id); herd = herd.filter((q) => q !== b); }
function dismiss(what) { if (what === "all") { herd.slice().forEach(send); say("All gone home"); return; } const b = nearest(); if (b) { send(b); say((b.s.name || "It") + " has gone home"); } }
function stay() { const b = nearest(); if (!b) return; if (!b.s.stride.speed) { say((b.s.name || "It") + " can't walk: give it legs or wheels"); return; } b.stay = !b.stay; fence(b); say((b.s.name || "It") + (b.stay ? " stays here" : " comes along")); }
function bigger() { rung(1); }
function smaller() { rung(-1); }
function rung(by) { if (!inscene) { step(by); return; } const b = nearest(); if (b) { withdoodle(b, () => step(by)); resized(b.s); fence(b); if (b === ridden && duet) { silence(); warmup(b); } if (b === ridden && b.s.size < SMALL) { getoff(); say("It is too small to ride now"); } } }
function easel(v) {                      // draw in the air, wherever you are
    if (!open() || !inscene || !!v === easeled) return;
    if (v && !(you && you.walking)) { say("Drawing here needs you on foot: turn on walk first"); return; }
    if (v && listed >= 0) sketches(0);
    easeled = !!v; drawing = 1; if (easeled) outlet(12, "getsize"); outlet(6, "aiming", easeled ? 1 : 0); outlet(6, "easelup", easeled ? 1 : 0);
    if (easeled) { say("Drag to draw: " + chosen.replace(".", " ") + ". Comma and full stop change the part, I the ink, F the shape, G the growth, V the side you draw from, T one or a pair, Z undoes, Y or shift Z brings it back, P brings it to life"); return; }
    if (stroke.length) ended();
    if (!recipe.length) { say(""); return; }
    const kept = remember(), s = keep({}); s.clock = s.gait = s.travel = s.pace = 0;
    fresh(); keep(sheet); arrive(s);
    say((kept ? "Kept in your list (L). " : "Could not write " + MINE + ". ") + answer9);
}
let pressed = 0;
function keydown(code) {
    if (!inscene || pressed === code) return;            // a held key repeats
    pressed = code;
    const c = String.fromCharCode(code).toLowerCase();
    if (ridden && !easeled) { const n = numberkey(code); if (n >= 0) { number(n, 1); return; } if (/[-_=+]/.test(c)) { octave(/[=+]/.test(c) ? 1 : -1); return; } }
    if (c === "p") { easel(easeled ? 0 : 1); return; }
    if (easeled) { if (code === 90 || c === "y") redo(); else if (c === "z") undo(); else if (c === "t") twins(); else if (c === "v") { const l = Object.keys(VIEWS).filter((v) => v !== "quarter" || parts.length); from(l[(l.indexOf(facing) + 1) % l.length]); } else if (c === "i") anotherink(code === 73 ? -1 : 1); else if (c === "f") anothershape(code === 70 ? -1 : 1); else if (c === "g") anothergrowth(code === 71 ? -1 : 1); else if (c === "," || c === ".") anotherpart(c === "." ? 1 : -1); else if (c === "<" || c === ">") family(c === ">" ? 1 : -1); return; }
    if (c === "l") { sketches(); return; }
    if (listed >= 0) {
        if (c === "," || c === ".") { choose(c === "." ? 1 : -1); return; }
        if (code === 13 || code === 3) { const d = mine[listed]; sketches(0); call(d.name); return; }
        if (code === 8 || code === 127) { forget(); return; }
    }
    if (c === "r") ride(); else if (c === "g") call(); else if (c === "h") dismiss(); else if (c === "k") stay(); else if (c === "[") smaller(); else if (c === "]") bigger(); else if (c === "t") touch(); else if (c === "j") talk();
}
const bare = (c) => c === 60 ? 44 : c === 62 ? 46 : c > 64 && c < 91 ? c + 32 : c;      // shift may be let go first
function keyup(code) { const n = numberkey(code); if (n >= 0) number(n, 0); if (bare(code) === bare(pressed)) pressed = 0; }
function scene(n) {                      // those who walk come with you; what is planted stays, and is there when you are back
    if (easeled) easel(0);
    if (listed >= 0) sketches(0);
    chat = null; quiet = 8; silence(); if (met) { met = null; metcard = ""; outlet(9, "duet", 0); } befriended(herd);
    inscene = true; place = String(n); again = ridden; if (ridden) ridden.stay = !ridden.s.stride.speed;
    ridden = null; reined = null;
    for (const b of herd) { if (!b.stay || b === again) { b.pos = null; b.scene = place; } outlet(6, "unwall", "doodle" + b.id); }
    refence = true;
}
let refence = false;
function view(...a) {
    inscene = true;
    if (noted > 0 && (noted -= 1 / 60) <= 0) showlist();
    if (!herd.length && !easeled && !showing) { you = { walking: a[0], at: a.slice(1, 4), fwd: a.slice(10, 13) }; was = Date.now(); if (easeled || !book) open(); return; }
    const now = Date.now(), dt = was ? min((now - was) / 1000, 0.1) : 0;
    was = now;
    you = { walking: a[0], at: a.slice(1, 4), right: a.slice(4, 7), up: a.slice(7, 10), fwd: a.slice(10, 13) };
    you.eye = you.at;
    if (ridden && !you.walking) { silence(); befriended([ridden]); ridden = null; reined = null; }
    if (ridden) you.at = [ridden.pos[0], ridden.pos[1] + 1.65, ridden.pos[2]];      // where you are, not the camera behind you
    if (again) remount();
    roam(dt);
}
function roam(dt) {
    const here = present();
    if (refence) { here.forEach(fence); refence = false; }
    for (const b of here) if (!b.pos) settle(b);
    begin(here.reduce((n, b) => n + min(b.s.skin.f.length, CAP), 0) + (easeled ? min(skin.f.length, CAP) + 2 * min(stroke.length, INKLINE) + 2 * SEAM : 0) + (ridden ? 72 : 0));
    let lamp = null;
    keep(sheet);
    if (struck || storm > before + 1e-3) here.forEach((b) => { b.s.torn = larger(b.s.torn, storm * through(b.s.scores)); });
    struck = false; before = storm; rehearse(); converse(here, dt); meeting(dt);
    for (const b of herd) b.s.torn = larger(0, b.s.torn - dt / mending(b.s.scores));
    here.forEach((b, i) => {
        inhand(b.s);
        const k = size / tall, t = dt * tempo();
        if (b === ridden) steer(b, dt, k); else follow(b, i, dt, k);
        acquaint(b, dt); if (b === ridden) duetting(b, dt);
        attend(b, dt); heed = b.heed || 0;
        const q = t * b.hurry;
        clock += t; gait += q / stride.every * pace; travel += q * stride.speed * pace;
        posed = pose(false);
        const c = cos(b.yaw), n = sin(b.yaw), m = [c, 0, n, 0, 1, 0, -n, 0, c], off = apply3(m, [-mid * k, (hover() - posed.low) * k, 0]);
        const at = [b.pos[0] + off[0], b.y + off[1], b.pos[2] + off[2]];
        rip = Math.round(torn * 64);
        if (b === ridden) insaddle(b, at, m, k);
        const first = put; tagged = 2 + i; emit(at, m, k, 0.03); tagged = 1; rip = 0;
        whose(b, i, first);
        if (scores.light > 15 && (!lamp || away(b) < away(lamp.b))) lamp = { b, v: scores.light / 99, r: 4 + size * 1.5, y: b.y + size * 0.6 };
        keep(b.s);
    });
    heed = 0;
    if (here.length !== told9) { if (!here.length) outlet(9, "doodles", 0); told9 = here.length; }
    if (told9) outlet(9, "doodles", told9);
    inhand(sheet);
    if (easeled) {
        const tx = hypot(...you.right), ty = hypot(...you.up), R = you.right.map((v) => v / tx), U = you.up.map((v) => v / ty), F = unit(you.fwd), k = 2 * HANG * ty / SHEET;
        posed = pose(true);
        const at = you.eye.map((v, i) => v + F[i] * HANG), m = [R[0], U[0], -F[0], R[1], U[1], -F[1], R[2], U[2], -F[2]];
        const flat = flattened(); emit(at.map((v, i) => v + m[i * 3 + 2] * flat.z * k), times(m, flat.m), k, 0.1); guide(at, m, k); brush(at, m, k);
    }
    const card = easeled ? [chosen, inkno, facing === "quarter" ? "3/4" : facing, shapenow(), growthnow(), twinsnow()].join() : "";
    if (card !== shown) { shown = card; if (easeled) outlet(9, "easel", ...chosen.split("."), book.inks[inkno].name, inkno, ...card.split(",").slice(2), ...book.inks.flatMap((q) => q.rgb.map((v) => v / 255))); else outlet(9, "easel", 0); }
    if (lamp) for (const o of [3, 7]) { outlet(o, "param", "l3_pos", lamp.b.pos[0], lamp.y, lamp.b.pos[2], lamp.r); outlet(o, "param", "l3_color", 1.1 * lamp.v, 0.85 * lamp.v, 0.45 * lamp.v); }
    const on = here.length > 0 || easeled;
    if (on || showing) show();
    if (on !== showing) { showing = on; outlet(0, "enable", on ? 1 : 0); outlet(1, "jit_matrix", swatches.name); outlet(3, "param", "own", 1); }
}
let answer9 = "", told9 = 0, shown = "";
function whose(b, i, first) {            // for the credits: the box round it as it stands now
    const lo = [1e9, 1e9, 1e9], hi = [-1e9, -1e9, -1e9];
    for (let o = first * 12; o < put * 12; o += 12) for (let k = 0; k < 3; k++) { const v = geo[o + k]; if (v < lo[k]) lo[k] = v; if (v > hi[k]) hi[k] = v; }
    if (!b.card || b.card.size !== size) b.card = Object.assign(credit(), { size });
    outlet(9, "doodle", i + 1, ...lo.map((v, k) => (v + hi[k]) / 2), ...lo.map((v, k) => (hi[k] - v) / 2), ...b.card);
    if (b.s.tape && clock - touched < 4) outlet(8, "crying", b.id, b.pos[0], b.y + size * 0.6, b.pos[2]);
}
function follow(b, i, dt, k) {
    const s = size, reach = 1.6 + s * 0.9 + i * 0.5, dx = you.at[0] - b.pos[0], dz = you.at[2] - b.pos[2], d = hypot(dx, dz);
    let want = 0;
    if (!b.stay && going && d > reach * (b.moving ? 1.05 : 1.4)) {
        want = 1; b.hurry = clampto((d - reach) / (3 + s * 0.6), 1, 3.5);
        if (d > 45 + s * 3 || b.stuck > 5) { settle(b); return; }                      // lost: it turns up beside you again
        const to = atan2(-dz, dx) + b.lean, turn = atan2(sin(to - b.yaw), cos(to - b.yaw)), rate = 2.6 * tempo() * dt * b.hurry;
        b.yaw += clampto(turn, -rate, rate);
        const v = stride.speed * k * tempo() * b.hurry * pace * larger(0, cos(turn)) * dt, x = b.pos[0] + cos(b.yaw) * v, z = b.pos[2] - sin(b.yaw) * v, a = ask(b, x, b.pos[1], z);
        if (a.free && a.y - b.pos[1] < larger(0.5, s * 0.25)) { b.pos = [x, a.y, z]; b.lean *= exp(-dt * 0.8); b.stuck = larger(0, b.stuck - dt * 0.5); }
        else { b.stuck += dt; if (abs(b.lean) < 0.05) b.lean = luck(b.id, floor(was / 1000)) > 0.5 ? 0.5 : -0.5; b.lean = clampto(b.lean * (1 + dt * 2), -2.4, 2.4); }        // something is in the way: bear round it
    } else b.hurry = 1;
    b.moving = want > 0;
    if (!want && b.turning) want = 0.4;
    pace += (want - pace) * (1 - exp(-dt / 0.3));
    b.y += (b.pos[1] - b.y) * (1 - exp(-dt / 0.12));
}

// ---------- scramble ----------
// The texture scramble swaps parts of a page around. Doodles take it one by one: scramble resistance is how little of it
// gets through, scramble heal how soon the parts are back in place. Each new scramble hits again; between them they heal,
// even where the scene itself stays scrambled. Its samples come apart in the same share when it is touched.
let torn = 0, storm = 0, shuffle = 0, before = 0, pieces = 16, struck = false;
const through = (T) => 1 - 0.97 * T.scramble_resistance / 99, mending = (T) => 40 * pow(0.02, T.scramble_heal / 99);     // the share; seconds for the whole page
function scramble(v) { storm = clampto(v, 0, 1); }       // may come as 0 and then the real one, in the same frame: roam compares
function scramble_seed(v) { if (v !== shuffle) struck = true; shuffle = v; }
function scramble_cells(v) { pieces = clampto(v, 1, 256); }
function burst(v) {                      // in its own patch, where no scene does it
    if (inscene || !open() || !parts.length) return;
    torn = larger(torn, clampto(v === undefined ? 1 : v, 0, 1) * through(scores)); shuffle = (shuffle + 1) % 65536; outlet(3, "param", "scramble_seed", shuffle);
    say((name || "It") + ": " + Math.round(torn * 100) + "% scrambled, whole again in " + (torn * mending(scores)).toFixed(1) + " seconds");
}
function calm(dt) { torn = larger(0, torn - dt / mending(scores)); }

// ---------- 10. riding ----------
// psx.walk.js has the keys and the camera: it says what the reins do, and is told every frame where the saddle is.
const SMALL = 1.2, STEADY = /hold|breathe|rattle|wave|pulse/;
let ridden = null, reined = null, again = null;
function ride() {
    if (ridden) { const b = ridden; getoff(); say("Down again. " + (b.stay ? "It waits here" : "It comes along")); return; }
    const b = present().filter((q) => q.pos).reduce((m, q) => !m || away(q) < away(m) ? q : m, null);
    if (!you || !you.walking || easeled) return;
    if (!b) { say("Nothing here to ride: G calls something"); return; }
    if (away(b) > 5 + b.s.size * 1.5) { say((b.s.name || "It") + " is too far away: walk up to it"); return; }
    if (b.s.size < SMALL) { say((b.s.name || "It") + " is too small to ride: ] makes it bigger"); return; }
    geton(b, 0);
    const go = b.s.stride.speed, wings = winged(b);
    say("Riding " + (b.s.name || "it") + ". " + (go ? "W and S go, A and D turn, shift hurries, space " + (wings ? "flies" : "hops") : "It can't walk, but the view is good") + ". Drag looks round, Tab = in the saddle, R = down. Play 1 to 0 or a MIDI keyboard: it " + manner(follows(b.s)));
}
const winged = (b) => b.s.parts.some((q) => q.kind.motor === "flap" || q.kind.motor === "spin" && q.kind.axis === "y");
function geton(b, hard) {
    ridden = b; reined = { on: 0, right: 0, up: 0, run: 0, near: 0 };
    Object.assign(b, { v: 0, vy: 0, alt: b.pos[1], aloft: false, hard, seat: withdoodle(b, saddle) });
    warmup(b);
    outlet(6, "unwall", "doodle" + b.id);
}
function getoff() {
    const b = ridden, s = b.s.size;
    silence(); befriended([b]);
    ridden = null; reined = null; b.hurry = 1; b.aloft = false;
    outlet(6, "dismount", b.pos[0], b.alt, b.pos[2], clampto(b.s.foot * s / b.s.tall, 0.3, 12));
    b.pos[1] = ask(b, b.pos[0], b.alt, b.pos[2]).y; fence(b);
}
function remount() {                     // through a gate: you arrive on its back, if it fits
    const b = again;
    again = null;
    if (!herd.includes(b)) return;
    const a = ask(b, you.at[0], you.at[1] - 1.2, you.at[2]);
    if (!a.free) { say((b.s.name || "It") + " is too big to ride in here: [ makes it smaller"); return; }
    b.pos = [you.at[0], a.y, you.at[2]]; b.y = a.y; b.yaw = atan2(-you.fwd[2], you.fwd[0]);
    geton(b, 1);
}
function reins(on, right, up, run, near) {
    if (on === "off") { ridden = null; reined = null; return; }
    if (reined) reined = { on, right, up, run, near };
}
// Where to sit: straight above the middle of the first part, on what is on top there and holds still, with room for a person.
// A roof on a wall will do; a chimney on the roof, or a tree beside it, only if there is nothing better
function saddle() {
    const wide = 0.45 * tall / size, first = parts[0].made.v.map((v) => v[0]), a = min(...first), b = larger(...first), V = skin.v, part = (i) => parts[bones[skin.bone[i]].part];
    const depth = (q) => q.host ? 1 + depth(q.host) : 0, top = (x) => {
        let y = -1e9, bone = 0, z = 0;
        for (const at of [0.013, wide * 0.5, -wide * 0.5, 0.05 * tall]) for (const f of skin.f) {
            const A = V[f[0]], B = V[f[1]], C = V[f[2]];
            if (min(A[0], B[0], C[0]) > x || larger(A[0], B[0], C[0]) < x || min(A[2], B[2], C[2]) > at || larger(A[2], B[2], C[2]) < at) continue;
            const d = (B[2] - C[2]) * (A[0] - C[0]) + (C[0] - B[0]) * (A[2] - C[2]);
            if (abs(d) < 1e-9) continue;
            const u = ((B[2] - C[2]) * (x - C[0]) + (C[0] - B[0]) * (at - C[2])) / d, w = ((C[2] - A[2]) * (x - C[0]) + (A[0] - C[0]) * (at - C[2])) / d;
            if (u < 0 || w < 0 || u + w > 1 || part(f[0]).kind.leaf || part(f[0]).kind.sunk || !STEADY.test(part(f[0]).kind.motor)) continue;
            const h = u * A[1] + w * B[1] + (1 - u - w) * C[1];
            if (h > y + 1e-4) { y = h; bone = skin.bone[f[0]]; z = at; }
        }
        return { x, y, z, bone };
    };
    let best = null, good = -1e9;
    for (let i = 0; i <= 12; i++) {
        const q = top(mix(a, b, 0.2 + 0.05 * i));
        if (q.y < -1e8) continue;
        const crowd = V.some((v, j) => abs(v[0] - q.x) < wide && abs(v[2]) < wide && v[1] > q.y + wide * 0.8 && !/flap|ripple|sway/.test(part(j).kind.motor)), score = -abs(i - 6) * 0.1 - (crowd ? 5 : 0) - larger(0, depth(parts[bones[q.bone].part]) - 1) * 3;
        if (score > good) { good = score; best = q; }
    }
    if (!best) { const q = V.reduce((m, v) => v[1] > m[1] ? v : m, V[0]); best = { x: q[0], y: q[1], z: q[2], bone: skin.bone[V.indexOf(q)] }; }
    const e = bones[best.bone];
    return { bone: best.bone, rest: [best.x, best.y, best.z], off: [best.x - e.at[0], best.y - e.at[1], best.z - e.at[2]] };
}
function insaddle(b, at, m, k) {
    const e = bones[b.seat.bone], p = apply3(e.m, b.seat.off).map((v, i) => (v + e.pos[i]) * k), now = apply3(m, p).map((v, i) => v + at[i]);
    const c = apply3(m, [(b.seat.rest[0] - mid) * k, 0, b.seat.rest[2] * k]), height = (b.seat.rest[1] - low0 + (stride.way === "fly" || stride.way === "swim" ? 0.5 : 0)) * k;
    const x = b.pos[0] + c[0], y = b.y + height, z = b.pos[2] + c[2];
    outlet(6, "ride", x, y, z, clampto(now[1] - y, -2, 2), b.yaw * 180 / PI - 90, size, b.v, stride.legs && !b.aloft ? gait : 0, b.hard, b.alt);
    b.hard = 0;
    if (reined && !reined.near) person([now[0], now[1], now[2]], b);
}
function person(p, b) {                  // you, seen from behind: six blocks, astride, leaning into it
    const c = cos(b.yaw), n = sin(b.yaw), tip = clampto(b.v / 30, -0.15, 0.4), sway = 0.05 * sin(gait * 4 * PI);
    const put3 = (v) => { const x = v[0] + v[1] * (tip + sway * 0.4), y = v[1], z = v[2]; return [p[0] + c * x + n * z, p[1] + y, p[2] - n * x + c * z]; };
    for (const [x, y, z, w, h, d, cell] of [[0, 0.3, 0, 0.12, 0.3, 0.19, 0], [0, 0.78, 0, 0.12, 0.13, 0.12, 12], [0.1, -0.12, 0.24, 0.09, 0.24, 0.08, 6], [0.1, -0.12, -0.24, 0.09, 0.24, 0.08, 6], [0.2, 0.36, 0.23, 0.22, 0.06, 0.06, 0], [0.2, 0.36, -0.23, 0.22, 0.06, 0.06, 0]]) {
        const uv = swatch(cell, 0.5, 0.5), half = [w, h, d];
        for (let f = 0; f < 3; f++) for (const s of [1, -1]) {
            const g = (f + 1) % 3, e = (f + 2) % 3, at = (i, j) => { const v = [x, y, z]; v[f] += s * half[f]; v[g] += i * half[g]; v[e] += j * half[e]; return put3(v); };
            const nr = [0, 0, 0]; nr[f] = s; const N = [c * nr[0] + n * nr[2], nr[1], -n * nr[0] + c * nr[2]];
            for (const [i, j] of [[-1, -1], [1, -1], [1, 1], [-1, -1], [1, 1], [-1, 1]]) corner(...at(i, j), uv, ...N, 0.03);
        }
    }
}
function steer(b, dt, k) {
    const q = reined || { on: 0, right: 0, up: 0, run: 0 }, s = size, own = larger(stride.speed * k * tempo(), 1e-3), able = stride.speed > 0, fly = winged(b);
    const top = able ? (3 + 0.35 * s) * (q.run ? 2.1 : 1) * (q.on < 0 ? -0.45 : q.on ? 1 : 0) : 0;
    b.v += (top - b.v) * (1 - exp(-dt / (0.22 + 0.015 * s)));
    if (able) { const want = -q.right * clampto(1.5 * tempo() + 0.4, 0.7, 2.2); b.spin = (b.spin || 0) + (want - (b.spin || 0)) * (1 - exp(-dt / 0.15)); b.yaw += b.spin * dt; }
    // over the ground, along what is in the way, and up what can be climbed
    const climb = larger(0.5, s * 0.25), inside = !ask(b, b.pos[0], b.alt, b.pos[2]).free, dx = cos(b.yaw) * b.v * dt, dz = -sin(b.yaw) * b.v * dt, hops = clampto(Math.ceil(hypot(dx, dz) / 0.4), 1, 12);
    let ground = ask(b, b.pos[0], b.alt, b.pos[2]).y, hit = false;
    const go = (x, z) => { const a = ask(b, x, b.alt, z); if (!(a.free || inside) || a.y - b.alt > climb) return false; b.pos[0] = x; b.pos[2] = z; ground = a.y; return true; };
    for (let i = 0; i < hops; i++) if (!go(b.pos[0] + dx / hops, b.pos[2] + dz / hops)) { const slid = go(b.pos[0] + dx / hops, b.pos[2]), over = go(b.pos[0], b.pos[2] + dz / hops); if (!slid && !over) hit = true; }
    if (hit) b.v *= exp(-dt * 8);
    // up in the air
    const light = clampto(scores.glide / 99, 0, 1);
    if (!b.aloft) {
        if (b.alt - ground > climb) { b.aloft = true; b.vy = 0; } else b.alt = ground;
        if (q.up && able) { b.aloft = true; b.vy = fly ? 2 : sqrt(30 * clampto(0.3 * s, 0.7, 4)); }
    }
    if (b.aloft) {
        if (fly && q.up) b.vy += (3 + 0.4 * s - b.vy) * (1 - exp(-dt / 0.4)); else b.vy = larger(b.vy - (fly ? 5 : 15) * (1 - 0.7 * light) * dt, fly ? -3.5 : -25);
        b.alt = min(b.alt + b.vy * dt, ground + 45 + 3 * s);
        if (b.alt <= ground) { b.alt = ground; b.aloft = false; b.vy = 0; }
    }
    b.pos[1] = b.alt;
    b.y = b.aloft ? b.alt : b.y + (b.alt - b.y) * (1 - exp(-dt / 0.1));
    // the legs keep up with the ground: longer strides first, then quicker ones
    const fast = abs(b.v) / own, moving = b.aloft ? 0.35 : clampto(fast, 0, 1.45), turning = !b.aloft && abs(b.spin || 0) > 0.2 ? 0.45 : 0;
    pace += (larger(moving, turning) - pace) * (1 - exp(-dt / 0.15));
    b.hurry = b.aloft ? 0.6 : larger(fast / larger(pace, 0.3), turning ? 0.9 : 0) * (b.v < -0.05 ? -1 : 1);
}

// ---------- 11. what it sounds like ----------
// T touches it, and it answers with a sound of its own, worked out from what it is. The kind of a part says what it sounds like
// ("sound" in anatomy.json), its length how high, its area how loud, and how many there are how often. Size sets the pitch and the
// pace of the whole; the traits colour it: attack roughens, magic and charm shimmer, guard darkens, agility hurries, hp lasts, glide breathes, voice carries.
const RATE = 22050, LONG = 2.6, SLOT = floor(RATE * LONG), SLOTS = 8;
const MODES = {                          // things that are struck: overtones, how long they ring, how much of the blow you hear, how far the pitch slides
    wood: { p: [1, 2.57, 4.95, 8.1], ring: 0.16, knock: 0.4 }, clack: { p: [1, 2.2, 3.9, 6.3], ring: 0.06, knock: 0.8, up: 12 }, stone: { p: [1, 1.72, 2.93, 4.1], ring: 0.1, knock: 0.9, up: -5 },
    metal: { p: [1, 1.48, 2.09, 2.73, 3.41, 4.35], ring: 0.5, knock: 0.35 }, glass: { p: [1, 2.32, 4.25, 6.63], ring: 0.45, knock: 0.1, up: 24 }, chime: { p: [1, 2.76, 5.4], ring: 0.7, knock: 0.05, up: 19 },
    bell: { p: [0.5, 1, 1.19, 1.5, 2, 2.74, 3.76], ring: 1.1, knock: 0.15, up: 5 }, key: { p: [1, 3.93, 9.2], ring: 0.32, knock: 0.2, up: 0 }, drum: { p: [1, 1.59, 2.14, 2.65], ring: 0.24, knock: 0.35, up: -7, slide: 0.35 },
    thud: { p: [1, 1.7], ring: 0.12, knock: 0.6, up: -12, slide: 0.8 }, pop: { p: [1, 2.01], ring: 0.07, knock: 0.05, up: 7, slide: -0.7 }, blip: { p: [1, 3, 5, 7], ring: 0.09, knock: 0, up: 24 }, count: { p: [1, 2, 3, 5], ring: 0.16, knock: 0.05, up: 12 }
};
const AIRS = {                           // things that move air: how high, how narrow, how long, grains in a second (0 = one breath)
    swish: { f: 900, q: 0.5, long: 0.28, bend: 1.8 }, flap: { f: 420, q: 0.9, long: 0.13, bend: 0.5 }, splash: { f: 1300, q: 1.1, long: 0.4, bend: 0.4 }, rustle: { f: 4200, q: 0.6, long: 0.5, grains: 60 },
    rattle: { f: 2900, q: 0.25, long: 0.45, grains: 28 }, hiss: { f: 5200, q: 0.8, long: 0.3, bend: 0.7 }, puff: { f: 500, q: 0.9, long: 0.3, bend: 0.4 }, roar: { f: 330, q: 1.2, long: 0.9, bend: 1.6 }, grind: { f: 1700, q: 0.25, long: 0.7, grains: 90 }
};
const SCALES = { attack: [0, 1, 3, 6, 7, 10], magic: [0, 2, 4, 6, 9, 11], guard: [0, 2, 5, 7, 9] };
const VOWELS = [[310, 870, 2250], [400, 2000, 2550], [530, 1840, 2480], [660, 1720, 2410], [730, 1090, 2440], [570, 840, 2410], [300, 2290, 3010], [440, 1020, 2240]];
let tapeat = 0, reel = null;
function dice(seed) { let h = seed | 0; return () => { h = h + 0x6D2B79F5 | 0; let t = Math.imul(h ^ h >>> 15, 1 | h); t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t; return ((t ^ t >>> 14) >>> 0) / 4294967296; }; }
function likeness() { let h = 2166136261; for (const c of JSON.stringify(recipe.map((r) => [r.kind, r.ink, r.line, r.form, r.grow, r.order, r.modulo, r.view, r.pair]))) h = Math.imul(h ^ c.charCodeAt(0), 16777619); return h; }
const semis = (n) => pow(2, n / 12);
function inscale(n, scale) { const o = floor(n / 12), r = n - o * 12; return o * 12 + scale.reduce((m, v) => abs(v - r) < abs(m - r) ? v : m, 0); }
// the numbers behind each growth rule, as steps of a scale: null is a rest
const TUNES = {
    pascal: (i, m) => { let r = floor((sqrt(8 * i + 9) - 1) / 2), k = i + 1 - r * (r + 1) / 2, v = 1; for (let j = 0; j < k; j++) v = v * (r - j) / (j + 1); return v % m ? v % m + r - 1 : null; },
    carpet: (i) => i % 3 === 1 && floor(i / 3) % 3 === 1 ? null : i % 3 * 2 + floor(i / 3) % 3, sponge: (i) => (i % 3 === 1) + (floor(i / 3) % 3 === 1) + (floor(i / 9) % 3 === 1) > 1 ? null : i % 3 + floor(i / 3) % 3 * 2 + floor(i / 9) * 3,
    cantor: (i) => i % 3 === 1 || floor(i / 3) % 3 === 1 ? null : i % 3 + floor(i / 3), collatz: (i, m, s) => { let n = 2 * s + 7; while (i-- > 0) n = n % 2 ? 3 * n + 1 : n / 2; return Math.round(2.2 * Math.log2(n)) - 6; },
    gcd: (i, m, s) => gcd(i + 1, 12 - s % 5) - 1, spiral: (i) => floor(i * 0.618034 % 1 * 9), sprout: (i) => [0, 2, 4, 2, 4, 6, 4, 6, 8][i % 9], whorl: (i) => i, tuft: (i) => i * 3 % 7
};
// A melody for each: its inks choose the scale ("mode") and where the tune moves, its kinds the figures it is made of ("melody"), its size how
// many notes and how wide the steps. The first touch is the theme; the next ones vary it, and every fourth is the theme again.
const FIGURES = {                        // steps of the scale, and how long each lasts
    hum: [[0, 0, 1, 0], [1.4, 0.7, 0.7, 1.6]], call: [[0, 4, 3], [0.7, 0.8, 2]], rise: [[0, 1, 2, 4], [1, 0.8, 0.8, 1.6]], fall: [[4, 3, 2, 1, 0], [1.2, 0.7, 0.7, 0.7, 1.4]], bark: [[0, 0, -1], [0.5, 0.5, 1.2]],
    march: [[0, 4, 0, 4], [1, 1, 1, 1]], skip: [[0, 2, 1, 3], [1.3, 0.6, 1.3, 0.6]], flutter: [[0, 1, 0, 1, 3], [0.45, 0.45, 0.45, 0.45, 1]], wave: [[0, 2, 3, 2, 0], [1, 0.8, 1.2, 0.8, 1]], coil: [[0, 3, 1, 4, 2], [0.7, 0.7, 0.7, 0.7, 1]],
    fanfare: [[0, 0, 2, 4], [0.6, 0.4, 0.8, 1.8]], drone: [[0, 0, 2, 0], [2, 1, 1, 2]], peal: [[4, 2, 1, 0], [1, 1, 1, 1.4]]
};
const ranked = (of, how) => { const m = new Map(); for (const q of parts) m.set(of(q), (m.get(of(q)) || 0) + how(q)); return [...m.entries()].sort((a, b) => b[1] - a[1]).map((e) => e[0]); };
function melody(turn) {
    const roll = dice(likeness() ^ 4711), T = scores, wide = clampto(pow(1.7 / size, 0.15), 0.65, 1.4), many = clampto(Math.round(6.5 * pow(1.7 / size, 0.28)), 3, 11);
    const inks = ranked((q) => q.recipe.ink, (q) => q.made.area * q.copies.length), figures = ranked((q) => q.kind.melody || "hum", (q) => pow(q.made.area, 0.4) * q.copies.length).slice(0, 3), curious = nature ? nature.curiosity : 50;
    let notes = [], at = floor(roll() * 3);
    for (let k = 0; notes.length < many; k++) {
        const [steps, beats] = FIGURES[figures[k % figures.length]] || FIGURES.hum, flip = roll() < 0.25 ? -1 : 1;
        steps.forEach((d, i) => notes.push({ d: at + Math.round(d * wide) * flip, r: beats[i] }));
        at += inks.length > 1 ? inks[1 + k % (inks.length - 1)] % 5 - 2 : floor(roll() * 3) - 1;      // the other inks move it
    }
    notes = notes.slice(0, many);
    const home = (l) => { const e = l[l.length - 1]; e.d = curious > 60 ? 4 : 0; e.r = larger(e.r, 1.5); };
    home(notes);
    if (turn % 4) {
        const chance = dice(likeness() ^ Math.imul(turn, 0x9E3779B1)), pick = (n) => floor(chance() * n), sung = () => notes.map((e) => e.quiet ? "" : e.d).join(), was8 = sung(), lean = book.inks[inks[0]].leans;
        const ways = {
            step: (l) => { l[pick(l.length - 1)].d += chance() < 0.5 ? 1 : -1; }, move: (l) => { const by = [-2, -1, 1, 2][pick(4)]; for (let i = l.length >> 1; i < l.length; i++) l[i].d += by; },
            turnover: (l) => { const from = l.length >> 1; for (let i = from + 1; i < l.length; i++) l[i].d = 2 * l[from].d - l[i].d; }, back: (l) => { const d = l.map((e) => e.d).reverse(); l.forEach((e, i) => { e.d = d[i]; }); },
            push: (l) => { const i = pick(l.length - 1), r = l[i].r; l[i].r = l[i + 1].r * 0.6; l[i + 1].r = r * 1.4; }, rest: (l) => { if (l.length > 3) l[1 + pick(l.length - 2)].quiet = true; },
            grace: (l) => { const i = pick(l.length - 1), e = l[i]; if (l.length < 13) { l.splice(i + 1, 0, { d: e.d + 1, r: e.r * 0.4 }); e.r *= 0.6; } }, leap: (l) => { l[1 + pick(l.length - 2)].d += scaleof().length; }, hold: (l) => { l[pick(l.length)].r *= 2.2; }
        };
        const liked = { attack: ["push", "rest", "push"], magic: ["grace", "leap", "grace"], guard: ["hold", "move", "hold"] }[lean] || [], bag = [...Object.keys(ways), ...liked];      // the first ink has its own way of varying
        for (let i = 1 + pick(1.5 + curious / 40 + T.agility / 60); i > 0; i--) ways[bag[pick(bag.length)]](notes);
        if (chance() < 0.6) home(notes);
        if (picked && turn % 4 === 2 && notes.length > picked.length) picked.forEach((e, i) => { notes[notes.length - picked.length + i] = { d: e.d, r: e.r }; });      // what it has from a friend
        if (sung() === was8) notes[pick(notes.length - 1)].d += 1;
    }
    for (const e of notes) e.d = clampto(e.d, -5, 11);
    return notes;
}
function scaleof() { return book.inks[ranked((q) => q.recipe.ink, (q) => q.made.area * q.copies.length)[0]].mode || SCALES[kindof] || SCALES.guard; }
function compose(turn = 0, said, only) {             // the doodle in hand, as a list of sounds: when, what, how high, how loud
    const roll = dice(likeness()), T = scores, extent = larger(tall, ...parts.map((q) => q.made.length * 0.5), 0.1), groups = new Map(), out = [];
    const root = clampto(320 * pow(1.7 / size, 0.6), 34, 1900) * semis((roll() - 0.5) * 7), slow = clampto(pow(size / 1.7, 0.28) * (1.3 - T.agility / 160), 0.55, 1.9), scale = scaleof(), tune8 = said || melody(turn), beat = clampto(slow * (0.7 + 0.075 * tune8.length + 0.5 * T.hp / 99), 0.7, 2.15) / tune8.reduce((n, e) => n + e.r, 0);
    for (const q of parts) {
        const n = q.copies.length * q.clones.length, as = q.kind.sound || "wood", k = as === "voice" ? "voice" : q.recipe.kind + (q.rule || ""), g = groups.get(k) || { key: k, as, n: 0, own: 0, area: 0, long: 0, rule: q.rule, mod: q.recipe.modulo || q.kind.modulo || MODULO, kinds: {}, all: [], seed: floor(roll() * 9), at: 1e9 };
        g.all.push([q.pivot[0], q.made.length]); g.n += n; g.own += q.copies.length; g.area += q.made.area * q.copies.length; g.long = larger(g.long, q.made.length); g.at = min(g.at, -q.pivot[0]); g.kinds[q.recipe.kind.split(".")[1]] = (g.kinds[q.recipe.kind.split(".")[1]] || 0) + q.copies.length; groups.set(k, g);
    }
    const list = [...groups.values()].sort((a, b) => b.area - a.area), most = larger(...list.map((g) => g.area), 1e-3), led = list.some((g) => /string|pipe|drum|key|bell|reed/.test(g.as));
    const sings = list.find((g) => /string|pipe|drum|key|bell|reed/.test(g.as)) || list.find((g) => g.as === "voice") || list.find((g) => /chime|count/.test(g.as)) || list.find((g) => MODES[g.as]) || list[0];     // who has the tune
    if (list.indexOf(sings) > 9) { list.splice(list.indexOf(sings), 1); list.splice(9, 0, sings); }       // ten layers sound, and the tune is always one
    list.slice(0, 10).forEach((g, order) => {
        const pitch = (long) => inscale(clampto(-9 * Math.log2(larger(long, 0.05) / extent / 0.6), -7, 26), scale), step = 0.115 * slow * (0.75 + 0.6 * roll()), start = g.as === "voice" ? 0.02 : (0.06 * order + 0.12 * roll()) * slow, lead = /string|pipe|drum|key|bell|reed|chime|count/.test(g.as), weight = clampto(pow(g.area / most, 0.35), lead ? 0.9 : 0.3, 1) * (led && !lead ? 0.45 : g !== sings && sings.as === "voice" ? 0.7 : 1);
        const high = pitch(g.long), deg = (d) => { const l = scale.length; return scale[(d % l + l) % l] + 12 * floor(d / l); };
        if (g.as === "voice") {          // it sings the tune
            const quick = clampto((T.agility + T.glide) / 120 + (size < 1.5 ? 0.4 : 0) - (size > 5 ? 0.5 : 0), 0, 1.4), trill = roll() < 0.1 + 0.25 * quick ? 9 + 22 * roll() : 0, curious = ((nature ? nature.curiosity : 50) - 50) / 60, vowels = [floor(roll() * 8), floor(roll() * 8), floor(roll() * 8)];
            let t = 0.02;
            tune8.forEach((e, i) => {
                const last = i === tune8.length - 1; let f = root * semis(clampto(high, -7, 5) + deg(e.d));
                while (f > 2300) f /= 2; while (f < 40) f *= 2;
                if (!e.quiet) out.push({ of: g.key, t, as: "voice", f, a: (g === sings ? 1.1 : 0.5) * (i ? 0.8 + 0.2 * roll() : 1), n: clampto(g.kinds.head || 1, 1, 3), jaw: g.kinds.jaw ? 1 : 0, neck: g.kinds.neck ? 1 : 0, long: larger(0.07, e.r * beat * (g.kinds.jaw ? 0.75 : 0.95)), trill, v: vowels[i % 3], w: vowels[(i + 1) % 3], up: (roll() - 0.5) * 0.4 + (last ? curious : 0) });
                t += e.r * beat;
            });
            return;
        }
        const tune = TUNES[g.rule];
        if (g === sings && (!tune || said)) {      // strings, keys and pipes play it on those they have, the rest at any height
            const own8 = lead && g.all.length > 1 ? g.all.sort((a, b) => a[0] - b[0]).slice(0, 9).map((a, i) => 1.4 * pitch(a[1]) + i * 0.01) : null;
            let t = 0.02;
            tune8.forEach((e, i) => {
                const w = own8 ? own8.length : 1, up8 = own8 ? own8[(e.d % w + w) % w] : high + deg(e.d);
                if (!e.quiet) out.push({ of: g.key, t, as: g.as, f: root * semis(up8), a: weight * (0.8 + 0.2 * roll()) / sqrt(1 + 0.12 * tune8.length), long: slow * (0.7 + 0.6 * weight), seed: floor(roll() * 1e6), i });
                t += e.r * beat;
            });
            return;
        }
        const from8 = g === sings ? turn % 4 * (1 + turn % 5) : 0, each1 = !tune && lead && g.all.length > 1 ? g.all.sort((a, b) => a[0] - b[0]).slice(0, 9) : null;       // strings, pipes and keys are played one by one, each as high as it is short
        const hits = each1 ? each1.length : tune ? clampto(4 + 2 * floor(Math.log2(g.n)), 5, AIRS[g.as] ? 6 : 14) : clampto(Math.round(pow(g.own, 0.8) * (MODES[g.as] ? 1.3 : 1)), 1, 7), swing = roll() * 0.4;
        for (let i = 0; i < hits; i++) {
            const d = each1 ? 0 : tune ? tune(i + from8, g.mod, g.seed) : [0, 2, 1, 4, 3, 5, 2][(i + g.seed * (i > 0)) % 7];
            if (d === null) continue;
            const t = start + step * (tune ? 0.8 : 1) * (i + (i % 2 ? swing : 0));
            out.push({ of: g.key, t, as: g.as, f: root * semis((each1 ? 1.4 * pitch(each1[i][1]) + i * 0.01 : high) + deg(d)), a: weight * (0.75 + 0.25 * roll()) / sqrt(1 + 0.25 * hits), long: slow * (0.7 + 0.6 * weight), seed: floor(roll() * 1e6), i });
        }
    });
    return { root, slow, list: only ? out.filter((e) => e.of === sings.key || only.includes(e.of)) : out, layers: list.slice(0, 10).map((g) => ({ key: g.key, as: g.as, lead: g === sings, name: g.as === "voice" ? "voice" : Object.keys(g.kinds).reduce((m, k) => g.kinds[k] > g.kinds[m] ? k : m), long: g.long })), says: list.map((g) => g.as), leadkey: sings.key, lead: sings.as, jaw: sings.kinds.jaw ? 1 : 0, neck: sings.kinds.neck ? 1 : 0, scale };
}
const VOICES = {
    voice(o, e, T, rnd) {                // a throat: a buzz through three hollows that open and close, one for every head
        const deep = pow(1.7 / size, 0.22) * (e.neck ? 0.85 : 1), rough = T.attack / 99 * (e.jaw ? 1 : 0.55), air = 0.05 + 0.25 * T.glide / 99, A = VOWELS[e.v], B = VOWELS[e.w];
        for (let h = 0; h < e.n; h++) {
            const from = floor((e.t + h * 0.14) * RATE), n = floor(e.long * RATE), f0 = e.f * semis(h * 4), y = [0, 0, 0, 0, 0, 0];
            let p = 0, sub = 0, wob = 0, tilt = 0, k = [];
            for (let i = 0; i < n && from + i < SLOT; i++) {
                const u = i / n, open = sin(PI * pow(u, e.jaw ? 0.6 : 0.85));
                if (i % 32 === 0) { wob += (rnd() - 0.5) * 0.5 - wob * 0.2; k = [0, 1, 2].map((j) => { const c = min(mix(A[j], B[j], ease3(u)) * deep * (0.75 + 0.35 * open), 9000), r = exp(-PI * (70 + 40 * j + 60 * rough) / RATE); return [2 * r * cos(2 * PI * c / RATE), -r * r, 1 - r]; }); }
                const f = f0 * semis(e.up * 5 * (u - 0.35) + 0.6 * sin(PI * u) - 1.5 * exp(-u * 18) + (0.25 + 0.5 * T.charm / 99) * sin(2 * PI * 5.6 * i / RATE) + wob * (0.25 + 1.2 * rough));
                p += f / RATE; if (p >= 1) { p -= 1; sub ^= 1; }
                const pulse = (p < 0.42 ? sin(PI * p / 0.42) - 0.5 * sin(2 * PI * p / 0.42) : 0) * (sub ? 1 : 1 - 0.6 * rough) + (rnd() - 0.5) * (air + 0.5 * rough * (p < 0.3));
                const x = pulse - 0.86 * tilt; tilt = pulse;
                let s = 0;
                for (let j = 0; j < 3; j++) { const v = k[j][0] * y[2 * j] + k[j][1] * y[2 * j + 1] + x * k[j][2] * 6; y[2 * j + 1] = y[2 * j]; y[2 * j] = v; s += v / (1 + j * 0.7); }
                o[from + i] += e.a / sqrt(e.n) * 0.5 * (s + 0.25 * pulse) * min(1, i / (RATE * 0.02)) * min(1, (n - i) / (RATE * min(0.09, e.long * 0.35))) * (0.45 + 0.55 * open) * (e.trill ? 0.45 + 0.55 * sin(2 * PI * e.trill * i / RATE) : 1);
            }
        }
    },
    string(o, e, T, rnd) { const n = larger(3, RATE / min(e.f * 1.5, 1800)), d = floor(n), fr = n - d, line = Array.from({ length: d + 1 }, () => rnd() * 2 - 1), hold = pow(0.001, 1 / (e.f * 1.5 * larger(0.5, 1.6 * e.long))); let j = 0, last = 0; run(o, e.t, 1.6 * e.long, (i, u) => { const a = line[j], b = line[(j + 1) % (d + 1)], v = mix(a, b, fr); line[j] = (0.5 * v + 0.5 * last) * hold; last = v; j = (j + 1) % (d + 1); return e.a * 0.9 * v * min(1, (1 - u) * 8); }); },
    pipe(o, e, T, rnd) { let p = 0, z = 0; run(o, e.t, 0.55 * e.long, (i, u) => { p += e.f * semis(0.25 * sin(2 * PI * 5 * i / RATE) * u - 1.2 * exp(-u * 30)) / RATE; z += (rnd() * 2 - 1 - z) * 0.35; return e.a * (0.55 * sin(2 * PI * p) + 0.12 * sin(6 * PI * p) + 0.06 * sin(4 * PI * p) + z * (0.12 + 0.5 * exp(-u * 25))) * min(1, u * 14, (1 - u) * 5); }); },
    reed(o, e) { const c = [1, semis(7), semis(12) * 1.004, semis(e.i % 2 ? 16 : 15)], p = [0, 0.3, 0.6, 0.1]; let z = 0, y = 0; run(o, e.t, 0.95 * e.long, (i, u) => { let s = 0; c.forEach((r, k) => { p[k] = (p[k] + e.f * r / RATE) % 1; s += p[k] < 0.35 ? 1 : -0.54; }); z += (s - z) * 0.35; y += (z - y) * 0.4; return e.a * 0.22 * y * sin(PI * pow(u, 0.6)); }); },
    creak(o, e, T, rnd) { let p = 0, y1 = 0, y2 = 0; const c = min(e.f * 5, 5000), r = 0.985, a = 2 * r * cos(2 * PI * c / RATE), b = r * r; run(o, e.t, 0.6 * e.long, (i, u) => { p += (18 + 60 * sin(PI * u) + e.f * 0.12 * u) * (0.8 + 0.4 * rnd()) / RATE; let x = 0; if (p > 1) { p -= 1; x = 1; } const v = a * y1 - b * y2 + x; y2 = y1; y1 = v; return e.a * 0.55 * v * min(1, u * 9, (1 - u) * 6); }); },
    squelch(o, e, T, rnd) { let l = 0, b = 0; run(o, e.t, 0.32 * e.long, (i, u) => { const c = 2 * sin(PI * min(e.f * (0.8 + 4 * abs(sin(PI * u * 2.5))), 3600) / RATE); l += c * b; b += c * (rnd() * 2 - 1 - l - 0.16 * b); return e.a * 0.3 * b * min(1, u * 12, (1 - u) * 4); }); },
    motor(o, e, T, rnd) { let p = 0, z = 0, beat = 0; const slowest = clampto(e.f * 0.25, 22, 160); run(o, e.t, 1.1 * e.long, (i, u) => { const turn = sin(PI * pow(u, 0.7)); p += slowest * (0.5 + 1.3 * turn) / RATE; beat += (6 + 14 * turn) / sqrt(size) / RATE; z += ((p % 1 * 2 - 1) + 0.5 * (rnd() - 0.5) - z) * (0.12 + 0.2 * turn); return e.a * 0.6 * z * (0.6 + 0.4 * sin(2 * PI * beat)) * min(1, u * 10, (1 - u) * 4); }); },
    servo(o, e) { let p = 0; run(o, e.t, 0.45 * e.long, (i, u) => { p += e.f * 2 * (1 + 0.6 * ease3(min(1, u * 1.6)) + (floor(u * 9) % 2) * 0.06) / RATE; return e.a * 0.28 * (p % 1 < 0.5 ? 1 : -1) * min(1, u * 20, (1 - u) * 12); }); }
};
function run(o, t, long, f) { const from = floor(t * RATE), n = larger(8, floor(long * RATE)); for (let i = 0; i < n && from + i < SLOT; i++) o[from + i] += f(i, i / n); }
function strike(o, e, T) {
    const m = MODES[e.as], f = clampto(e.f * semis(m.up || 0), 30, 3400), rnd = dice(e.seed), ring = m.ring * e.long * (1.2 - 0.6 * T.guard / 99) * clampto(pow(300 / f, 0.25), 0.6, 1.8);
    const thin = f < 160 ? 0.8 * f / 160 : 0.8;       // what is very low keeps its overtones, or a small loudspeaker would play nothing
    m.p.concat(f < 110 ? [6.1, 8.7] : []).forEach((r, k) => {
        if (f * r > 9500) return;
        const fall = ring / (1 + 0.6 * k), from = floor(e.t * RATE), n = min(floor(min(fall * 5.5, LONG) * RATE), SLOT - from), less = exp(-1 / (fall * RATE)), w = 2 * PI * f * r * (1 + (rnd() - 0.5) * (e.pure ? 0 : 0.02)) / RATE;
        let p = 0, a = e.a * 0.6 / (1 + k * thin), slide = m.slide || 0; const calm = exp(-28 / RATE);
        for (let i = 0; i < n; i++) { p += w * (1 + slide); slide *= calm; o[from + i] += a * sin(p) * (i < 30 ? i / 30 : n - i < 200 ? (n - i) / 200 : 1); a *= less; }
    });
    let z = 0; if (m.knock) run(o, e.t, 0.03 * e.long, (i, u) => { z += (rnd() * 2 - 1 - z) * clampto(f / 1600, 0.15, 0.8); return e.a * m.knock * z * (1 - u) * (1 - u); });
}
function breathe(o, e, T) {
    const m = AIRS[e.as], rnd = dice(e.seed), f = clampto(m.f * pow(e.f / 320, 0.45), 90, 6500), pace = m.grains ? m.grains / clampto(e.long, 0.5, 2) : 0; let l = 0, b = 0, g = pace ? 0 : 1, c = 0;
    run(o, e.t, m.long * e.long, (i, u) => {
        if (i % 16 === 0) c = 2 * sin(PI * min(f * mix(1, m.bend || 1, u) * (pace ? 0.8 + 0.4 * rnd() : 1), 6800) / RATE * 0.5);
        if (pace) { g *= 0.993; if (rnd() < pace / RATE) g = 0.4 + 0.6 * rnd(); }
        for (let j = 0; j < 2; j++) { l += c * b; b += c * ((rnd() * 2 - 1) * 1.2 - l - m.q * b); }
        return e.a * 0.55 * b * sqrt(m.q) * g * min(1, u * 9) * (1 - u);
    });
}
function sing(turn, said, only) { const g = singing(turn, said, only); let r; do r = g.next(); while (!r.done); return r.value; }
function* singing(turn, said, only) {               // the whole of it, as samples, a sound at a time, so that it can be worked out between frames
    const song = compose(turn, said, only), T = scores, o = new Float32Array(SLOT), rnd = dice(likeness() ^ 77);
    for (const e of song.list) { if (MODES[e.as]) strike(o, e, T); else if (AIRS[e.as]) breathe(o, e, T); else if (VOICES[e.as]) VOICES[e.as](o, e, T, rnd); yield; }
    // the traits, over everything
    const drive = 1 + 3 * pow(T.attack / 99, 2), dark = 1 - exp(-2 * PI * mix(9000, 2600, pow(T.guard / 99, 2)) / RATE), wet = 0.06 + 0.3 * pow(T.magic / 99, 1.5), wide = 0.5 * T.charm / 99, hall = 0.35 * T.shelter / 99, lag = floor(RATE * 0.085 * song.slow), rooms = [0.031, 0.047, 0.071].map((s) => floor(RATE * s * clampto(sqrt(size / 3), 0.5, 1.8)));
    let z = 0, dc = 0, loud = 0, now = 0;
    const dry = o.slice();
    for (let i = 0; i < SLOT; i++) {
        const back = i - 180 - 110 * sin(2 * PI * 0.9 * i / RATE), n = floor(back);
        let v = dry[i] + (n > 0 ? wide * mix(dry[n], dry[n + 1], back - n) : 0);
        if (i > lag) v += wet * o[i - lag] * (0.7 + 0.3 * sin(i * 0.0031));
        for (const r of rooms) if (i > r) v += hall * 0.4 * o[i - r];
        o[i] = v;
    }
    yield;
    for (let i = 0; i < SLOT; i++) { z += (o[i] - z) * dark; dc += (z - dc) * 0.002; o[i] = z - dc; now += (o[i] * o[i] - now) / 3000; loud = larger(loud, now); }
    yield;
    const up = 0.24 / sqrt(loud || 1e-9), end = SLOT - floor(RATE * 0.25);
    let last = 0;
    for (let i = 0; i < SLOT; i++) { const v = o[i] * up * drive; o[i] = 0.95 * v / sqrt(1 + v * v) / sqrt(drive) * (i > end ? (SLOT - 1 - i) / (SLOT - 1 - end) : 1); if (abs(o[i]) > 0.004) last = i; }
    const n = min(SLOT, last + 200);
    for (let i = 0; i < 200; i++) o[n - 1 - i] *= i / 200;
    return { samples: o.slice(0, n), root: song.root, says: song.layers.filter((l) => l.lead || !only || only.includes(l.key)).sort((a, b) => b.lead - a.lead).map((l) => spoken(l.name)) };
}
function tape(who) {                     // the one it plays next: worked out before, if there was time
    if (!parts.length || typeof Buffer === "undefined") return null;
    const key = likeness() + "/" + size + "/" + Object.values(scores).join() + (nature ? nature.curiosity : "") + (picked ? picked.map((e) => e.d).join() : ""), turn = who.turn || 0;
    let t = who.next;
    if (!t || t.key !== key || t.turn !== turn) t = who.next = { key, turn, work: singing(turn, undefined, callmix(turn)) };
    while (t.work) further(t);
    return t;
}
function further(t) {
    const r = t.work.next();
    if (r.done) { t.work = null; t.samples = r.value.samples; t.len = t.samples.length; t.root = r.value.root; t.says = r.value.says; t.back = r.value.back; }
}
let rehearsing = [];                     // what is being worked out, and for whom, a few milliseconds in each frame
function rehearse() {
    const { who, t } = rehearsing[0] || {}, b = who && who !== sheet ? herd.find((q) => q.s === who) : null, till = Date.now() + 3;
    if (!who) return;
    if (!t.work || who !== sheet && !b) { rehearsing.shift(); return; }
    const on = () => { try { do further(t); while (t.work && Date.now() < till); } catch (e) { rehearsing.shift(); if (who.next === t) who.next = null; } };
    if (b) withdoodle(b, on); else on();
}
function played(t) { if (!reel) reel = new Buffer("psxcries"); const at = tapeat * SLOT; tapeat = (tapeat + 1) % SLOTS; reel.poke(1, at, Array.from(t.samples)); return at; }
function shuffled(t) {                   // the samples in blocks, some of them read from elsewhere, as psx.sound.js does to a scene. It has a place of its own, after the others
    const n = t.len, block = clampto(Math.round(2 * RATE / pieces), 64, n), many = Math.ceil(n / block), rnd = dice(shuffle * 7919 + 13), from = [], o = new Float32Array(n), soft = min(48, block >> 2);
    for (let i = 0; i < many; i++) { const hit = rnd() < torn, other = floor(rnd() * many); from.push(hit ? other : i); }
    for (let i = 0; i < n; i++) {
        const k = floor(i / block), u = i - k * block, seam = (j) => (from[j] === undefined ? j : from[j]) - j;
        let g = 1;
        if (k && seam(k) !== seam(k - 1)) g = min(g, u / soft);
        if (k < many - 1 && seam(k) !== seam(k + 1)) g = min(g, (block - 1 - u) / soft);
        o[i] = (t.samples[from[k] * block + u] || 0) * g * min(1, (n - 1 - i) / 200);
    }
    if (!reel) reel = new Buffer("psxcries");
    reel.poke(1, SLOTS * SLOT, Array.from(o));
    return SLOTS * SLOT;
}
function cry(b, line) {                  // b: which of those in the scene, or none in its own patch. line: something to say, instead of its tune
    const who = b ? b.s : sheet, t = line || tape(who);
    if (!t) return;
    while (t.work) further(t);
    who.tape = t;
    if (!line) { t.notes = melody(t.turn); who.turn = t.turn + 1; who.next = { key: t.key, turn: who.turn, work: singing(who.turn, undefined, callmix(who.turn)) }; rehearsing.push({ who, t: who.next }); }
    const level = clampto(0.3 * pow(size / 1.7, 0.2) * (0.55 + scores.hp / 250 + scores.voice / 170), 0.1, 0.8), from = torn > 0.02 ? shuffled(t) : played(t);
    if (b) outlet(8, "cry", b.id, from, t.len, b.pos[0], b.y + size * 0.6, b.pos[2], level, 1.5 + size * 0.9, clampto((16 + 5 * size) * (0.7 + scores.voice / 150), 12, 220), b.s.name || "yours");
    else { outlet(8, "level", level); outlet(8, "play", from, from + t.len - 1, t.len / RATE * 1000); }
    if (b && (!line || chat && chat.yours)) introduce(b, line ? chat.manner : t.turn % 4 ? "variation " + t.turn % 4 : "its theme", t);
    if (line) return;
    say((name || "It") + ": " + t.says.join(", ") + ", " + Math.round(t.root) + " Hz, " + (t.turn % 4 ? "variation " + t.turn % 4 : "its theme"));
}

// ---------- 11. b: which of its layers sound ----------
// Every kind of part is a layer of the sound. Which of them join the leading one is drawn by lot, but the lot is seeded by the drawing and
// weighted by the attributes, so each doodle has habits of its own: a fierce one stamps, a quick one flaps, a charming one rings.
const SORTS = { heavy: /^(thud|stone|wood|clack|drum|creak|motor|grind|metal|squelch)$/, airy: /^(swish|flap|splash|rustle|rattle|hiss|puff|roar)$/ };
const sortof = (as) => SORTS.heavy.test(as) ? "heavy" : SORTS.airy.test(as) ? "airy" : "bright";
const leaning = { heavy: (T) => (T.attack + T.guard) / 198, airy: (T) => (T.glide + T.agility) / 198, bright: (T) => (T.magic + T.charm + T.sense) / 297 };
const MIXES = {                          // how likely each sort joins in: heavy, airy, bright
    "an echo": [0.03, 0.03, 0.06], "a question": [0.1, 0.25, 0.8], "an answer": [0.8, 0.2, 0.2], "a goodbye": [0.15, 0.8, 0.25], "in its own words": [0.8, 0.8, 0.8]
};
const lot = (word) => { let h = likeness(); for (const c of word) h = Math.imul(h ^ c.charCodeAt(0), 16777619); return dice(h)(); };
function mixof(manner) {                 // the layers for a reply, beside the leading one
    const m = MIXES[manner] || MIXES["in its own words"], rest = compose(0).layers.filter((l) => !l.lead).map((l) => { const s = sortof(l.as); return { l, by: m[["heavy", "airy", "bright"].indexOf(s)] + (manner === "an echo" ? 0 : 0.5 * (leaning[s](scores) - 0.3)) - lot(manner + "/" + l.key) }; });
    const some = rest.filter((r) => r.by > 0);
    if (!some.length && rest.length && manner !== "an echo") some.push(rest.reduce((a, b) => b.by > a.by ? b : a));       // one at least, or it would be an echo
    return some.map((r) => r.l);
}
function band() {                        // the two that join when you play harder, and how hard that is
    const T = scores, rest = compose(0).layers.filter((l) => !l.lead), first = clampto(0.35 + 0.25 * lot("first") - 0.15 * T.attack / 99 + 0.1 * (nature ? nature.calm : 50) / 99, 0.2, 0.65);
    const by = (l) => pow(larger(lot("band/" + l.key), 1e-6), 1 / (0.15 + leaning[sortof(l.as)](T)));
    return rest.sort((a, b) => by(b) - by(a)).slice(0, 2).map((l, i) => Object.assign({ from: i ? clampto(first + 0.18 + 0.17 * lot("second"), 0.4, 0.92) : first, up: sortof(l.as) === "bright" ? [0, 7, 12][floor(3 * lot("up/" + l.key))] : 0, late: 0.05 * lot("late/" + l.key) }, l));
}
function callmix(turn) {                 // its own calls: the theme with all it has, each variation with some of it
    if (turn % 4 === 0) return undefined;
    const rest = compose(0).layers.filter((l) => !l.lead).map((l) => ({ key: l.key, by: 0.3 + 0.5 * leaning[sortof(l.as)](scores) - lot("call" + turn % 4 + "/" + l.key) })).sort((a, b) => b.by - a.by);
    const some = rest.filter((r) => r.by > 0);
    return (some.length === rest.length ? some.slice(0, -1) : some).map((r) => r.key);       // never all, or it would sound like the theme
}
const spoken = (n) => n === "voice" ? "voice" : n.replace(/_/g, " ");

// ---------- 11a. they speak with each other ----------
// Whoever has a head or a sense organ hears a call within reach, turns to it, and may answer: with what it heard, in its own scale and
// voice; with a question; or with words of its own. Its nature decides which. Friends answer sooner, repeat more, and pick up a phrase.
let heed = 0, chat = null, quiet = 8, talking = 1, picked = null, chats = 0;
const organ = (q) => q.kind.gives && q.kind.gives.sense || q.recipe.kind === "creature.head", aware = (b) => b.s.parts.some(organ);
const apart = (a, b) => hypot(a.pos[0] - b.pos[0], a.pos[2] - b.pos[2]), known = (a, b) => { const v = (a.s.friends || {})[b.s.name]; return b.s.name && typeof v === "number" ? clampto(v, 0, 1) : 0; }, closeness = (a, b) => larger(known(a, b), known(b, a));      // by name: the ready-made ones forget, yours remember
function hears(a, b) { return a !== b && a.pos && b.pos && a.scene === b.scene && aware(a) && apart(a, b) < 10 + 40 * a.s.scores.sense / 99 + 0.12 * b.s.scores.voice + 1.5 * (a.s.size + b.s.size); }
function talk(v) { if (!inscene) return; talking = v === undefined ? 1 - talking : v ? 1 : 0; if (!talking) chat = null; quiet = 3; say(talking ? "They may speak with each other" : "They only answer when touched"); }
// a card on the screen, on foot: who it is, how well it knows you, and what of it you hear
let met = null, metcard = "";
function introduce(b, what, t) { if (!ridden) met = { b, what, with: t.says.join(" + "), left: 4 + t.len / RATE }; }
function meeting(dt) {
    if (met && ((met.left -= dt) <= 0 || !herd.includes(met.b) || ridden || easeled)) met = null;
    if (ridden) { metcard = ""; return; }
    const seen = met ? [String(met.b.s.name || "It").replace(/_/g, " "), Math.round(99 * (met.b.s.player || 0)), met.what, 0, "", met.with] : [0], card = seen.join("/");
    if (card === metcard || !met && !metcard) return;
    metcard = met ? card : ""; outlet(9, "duet", ...seen);
}
function overheard(b) {                  // you touched one: the others may answer
    const t = b.s.tape; if (!t || !t.notes) return;
    begun(b, t); chat.yours = true;
}
function begun(b, t) { chat = { by: b, last: null, heard: t.notes, left: 2 + floor(luck(++chats, b.id) * 3), wait: t.len / RATE, line: null, next: null }; prepare(); }
function prepare() {                     // who answers, and what: worked out while the other still sings
    const c = chat, ears = present().filter((a) => hears(a, c.by) && !(a === ridden && duet && duet.idle < 3));
    if (!ears.length || c.left <= 0) { c.next = null; return; }
    const keen = (a) => 0.4 + closeness(a, c.by) + a.s.nature.loyalty / 150 + a.s.nature.curiosity / 200 + (a === c.last ? 0.9 : 0) + 0.8 * luck(chats * 7 + c.left, a.id) - apart(a, c.by) / 60;
    const a = ears.reduce((m, q) => keen(q) > keen(m) ? q : m), roll = dice(a.id * 7919 + chats * 104729 + c.left);
    c.next = a; c.manner = ""; c.left--;
    c.wait += 0.12 + 0.5 * roll() * (1.4 - a.s.nature.curiosity / 99) * clampto(pow(a.s.size / 1.7, 0.28), 0.6, 2);
    withdoodle(a, () => {
        const r = reply(c.heard, closeness(a, c.by), roll, c.left <= 0);
        c.manner = r.manner; c.line = { key: "", turn: 1, notes: r.notes, work: singing(1, r.notes, r.layers.map((l) => l.key)) }; c.layers = r.layers; rehearsing.unshift({ who: a.s, t: c.line });
    });
}
function reply(heard, close, roll, last) {        // the one who answers is in hand
    const own = melody(1 + floor(roll() * 3)), said = heard.filter((e) => !e.quiet), many = clampto(own.length, 3, 9), chance = roll(), echo = 0.12 + 0.45 * close + nature.loyalty / 250, asks = echo + (1 - echo) * nature.curiosity / 160;
    const manner = !said.length ? "in its own words" : last ? "a goodbye" : chance < echo ? "an echo" : chance < asks ? "a question" : nature.calm / 99 > roll() * 0.9 ? "an answer" : "in its own words";
    let notes = own;
    const taken = said.slice(0, many).map((e) => ({ d: e.d, r: e.r }));
    if (manner === "an echo") { notes = taken; if (close < 0.6 && notes.length > 2) notes[1 + floor(roll() * (notes.length - 2))].d += roll() < 0.5 ? 1 : -1; }      // not quite right, until they know each other
    else if (manner === "a question") { notes = said.slice(-2).map((e) => ({ d: e.d, r: e.r * 0.8 })); const d = notes[notes.length - 1].d; notes.push({ d: d + 1, r: 0.5 }, { d: d + (roll() < 0.5 ? 3 : 4), r: 1.6 }); }
    else if (manner === "an answer") { const f = taken[0].d; notes = taken.map((e, i) => ({ d: i < 1 ? e.d : 2 * f - e.d, r: e.r })); notes[notes.length - 1] = { d: 0, r: 1.8 }; }
    else if (manner === "a goodbye") notes = [{ d: said[said.length - 1].d, r: 0.7 }, { d: 2, r: 0.7 }, { d: 0, r: 2 }];
    notes = notes.map((e) => Object.assign({}, e, { d: clampto(e.d, -5, 11) }));
    return { manner, notes, layers: mixof(manner) };
}
function converse(here, dt) {
    if (chat && [chat.by, chat.next].some((b) => b && (!herd.includes(b) || b.scene !== place))) chat = null;
    if (!chat) {
        if (!talking || easeled || here.length < 2) return;
        quiet -= dt;
        if (quiet > 0) return;
        quiet = 14 + 30 * luck(++chats, 3);
        const keen = here.filter((b) => b.pos && b !== ridden && aware(b) && here.some((a) => hears(a, b)));
        if (!keen.length) return;
        const b = keen.reduce((m, q) => q.s.nature.curiosity + 90 * luck(chats, q.id) > m.s.nature.curiosity + 90 * luck(chats, m.id) ? q : m);
        withdoodle(b, () => { touched = clock; cry(b); });
        begun(b, b.s.tape); return;
    }
    chat.wait -= dt;
    if (chat.wait > 0) return;
    if (!chat.next) { chat = null; befriended(here); quiet = 14 + 30 * luck(++chats, 5); return; }
    const c = chat, a = c.next, b = c.by, t = c.line, near = min(1, closeness(a, b) + 0.12);
    withdoodle(a, () => {
        touched = clock; cry(a, t);
        if (c.manner === "an echo" || near > 0.5) picked = c.heard.filter((e) => !e.quiet).slice(0, 3).map((e) => ({ d: e.d, r: e.r }));
    });
    for (const [p, q] of [[a, b], [b, a]]) if (q.s.name) (p.s.friends = p.s.friends || {})[q.s.name] = Math.round(near * 100) / 100;
    say((a.s.name || "It") + " to " + (b.s.name || "another") + ": " + c.manner + (c.layers.length ? ", with " + c.layers.slice(0, 4).map((l) => spoken(l.name)).join(", ") : ""));
    c.last = b; c.by = a; c.heard = t.notes; c.wait = t.len / RATE; c.line = null; prepare();
}
const own = (o, k) => Object.prototype.hasOwnProperty.call(o, k) ? o[k] : undefined;
const diary = (s) => (!s.maker && mine.find((d) => d.name === s.name)) || own(others, s.name) || {};        // where its memories are kept
function befriended(here) {              // they keep their friends, you among them, and what they picked up
    const some = here.filter((b) => b.s.name && b.s.name !== "__proto__" && (b.s.friends || b.s.player > 0.005));
    if (!some.length) return;
    readmine(); let new8 = false;
    for (const b of some) {
        const more = {}; if (b.s.player > 0.005) more.player = Math.round(b.s.player * 100) / 100; if (b.s.friends) more.friends = Object.assign({}, b.s.friends); if (b.s.picked) more.picked = b.s.picked;
        let d = diary(b.s);
        if (JSON.stringify([d.player, d.friends, d.picked]) === JSON.stringify([more.player, more.friends, more.picked])) continue;
        if (!mine.includes(d) && !own(others, b.s.name)) d = others[b.s.name] = {};
        Object.assign(d, more); new8 = true;
    }
    if (new8) writemine();
}
function remembered(s, d) {              // what the file says of its friends
    const f = d.friends && typeof d.friends === "object" ? Object.entries(d.friends).filter((e) => Number.isFinite(e[1])).slice(0, 200) : [], p = Array.isArray(d.picked) ? d.picked.slice(0, 3).filter((e) => e && Number.isFinite(e.d) && e.r > 0) : [];
    s.player = Number.isFinite(d.player) ? clampto(d.player, 0, 1) : 0;
    s.friends = f.length ? Object.fromEntries(f.map(([n, v]) => [n, clampto(v, 0, 1)])) : undefined;
    if (p.length) s.picked = p.map((e) => ({ d: clampto(e.d, -5, 11), r: min(e.r, 4) }));
}
function attend(b, dt) {                 // turn to who is singing, or who is about to answer; to you, if you touched it
    let at = null;
    b.turning = false;
    if (chat && aware(b) && b.pos) { const q = b === chat.by ? chat.next || chat.last : hears(b, chat.by) ? chat.by : null; at = q && q.pos; }
    if (!at && clock - touched < 3 && b !== ridden) at = you.at;
    let g = 0;
    if (at) {
        const to = atan2(-(at[2] - b.pos[2]), at[0] - b.pos[0]), off = atan2(sin(to - b.yaw), cos(to - b.yaw));
        if (chat && !b.moving && b !== ridden && stride.speed && abs(off) > 0.5) { const rate = 1.5 * tempo() * dt; b.yaw += clampto(off, -rate, rate); b.turning = true; }
        g = clampto(off, -1.1, 1.1);
    }
    b.heed = (b.heed || 0) + (g - (b.heed || 0)) * (1 - exp(-dt / 0.25));
}

// ---------- 11b. you play, and the one you ride sings ----------
// How closely it follows is friendship, and a little loyalty. A stranger sings its own tune, nudged your way; then it finds the nearest note of
// its own scale, late and sometimes wrong; then the right one, at once; and a close friend sings exactly what you play, as loud as you play it.
// A call is a finished recording, so for this it practises four notes, an octave apart, when you get on. They go round for as long as you hold.
const NSLOT = floor(RATE * 2.2), NOTES = (SLOTS + 1) * SLOT, SPREAD = [0, 12, -12, 24], DIGITS = "1234567890", SHIFTED = "!@#$%^&*()";
let octaves = 2, duet = null, savein = 40, tuneat = 0, noteid = 0;
// Size is in the pitch, as in its own calls: middle C is the C nearest to where it sings when touched, and the ten keys lie round that too.
let registers = 1;
function register(v) { registers = v ? 1 : 0; say(v ? "Each sings in the octave of its size" : "All sing in the octave you play"); }
const inits = (p) => registers ? p + 12 * Math.round((duet.home - 60) / 12) : p, lowest = () => duet.root + 12 * Math.round((duet.home - 6 * octaves - duet.root) / 12);
const midi = (f) => 69 + 12 * Math.log2(f / 440), follows = (s) => clampto(s.player || 0, 0, 1) * min(1, 0.8 + 0.4 * s.nature.loyalty / 99);       // few are more loyal than 50
const manner = (f) => f < 0.3 ? "goes its own way" : f < 0.6 ? "listens to you" : f < 0.85 ? "sings with you" : "sings as you play";
function numberkey(code) { const c = String.fromCharCode(code), i = DIGITS.indexOf(c); return i >= 0 ? i : SHIFTED.indexOf(c); }        // shift is held at a gallop
function closer(s, k) { s.player = min(1, (s.player || 0) + (1 - (s.player || 0)) * k * (0.6 + 0.8 * s.nature.loyalty / 99)); }
function acquaint(b, dt) {               // the way you go together: riding counts most
    const p = b.pos, q = b.trod; b.trod = [p[0], p[2]];
    if (q) { const d = hypot(p[0] - q[0], p[2] - q[1]); if (d < 3) { if (b === ridden) closer(b.s, d / 900); else if (b.moving) closer(b.s, d / 3000); } }
    if (b === ridden) { savein -= dt; if (savein <= 0) { savein = 40; keep(b.s); befriended([b]); inhand(b.s); } }
}
function* holding(want) {                // one note of whoever leads, of the doodle in hand: with a place to go round, if it can be held
    const song = compose(0), T = scores, o = new Float32Array(NSLOT), as = song.lead, rnd = dice(likeness() ^ 99);
    let f = clampto(want, 45, 1900), back = 0, n;
    yield;
    if (MODES[as]) { strike(o, { as, t: 0, f: f / semis(MODES[as].up || 0), a: 1, long: clampto(1.7 * song.slow, 1, 2.4), seed: 5, pure: 1 }, T); n = NSLOT; }
    else if (as === "string") { f = min(f, 1500); VOICES.string(o, { t: 0, f: f / 1.5, a: 1, long: 1.3 }, T, rnd); n = NSLOT; f = pitchof(o, f); }
    else {
        const start = floor(RATE * 0.35), turns = larger(1, Math.round(0.4 * f)), L = Math.round(2 * turns * RATE / f), X = 1500, A = VOWELS[floor(rnd() * 8)], deep = pow(1.7 / size, 0.22) * (song.neck ? 0.85 : 1), rough = T.attack / 99 * (song.jaw ? 1 : 0.55), air = 0.04 + 0.2 * T.glide / 99;
        f = 2 * turns * RATE / L; back = start; n = start + L + 1;      // whole turns, so the seam is not heard
        const k = [0, 1, 2].map((j) => { const c = min(A[j] * deep, 9000), r = exp(-PI * (70 + 40 * j + 60 * rough) / RATE); return [2 * r * cos(2 * PI * c / RATE), -r * r, 1 - r]; }), y = [0, 0, 0, 0, 0, 0];
        let tilt = 0, z = 0;
        for (let i = 0; i < n; i++) {
            const at = i * f / RATE, p = at % 1, rise = min(1, i / (RATE * 0.03)); let s = 0;
            if (as === "voice") {
                const pulse = (p < 0.42 ? sin(PI * p / 0.42) - 0.5 * sin(2 * PI * p / 0.42) : 0) * (floor(at) % 2 ? 1 : 1 - 0.6 * rough) + (rnd() - 0.5) * (air + 0.4 * rough * (p < 0.3)), x = pulse - 0.86 * tilt; tilt = pulse;
                for (let j = 0; j < 3; j++) { const v = k[j][0] * y[2 * j] + k[j][1] * y[2 * j + 1] + x * k[j][2] * 6; y[2 * j + 1] = y[2 * j]; y[2 * j] = v; s += v / (1 + j * 0.7); }
                s += 0.25 * pulse;
            } else if (as === "reed") { for (const r of [1, 1.5, 2]) s += (at * r % 1 < 0.35 ? 1 : -0.54) * 0.3; z += (s - z) * 0.3; s = z; }
            else { z += (rnd() * 2 - 1 - z) * 0.35; s = 0.55 * sin(2 * PI * at) + 0.12 * sin(6 * PI * at) + 0.06 * sin(4 * PI * at) + z * (0.08 + 0.4 * exp(-i / RATE * 25)); }        // what has no pitch of its own whistles
            o[i] = s * rise;
        }
        yield;
        const dark = 1 - exp(-2 * PI * mix(9000, 2600, pow(T.guard / 99, 2)) / RATE); z = 0;
        for (let i = 0; i < n; i++) { z += (o[i] - z) * dark; o[i] = z; }
        for (let i = 0; i < X; i++) { const u = i / X, j = n - 1 - X + i; o[j] = mix(o[j], o[j - L], u); }
        o[n - 1] = o[start];
    }
    yield;
    let loud = 0, now = 0; const drive = 1 + 3 * pow(T.attack / 99, 2);
    for (let i = 0; i < n; i++) { now += (o[i] * o[i] - now) / 2000; loud = larger(loud, now); }
    const up = 0.24 / sqrt(loud || 1e-9) * drive;
    for (let i = 0; i < n; i++) { const v = o[i] * up; o[i] = 0.95 * v / sqrt(1 + v * v) / sqrt(drive); }
    if (!back) for (let i = 0; i < 400; i++) o[n - 1 - i] *= i / 400;
    return { samples: o.slice(0, n), root: f, says: [as], back };
}
function pitchof(o, f) {                 // what a string really gives: the delay that fits best
    const from = 1500, long = 5000, around = RATE / f, fit = (d) => { let s = 0, a = 0; for (let i = from; i < from + long; i++) { s += o[i] * o[i + d]; a += o[i + d] * o[i + d]; } return s / sqrt(a || 1e-9); };
    let best = Math.round(around), most = -1e9;
    for (let d = larger(3, floor(around * 0.94) - 1); d <= around * 1.06 + 2; d++) { const v = fit(d); if (v > most) { most = v; best = d; } }
    const a = fit(best - 1), c = fit(best + 1), w = a - 2 * most + c;
    return RATE / (best + (w < 0 ? clampto(0.5 * (a - c) / w, -0.5, 0.5) : 0));
}
function warmup(b) {                     // as soon as you are on
    rehearsing = rehearsing.filter((q) => !q.t.held);
    withdoodle(b, () => {
        const song = compose(0), root = song.root, sung8 = song.list.filter((e) => e.of === song.leadkey).map((e) => midi(e.f)).sort((a, b) => a - b);
        duet = { root: midi(root), home: sung8.length ? sung8[sung8.length >> 1] : midi(root), scale: scaleof(), tune: melody(0), reeds: SPREAD.map((d, i) => ({ held: true, i, work: holding(root * semis(d)) })), down: [], sung: null, due: null, t: 0, idle: -4, card: "", yours: "", its: "", later: [], rings: [] };
        duet.band = band().map((l, i) => Object.assign(l, { hits: [0, 1].map((k) => ({ held: true, at: EXTRA + (2 * i + k) * HALF, want: midi(root) + 12 * k, work: striking(l, root * semis(12 * k)) })) }));
    });
    for (const t of [...duet.reeds, ...duet.band.flatMap((l) => l.hits)]) rehearsing.push({ who: b.s, t });
    outlet(11, "riding", 1);
}
function silence() {                     // off its back, or away
    if (!duet) return;
    if (duet.sung) outlet(8, "unsung", duet.sung.id);
    for (const r of duet.rings) outlet(8, "unsung", r.id);
    rehearsing = rehearsing.filter((q) => !q.t.held);
    duet = null; outlet(9, "duet", 0); outlet(11, "riding", 0);
}
function note(p, v) {                    // from a MIDI keyboard
    if (!ridden || !duet) { if (v > 0 && inscene) say("It sings with you while you ride: R"); return; }
    if (v > 0) press("m" + p, inits(p), clampto(v / 127, 0, 1), p); else lift("m" + p);
}
function number(i, on) {                 // ten notes, spread evenly: 1 is the lowest, 0 is one, two or three octaves above it
    if (!ridden || !duet) return;
    if (!on) { lift("k" + i); return; }
    const top = (3 + 0.35 * ridden.s.size) * 2.1;
    press("k" + i, lowest() + i * 12 * octaves / 9, 0.5 + 0.5 * min(1, abs(ridden.v) / top));       // no velocity on these: as loud as you are fast
}
function octave(by) { octaves = clampto(octaves + by, 1, 3); if (duet) duet.idle = 0; say("1 to 0 are ten notes over " + octaves + (octaves > 1 ? " octaves" : " octave")); }
function octavespan(v) { octaves = clampto(Math.round(+v || 2), 1, 3); }
function befriend(v) {                   // to hear what each stage is like, without the way there
    const b = herd.length ? nearest() : null; if (!b) return;
    b.s.player = clampto(v === undefined ? 1 : +v || 0, 0, 1); if (duet) duet.idle = 0;
    say((b.s.name || "It") + ": friendship " + Math.round(99 * b.s.player) + ", it " + manner(follows(b.s)));
}
function press(key, p, loud, played = p) {
    if (duet.down.some((q) => q.key === key)) return;
    const slur = duet.down.length > 0, q = { key, p, loud, played };
    duet.down.push(q); withdoodle(ridden, () => { closer(ridden.s, 0.004); answerto(q, slur); });
}
function lift(key) {
    const d = duet; if (!d) return;
    const top = d.down[d.down.length - 1]; d.down = d.down.filter((q) => q.key !== key);
    if (!top || top.key !== key) return;
    if (d.down.length) withdoodle(ridden, () => answerto(d.down[d.down.length - 1], true));
    else if (d.due) d.due.short = true; else if (d.sung) d.sung.off = larger(d.t, d.sung.on + 0.12);
}
function answerto(q, slur) {             // the doodle in hand makes up its mind
    const d = duet, f = follows(ridden.s), S = d.scale, l = S.length, height = (n) => S[(n % l + l) % l] + 12 * floor(n / l), x = q.p - d.root;
    let near = floor(x / 12) * l, wait = 0, p;
    for (let n = near - 1; n <= floor(x / 12) * l + l + 1; n++) if (abs(height(n) - x) < abs(height(near) - x)) near = n;
    const roll = dice(likeness() ^ ++tuneat * 7919);
    if (f < 0.3) { const own = d.tune[(tuneat - 1) % d.tune.length].d; p = d.root + height(own + clampto(near - own, -2, 2)); wait = 0.05 + 0.3 * roll(); }
    else if (f < 0.6) { if (roll() < 1.3 * (0.6 - f)) near += roll() < 0.5 ? 1 : -1; p = d.root + height(near); wait = 0.7 * (0.6 - f) * roll(); }
    else p = f < 0.85 ? d.root + height(near) : q.p;
    const trust = clampto((f - 0.25) / 0.6, 0, 1), level = clampto(0.3 * pow(size / 1.7, 0.2) * (0.55 + scores.hp / 250 + scores.voice / 170), 0.1, 0.8);
    d.idle = 0; d.yours = noted8(q.played);
    const hands = joined(q, q.loud);
    d.due = { p, hands, hard: q.loud, gain: level * (0.15 + 1.35 * mix(0.45, q.loud, trust)), at: d.t + wait, slur, short: false };
    if (wait < 0.02) sound8();
}
const NAMES = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"];
function noted8(p) { const n = Math.round(p), c = Math.round((p - n) * 100); return NAMES[(n % 12 + 12) % 12] + (floor(n / 12) - 1) + (abs(c) > 9 ? (c > 0 ? "+" : "") + c : ""); }
function sound8() {
    const d = duet, b = ridden, q = d.due; d.due = null;
    const ready = d.reeds.filter((t) => !t.work), t = (ready.length ? ready : d.reeds.slice(0, 1)).reduce((m, r) => abs(midi(r.root || 1) - q.p) < abs(midi(m.root || 1) - q.p) ? r : m);
    while (t.work) further(t);
    if (!t.put) { if (!reel) reel = new Buffer("psxcries"); reel.poke(1, NOTES + t.i * NSLOT, Array.from(t.samples)); t.put = true; }
    d.its = noted8(q.p); touched = clock;
    if (d.sung && q.slur && d.sung.t === t && t.back && d.sung.off === null) { d.sung.p = q.p; d.sung.gain = q.gain; }           // slides on
    else {
        if (d.sung) outlet(8, "unsung", d.sung.id);
        outlet(8, "unsung", b.id);         // no call of its own in between
        d.sung = { id: 1000000 + ++noteid, t, p: q.p, now: q.p, gain: q.gain, on: d.t, off: null };
        outlet(8, "sung", d.sung.id, NOTES + t.i * NSLOT, t.len, t.back, q.p - midi(t.root), q.gain, 1.5 + size * 0.9, clampto((16 + 5 * size) * (0.7 + scores.voice / 150), 12, 220), b.pos[0], b.y + size * 0.6, b.pos[2], b.s.name || "yours", ripped());
    }
    for (const l of q.hands) d.later.push({ l, p: q.p + l.up, at: d.t + l.late, gain: q.gain * mix(0.45, 0.85, clampto((q.hard - l.from) / 0.4, 0, 1)) });
    joining(d, b, d.t); d.its += q.hands.map((l) => " + " + spoken(l.name)).join("");
    if (q.short) d.sung.off = d.t + 0.18;
}
const ripped = () => Math.round(torn * 64) / 64;        // X tears the notes it is singing as much as its skin, and they heal together
function duetting(b, dt) {               // every frame, with it in hand
    const d = duet; if (!d) return;
    d.t += dt; d.idle += dt; if (d.down.length) d.idle = 0;
    if (d.due && d.t >= d.due.at) sound8();
    joining(d, b, d.t);
    const s = d.sung;
    if (s) {
        if (s.off !== null && d.t >= s.off) { outlet(8, "unsung", s.id); d.sung = null; }
        else {
            s.now += (s.p - s.now) * (1 - exp(-dt / mix(0.09, 0.012, clampto(follows(b.s), 0, 1))));
            const age = d.t - s.on, shake = s.t.back ? 0.22 * scores.charm / 99 * clampto(age - 0.25, 0, 1) * sin(2 * PI * 5.4 * age) : 0;
            outlet(8, "singing", s.id, s.now + shake - midi(s.t.root), s.gain, b.pos[0], b.y + size * 0.6, b.pos[2], ripped());
        }
    }
    const seen = d.idle < 4 ? [String(b.s.name || "It").replace(/_/g, " "), Math.round(99 * (b.s.player || 0)), manner(follows(b.s)), octaves, d.yours || "-", d.its || "-"] : [0], card = seen.join("/");
    if (card !== d.card) { d.card = card; outlet(9, "duet", ...seen); }
}

// What joins in when you play harder: each of the two others has two short samples, an octave apart, and rings out by itself.
const EXTRA = NOTES + SPREAD.length * NSLOT, HALF = floor(NSLOT / 2);
function* striking(l, f) {
    const T = scores, o = new Float32Array(HALF), song = compose(0), rnd = dice(likeness() ^ 55), e = { t: 0, as: l.as, f: clampto(f, 40, 1900), a: 1, long: clampto(song.slow, 0.6, 1.3), seed: floor(1e6 * lot("hit/" + l.key)), i: 0, n: 1, jaw: 0, neck: 0, trill: 0, v: 1, w: 4, up: 0, pure: 1 };
    yield;
    if (MODES[e.as]) strike(o, e, T); else if (AIRS[e.as]) breathe(o, e, T); else if (VOICES[e.as]) { e.long = min(e.long, 0.7); VOICES[e.as](o, e, T, rnd); }
    yield;
    let loud = 0, now = 0, last = 0; for (const v of o) { now += (v * v - now) / 1200; loud = larger(loud, now); }
    const up = 0.2 / sqrt(loud || 1e-9);
    for (let i = 0; i < HALF; i++) { const v = o[i] * up; o[i] = 0.95 * v / sqrt(1 + v * v); if (abs(o[i]) > 0.004) last = i; }
    const n = clampto(last + 200, 400, HALF); for (let i = 0; i < 200; i++) o[n - 1 - i] *= i / 200;
    return { samples: o.slice(0, n), root: e.f, says: [l.as], back: 0 };
}
function joined(q, effort) {             // how many join: the harder you play the more, as far as it trusts you
    const d = duet, f = follows(ridden.s), many = f < 0.3 ? 0 : f < 0.6 ? 1 : 2;
    return d.band.filter((l, i) => i < many && effort >= l.from);
}
function joining(d, b, now8) {           // those whose moment has come
    for (const x of d.later.filter((x) => now8 >= x.at)) {
        const t = x.l.hits.reduce((m, r) => abs(r.want - x.p) < abs(m.want - x.p) ? r : m);
        while (t.work) further(t);
        if (!t.put) { if (!reel) reel = new Buffer("psxcries"); reel.poke(1, t.at, Array.from(t.samples)); t.put = true; }
        const id = 2000000 + ++noteid, shift = clampto(x.p - midi(t.root), -24, 24);
        if (d.rings.length > 3) outlet(8, "unsung", d.rings.shift().id);
        d.rings.push({ id, shift, gain: x.gain, until: d.t + t.len / RATE / semis(shift) });
        outlet(8, "sung", id, t.at, t.len, 0, shift, x.gain, 1.5 + size * 0.9, clampto((16 + 5 * size) * (0.7 + scores.voice / 150), 12, 220), b.pos[0], b.y + size * 0.4, b.pos[2], b.s.name || "yours", ripped());
    }
    d.later = d.later.filter((x) => now8 < x.at); d.rings = d.rings.filter((r) => r.until > d.t);
    for (const r of d.rings) outlet(8, "singing", r.id, r.shift, r.gain, b.pos[0], b.y + size * 0.4, b.pos[2], ripped());
}

// ---------- 12. who made it, for psx.works.js ----------
function credit() {                      // title and lines, for the doodle in hand
    const n = {}, title = name && name !== "yours" ? name.charAt(0).toUpperCase() + name.slice(1).replace(/_/g, " ") : "Your doodle";
    for (const q of parts) { const k = q.recipe.kind.split(".")[1]; n[k] = (n[k] || 0) + q.copies.length; }
    const sorts = {}; for (const q of parts) { const a = q.recipe.kind.split(".")[0]; sorts[a] = (sorts[a] || 0) + q.made.area; }
    const best = Object.keys(scores).sort((a, b) => scores[b] - scores[a]).slice(0, 3), way = { walk: "walks", roll: "rolls", fly: "flies", swim: "swims" }[stride.way] || "stays put";
    return [title, maker === "AI" ? "Ready-made, AI-generated" : "Drawn by " + (maker || "you"), Object.keys(sorts).reduce((a, b) => sorts[b] > sorts[a] ? b : a) + ", " + size + " m tall, " + way,
        Object.keys(n).map((k) => n[k] > 1 ? n[k] + " " + (k === "leaf" ? "leaves" : /s$|foliage/.test(k) ? k : k + (/ch$|x$/.test(k) ? "es" : "s")) : k).join(", "), kindof + " type: " + best.map((k) => k.replace("_", " ") + " " + scores[k]).join(", ")];
}
