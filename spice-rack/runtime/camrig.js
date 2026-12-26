// camrig.js : walk / fly / orbit camera for [v8 camrig.js] in Max 9,
// with optional per-frame signals for screen-space effects
//
// WIRING
//   [jit.world myctx @enable 1]  middle outlet (draw bang) and dump outlet -> [v8 camrig.js]
//   [key]   left outlet -> [prepend keydown] -> [v8]
//   [keyup] left outlet -> [prepend keyup]   -> [v8]
//   [modifiers 20] left outlet -> [change] -> [prepend sprint] -> [v8]
//   [loadbang] -> (sendwindow idlemouse 1, sendwindow mousewheel 1) -> [jit.world]
//   [v8] outlet 1 -> [jit.gl.camera myctx @tripod 0 @locklook 0]
//   [v8] outlet 2 -> mode / speed reports for a HUD (optional)
//   [v8] outlet 3 -> [route ssao dof ...] -> your effects (optional, silent until you add hooks)
//
// CONTROLS
//   walk:  drag = look, WASD/arrows = walk level at eye height, wheel = walking speed
//   fly:   drag = look, WASD/arrows = move along the view, Q/E = down/up, wheel = dolly
//   orbit: drag = orbit, shift-drag = pan, option/alt-drag = dolly, wheel = zoom
//   walk and fly: hold shift while moving = sprint; let go = brake back to walking speed
//   all:   -/= = speed, F = home, Tab = next mode
//
// MOVING THE CAMERA
//   mode walk|fly|orbit, home, sethome, stop, enable 0|1, idlelook 0|1
//   store <name>          save the view and mode
//   recall <name>         glide there
//   cut <name>            jump there and raise the "cut" signal
//   teleport x y z [yaw pitch]   jump, x y z = eye position
//   drive right up fwd yaw pitch   constant motion, units and degrees per second (0s to stop)
//   wind x y z            weather velocity in units per second, y is negative for falling
//   lens <degrees>, clip <near> <far>, viewsize <w> <h>
//   any name in `params`, e.g. "smooth 0.2"
//
// WALK SPACE
//   sprint 0|1 (shift), tuned with sprintmult, sprintup and brake in `params`
//   ground <y>, bounds minx minz maxx maxz, nobounds, clearwalls
//   wall <name> minx minz maxx maxz, unwall <name>
//
// EFFECT HOOKS (outlet 3)
//   hook <target> <signal> [paramname]   -> each frame: <target> param <paramname> <values>
//   hookset <target> <signal> <signal> ...   several at once, param names = signal names
//   unhook <target> [signal], unhookall
//   e.g. "hook dof focus focal_distance" gives "dof param focal_distance 3.2"
//   Signals are listed in SIGNALS below. In a JXS shader, take matrices, camera position and
//   clip planes from Jitter's own state bindings instead (VIEW_MATRIX, CAM_PROJECTION_MATRIX,
//   PREV_VIEW_PROJECTION_MATRIX, CAMERA_POSITION, NEAR_CLIP ...).

autowatch = 1;
inlets = 1;
outlets = 3;

// ---------- tunable parameters ----------
const params = {
    movespeed: 2.0,     // world units per second
    sprintmult: 6.0,    // sprint speed = movespeed * this
    sprintup: 0.6,      // seconds from walking speed to full sprint
    brake: 1.6,         // seconds from full sprint back to walking speed
    looksens: 0.25,     // degrees per pixel
    pansens: 0.0015,    // fraction of distance per pixel
    dollysens: 0.005,   // zoom exponent per pixel
    wheelsens: 0.08,    // zoom exponent per wheel unit
    smooth: 0.12,       // position: seconds to close ~63% of the gap (0 = instant)
    looksmooth: 0.05,   // rotation: same
    focussmooth: 0.25,  // focus distance: same
    eyeheight: 1.65,    // walk mode, above ground
    bodyradius: 0.3,    // walk mode, distance kept from walls and bounds
    fixeddt: 0,         // seconds per frame; set e.g. 0.016667 for repeatable tests
    mindist: 0.2,
    maxdist: 80.0,
    pitchlimit: 89.0
};

