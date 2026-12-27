// psx.memory.js : what you have looked at, carried into the scenes that follow, in [v8 psx.memory.js].
// The longer the middle of the picture rests on something, the likelier it is to come back when the texture page is scrambled, or in a memory pull.
// Two kinds are kept. A glimpse is the middle of the picture as you saw it. A texture is the piece of the texture page you were looking at.
// in:  scene <name>, view <...>, scramble / share / recall <v>      from psx.scenes.js, outlet 12
//      geo main|hub jit_matrix <name>                               the geometry, to find what is behind the middle of the picture
//      jit_matrix <name>                                            the picture, only when asked for
//      memory 0.25 = share of a scramble that is remembered | pull 0.6 4 = a memory pull: so much of the page, gone after so many seconds
//      mix 0.5 = 0 only textures, 1 only glimpses | again 0|1 = also take glimpses while memories show: copies of copies
//      keep 0.9 = what is left of a memory at each new scene | crowd 0.34 = the most that one scene may take up | forget | flip 0|1 = glimpses are upside down
// out: 0 the memory page  1 psx.scenes.js  2 gate that lets one picture through  3 text
//      4 psx.overworld.js: chance <0 to 1>, a number made from everything remembered; -1 while there is nothing
autowatch = 1;
outlets = 5;

const SIDE = 8, CELL = 64, PAGE = SIDE * CELL, CELLS = SIDE * SIDE;      // the memory page: 8 x 8 memories of 64 x 64 pixels
const EVERY = 100, REACH = 150, SETTLE = 900, FIRST = { glimpse: 0.6, texture: 0.4 }, MOST = 64;       // ms between looks, how far, ms after a scene starts; seconds until it is worth keeping; how many of each kind
const { min, max: larger, abs, floor, sqrt, random } = Math;

let place = "", hub = "", hubnew = 0, index = {}, sheet = null, geos = {}, minds = { glimpse: new Map(), texture: new Map() };
let mixed = 0.5, twice = 0, left = 0.9, crowded = 0.34, turned = 0, dealt = 0;
let shown = { scramble: 0, memory: 0, recall: 0 }, last = 0, started = 0, ahead = null, steady = 0, asked = 0, wanted = null, told = "", talk = 0;
let page = null;

