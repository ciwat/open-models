// psx.walk.js : camrig.js (github.com/ciwat/camrig) for the PSX scenes, in [v8 psx.walk.js].
// Everything camrig does still works. Added here:
//   space = jump, gravity, standing on and bumping into real scene geometry, slopes, head bob,
//   streets that repeat without a hitch.
//   walkscene <name> [0|1]   load psx_<name>_walk.json and go to its start; 0 = load but stay off
//   jump, respawn, shift x y z (move the camera and its history: no cut, speed kept)
//   gatespot [reach]         find a clear, reachable place about that far from the start (outlet 2: gate x y z yaw)
//   easelup 0|1              psx.doodle.js is drawing: leave F to it
//   aiming 0|1               the mouse is busy with psx.works.js: don't look around with it
//   sight x y z  x y z reach  is anything in the way from one point to within reach of another? (outlet 2: seen 0|1)
//   hear n  x y z  x y z reach  the same for psx.sound.js (outlet 2: heard n 0|1)
//   potspot                  find level ground for psx.cauldron.js in front of you (outlet 2: pot x y z size, or pot none)
//   tread n  x y z  r tall step   the floor there for psx.doodle.js, coming from height y, and is there room for something so wide and tall? (outlet 2: tread n y 0|1)
//   ride x y z bob yaw size speed beat cut floor   sit on something psx.doodle.js moves: where the saddle is, every frame. The camera draws back to suit its size.
//                            Meanwhile outlet 2 says reins forward right up run saddle, and Tab changes between behind and in the saddle
//   dismount x y z r         get down beside it
//   brew <gravity> <pace>    what its contents do to falling and walking, 1 1 = nothing
//   keep <name>              keep that scene's walking data in memory
//   Extra signals: air (0|1), lap (times round a repeating street)
//   Extra reports from outlet 2: step walk|run, jump, land <speed>   (use them for sounds)
//   Extra params: see "jumping and head bob" below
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
//   walk:  drag = look, WASD/arrows = walk, space = jump, wheel = walking speed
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
    pitchlimit: 89.0,
    // jumping and head bob
    jumpheight: 1.25,   // units, holding space; a quick tap jumps about half as high
    gravity: 15.0,      // units per second squared
    stepheight: 0.45,   // ledges this high are walked up without jumping
    headroom: 0.15,     // body height above the eyes
    maxslope: 0,        // ground steeper than this (rise over run) can't be walked up, 0 = no limit
    coyote: 0.1,        // seconds after leaving a ledge when a jump still counts
    jumpbuffer: 0.12,   // seconds before landing when a jump is remembered
    bob: 1.0,           // head bob amount, 0 = off
    bobwalk: 0.035,     // height of the bob when walking, units
    bobrun: 0.075,      // and at full sprint
    stride: 0.8,        // distance per step when walking
    striderun: 1.5      // and at full sprint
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
    f: () => cammode === "walk" && scenedata ? respawn() : home(),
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
let scenedata = null;      // from psx_<scene>_walk.json
let feet = 0;              // height of the body's feet
let fall = 0;              // vertical speed, up is positive
let grounded = true;
let lag = 0;               // eye height still to catch up after a step, so kerbs feel smooth
let knees = { y: 0, v: 0 };   // a spring that dips the view on landing
let sincefloor = 0, sincejump = 9;
let stridephase = 0, bobbing = 0, laps = 0;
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
    if (rider) { riding(dt); sendhooks(dt); send(); return; }
    if (leaving) settling(dt);

    travelled = 0;
    applykeys(dt);
    applydrive(dt);
    strideby(travelled, dt);
    if (cammode === "walk") {
        gravity(dt);
        wrap();
        const eye = eyeof(goal);
        eye[1] = feet + params.eyeheight;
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
        const eye = approach3(from, eyeof(goal), k);
        if (cammode === "walk") {              // jumps are not smoothed, or they would feel like jelly
            lag = approach(lag, 0, ease(0.07, dt));
            bend(dt);
            eye[1] = feet + params.eyeheight + lag + knees.y;
        }
        seteye(cur, eye);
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
        if (!m) continue;      // space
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
    const s = hurry * params.movespeed * dt * (before + boost) / 2;
    if (len > 0) {
        heading = { dir: [r / len, u / len, f / len], yaw: goal.yaw, pitch: goal.pitch };
        walk(heading.dir[0] * s, heading.dir[1] * s, heading.dir[2] * s);
    } else if (before > 1 && heading) {
        // keys released at speed: roll on in the same direction until braked to walking pace
        walk(heading.dir[0] * s, heading.dir[1] * s, heading.dir[2] * s, heading);
    }
}

