// psx.works.js : who made what you are looking at, in [js psx.works.js].
// Right-click something: its title and creator. Hold: a reticule that follows the mouse and drifts towards works from
// museums and open-models, with everything outlined in the colour of its source. The C key does the same as the button.
// Reads psx_<scene>_works.json and the object numbers in the geometry, both written by tools/build_scene.py.
// in:  scene <name>, view <...> every frame (psx.scenes.js, last outlet) | mouse, mouseidle, size (jit.world, right outlet)
//      doodles <count>, doodle <n> x y z rx ry rz <title> <lines ...>   what psx.doodle.js has out: centre and half size
//      easel <family> <part> <ink> <number> <side> <shape> <growth> <14 x r g b>   what you are drawing in the air; easel 0 = done
//      sketches <title> <hint> <row chosen> <name what r g b, for each row>   a list to choose from; sketches 0 = away
//      duet <name> <friendship> <how it follows> <octaves> <your note> <its note>   shown while you play to it; duet 0 = away
//      keydown / keyup <code> | seen 0|1 (psx.walk.js) | page = open the web page of the work that was shown last
//      drift 0..1 = how strongly the reticule is pulled, 0 = it just follows the mouse | linger 6 = seconds a credit stays
// out: 0 psx.material  1 label mesh  2 psx.label shader  3 psx.walk.js  4 text for the patch  5 jit.world  6 the doodles' own material
autowatch = 1;
outlets = 7;

var KIND = ["MUSEUM", "OPEN-MODELS", "YOUR OWN FILES", "AI-GENERATED", "DOODLE"];
var COLOR = [[1, 0.72, 0.2], [0.25, 0.85, 1], [0.45, 1, 0.45], [1, 0.35, 0.85], [1, 1, 0.92]];     // as in psx.material.jxs; doodles are chalk
var W = 640, H = 360, HOLD = 0.22, REACH = 0.6;    // label screen; seconds until a click is a hold; how far the pull goes, in half screen heights
var pull = 0.9, stay = 6;

var name = "", data = null, sounds = null, moving = {}, win = [1280, 720], mouseat = [0, 0];   // -1..1, right and up
var down = 0, since = 0, held = 0, last = 0, tick = 0, wires = 0, pick = 0, show = 0, open = 0, until = 0, sent = 0;
var aim = [0, 0], speed = [0, 0], focus = 0, target = 0, near = [], drawn = "", seenflag = 1;
var DOODLE = 100000, doodled = {}, drawn_n = 0;       // doodles are numbered from here, the scene's things from 1
var paper = null, menu = null, duo = null, papery = 0;           // what psx.doodle.js is drawing with
var cam = null, matrix = new JitterMatrix(12, "float32", 6);

function readjson(file) {
    var f = new File(file, "read"), text = "", part;
    if (!f.isopen) return null;
    while (f.position < f.eof) { part = f.readstring(16384); if (!part) break; text += part; }
    f.close();
    try { return JSON.parse(text); } catch (e) { post("psx.works: " + file + " is damaged\n"); return null; }
}
function scene(s) {
    name = s; release(); until = 0; show = 0; wires = pick = 0; focus = target = 0; near = []; drawn = "";
    data = readjson("psx_" + s + "_works.json"); sounds = readjson("psx_" + s + "_sound.json"); moving = {};
    if (data) {
        for (var i = 0; i < data.moving.length; i++) moving[data.moving[i]] = 1;
        outlet(0, ["param", "works_split"].concat(data.split));
    } else outlet(0, "param", "works_split", 0, 0, 0, 0);
    for (var k = 0; k < 4; k++) outlet(0, ["param", ["works_museum", "works_library", "works_own", "works_ai"][k]].concat(COLOR[k]));
    doodled = {}; drawn_n = 0;
    outlet(6, "param", "works_split", 0, 0, 9999, 9999); outlet(6, ["param", "works_own"].concat(COLOR[4])); outlet(6, "param", "works", 0); outlet(6, "param", "works_pick", 0);
    outlet(0, "param", "works", 0); outlet(0, "param", "works_pick", 0); outlet(1, "enable", 0); sent = 0;
}