// ---------- what is behind the middle of the picture ----------
// Triangles are sorted into square cells of the ground plan. A ray then only meets those in the cells it passes over.
function sorted(name) {
    const m = new JitterMatrix(name), d = m.dim, n = (d.length ? d[0] * (d[1] || 1) : d) || 0;
    if (m.planecount != 12 || n < 3) return null;
    const v = new Float32Array(n * 12); m.copymatrixtoarray(v);
    const count = floor(n / 3), a = new Float32Array(count * 16);           // 3 corners, 3 texture coordinates, number of the object
    let x0 = 1e9, z0 = 1e9, x1 = -1e9, z1 = -1e9;
    for (let t = 0; t < count; t++) {
        const o = t * 16, p = t * 36;
        for (let c = 0; c < 3; c++) {
            const q = p + c * 12, x = v[q], z = v[q + 2];
            a[o + c * 3] = x; a[o + c * 3 + 1] = v[q + 1]; a[o + c * 3 + 2] = z; a[o + 9 + c * 2] = v[q + 3]; a[o + 10 + c * 2] = v[q + 4];
            if (x < x0) x0 = x; if (x > x1) x1 = x; if (z < z0) z0 = z; if (z > z1) z1 = z;
        }
        a[o + 15] = floor(sqrt(v[p + 5] * v[p + 5] + v[p + 6] * v[p + 6] + v[p + 7] * v[p + 7]) - 0.5);       // see psx.material.jxs
    }
    const cell = larger(1, sqrt((x1 - x0) * (z1 - z0) / 16000)), nx = floor((x1 - x0) / cell) + 1, nz = floor((z1 - z0) / cell) + 1, start = new Uint32Array(nx * nz + 1);
    const each = (f) => {
        for (let t = 0, o = 0; t < count; t++, o += 16) {
            const i0 = floor((min(a[o], a[o + 3], a[o + 6]) - x0) / cell), i1 = floor((larger(a[o], a[o + 3], a[o + 6]) - x0) / cell);
            const k0 = floor((min(a[o + 2], a[o + 5], a[o + 8]) - z0) / cell), k1 = floor((larger(a[o + 2], a[o + 5], a[o + 8]) - z0) / cell);
            for (let k = k0; k <= k1; k++) for (let i = i0; i <= i1; i++) f(k * nx + i, t);
        }
    };
    each((q) => { start[q + 1]++; });
    for (let q = 0; q < nx * nz; q++) start[q + 1] += start[q];
    const items = new Uint32Array(start[nx * nz]), at = start.slice();
    each((q, t) => { items[at[q]++] = t; });
    return { a, x0, z0, cell, nx, nz, start, items };
}
function behind(g, e, d) {               // -> distance, u, v, number of the object
    const { a, cell, nx, nz } = g, sx = d[0] > 0 ? 1 : -1, sz = d[2] > 0 ? 1 : -1, dx = abs(cell / (d[0] || 1e-9)), dz = abs(cell / (d[2] || 1e-9)), x = (e[0] - g.x0) / cell, z = (e[2] - g.z0) / cell;
    let i = floor(x), k = floor(z), tx = (d[0] > 0 ? i + 1 - x : x - i) * dx, tz = (d[2] > 0 ? k + 1 - z : z - k) * dz, t = 0, best = REACH, hit = null;
    while (t < best) {
        if (i >= 0 && k >= 0 && i < nx && k < nz) for (let q = g.start[k * nx + i]; q < g.start[k * nx + i + 1]; q++) {
            const o = g.items[q] * 16, ax = a[o], ay = a[o + 1], az = a[o + 2], bx = a[o + 3] - ax, by = a[o + 4] - ay, bz = a[o + 5] - az, cx = a[o + 6] - ax, cy = a[o + 7] - ay, cz = a[o + 8] - az;
            const px = d[1] * cz - d[2] * cy, py = d[2] * cx - d[0] * cz, pz = d[0] * cy - d[1] * cx, det = bx * px + by * py + bz * pz;
            if (abs(det) < 1e-12) continue;
            const wx = e[0] - ax, wy = e[1] - ay, wz = e[2] - az, u = (wx * px + wy * py + wz * pz) / det;
            if (u < 0 || u > 1) continue;
            const qx = wy * bz - wz * by, qy = wz * bx - wx * bz, qz = wx * by - wy * bx, v = (d[0] * qx + d[1] * qy + d[2] * qz) / det, far = (cx * qx + cy * qy + cz * qz) / det;
            if (v < 0 || u + v > 1 || far < 0.05 || far >= best) continue;
            best = far; hit = [far, a[o + 9] * (1 - u - v) + a[o + 11] * u + a[o + 13] * v, a[o + 10] * (1 - u - v) + a[o + 12] * u + a[o + 14] * v, a[o + 15]];
        }
        if (tx < tz) { t = tx; tx += dx; i += sx; } else { t = tz; tz += dz; k += sz; }
    }
    return hit;
}
function geo(which, _, name) { geos[which] = name; if (which == "hub") hubnew = 1; else index.main = undefined; }

// ---------- a new scene ----------
function scene(name) {
    if (name != place) for (const k in minds) {                         // memories fade, and the faintest go
        const list = [...minds[k]].filter((q) => q[1].pixels);
        for (const q of list) q[1].seconds *= left;
        minds[k] = new Map(list.sort((a, b) => b[1].seconds - a[1].seconds).slice(0, MOST));
    }
    if (hubnew) { hub = name; index.hub = undefined; hubnew = 0; }       // psx.scenes.js keeps this one loaded beside the others
    place = name; started = Date.now(); last = 0; ahead = null; wanted = null; outlet(2, 0);
    const k = name == hub ? "hub" : "main";
    try { if (index[k] === undefined) index[k] = geos[k] ? sorted(geos[k]) : null; sheet = opened("psx_" + name + ".png"); }
    catch (e) { index[k] = null; sheet = null; post("psx.memory: cannot read " + name + ": " + e + "\n"); }
    deal();
}
function opened(file) {                  // the texture page again, where a script can read it
    const m = new JitterMatrix(4, "char", 16, 16); m.adapt = 1; m.importmovie(file);
    const [w, h] = m.dim;
    if (!(h >= 128) || m.planecount != 4) return null;
    const px = new Uint8Array(w * h * 4); m.copymatrixtoarray(px); m.freepeer();
    return { px, w, h, over: px[1] < 60 && px[2] > 200 && px[3] < 60 };    // green mark first: it came in upside down
}