// ---------- jumping, falling and head bob ----------
function gravity(dt) {
    const eye = eyeof(goal), x = eye[0], z = eye[2];
    sincejump += dt;
    if (grounded) {
        const floor = floorat(x, z, feet + params.stepheight);
        if (floor >= feet - params.stepheight) {       // up or down a kerb or a slope
            lag += feet - floor;
            feet = floor;
            sincefloor = 0;
        } else { grounded = false; fall = 0; }
    }
    if (!grounded) sincefloor += dt;
    if (sincejump <= params.jumpbuffer && sincefloor <= params.coyote) {
        fall = Math.sqrt(2 * params.gravity * params.jumpheight);
        grounded = false; sincefloor = 9; sincejump = 9;
        outlet(1, "jump");
    }
    if (grounded || dt <= 0) return;
    const n = Math.max(1, Math.ceil(dt / 0.01)), h = dt / n;
    for (let i = 0; i < n; i++) {
        // letting go of space cuts the jump short
        const g = heavy * params.gravity * (fall > 0 && !held.has(" ") && !autojump ? 2.2 : 1);
        const before = feet;
        feet += fall * h - g * h * h / 2;
        fall = Math.max(fall - g * h, -30);
        const top = feet + params.eyeheight + params.headroom;
        const roof = fall > 0 ? ceilingat(x, z, top - 0.1) : Infinity;
        if (top > roof) { feet -= top - roof; fall = 0; }
        if (fall > 0) { feet = Math.max(feet, terrain(x, z)); continue; }     // jumping up a slope
        const floor = floorat(x, z, Math.max(before, feet) + params.stepheight);       // catches a ledge you only just miss
        if (feet <= floor) {
            lag += feet - floor;
            feet = floor;
            grounded = true;
            sincefloor = 0;
            autojump = false;
            outlet(1, "land", Math.abs(fall));
            knees.v -= Math.min(Math.abs(fall) * 0.35, 3) * params.eyeheight / 1.65;
            fall = 0;
            return;
        }
    }
}
function bend(dt) {        // critically damped, so it settles without bouncing
    if (!knees.y && !knees.v) return;
    const w = 14, a = knees.v + w * knees.y, e = Math.exp(-w * dt);
    knees = { y: (knees.y + a * dt) * e, v: (knees.v - w * a * dt) * e };
    if (Math.abs(knees.y) < 2e-4 && Math.abs(knees.v) < 2e-3) knees = { y: 0, v: 0 };
}
let autojump = false;      // a jump from a message, not from a held key
function jump() { sincejump = 0; autojump = true; }

function strideby(distance, dt) {
    const run = SIGNALS.sprint()[0], moving = grounded && distance > 1e-5;
    bobbing = approach(bobbing, moving ? 1 : 0, ease(0.12, dt));
    if (!moving) return;
    const before = Math.floor(stridephase);
    stridephase += distance / Math.max(params.stride + (params.striderun - params.stride) * run, 0.05);
    if (Math.floor(stridephase) !== before) outlet(1, "step", run > 0.5 ? "run" : "walk");
}
// down on every step, swaying to the side on every other one
function viewpoint() {
    const p = leaving ? add(eyeof(cur), leaving, 1) : eyeof(cur);
    if (cammode !== "walk" || !bobbing || !params.bob) return p;
    const run = SIGNALS.sprint()[0], size = params.bob * bobbing * (params.bobwalk + (params.bobrun - params.bobwalk) * run) * params.eyeheight / 1.65;
    const a = stridephase * Math.PI, r = right(cur), side = Math.sin(a) * size * 0.6;
    return [p[0] + r[0] * side, p[1] + (Math.abs(Math.sin(a)) - 0.6) * size, p[2] + r[2] * side];
}