// ---------- actions: rebind keys here only ----------
// value = [right, up, forward]
const MOVE_KEYS = {
    w: [0, 0, 1],  up: [0, 0, 1],
    s: [0, 0, -1], down: [0, 0, -1],
    a: [-1, 0, 0], left: [-1, 0, 0],
    d: [1, 0, 0],  right: [1, 0, 0],
    q: [0, -1, 0], e: [0, 1, 0]
};
const TAP_KEYS = {
    f: () => home(),
    tab: () => mode(MODES[(MODES.indexOf(cammode) + 1) % MODES.length]),
    "-": () => setspeed(params.movespeed / 1.25),
    "=": () => setspeed(params.movespeed * 1.25)
};

// ---------- state ----------
// "goal" is where input wants the camera; "cur" is the smoothed camera.
// The eye always equals target - forward * dist, so both modes share one state.
const MODES = ["walk", "fly", "orbit"];
let homeview = { target: [0, params.eyeheight, 0], yaw: 0, pitch: 0, dist: 5 };
let goal = clone(homeview);
let cur = clone(homeview);
let cammode = "walk";
let enabled = 1;
let idle = 0;
let lastmouse = null;   // [x, y], or null when the next event must not make a delta
let lasttime = 0;
let lastsent = "";
const held = new Set();
let sprinting = 0;         // is shift down
let boost = 1;             // current speed as a multiple of movespeed
let heading = null;        // last travel direction, for coasting to a stop
const shots = {};
let rates = [0, 0, 0, 0, 0];   // from "drive"
let groundy = 0;
let limits = null;
const walls = {};
const optics = { lens: 45, near: 0.1, far: 100, aspect: 16 / 9 };
let windvel = [0.5, -1.2, 0.2];
const drifted = [0, 0, 0];     // wind added up over time, so changing it never makes flakes jump
let focusgoal = 5, focuscur = 5, focustarget = null;

// ---------- per-frame update ----------
function bang() {
    const now = Date.now();
    let dt = lasttime ? Math.min((now - lasttime) / 1000, 0.1) : 0;
    if (params.fixeddt > 0) dt = params.fixeddt;
    lasttime = now;
    if (!enabled) return;

    applykeys(dt);
    applydrive(dt);
    if (cammode === "walk") {
        const eye = eyeof(goal);
        eye[1] = groundy + params.eyeheight;
        seteye(goal, eye);
    }

    const k = ease(params.smooth, dt);
    const kr = ease(params.looksmooth, dt);
    const from = eyeof(cur);   // read before the angles change
    cur.yaw = approach(cur.yaw, goal.yaw, kr);
    cur.pitch = approach(cur.pitch, goal.pitch, kr);
    if (cammode === "orbit") {
        // smooth the pivot and radius, so orbits follow an arc
        cur.dist = approach(cur.dist, goal.dist, k);
        cur.target = approach3(cur.target, goal.target, k);
    } else {
        // smooth the eye, so looking around never shifts the viewpoint
        cur.dist = goal.dist;
        seteye(cur, approach3(from, eyeof(goal), k));
    }
    // effects first, camera last: both belong to the frame about to render
    sendhooks(dt);
    send();
}

function ease(seconds, dt) { return seconds > 0 ? 1 - Math.exp(-dt / seconds) : 1; }

// Lands exactly on the goal once it is close. Without this the camera creeps
// for seconds after input stops and accumulating effects never converge.
function approach(v, to, k) { return Math.abs(to - v) < 1e-4 ? to : v + (to - v) * k; }
function approach3(a, b, k) { return a.map((v, i) => approach(v, b[i], k)); }