// ---------- looking ----------
function scramble(v) { shown.scramble = v; }
function recall(v) { shown.recall = v; }
function view(...a) {
    const now = Date.now(), g = index[place == hub ? "hub" : "main"];
    if (!last) last = now;
    if (now - last < EVERY) return;
    const dt = min((now - last) / 1000, 0.25), e = a.slice(1, 4), f = a.slice(10, 13);
    last = now;
    steady = ahead && f[0] * ahead[0] + f[1] * ahead[1] + f[2] * ahead[2] > 0.999 ? steady + 1 : 0; ahead = f;
    if (wanted && now - asked > 500) { wanted = null; outlet(2, 0); }     // no picture came
    if (++talk % 10 == 0) say();
    if (!g || now - started < SETTLE) return;
    const hit = behind(g, e, f);
    if (!hit) { see("glimpse", place + " sky:" + Math.round(Math.atan2(f[0], f[2]) * 2.5) + "," + Math.round(f[1] * 3), dt, now); return; }     // out of a window, or at the horizon
    const p = [0, 1, 2].map((i) => floor((e[i] + f[i] * hit[0]) / 4)), at = hit[3] + ":" + p.join(",");
    see("glimpse", place + " " + at, dt, now);
    if (!sheet) return;
    const n = sheet.w / CELL, u = min(larger(hit[1], 0), 0.9999), v = min(larger(1 - hit[2], 0), 0.9999), i = floor(u * n), k = floor(v * (sheet.h / CELL));
    see("texture", place + " " + i + "," + k, dt, now, i, k);
}
function see(kind, key, dt, now, i, k) {
    let m = minds[kind].get(key);
    if (!m) minds[kind].set(key, m = { scene: place, seconds: 0, pixels: null, next: FIRST[kind] });
    m.seconds += dt;
    if (m.seconds < m.next) return;
    if (kind == "texture") { m.next = 1e9; m.pixels = piece(i, k); return; }
    if (steady < 2 || wanted || haunted() && !twice) return;
    wanted = m; asked = now; outlet(2, 1);                              // the next picture comes back as jit_matrix
}
function haunted() { return shown.recall > 0 || dealt > 0 && shown.scramble > 0 && shown.memory > 0; }     // are memories showing now?
function plain(px) {                     // too even to be worth remembering
    let s = 0, q = 0;
    for (let o = 0; o < px.length; o += 3) { const l = 0.3 * px[o] + 0.59 * px[o + 1] + 0.11 * px[o + 2]; s += l; q += l * l; }
    const n = px.length / 3; return s / n < 6 || sqrt(larger(q / n - s * s / n / n, 0)) < 5;
}
function piece(i, k) {
    const px = new Uint8Array(CELL * CELL * 3), s = sheet;
    for (let y = 0; y < CELL; y++) for (let x = 0; x < CELL; x++) {
        const row = k * CELL + y, o = ((s.over ? s.h - 1 - row : row) * s.w + i * CELL + x) * 4, q = (y * CELL + x) * 3;
        px[q] = s.px[o + 1]; px[q + 1] = s.px[o + 2]; px[q + 2] = s.px[o + 3];
    }
    return plain(px) ? null : px;
}
function jit_matrix(name) {              // a picture: keep the square in the middle, a little over half as high
    outlet(2, 0);
    const mind = wanted; wanted = null;
    if (!mind) return;
    const m = new JitterMatrix(name), [w, h] = m.dim;
    if (m.type != "char" || m.planecount != 4 || !(h > 1)) { mind.next = 1e9; return; }
    const all = new Uint8Array(w * h * 4), s = floor(min(h * 0.54, w)), x0 = (w - s) >> 1, y0 = (h - s) >> 1, px = new Uint8Array(CELL * CELL * 3), levels = new Uint32Array(256);
    m.copymatrixtoarray(all);
    for (let y = 0; y < CELL; y++) for (let x = 0; x < CELL; x++) {
        const xa = floor(x * s / CELL), xb = larger(floor((x + 1) * s / CELL), xa + 1), ya = floor(y * s / CELL), yb = larger(floor((y + 1) * s / CELL), ya + 1), sum = [0, 0, 0], n = (xb - xa) * (yb - ya);
        for (let r = ya; r < yb; r++) for (let c = xa; c < xb; c++) { const o = ((turned ? h - 1 - y0 - r : y0 + r) * w + x0 + c) * 4; sum[0] += all[o + 1]; sum[1] += all[o + 2]; sum[2] += all[o + 3]; }
        const q = (y * CELL + x) * 3;
        for (let c = 0; c < 3; c++) px[q + c] = sum[c] / n;
        levels[larger(px[q], px[q + 1], px[q + 2])]++;
    }
    if (plain(px)) { mind.next = mind.seconds + 1; return; }
    let top = 255, over = CELL * CELL * 0.04;                           // it was lit once and will be lit again, so it is kept brighter than it looked
    while (top > 1 && (over -= levels[top]) > 0) top--;
    const gain = min(larger(235 / top, 1), 3);
    for (let q = 0; q < px.length; q++) px[q] = min(px[q] * gain, 255);
    mind.pixels = px; mind.next = mind.seconds * 4;                     // a better look replaces it
}