// ---------- riding ----------
let rider = null, leaving = null, lensafoot = 50;      // leaving = how far the view still is from your own eyes after getting down
const shortest = (d) => (((d % 360) + 540) % 360) - 180;
function ride(x, y, z, bob, yaw, size, speed, beat, hard, floor) {
    if (!enabled || cammode !== "walk") return;
    const seat = [x, y, z];
    if (!rider) {
        const from = viewpoint();
        if (!leaving) lensafoot = optics.lens;
        rider = { rel: from.map((v, i) => v - seat[i]), swing: 0, tilt: -13, zoom: 1, near: false, idle: 9, age: 0, room: 1, beat };
        leaving = null; boost = 1; heading = null; bobbing = 0; knees = { y: 0, v: 0 };
        if (hard) { rider.age = 9; rider.hard = true; cur.yaw = yaw; cur.pitch = rider.tilt; }
    }
    Object.assign(rider, { seat, bob, yaw, size, speed, beatnow: beat, body: [x, floor, z] });
}
function riding(dt) {
    const q = rider;
    let right_ = 0, on = 0;
    for (const name of held) { const m = MOVE_KEYS[name]; if (m) { right_ += m[0]; on += m[2]; } }
    outlet(1, "reins", clamp(on, -1, 1), clamp(right_, -1, 1), held.has(" ") ? 1 : 0, sprinting, q.near ? 1 : 0);
    if (!rider) return;                                           // it may have thrown you off
    q.age += dt; q.idle += dt;
    if (on && q.idle > 1.2) q.swing = approach(q.swing, 0, ease(0.5, dt));        // look round as you like; under way the view comes back behind
    const slow = clamp(1 - q.age / 1.4, 0, 1), kr = ease(0.08 + 0.3 * slow, dt);
    cur.yaw += shortest(q.yaw + q.swing - cur.yaw) * kr;
    cur.pitch = approach(cur.pitch, clamp(q.tilt + (q.near ? 10 : 0), -80, 60), kr);
    const f = forward(cur), high = 0.7 + q.size * 0.1, far = q.zoom * (3 + q.size * 1.3);
    let want = [0, params.eyeheight * 0.55, 0];
    if (!q.near) {                                                // as far back as it can go without something in between
        const p = [q.seat[0], q.seat[1] + high, q.seat[2]];
        let room = 1;
        while (room > 0.2) { const e = add(p, f, -far * room); if (e[1] > terrain(e[0], e[2]) + 0.4 && clearline(p[0], p[1], p[2], e[0], e[1], e[2], 0)) break; room -= 0.1; }
        q.room = approach(q.room, room, ease(room < q.room ? 0.08 : 0.6, dt));
        want = add([0, high, 0], f, -far * q.room);
    }
    q.rel = q.hard ? want : approach3(q.rel, want, ease(0.05 + 0.28 * slow, dt));
    if (Math.floor(q.beatnow * 2) !== Math.floor(q.beat * 2)) {     // a footfall: heard, and with something heavy felt
        outlet(1, "step", q.speed > 7 ? "run" : "walk"); knees.v -= Math.min(q.size, 30) * (q.near ? 0.012 : 0.02);
    }
    q.beat = q.beatnow;
    bend(dt);
    const eye = add(q.seat, q.rel, 1);
    eye[1] = Math.max(eye[1] + knees.y + q.bob * (q.near ? 1 : 0.25), terrain(eye[0], eye[2]) + 0.3);
    cur.dist = goal.dist; seteye(cur, eye); goal = clone(cur); feet = eye[1] - params.eyeheight;
    if (q.hard) { q.hard = false; cutpending = true; }
    lens(approach(optics.lens, (q.near ? 62 : 56) + 12 * Math.min(Math.abs(q.speed) / 18, 1), ease(0.35, dt)));      // wider, the faster it goes
}
function dismount(x, y, z, r) {
    if (!rider) return;
    const from = viewpoint(), side = Math.atan2(from[0] - x, from[2] - z);
    rider = null;
    let at = null;
    for (const far of [r * 1.25 + 0.8, r + 3, r + 6]) for (const g of [0.9, -0.9, 0.3, -0.3, 1.7, -1.7, 2.6, -2.6]) {
        if (at) break;
        const px = x + Math.sin(side + g) * far, pz = z + Math.cos(side + g) * far, f = floorat(px, pz, y + params.stepheight);
        if (free(px, pz) && terrain(px, pz) <= y + 1.5 && !touching(px, pz, (lo, hi) => hi > Math.max(f, y) + params.stepheight && lo < Math.max(f, y) + params.eyeheight + params.headroom)) at = [px, Math.max(f, y), pz];
    }
    if (!at) at = [x, y, z];
    const eye = [at[0], at[1] + params.eyeheight, at[2]];
    cur.pitch = clamp(cur.pitch, -20, 20); seteye(cur, eye); goal = clone(cur); standat(eye); boost = 1;
    leaving = from.map((v, i) => v - eye[i]);
}
function settling(dt) {
    const k = 1 - ease(0.28, dt);
    leaving = leaving.map((v) => v * k);
    lens(lensafoot + (optics.lens - lensafoot) * k);
    if (Math.hypot(...leaving) < 0.01) { leaving = null; lens(lensafoot); }
}
function unseat() { if (rider) { outlet(1, "reins", "off"); rider = null; leaving = null; lens(lensafoot); } }