function applydrive(dt) {
    if (rates[0] || rates[1] || rates[2]) walk(rates[0] * dt, rates[1] * dt, rates[2] * dt);
    if (rates[3] || rates[4]) look(rates[3] * dt, rates[4] * dt);
}

function applykeys(dt) {
    let r = 0, u = 0, f = 0;
    for (const name of held) {
        const m = MOVE_KEYS[name];
        r += m[0]; u += m[1]; f += m[2];
    }
    const len = Math.hypot(r, u, f);
    const top = Math.max(params.sprintmult, 1);
    const want = sprinting && len > 0 && cammode !== "orbit" ? top : 1;
    const before = boost;
    const seconds = want > boost ? params.sprintup : params.brake;
    const change = seconds > 0 ? (top - 1) * dt / seconds : Infinity;
    boost = want > boost ? Math.min(want, boost + change) : Math.max(want, boost - change);

    // distance from the average speed over the frame, so braking is the same at any frame rate
    const s = params.movespeed * dt * (before + boost) / 2;
    if (len > 0) {
        heading = { dir: [r / len, u / len, f / len], yaw: goal.yaw, pitch: goal.pitch };
        walk(heading.dir[0] * s, heading.dir[1] * s, heading.dir[2] * s);
    } else if (before > 1 && heading) {
        // keys released at speed: roll on in the same direction until braked to walking pace
        walk(heading.dir[0] * s, heading.dir[1] * s, heading.dir[2] * s, heading);
    }
}

function send() {
    const p = eyeof(cur);
    const q = quatof(cur);
    const sig = p.concat(q).map(v => v.toFixed(6)).join(" ");
    if (sig === lastsent) return;
    lastsent = sig;
    outlet(0, "quat", q[0], q[1], q[2], q[3]);
    outlet(0, "position", p[0], p[1], p[2]);
}

// ---------- screen-space effect hooks ----------
// Each signal returns a list. now/prev = { eye, right, up, fwd, quat } for this and the last frame.
let hooks = [];            // [{ target, signal, param }]
let prev = null;           // null means there is no valid previous frame
let cutpending = true;     // the first frame has no history either
let stillframes = 0;
let frameindex = 0;
let clock = 0;

const SIGNALS = {
    // history control: for temporal AO/GI/SSR, TAA, accumulation, feedback, motion blur
    cut: c => [c.cut],                    // 1 for one frame after a jump: drop history
    still: c => [stillframes],            // frames since the camera last moved
    dt: c => [c.dt],                      // seconds this frame advanced
    clock: c => [clock],                  // summed dt: repeatable when fixeddt is set
    // motion: fade noise, history weight or blur while moving
    speed: c => [Math.hypot(...c.vel)],   // units per second
    sprint: c => [params.sprintmult > 1 ? (boost - 1) / (params.sprintmult - 1) : 0],   // 0 walk, 1 full sprint
    turn: c => [c.turn],                  // degrees per second
    viewvel: c => c.vel,                  // velocity as right, up, forward
    // weather
    wind: () => windvel,
    drift: () => drifted,                 // how far the air has moved so far
    // optics
    focus: c => [focuscur],               // focus depth along the view, in world units
    tanfov: c => [c.tan * optics.aspect, c.tan],   // half extents at depth 1, x and y
    clip: c => [optics.near, optics.far],
    jitter: c => [halton(frameindex % 8 + 1, 2) - 0.5, halton(frameindex % 8 + 1, 3) - 0.5],
    // camera basis: for jit.gl.pix, or wherever JXS state bindings can't be used
    pos: c => c.now.eye,      right: c => c.now.right,
    up: c => c.now.up,        fwd: c => c.now.fwd,
    prevpos: c => c.prev.eye, prevright: c => c.prev.right,
    prevup: c => c.prev.up,   prevfwd: c => c.prev.fwd
};