// ---- input ----
function framed(w, h) { if (w < h) { W = 360; H = 640; } else { W = 640; H = 360; } drawn = ""; }          // psx.screen.js: the picture has another shape
var cardson = 1;
function cards(v) { cardson = v ? 1 : 0; drawn = ""; }          // the same: U hides what the doodles show by themselves. The list and the credits come when asked for
function narrow() { return W < 480; }
function size(w, h) { if (w > 0 && h > 0) win = [w, h]; }
function at(x, y) { mouseat = [clamp(2 * x / win[0] - 1, -1, 1), clamp(1 - 2 * y / win[1], -1, 1)]; }
function mouse() {                      // x y button command shift caps alt control left right middle
    var a = arrayfromargs(arguments);
    at(a[0], a[1]);
    if (a[9]) press(1); else if (down == 1) release();
}
function mouseidle() { mouse.apply(this, arguments); }
function keydown(code) { if (code == 99 || code == 67) press(2); }
function keyup(code) { if ((code == 99 || code == 67) && down == 2) release(); }
function press(by) {
    if (down) return;
    down = by; since = Date.now(); held = 0; focus = target = 0; near = []; tick = 0;
    aim = mouseat.slice(); speed = [0, 0];
    outlet(5, "getsize"); outlet(3, "aiming", 1);
}
function release() {
    if (!down) return;
    if (held && !focus) until = 0; else until = Date.now() + stay * 1000;
    down = 0; held = 0; outlet(3, "aiming", 0);
}
function seen(v) { seenflag = v; }
function drift(v) { pull = clamp(v, 0, 1); }
function linger(v) { stay = Math.max(v, 0.5); }
function page() { var w = work(focus); if (w && w.url) messnamed("max", "launchbrowser", w.url); }
function anything() {}
function doodle() {                     // they walk about, so this comes every frame
    var a = arrayfromargs(arguments), t = String(a[7]), was = doodled[a[0]];
    if (!was || was.title != t) was = doodled[a[0]] = { kind: 4 };
    was.title = t; was.credit = a.slice(8).map(String); was.box = a.slice(1, 7);
}
function easel() { var a = arrayfromargs(arguments); paper = a.length > 6 ? a : null; }
function duet() { var a = arrayfromargs(arguments); duo = a.length > 4 ? a : null; }
function sketches() { var a = arrayfromargs(arguments); menu = a.length > 2 ? a : null; }
function doodles(n) {
    for (var k = n + 1; k <= drawn_n; k++) delete doodled[k];
    drawn_n = n;
    if (focus > DOODLE && !work(focus)) focus = 0;
    if (target > DOODLE && !work(target)) target = 0;
}