// ---------- the ground and everything on it ----------
// Data comes from tools/psx_bake.py: a height grid for the ground, plus solid spans [bottom, top]
// in a grid of cells for everything standing on it.
function walkscene(name, on) {
    rider = null; leaving = null;             // psx.doodle.js puts you back in the saddle, if there is room
    const text = name === kept && keptdata ? "" : readfile("psx_" + name + "_walk.json");
    scenedata = name === kept ? keptdata : null;
    if (text) scenedata = JSON.parse(text);
    else if (!scenedata) error("psx.walk: psx_" + name + "_walk.json not found, using a flat floor\n");
    const s = scenedata;
    if (s) {
        const ready = !!s.cells;
        if (!ready) s.cells = new Map();
        if (!ready) for (let i = 0; i < s.spans.length; i += 3) {
            const key = s.spans[i];
            if (!s.cells.has(key)) s.cells.set(key, []);
            s.cells.get(key).push([s.spans[i + 1] / 100, s.spans[i + 2] / 100]);
        }
        if (name === kept) keptdata = s;
        params.maxslope = 0;
        for (const k of Object.keys(s.params)) if (k in params) params[k] = s.params[k];
        limits = s.bounds.slice();
        lens(50); clip(s.far ? 0.2 : 0.1, s.far || 150);
        outlet(1, "speed", params.movespeed);
    } else limits = null;
    respawn();
    enable(on === undefined ? 1 : on);
}
let kept = "", keptdata = null;
function keep(name) { kept = name || ""; keptdata = null; }