// ---------- the page ----------
// Cells are dealt by the time spent looking. No scene takes more than its share, and the scene you are in is left out: you can see that already.
function deck(kind, cells) {
    const list = [...minds[kind].values()].filter((m) => m.pixels && m.scene != place), sums = {}, out = [];
    if (!list.length || !cells) return out;
    let all = 0, sum = 0;
    for (const m of list) { sums[m.scene] = (sums[m.scene] || 0) + m.seconds; all += m.seconds; }
    const top = all * larger(crowded, 1 / Object.keys(sums).length), weight = list.map((m) => m.seconds * min(1, top / sums[m.scene]));
    for (const w of weight) sum += w;
    let x = random() * sum / cells, i = 0;
    for (let c = 0; c < cells; c++, x += sum / cells) { while (i < list.length - 1 && x > weight[i]) x -= weight[i++]; out.push(list[i]); }
    return out;
}
function deal() {
    const has = (k) => [...minds[k].values()].some((m) => m.pixels && m.scene != place), g = has("glimpse"), t = has("texture"), n = !g ? 0 : !t ? CELLS : Math.round(CELLS * mixed);
    const cards = deck("glimpse", n).concat(deck("texture", CELLS - n));
    for (let i = cards.length - 1; i > 0; i--) { const j = floor(random() * (i + 1)); [cards[i], cards[j]] = [cards[j], cards[i]]; }
    dealt = cards.length;
    if (dealt) {
        const px = new Uint8Array(PAGE * PAGE * 4);
        cards.forEach((m, c) => {
            for (let y = 0; y < CELL; y++) for (let x = 0; x < CELL; x++) {
                const o = (((c / SIDE | 0) * CELL + y) * PAGE + c % SIDE * CELL + x) * 4, q = (y * CELL + x) * 3;
                px[o] = 255; px[o + 1] = m.pixels[q]; px[o + 2] = m.pixels[q + 1]; px[o + 3] = m.pixels[q + 2];
            }
        });
        const mark = (y, r, g, b) => { const o = y * PAGE * 4; px[o + 1] = r; px[o + 2] = g; px[o + 3] = b; };        // as psx_bake.py does, so the shader finds which way up it is
        mark(0, 255, 0, 255); mark(PAGE - 1, 0, 255, 0);
        if (!page) page = new JitterMatrix(4, "char", PAGE, PAGE);
        page.copyarraytomatrix(px); outlet(0, "jit_matrix", page.name);
    }
    outlet(1, "remembers", dealt);
    say();
}

// ---------- settings ----------
function memory(v) { outlet(1, "memory", larger(0, min(v, 1))); }
function share(v) { shown.memory = v; }  // what is in force, from psx.scenes.js
function pull(amount, seconds) { outlet(1, "pull", amount === undefined ? 0.6 : amount, seconds === undefined ? 4 : seconds); }
function mix(v) { mixed = larger(0, min(v, 1)); if (place) deal(); }
function again(v) { twice = v ? 1 : 0; }
function keep(v) { left = larger(0, min(v, 1)); }
function crowd(v) { crowded = larger(0.05, min(v, 1)); }
function flip(v) { turned = v ? 1 : 0; }
function forget() { for (const k in minds) minds[k] = new Map(); wanted = null; deal(); }
function say() {
    const c = (k) => [...minds[k].values()].filter((m) => m.pixels).length, scenes = new Set([...minds.glimpse.values(), ...minds.texture.values()].filter((m) => m.pixels).map((m) => m.scene)).size;
    const text = c("glimpse") + " glimpses and " + c("texture") + " textures from " + scenes + (scenes == 1 ? " scene. " : " scenes. ") + (dealt ? "They can come up here." : "Nothing to remember here yet.") + (index[place == hub ? "hub" : "main"] ? "" : " (cannot see this scene's geometry)");
    if (text != told) { told = text; outlet(3, "set", text); }
    outlet(4, "chance", chance());
}
// The same memories always give the same number; a tenth of a second more of looking gives another one.
function chance() {
    let h = 2166136261, any = 0;
    for (const k in minds) for (const [key, m] of minds[k]) if (m.pixels) { any = 1; for (const c of k + key + Math.round(m.seconds * 10)) h = Math.imul(h ^ c.charCodeAt(0), 16777619); }
    h = Math.imul(h ^ (h >>> 16), 0x85ebca6b); h = Math.imul(h ^ (h >>> 13), 0xc2b2ae35);       // stir it, or near-equal memories would give near-equal numbers
    return any ? ((h ^ (h >>> 16)) >>> 0) / 4294967296 : -1;
}
function anything() {}                   // time and the rest, which are for psx.sound.js