function sendhooks(dt) {
    const now = { eye: eyeof(cur), right: right(cur), up: camup(cur), fwd: forward(cur), quat: quatof(cur) };
    // on a cut, previous = current, so reprojection and velocity come out as zero
    const old = cutpending || !prev ? now : prev;
    const step = now.eye.map((v, i) => v - old.eye[i]);
    const angle = 2 * Math.asin(clamp(chord(now.quat, old.quat) / 2, 0, 1)) * 2 * 180 / Math.PI;
    const inv = dt > 0 ? 1 / dt : 0;
    const moved = cutpending || Math.hypot(...step) > 1e-6 || angle > 1e-4;
    stillframes = moved ? 0 : stillframes + 1;

    if (focustarget) focusgoal = Math.max(optics.near, dot(focustarget.map((v, i) => v - now.eye[i]), now.fwd));
    focuscur = cutpending ? focusgoal : approach(focuscur, focusgoal, ease(params.focussmooth, dt));

    clock += dt;
    for (let i = 0; i < 3; i++) drifted[i] += windvel[i] * dt;
    if (hooks.length) {
        const c = {
            dt: dt,
            now: now, prev: old, cut: cutpending ? 1 : 0, turn: angle * inv,
            vel: [dot(step, now.right) * inv, dot(step, now.up) * inv, dot(step, now.fwd) * inv],
            tan: Math.tan(rad(optics.lens) / 2)
        };
        for (const h of hooks) outlet(2, h.target, "param", h.param, ...SIGNALS[h.signal](c));
    }
    prev = now;
    cutpending = false;
    frameindex++;
}

function hook(target, signal, param) {
    if (!Object.prototype.hasOwnProperty.call(SIGNALS, signal)) {
        error("camrig: unknown signal " + signal + ". Use: " + Object.keys(SIGNALS).join(" ") + "\n");
        return;
    }
    const name = param === undefined ? signal : param;
    hooks = hooks.filter(h => !(h.target === target && h.param === name));
    hooks.push({ target: target, signal: signal, param: name });
}
function hookset(target, ...signals) { for (const s of signals) hook(target, s); }
function unhook(target, signal) {
    hooks = hooks.filter(h => h.target !== target || (signal !== undefined && h.signal !== signal));
}
function unhookall() { hooks = []; }

// focus on a fixed depth, or track a world point (e.g. a raytest hit from jit.phys.world)
function focusdist(d) { focustarget = null; focusgoal = d; }
function focuspoint(x, y, z) { focustarget = [x, y, z]; }

function wind(x, y, z) { windvel = [x, y, z]; }
function lens(v) { optics.lens = v; outlet(0, "lens_angle", v); }
function clip(n, f) { optics.near = n; optics.far = f; outlet(0, "near_clip", n); outlet(0, "far_clip", f); }
function viewsize(w, h) { if (w > 0 && h > 0) optics.aspect = w / h; }

// ---------- camera operations (also usable from MIDI, OSC, gamepad) ----------
function look(dyaw, dpitch) {
    const eye = eyeof(goal);
    goal.yaw += dyaw;
    goal.pitch = clamp(goal.pitch + dpitch, -params.pitchlimit, params.pitchlimit);
    if (cammode !== "orbit") seteye(goal, eye);
}

function pan(dx, dy) {
    goal.target = add(goal.target, right(goal), dx);
    goal.target = add(goal.target, camup(goal), dy);
}

// amount > 0 moves closer
function dolly(amount) {
    if (cammode === "orbit") {
        goal.dist = clamp(goal.dist * Math.exp(-amount), params.mindist, params.maxdist);
    } else {
        goal.target = add(goal.target, forward(goal), amount * params.movespeed);
    }
}