// Where to put a way out of this scene: walk outwards from the start in small steps, as the body would,
// and take the furthest open place within reach. Reports "gate x y z yaw", with yaw facing back along the way.
function gatespot(reach) {
    const far = reach || 24, size = 0.7, step = params.stepheight, tall = params.eyeheight + params.headroom;
    const start = scenedata ? scenedata.spawn : [0, 0], body = params.bodyradius, x0 = start[0], z0 = start[1];
    const stand = (x, z, y) => {                                  // the floor here when coming from height y, or null
        if (!free(x, z)) return null;
        const t = terrain(x, z);
        if (t > y + step) return null;
        if (params.maxslope > 0 && Math.hypot(terrain(x + 0.6, z) - terrain(x - 0.6, z), terrain(x, z + 0.6) - terrain(x, z - 0.6)) / 1.2 > params.maxslope) return null;
        const f = floorat(x, z, y + step);
        if (y - f > 1.2) return null;                             // down a drop there may be no way back
        return touching(x, z, (lo, hi) => hi > Math.max(f, y) + step && lo < Math.max(f, y) + tall) ? null : f;
    };
    const open = (x, z, y) => {                                   // room for the gate, on level ground
        params.bodyradius = 0.95;
        let bad = !free(x, z) || touching(x, z, (lo, hi) => hi > y + step && lo < y + 2.5);
        params.bodyradius = body;
        for (const [a, b] of [[0.8, 0], [-0.8, 0], [0, 0.8], [0, -0.8]]) bad = bad || Math.abs(floorat(x + a, z + b, y + step) - y) > 0.4;
        return !bad;
    };
    const first = floorat(x0, z0, (start[3] !== undefined ? start[3] : terrain(x0, z0)) + step), seen = new Set(["0,0"]);
    let list = [{ i: 0, j: 0, y: first, d: 0, from: null }], best = null, last = list[0];
    for (let n = 0; n < list.length && n < 9000; n++) {
        const c = list[n], x = x0 + c.i * size, z = z0 + c.j * size;
        last = c;
        const away = Math.hypot(x - x0, z - z0);
        if (away > 3 && (!best || away > best.away + 0.5) && open(x, z, c.y)) best = { away, x, z, y: c.y, from: c.from };
        if (c.d >= far) continue;
        for (const [a, b] of [[1, 0], [-1, 0], [0, 1], [0, -1]]) {
            const key = (c.i + a) + "," + (c.j + b);
            if (seen.has(key)) continue;
            const y = stand(x + a * size, z + b * size, c.y);
            if (y === null) continue;
            seen.add(key);
            list.push({ i: c.i + a, j: c.j + b, y, d: c.d + size, from: c });
        }
    }
    if (!best) best = { x: x0 + last.i * size, z: z0 + last.j * size, y: last.y, from: last.from, away: Math.hypot(last.i, last.j) * size };
    let back = best.from;                                         // look a few steps back, or the gate would only ever face along x or z
    for (let i = 0; i < 6 && back && back.from; i++) back = back.from;
    const bx = back ? x0 + back.i * size : x0, bz = back ? z0 + back.j * size : z0;
    outlet(1, "gate", best.x, best.y, best.z, Math.atan2(bx - best.x, bz - best.z) * 180 / Math.PI);
}
// Room for a pot a little way ahead, or failing that to the side or behind. It is as big as the scene makes you.
function potspot() {
    if (rider) { outlet(1, "pot", "none"); return; }
    const e = eyeof(goal), size = params.eyeheight / 1.65, body = params.bodyradius, y0 = grounded ? feet : floorat(e[0], e[2], feet + params.stepheight);
    if (cammode === "walk") for (const turn of [0, 20, -20, 45, -45, 75, -75, 110, -110, 150, -150, 180]) for (const d of [1.35, 1.7, 2.2, 3]) {
        const f = forward({ yaw: goal.yaw + turn, pitch: 0 }), x = e[0] + f[0] * d * size, z = e[2] + f[2] * d * size, y = floorat(x, z, y0 + params.stepheight);
        params.bodyradius = 0.6 * size;
        let bad = Math.abs(y - y0) > 0.5 * size || !free(x, z) || touching(x, z, (lo, hi) => hi > y + 0.12 * size && lo < y + 1.5 * size);
        params.bodyradius = body;
        for (const [a, b] of [[0.45, 0], [-0.45, 0], [0, 0.45], [0, -0.45]]) bad = bad || Math.abs(floorat(x + a * size, z + b * size, y + params.stepheight) - y) > 0.2 * size;
        if (!bad && clearline(e[0], e[1], e[2], x, y + 0.9 * size, z, 0.3)) { outlet(1, "pot", x, y, z, size); return; }
    }
    outlet(1, "pot", "none");
}
// (big feet step over small things, not onto them)
function tread(n, x, y, z, r, tall, step) {
    const body = params.bodyradius;
    params.bodyradius = r;
    const f = floorat(x, z, y + Math.min(step, 0.6)), low = Math.max(f, y), bad = !free(x, z) || terrain(x, z) > y + step || touching(x, z, (lo, hi) => hi > low + step && lo < low + tall);
    params.bodyradius = body;
    outlet(1, "tread", n, f, bad ? 0 : 1);
}
let heavy = 1, hurry = 1;
function brew(g, p) { heavy = g > 0 ? g : 1; hurry = p > 0 ? p : 1; }
function readfile(name) {
    const f = new File(name, "read");
    if (!f.isopen) return "";
    let text = "";
    while (f.position < f.eof) {
        const part = f.readstring(16384);
        if (!part) break;
        text += part;
    }
    f.close();
    return text;
}
function respawn() {
    const p = scenedata ? scenedata.spawn : [0, 0, 0];
    cammode = "walk";
    laps = 0;
    teleport(p[0], (p[3] !== undefined ? p[3] : terrain(p[0], p[1])) + params.eyeheight, p[1], p[2], 0);
}
// the ground itself, without objects
function terrain(x, z) {
    const t = scenedata && scenedata.terrain;
    if (!t) return groundy;
    const u = clamp((x - t.x) / t.step, 0, t.nx - 1.001), v = clamp((z - t.z) / t.step, 0, t.nz - 1.001);
    const i = Math.floor(u), j = Math.floor(v), a = u - i, b = v - j, h = t.heights, k = j * t.nx + i;
    return ((h[k] * (1 - a) + h[k + 1] * a) * (1 - b) + (h[k + t.nx] * (1 - a) + h[k + t.nx + 1] * a) * b) / 100;
}
// calls f(bottom, top) for each solid span the body touches, until f returns true
function touching(x, z, f) {
    const s = scenedata;
    if (!s) return false;
    const r = params.bodyradius, c = s.cell;
    for (let j = Math.floor((z - r - s.z) / c); j <= Math.floor((z + r - s.z) / c); j++) {
        for (let i = Math.floor((x - r - s.x) / c); i <= Math.floor((x + r - s.x) / c); i++) {
            if (i < 0 || j < 0 || i >= s.nx || j >= s.nz) continue;
            const dx = x - clamp(x, s.x + i * c, s.x + (i + 1) * c), dz = z - clamp(z, s.z + j * c, s.z + (j + 1) * c);
            if (dx * dx + dz * dz >= r * r) continue;
            const list = s.cells.get(j * s.nx + i);
            if (list) for (const span of list) if (f(span[0], span[1])) return true;
        }
    }
    return false;
}
function floorat(x, z, highest) {
    let y = terrain(x, z);
    touching(x, z, (lo, hi) => { if (hi <= highest + 1e-6 && hi > y) y = hi; return false; });
    return y;
}
function ceilingat(x, z, lowest) {
    let y = Infinity;
    touching(x, z, (lo) => { if (lo >= lowest && lo < y) y = lo; return false; });
    return y;
}
// How many solid spans the body would overlap at this spot: 0 = room to stand or pass.
function crowding(x, z) {
    const step = feet + params.stepheight;
    if (terrain(x, z) > step) return 1000;
    if (params.maxslope > 0 && scenedata && scenedata.terrain && terrain(x, z) > feet - 0.1) {
        const here = eyeof(goal), up = terrain(x, z) - terrain(here[0], here[2]);
        const steep = Math.hypot(terrain(x + 0.6, z) - terrain(x - 0.6, z), terrain(x, z + 0.6) - terrain(x, z - 0.6)) / 1.2;
        if (up > 1e-4 && steep > params.maxslope) return 1000;
    }
    // stepping up lifts the head too, so measure from the floor found there
    const top = Math.max(feet, floorat(x, z, step)) + params.eyeheight + params.headroom;
    let n = 0;
    touching(x, z, (lo, hi) => { if (hi > step && lo < top) n++; return false; });
    return n;
}
function blocked(x, z) { return crowding(x, z) > 0; }