// ---- where things are ----
function clamp(v, lo, hi) { return Math.min(hi, Math.max(lo, v)); }
function dot(a, b) { return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]; }
function work(id) { if (id > DOODLE) return doodled[id - DOODLE] || null; return data && id > 0 ? data.works[data.things[id - 1][0]] : null; }
function place(id) {                    // centre and half size, in the world
    if (id > DOODLE) return doodled[id - DOODLE].box;
    var t = data.things[id - 1];
    if (!moving[id]) return [t[1], t[2], t[3], t[4], t[5], t[6]];
    var r = Math.max(t[4], t[6]) * 1.1;
    return [t[1] + cam.home[0], t[2] + cam.home[1], t[3] + cam.home[2], r, t[5], r];
}
function onscreen(id) {                 // x, y, size on screen, distance; null when behind you
    var p = place(id), d = [p[0] - cam.eye[0], p[1] - cam.eye[1], p[2] - cam.eye[2]], z = dot(d, cam.fwd);
    if (z < 0.3) return null;
    var tx = dot(cam.right, cam.right), ty = dot(cam.up, cam.up);
    return [dot(d, cam.right) / tx / z, dot(d, cam.up) / ty / z, Math.max(p[3], p[4], p[5]) / Math.sqrt(ty) / z, Math.sqrt(dot(d, d))];
}
function clear(id) {
    var p = place(id);
    seenflag = 1;
    outlet(3, "sight", cam.eye[0], cam.eye[1], cam.eye[2], p[0], p[1], p[2], Math.max(p[3], p[4], p[5]) + 0.3);      // answers with "seen"
    return seenflag;
}
function score(s) { var x = (s[0] - mouseat[0]) * W / H, y = s[1] - mouseat[1]; return Math.max(0, Math.sqrt(x * x + y * y) - 0.8 * Math.min(s[2], 1.1)) + s[3] * 0.002; }
// the works the reticule could drift to: near the mouse, near enough, and not behind a wall
function look() {
    var i, s, list = [], reach = 140;
    for (i = 1; i <= data.split[2] + drawn_n; i++) {
        if (i > data.split[2]) { if (!doodled[i - data.split[2]]) continue; consider(DOODLE + i - data.split[2]); } else consider(i);
    }
    function consider(i) {
        s = onscreen(i);
        if (!s || s[3] > reach || Math.abs(s[0]) > 1.05 + s[2] * 0.6 || Math.abs(s[1]) > 1.05 + s[2] * 0.8) return;
        s = score(s) - (i == target ? 0.12 : 0) + (i > data.split[0] && i < DOODLE ? 0.08 : 0);
        if (s < REACH) list.push([s, i]);
    }
    list.sort(function (a, b) { return a[0] - b[0]; });
    target = 0;
    for (i = 0; i < Math.min(list.length, 6) && !target; i++) if (clear(list[i][1])) target = list[i][1];
}
// what is behind a point of the screen
function hit(x, y) {
    var d = [0, 1, 2].map(function (k) { return cam.fwd[k] + cam.right[k] * x + cam.up[k] * y; }), best = [], i, k, inside = 0, room = 1e9, sight;
    for (var j = 1; j <= data.split[3] + drawn_n; j++) {
        i = j <= data.split[3] ? j : DOODLE + j - data.split[3];
        if (i > DOODLE && !work(i)) continue;
        var p = place(i), t0 = -1e9, t1 = 1e9;
        for (k = 0; k < 3 && t0 <= t1; k++) {
            var o = p[k] - cam.eye[k], v = Math.abs(d[k]) < 1e-6 ? 1e-6 : d[k], a = (o - p[k + 3]) / v, b = (o + p[k + 3]) / v;
            t0 = Math.max(t0, Math.min(a, b)); t1 = Math.min(t1, Math.max(a, b));
        }
        if (t0 > t1 || t1 < 0) continue;
        if (t0 < 0) { k = p[3] * p[4] * p[5]; if (k < room) { room = k; inside = i; } continue; }       // you are in it: only if nothing else is there
        best.push([t0, i]);
    }
    best.sort(function (a, b) { return a[0] - b[0]; });
    // boxes are roomier than what is in them, so a work a little behind a plain shape wins if you can see it
    for (i = 0, k = 0; i < best.length && k < 4; i++) if (best[i][1] <= data.split[2] || best[i][1] > DOODLE) { k++; if (clear(best[i][1])) return best[i][1]; }
    for (i = 0; i < best.length && i < 6; i++) if (clear(best[i][1])) return best[i][1];
    if (d[1] < -0.03 * Math.sqrt(dot(d, d)) && data.split[3] < data.things.length) return data.things.length;     // the ground
    return inside;
}