// fly: forward follows the view. walk and orbit: forward stays level.
function walk(r, u, f, facing) {
    const d = facing || goal;
    const fw = cammode === "fly" ? forward(d) : forward({ yaw: d.yaw, pitch: 0 });
    const rt = right(d);
    const step = [0, 1, 2].map(i => rt[i] * r + fw[i] * f);
    if (cammode === "walk") {
        // one axis at a time, so you slide along walls instead of sticking;
        // in short hops, so a sprint can't jump through a thin wall
        const eye = eyeof(goal);
        const hops = Math.max(1, Math.ceil(Math.hypot(step[0], step[2]) / Math.max(params.bodyradius, 0.05)));
        const dx = step[0] / hops, dz = step[2] / hops;
        for (let i = 0; i < hops; i++) {
            if (free(eye[0] + dx, eye[2])) eye[0] += dx;
            if (free(eye[0], eye[2] + dz)) eye[2] += dz;
        }
        seteye(goal, eye);
        return;
    }
    step[1] += u;
    goal.target = add(goal.target, step, 1);
}

function free(x, z) {
    const b = params.bodyradius;
    if (limits && (x < limits[0] + b || z < limits[1] + b || x > limits[2] - b || z > limits[3] - b)) return false;
    return !Object.values(walls).some(w => x > w[0] - b && z > w[1] - b && x < w[2] + b && z < w[3] + b);
}

function ground(y) { groundy = y; }
function bounds(x0, z0, x1, z1) { limits = [Math.min(x0, x1), Math.min(z0, z1), Math.max(x0, x1), Math.max(z0, z1)]; }
function nobounds() { limits = null; }
function wall(name, x0, z0, x1, z1) {
    walls[name] = [Math.min(x0, x1), Math.min(z0, z1), Math.max(x0, x1), Math.max(z0, z1)];
}
function unwall(name) { delete walls[name]; }
function clearwalls() { for (const name of Object.keys(walls)) delete walls[name]; }
function drive(...v) { rates = [0, 1, 2, 3, 4].map(i => v[i] || 0); }

// ---------- mouse input from jit.world ----------
// x y button cmd/ctrl shift caps option/alt ctrl(mac) left right middle
function mouse(...a) {
    const down = a[2];
    if (!enabled || !down) { lastmouse = null; return; }
    drag(a[0], a[1], a[4], a[6]);
}

function mouseidle(...a) {
    if (!enabled || !idle || cammode === "orbit") { lastmouse = null; return; }
    drag(a[0], a[1], 0, 0);
}

function mouseidleout() { lastmouse = null; }

function drag(x, y, shift, alt) {
    if (lastmouse) {
        const dx = x - lastmouse[0];
        const dy = y - lastmouse[1];
        if (cammode === "orbit" && shift) {
            const s = params.pansens * goal.dist;
            pan(-dx * s, dy * s);
        } else if (cammode === "orbit" && alt) {
            dolly(-dy * params.dollysens);
        } else {
            look(-dx * params.looksens, -dy * params.looksens);
        }
    }
    lastmouse = [x, y];
}

// Assumes the last value is the vertical scroll amount. Check yours with [print].
function mousewheel(...a) {
    if (!enabled || !a.length) return;
    const amount = clamp(a[a.length - 1], -5, 5) * params.wheelsens;
    if (cammode === "walk") setspeed(params.movespeed * Math.exp(amount));
    else dolly(amount);
}

// ---------- keyboard input from [key] / [keyup] ----------
function keydown(code) {
    if (!enabled) return;
    const name = keyname(code);
    if (MOVE_KEYS[name]) held.add(name);
    else if (TAP_KEYS[name]) TAP_KEYS[name]();
}

function sprint(v) { sprinting = v ? 1 : 0; }

function keyup(code) { held.delete(keyname(code)); }

function keyname(code) {
    const special = { 9: "tab", 28: "left", 29: "right", 30: "up", 31: "down" };
    // lower case, so pressing shift mid-move can't leave "W" stuck
    return special[code] || String.fromCharCode(code).toLowerCase();
}