// Looks for the ground or something solid between two points, stopping short of the second by "reach".
function sight(x0, y0, z0, x1, y1, z1, reach) { outlet(1, "seen", clearline(x0, y0, z0, x1, y1, z1, reach)); }
function hear(n, x0, y0, z0, x1, y1, z1, reach) { outlet(1, "heard", n, clearline(x0, y0, z0, x1, y1, z1, reach)); }
function clearline(x0, y0, z0, x1, y1, z1, reach) {
    const s = scenedata, d = [x1 - x0, y1 - y0, z1 - z0], far = Math.hypot(...d), step = Math.max(0.2, far / 300);
    let seen = 1;
    if (s) for (let t = 0.4; t < far - reach && seen; t += step) {
        const x = x0 + d[0] * t / far, y = y0 + d[1] * t / far, z = z0 + d[2] * t / far;
        if (y < terrain(x, z) - 0.1) { seen = 0; break; }
        const i = Math.floor((x - s.x) / s.cell), j = Math.floor((z - s.z) / s.cell);
        if (i < 0 || j < 0 || i >= s.nx || j >= s.nz) continue;
        const list = s.cells.get(j * s.nx + i);
        if (list) for (const span of list) if (y > span[0] && y < span[1]) seen = 0;
    }
    return seen;
}