// ---- every frame ----
function view() {
    var a = arrayfromargs(arguments), now = Date.now(), dt = last ? Math.min((now - last) / 1000, 0.1) : 0, i;
    last = now;
    cam = { walking: a[0], eye: a.slice(1, 4), right: a.slice(4, 7), up: a.slice(7, 10), fwd: a.slice(10, 13), home: a.slice(13, 16) };
    papery = (menu || cardson && (paper || duo)) && !down && now > until ? 1 : 0;
    if (papery) focus = 0;
    if (!down && show <= 0 && !sent && now > until && !papery) return;
    if (down) {
        if (!held && now - since > HOLD * 1000) held = 1;
        if (data) {
            if (held && tick % 4 == 0) look();
            steer(dt);
            if (tick % 4 == 0) {
                var s = target && held ? onscreen(target) : null, f;
                f = s && Math.abs(s[0] - aim[0]) * W / H < Math.max(s[2] * 0.9, 0.09) && Math.abs(s[1] - aim[1]) < Math.max(s[2] * 0.9, 0.09) ? target : hit(aim[0], aim[1]);
                focus = f;
            }
        }
        tick++;
        if (held && cam.walking) {                      // at the edge of the picture the view turns, so you can look for more
            var ex = edge(mouseat[0]), ey = edge(mouseat[1]);
            if (ex || ey) outlet(3, "look", -ex * 75 * dt, ey * 45 * dt);
        }
    }
    var on = down || now < until || papery;
    wires = ease(wires, held ? 1 : 0, dt, 0.09); show = ease(show, on ? 1 : 0, dt, on ? 0.05 : 0.2);
    pick = ease(pick, focus && on ? (held ? 0.85 + 0.15 * Math.sin(now / 160) : now > until - stay * 1000 + 900 ? 0.18 : 0.8) : 0, dt, 0.07);
    open = ease(open, held ? (target && focus == target ? 1 : 1.7) : 3, dt, 0.08);
    draw();
    outlet(0, "param", "works", wires); outlet(0, "param", "works_pick", pick); outlet(0, "param", "works_focus", focus > DOODLE ? 0 : focus);
    outlet(6, "param", "works", wires); outlet(6, "param", "works_pick", focus > DOODLE ? pick : 0); outlet(6, "param", "works_focus", focus > DOODLE ? focus - DOODLE : 0);
    outlet(2, "param", "aim", (aim[0] + 1) * W / 2, (1 - aim[1]) * H / 2, open);
    outlet(2, "param", "show", show, wires); outlet(2, "param", "screen", W, H);
    if (show > 0 && !sent) { outlet(1, "enable", 1); sent = 1; }
    if (show <= 0 && wires <= 0 && pick <= 0) { outlet(1, "enable", 0); sent = 0; drawn = ""; }
}
function ease(v, to, dt, seconds) { v = to + (v - to) * Math.exp(-dt / seconds); return Math.abs(v - to) < 0.004 ? to : v; }
function edge(v) { return Math.abs(v) < 0.8 ? 0 : (Math.abs(v) - 0.8) / 0.2 * (v < 0 ? -1 : 1); }
function steer(dt) {                    // a spring towards the mouse, bent towards the nearest work
    var goal = mouseat.slice(), k, s = held && target ? onscreen(target) : null;
    if (!held) { aim = goal; return; }
    if (s) {
        var w = Math.min(1, 1.7 * clamp(1 - score(s) / REACH, 0, 1)) * pull;
        for (k = 0; k < 2; k++) goal[k] += (clamp(s[k], -0.95, 0.95) - goal[k]) * w;
    }
    var f = 9, e = Math.exp(-f * dt);                   // critically damped: drifts in without wobbling
    for (k = 0; k < 2; k++) { var x = aim[k] - goal[k], b = speed[k] + f * x; aim[k] = goal[k] + (x + b * dt) * e; speed[k] = (speed[k] - f * b * dt) * e; }
}