// ---------- control messages ----------
function mode(name) {
    if (!MODES.includes(name)) { error("camrig: mode is walk, fly or orbit\n"); return; }
    if (name === cammode) return;
    goal = clone(cur);   // modes share state, so switching never jumps
    cammode = name;
    lastmouse = null;
    outlet(1, "mode", cammode);
}

function enable(v) {
    const on = v ? 1 : 0;
    if (on && !enabled) cutpending = true;   // something else may have moved the camera
    enabled = on;
    stop();
    lastsent = "";
}
function idlelook(v) { idle = v ? 1 : 0; lastmouse = null; }
function stop() { held.clear(); boost = 1; rates = [0, 0, 0, 0, 0]; lastmouse = null; }
function sethome() { homeview = clone(goal); }
function home() { glide(homeview); }
function store(name) { shots[name] = { view: clone(goal), mode: cammode }; }

function recall(name) {
    if (!shots[name]) { error("camrig: no stored view called " + name + "\n"); return false; }
    mode(shots[name].mode);
    glide(shots[name].view);
    return true;
}
function cut(name) { if (recall(name)) snap(); }

function teleport(x, y, z, yaw, pitch) {
    if (yaw !== undefined) goal.yaw = yaw;
    if (pitch !== undefined) goal.pitch = clamp(pitch, -params.pitchlimit, params.pitchlimit);
    seteye(goal, [x, y, z]);
    snap();
}

function snap() { boost = 1; cur = clone(goal); cutpending = true; }

function glide(view) {
    goal = clone(view);
    // take the short way round
    goal.yaw = cur.yaw + ((((view.yaw - cur.yaw) % 360) + 540) % 360) - 180;
}

function setspeed(v) {
    params.movespeed = clamp(v, 0.01, 1000);
    outlet(1, "speed", params.movespeed);
}

function anything(...a) {
    if (Object.prototype.hasOwnProperty.call(params, messagename) && typeof a[0] === "number") {
        params[messagename] = a[0];
    }
}

// ---------- math (Y up, camera looks down -Z, angles in degrees) ----------
function rad(d) { return d * Math.PI / 180; }
function clamp(v, lo, hi) { return Math.min(hi, Math.max(lo, v)); }
function clone(s) { return { target: s.target.slice(), yaw: s.yaw, pitch: s.pitch, dist: s.dist }; }
function add(p, dir, s) { return [p[0] + dir[0] * s, p[1] + dir[1] * s, p[2] + dir[2] * s]; }
function dot(a, b) { return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]; }
// distance between unit quaternions, ignoring sign (q and -q are the same rotation)
function chord(a, b) {
    return Math.min(Math.hypot(...a.map((v, i) => v - b[i])), Math.hypot(...a.map((v, i) => v + b[i])));
}
function halton(i, base) {
    let f = 1, r = 0;
    for (; i > 0; i = Math.floor(i / base)) { f /= base; r += f * (i % base); }
    return r;
}

function forward(s) {
    const y = rad(s.yaw), p = rad(s.pitch);
    return [-Math.sin(y) * Math.cos(p), Math.sin(p), -Math.cos(y) * Math.cos(p)];
}
function right(s) {
    const y = rad(s.yaw);
    return [Math.cos(y), 0, -Math.sin(y)];
}
function camup(s) {
    const y = rad(s.yaw), p = rad(s.pitch);
    return [Math.sin(y) * Math.sin(p), Math.cos(p), Math.cos(y) * Math.sin(p)];
}
function seteye(s, eye) { s.target = add(eye, forward(s), s.dist); }
function eyeof(s) { return add(s.target, forward(s), -s.dist); }

// yaw about world Y, then pitch about local X; order is x y z w
function quatof(s) {
    const y = rad(s.yaw) / 2, p = rad(s.pitch) / 2;
    return [
        Math.cos(y) * Math.sin(p),
        Math.sin(y) * Math.cos(p),
        -Math.sin(y) * Math.sin(p),
        Math.cos(y) * Math.cos(p)
    ];
}