// Moves the camera, its smoothing and its history together, so nothing sees a jump.
function shift(x, y, z) {
    for (const s of [goal, cur]) s.target = add(s.target, [x, y, z], 1);
    if (prev) prev.eye = add(prev.eye, [x, y, z], 1);
    if (focustarget) focustarget = add(focustarget, [x, y, z], 1);
    feet += y;
}
function wrap() {
    const l = scenedata && scenedata.loop;     // [lowest z, highest z]
    if (!l) return;
    const z = eyeof(goal)[2], size = l[1] - l[0];
    if (z < l[0]) { shift(0, 0, size); laps++; }
    else if (z > l[1]) { shift(0, 0, -size); laps--; }
}

function send() {
    const p = viewpoint();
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
    air: () => [cammode === "walk" && !grounded ? 1 : 0],
    lap: () => [laps],
    wind: () => windvel,
    drift: () => drifted,                 // how far the air has moved so far
    // optics
    focus: c => [focuscur],               // focus depth along the view, in world units
    tanfov: c => [c.tan * optics.aspect, c.tan],   // half extents at depth 1, x and y
    clip: c => [optics.near, optics.far],
    jitter: c => [halton(frameindex % 8 + 1, 2) - 0.5, halton(frameindex % 8 + 1, 3) - 0.5],
    // camera basis: for jit.gl.pix, or wherever JXS state bindings can't be used
    body: c => rider ? add(rider.body, [0, params.eyeheight, 0], 1) : c.now.eye,      // where you are, not where the camera is: gates go by this
    pos: c => c.now.eye,      right: c => c.now.right,
    up: c => c.now.up,        fwd: c => c.now.fwd,
    prevpos: c => c.prev.eye, prevright: c => c.prev.right,
    prevup: c => c.prev.up,   prevfwd: c => c.prev.fwd
};

function sendhooks(dt) {
    const now = { eye: viewpoint(), right: right(cur), up: camup(cur), fwd: forward(cur), quat: quatof(cur) };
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
            tan: Math.tan(rad(shown(optics.lens)) / 2)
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
// A lens is given for a wide picture. A tall one needs a wider angle, or you would look through a slit: a compromise between the two.
function shown(v) { const k = Math.pow(16 / 9 / optics.aspect, 0.4325); return Math.abs(k - 1) < 0.001 ? v : Math.min(2 * Math.atan(Math.tan(v * Math.PI / 360) * k) * 180 / Math.PI, 96); }
function lens(v) { optics.lens = v; outlet(0, "lens_angle", shown(v)); }
function framed(w, h) { viewsize(w, h); if (enabled) lens(optics.lens); }          // psx.screen.js: the picture has another shape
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
        // a body that is already overlapping something may only move to where it overlaps less
        const from = eye.slice(), open = (x, z) => { const n = crowding(x, z); return !n || n < crowding(eye[0], eye[2]); };
        const hops = Math.max(1, Math.ceil(Math.hypot(step[0], step[2]) / Math.min(Math.max(params.bodyradius, 0.05), 0.2)));
        const dx = step[0] / hops, dz = step[2] / hops;
        for (let i = 0; i < hops; i++) {
            if (free(eye[0] + dx, eye[2]) && open(eye[0] + dx, eye[2])) eye[0] += dx;
            if (free(eye[0], eye[2] + dz) && open(eye[0], eye[2] + dz)) eye[2] += dz;
        }
        seteye(goal, eye);
        travelled += Math.hypot(eye[0] - from[0], eye[2] - from[2]);
        return;
    }
    step[1] += u;
    goal.target = add(goal.target, step, 1);
}