// ---- drawing: one mesh of small squares, made again only when the words change ----
var cells = [], EXTRA = "\u2013\u2014\u2018\u2019\u201c\u201d\u2026";
function glyph(c) {
    var n = c.charCodeAt(0);
    if (n >= 32 && n < 127) return n - 30;
    if (n >= 160 && n < 384) return n - 160 + 97;
    n = EXTRA.indexOf(c);
    return n >= 0 ? n + 321 : 33;       // or a question mark
}
function square(x, y, w, h, n, c, a, r) {
    // r = reticule: x y are where it moves to as it opens, and [dx, dy] is added after that
    var u = n % 32 * 8, v = Math.floor(n / 32) * 16, i, q = [[0, 0], [1, 0], [1, 1], [0, 0], [1, 1], [0, 1]];
    for (i = 0; i < 6; i++) {
        var p = q[i], px = r ? x : x + p[0] * w, py = r ? y : y + p[1] * h;
        cells.push([px, py, 0, (u + p[0] * 8) / 256, (v + p[1] * 16) / 256, r ? 1 : 0, r ? r[0] + p[0] * w : 0, r ? r[1] + p[1] * h : 0, c[0], c[1], c[2], a]);
    }
}
function text(s, x, y, c) { for (var i = 0; i < s.length; i++) if (s.charAt(i) != " ") square(x + i * 8, y, 8, 16, glyph(s.charAt(i)), c, 1); }
function wrap(s, n) {
    var out = [""], words = s.split(" "), i;
    for (i = 0; i < words.length; i++) {
        var w = words[i];
        while (w.length > n) { out.push(w.substr(0, n)); w = w.substr(n); }
        if (out[out.length - 1].length + w.length + 1 > n) out.push(w); else out[out.length - 1] += (out[out.length - 1] ? " " : "") + w;
    }
    return out.filter(function (l) { return l; });
}
function summary() {                    // nothing there: what the whole scene is made of
    var out = [], i, ai = 0, w = data.works.slice().sort(function (a, b) { return a.kind - b.kind; });
    for (i = 0; i < w.length; i++) if (w[i].kind == 3) ai++; else out.push([w[i].title.length > 40 ? w[i].title.substr(0, 39) + "\u2026" : w[i].title, (w[i].credit[0] || "").replace(/^(By|3D model:) /, ""), COLOR[w[i].kind]]);
    return { list: out.slice(0, 7), more: Math.max(0, out.length - 7), ai: ai };
}
function draw() {
    if (papery) { if (paper && cardson) card(); else if (menu) rows(); else song(); return; }
    var w = work(focus), key = (data ? 1 : 0) + "/" + focus + (focus > DOODLE && w ? w.title + w.credit.join() : "") + "/" + drawn_n + "/" + held + "/" + (down ? 1 : 0), i, c, x = 18, y, lines = [];
    if (!w && !down && drawn) return;
    if (held && !w) key = "legend";
    if (key == drawn) return;
    drawn = key; cells = [];
    c = w ? COLOR[w.kind] : [0.8, 0.8, 0.85];
    if (w) {
        lines.push([KIND[w.kind], c]);
        wrap(w.title, narrow() ? 40 : 46).slice(0, 3).forEach(function (l) { lines.push([l, [1, 1, 1]]); });
        w.credit.forEach(function (l) { wrap(l, narrow() ? 40 : 46).slice(0, narrow() ? 3 : 2).forEach(function (m) { lines.push([m, [0.72, 0.72, 0.78]]); }); });
        outlet(4, "set", w.title + ".  " + w.credit.join(".  "));
    } else if (!data) lines = [["No credits for this scene yet.", [1, 1, 1]], ["Build it again to add them.", [0.72, 0.72, 0.78]]];
    else if (!held) {
        var s = summary(), cols = narrow() ? 40 : 74;
        lines.push(["IN THIS SCENE", c]);
        s.list.forEach(function (l) { wrap(l[0] + ", " + l[1], cols).slice(0, 1).forEach(function (m) { lines.push([m, l[2]]); }); });
        var out = [], k; for (k in doodled) out.push(doodled[k]);
        if (s.more) lines.push(["and " + s.more + " more", [0.72, 0.72, 0.78]]);
        out.slice(0, 2).forEach(function (q) { lines.push([("Doodle: " + q.title + ", " + q.credit[0].charAt(0).toLowerCase() + q.credit[0].slice(1)).substr(0, cols), COLOR[4]]); });
        if (out.length > 2) lines.push(["and " + (out.length - 2) + " more doodle" + (out.length > 3 ? "s" : ""), [0.72, 0.72, 0.78]]);
        if (s.ai) lines.push([s.ai + " AI-generated shapes and surfaces", COLOR[3]]);
        if (sounds) {
            sounds.credits.slice(0, 4).forEach(function (l) { lines.push([("Sound: " + l).substr(0, cols), COLOR[2]]); });
            if (sounds.credits.length > 4) lines.push(["and " + (sounds.credits.length - 4) + " more sounds", [0.72, 0.72, 0.78]]);
            if (sounds.generated) lines.push([sounds.generated + " AI-generated sound" + (sounds.generated > 1 ? "s" : ""), COLOR[3]]);
        }
    }
    if (lines.length) {
        var wide = 0;
        lines.forEach(function (l) { wide = Math.max(wide, l[0].length * 8); });
        y = H - 16 - lines.length * 16;
        square(x - 8, y - 5, wide + 18, lines.length * 16 + 10, 1, [0.02, 0.02, 0.04], 0.72);
        square(x - 8, y - 5, 3, lines.length * 16 + 10, 1, c, 1);
        for (i = 0; i < lines.length; i++) text(lines[i][0], x + 2, y + i * 16, lines[i][1]);
    }
    if (held) {
        var yours = data && data.split[2] > data.split[1];
        x = 18;
        square(10, 8, narrow() ? 330 : (yours ? 382 : 316) + (drawn_n ? 72 : 0), narrow() && (yours || drawn_n) ? 38 : 20, 1, [0.02, 0.02, 0.04], 0.6);
        var low = 0, names = narrow() ? [0, 1, 3, 2, 4] : [0, 1, 2, 3, 4], j;
        for (j = 0; j < 5; j++) { i = names[j]; if (i == 2 && !yours || i == 4 && !drawn_n) continue; if (narrow() && j > 2 && !low) { low = 18; x = 18; } square(x, 13 + low, 9, 9, 1, COLOR[i], 1); text(["Museum", "open-models", "Yours", "AI-generated", "Doodle"][i], x + 13, 10 + low, [0.9, 0.9, 0.94]); x += [74, 114, 66, 122, 0][i]; }
        // four corners that close in, and a dot
        [[-1, -1], [1, -1], [-1, 1], [1, 1]].forEach(function (q) {
            square(q[0] * 11, q[1] * 11, 7, 2, 1, c, 1, [q[0] > 0 ? -7 : 0, q[1] > 0 ? -2 : 0]);
            square(q[0] * 11, q[1] * 11, 2, 7, 1, c, 1, [q[0] > 0 ? -2 : 0, q[1] > 0 ? -7 : 0]);
        });
        square(0, 0, 2, 2, 1, [1, 1, 1], 1, [-1, -1]);
    }
    if (!cells.length) square(0, 0, 0, 0, 1, c, 0);
    put();
}
function card() {                       // the part and the ink you draw with, and all the inks in a row
    var key = "easel/" + paper.slice(0, 8).join(), i, x = 18, y = H - 120, n = Number(paper[3]), wide = 330, c = paper.slice(8 + n * 3, 11 + n * 3), dim = [0.72, 0.72, 0.78];
    if (key == drawn) return;
    drawn = key; cells = [];
    square(x - 8, y - 5, wide, 114, 1, [0.02, 0.02, 0.04], 0.72);
    square(x - 8, y - 5, 3, 114, 1, c, 1);
    text(paper[1] + ", " + paper[2], x + 2, y, [1, 1, 1]);
    text(paper[0] + (paper[4] == "3/4" ? ", 3/4 view" : ", from the " + paper[4]), x + 2, y + 16, dim);
    text("F shape", x + 2, y + 32, dim); text(String(paper[5]), x + 82, y + 32, [1, 1, 1]);
    text("G growth", x + 2, y + 48, dim); text(String(paper[6]), x + 82, y + 48, [1, 1, 1]);
    text("T one/two", x + 2, y + 64, dim); text(String(paper[7]), x + 82, y + 64, [1, 1, 1]);
    for (i = 0; i < 14; i++) {
        if (i == n) square(x + i * 15, y + 82, 15, 15, 1, [1, 1, 1], 1);
        square(x + 2 + i * 15, y + 84, 11, 11, 1, paper.slice(8 + i * 3, 11 + i * 3), 1);
    }
    text(", . part   I ink", x + 182, y, dim); text("V side", x + 254, y + 16, dim); text("Z undo  Y redo", x + 190, y + 64, dim);
    put();
}
function rows() {                       // a list to choose from
    var key = "list/" + menu.join("/"), n = (menu.length - 3) / 5, i, x = 18, slim = narrow(), hint = slim ? wrap(String(menu[1]).replace(/  +/g, " "), 38) : [String(menu[1])], high = 30 + n * 16 + hint.length * 16, y = H - 16 - high, c, on;
    if (key == drawn) return;
    drawn = key; cells = [];
    square(x - 8, y - 5, slim ? 336 : 488, high + 10, 1, [0.02, 0.02, 0.04], 0.8);
    square(x - 8, y - 5, 3, high + 10, 1, COLOR[4], 1);
    text(String(menu[0]), x + 2, y, COLOR[4]);
    for (i = 0; i < n; i++) {
        c = menu.slice(3 + i * 5, 8 + i * 5); on = i == Number(menu[2]);
        if (on) square(x - 3, y + 22 + i * 16, slim ? 329 : 481, 16, 1, [1, 1, 1], 0.2);
        square(x + 2, y + 25 + i * 16, 9, 9, 1, c.slice(2), 1);
        text(String(c[0]).substr(0, 26), x + 18, y + 22 + i * 16, on ? [1, 1, 1] : [0.8, 0.8, 0.85]);
        text(slim ? String(c[1]).split(",")[0].substr(0, 10) : String(c[1]).substr(0, 29), x + 238, y + 22 + i * 16, [0.72, 0.72, 0.78]);
    }
    for (i = 0; i < hint.length; i++) text(hint[i], x + 2, y + high - 16 * (hint.length - i), [0.72, 0.72, 0.78]);
    put();
}
function song() {                       // you play, it sings
    var key = "duet/" + duo.join("/"), x = 18, y = H - 88, dim = [0.72, 0.72, 0.78], i, n = Number(duo[1]);
    if (key == drawn) return;
    drawn = key; cells = [];
    square(x - 8, y - 5, 330, 82, 1, [0.02, 0.02, 0.04], 0.72);
    square(x - 8, y - 5, 3, 82, 1, COLOR[4], 1);
    text(String(duo[0]).substr(0, 16) + (Number(duo[3]) == 0 ? ": " : " ") + duo[2], x + 2, y, [1, 1, 1]);
    text("friendship", x + 2, y + 18, dim); text(String(n), x + 290, y + 18, [1, 1, 1]);
    square(x + 92, y + 23, 190, 7, 1, [0.25, 0.24, 0.32], 1);
    if (n > 0) square(x + 92, y + 23, Math.max(2, 190 * n / 99), 7, 1, COLOR[4], 1);
    if (Number(duo[3]) == 0) {           // on foot: what of it you hear
        var says = String(duo[5]), cut = says.length > 39 ? says.lastIndexOf(" + ", 39) : says.length;
        text(says.substr(0, cut), x + 2, y + 36, [1, 1, 1]); text(says.substr(cut + 1, 39), x + 2, y + 54, [1, 1, 1]);
        put(); return;
    }
    text("you " + duo[4], x + 2, y + 36, dim); text(String("it " + duo[5]).substr(0, 25), x + 108, y + 36, [1, 1, 1]);
    text("1 to 0 = " + duo[3] + (Number(duo[3]) > 1 ? " octaves" : " octave") + "   - + changes", x + 2, y + 54, dim);
    put();
}
function put() {
    var i, old = matrix;
    matrix = new JitterMatrix(12, "float32", cells.length);
    for (i = 0; i < cells.length; i++) matrix.setcell1d.apply(matrix, [i].concat(cells[i]));
    outlet(1, "jit_matrix", matrix.name);
    old.freepeer();
}