let travelled = 0;         // ground covered this frame
function free(x, z) {
    const b = params.bodyradius;
    if (scenedata && scenedata.radius && Math.hypot(x, z) > scenedata.radius - b) return false;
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
    const down = a[2] && !a[9] && !busy;      // the right button belongs to psx.works.js
    if (!enabled || !down) { lastmouse = null; return; }
    drag(a[0], a[1], a[4], a[6]);
}

function mouseidle(...a) {
    if (!enabled || busy || !idle || cammode === "orbit") { lastmouse = null; return; }
    drag(a[0], a[1], 0, 0);
}

let busy = 0;
let sketching = 0;
function easelup(v) { sketching = v ? 1 : 0; }         // psx.doodle.js is drawing: F is its key for the shape. (Not called sketch: Max has that name)
function aiming(v) { busy = v ? 1 : 0; lastmouse = null; }

function mouseidleout() { lastmouse = null; }

function drag(x, y, shift, alt) {
    if (lastmouse) {
        const dx = x - lastmouse[0];
        const dy = y - lastmouse[1];
        if (rider) { rider.swing = shortest(rider.swing - dx * params.looksens); rider.tilt = clamp(rider.tilt - dy * params.looksens, -75, 40); rider.idle = 0; }
        else if (cammode === "orbit" && shift) {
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
    if (rider) { rider.zoom = clamp(rider.zoom * Math.exp(-amount), 0.35, 2.5); rider.near = false; }
    else if (cammode === "walk") setspeed(params.movespeed * Math.exp(amount));
    else dolly(amount);
}

// ---------- keyboard input from [key] / [keyup] ----------
function keydown(code) {
    if (!enabled) return;
    const name = keyname(code);
    if (name === " ") { if (!held.has(name)) sincejump = 0; held.add(name); }     // key repeat must not jump again
    else if (MOVE_KEYS[name]) held.add(name);
    else if (rider) { if (name === "tab") { rider.near = !rider.near; rider.age = 0.7; } }
    else if (sketching && name === "f") return;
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
    unseat();
    goal = clone(cur);   // modes share state, so switching never jumps
    cammode = name;
    if (name === "walk") standat(eyeof(cur));
    lastmouse = null;
    outlet(1, "mode", cammode);
}

function enable(v) {
    const on = v ? 1 : 0;
    if (!on) unseat();
    if (on && !enabled) cutpending = true;   // something else may have moved the camera
    enabled = on;
    stop();
    lastsent = "";
}
function idlelook(v) { idle = v ? 1 : 0; lastmouse = null; }
// start from an eye position: stand if there is floor below, otherwise fall to it
function standat(eye) {
    feet = eye[1] - params.eyeheight;
    const floor = floorat(eye[0], eye[2], feet + params.stepheight);
    grounded = Math.abs(feet - floor) <= params.stepheight;
    if (grounded || feet < floor) { feet = floor; grounded = true; }
    fall = 0; lag = 0; bobbing = 0; knees = { y: 0, v: 0 };
}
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
    unseat(); leaving = null;
    if (yaw !== undefined) goal.yaw = yaw;
    if (pitch !== undefined) goal.pitch = clamp(pitch, -params.pitchlimit, params.pitchlimit);
    seteye(goal, [x, y, z]);
    if (cammode === "walk") standat([x, y, z]);
    snap();
}

function snap() { boost = 1; cur = clone(goal); cutpending = true; }

function glide(view) {
    goal = clone(view);
    if (cammode === "walk") feet = floorat(eyeof(goal)[0], eyeof(goal)[2], eyeof(goal)[1] - params.eyeheight + params.stepheight);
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
