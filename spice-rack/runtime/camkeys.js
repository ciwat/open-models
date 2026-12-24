// camkeys.js: keyboard + mouse camera control for the cauldron patch (Max `js` object, ES5)
//
//   keys   W/S forward/back   A/D strafe   Q/E down/up   R/F zoom in/out
//          J/L orbit left/right   I/K tilt up/down   H home (reset camera)
//          hold SHIFT for 3x speed (the capital letter is what the patch sees)
//   mouse  drag in the render window = orbit,  shift-drag = pan the look-at point
//
// WALK mode (mode menu = walk): first-person, feet on the floor.
//   mouse  hold the left button and drag = look around (yaw/pitch)       J/L I/K also turn / look up-down
//   keys   W/S/A/D walk (with a little inertia and head bob)   SHIFT = run   Q/E = crouch / stand taller
//          H = go back to the start spot.   You cannot walk through the cauldron.
//
// inlet:   key <ascii>, keyup <ascii>, mouse x y btn cmd caps shift alt ctrl, az <deg>, dist <d>,
//          speed <v>, sens <v>, enable 0/1, clear, bang (once per frame)
// outlet0: "tx dx" "ty dy" "tz dz" "az da" "tilt dt" "dist dd"   (deltas, added to the camera numbers)
// outlet1: bang when H is pressed in orbit mode (patch resets the camera)
// outlet2: "position x y z" / "lookat x y z" while walking
// outlet3: "camaz deg" while walking (the rack ring follows the player)
// extra inlet messages: walk 0/1, floor z, pot r, eye h

inlets = 1;
outlets = 4;

var held = {};            // lower-case char -> boost flag
var on = 1;
var spd = 1.0;          // key speed multiplier
var sns = 0.35;          // degrees per pixel of mouse orbit
var camAz = 0.0;             // smoothed camera azimuth, degrees (from the patch)
var camDist = 2.6;           // camera distance (speeds scale with it)
var down = 0, lx = 0, ly = 0;
var walking = 0;
var floorZ = -0.88, potR = 1.16, eyeH = 1.5, EYEMIN = 0.35, EYEMAX = 3.2;
var W = { x: 0, y: -2.6, yaw: 0, pitch: -12, vx: 0, vy: 0, phase: 0, t: 0 };
var D2R = Math.PI / 180;
var pend = { tx: 0, ty: 0, tz: 0, az: 0, tilt: 0, dist: 0 };

function enable(v) { on = v ? 1 : 0; if (!on) clear(); }
function speed(v) { spd = Math.max(0.05, +v); }
function sens(v) { sns = Math.max(0.01, +v); }
function walk(v) {
  v = v ? 1 : 0; if (v === walking) return; walking = v; held = {}; down = 0;
  if (v) spawn();
}
function floor(v) { floorZ = +v; }
function pot(v) { potR = Math.max(0.1, +v); }
function eye(v) { eyeH = Math.min(EYEMAX, Math.max(EYEMIN, +v)); }
function spawn() {
  var r = potR + 0.9, a = camAz * D2R;
  W.x = Math.sin(a) * r; W.y = -Math.cos(a) * r; W.yaw = camAz; W.pitch = -14; W.vx = 0; W.vy = 0; W.t = 0;
  emitWalk();
}
function clear() { held = {}; down = 0; }
function az(v) { camAz = +v; }
function dist(v) { camDist = Math.max(0.2, +v); }

function chr(a) { return String.fromCharCode(a | 0); }

function key(a) {
  if (!on) return;
  var ch = chr(a), lo = ch.toLowerCase();
  if ((a | 0) === 27) { clear(); return; }                    // ESC releases anything stuck
  if (lo === "h") { if (walking) spawn(); else outlet(1, "bang"); return; }
  if ("wasdqerfjlik".indexOf(lo) < 0 || lo === "") return;
  held[lo] = (ch !== lo) ? 1 : 0;                              // capital letter = shift = boost
}
function keyup(a) {
  var lo = chr(a).toLowerCase();
  delete held[lo];
}

function mouse(x, y, btn, cmd, caps, shift) {
  if (!on) return;
  if (!btn) { down = 0; return; }
  if (!down) { down = 1; lx = x; ly = y; return; }
  var dx = x - lx, dy = y - ly; lx = x; ly = y;
  if (walking) { W.yaw -= dx * sns; W.pitch = Math.max(-85, Math.min(85, W.pitch - dy * sns)); return; }
  if (shift) {
    var k = 0.0016 * camDist, a = camAz * Math.PI / 180;
    // the scene follows the cursor: right = look-at point moves left, down = look-at moves forward
    pend.tx += (-dx * Math.cos(a) - dy * Math.sin(a)) * k; pend.ty += (-dx * Math.sin(a) + dy * Math.cos(a)) * k;
  } else {
    pend.az -= dx * sns; pend.tilt += dy * sns;
  }
}

function mouseidle() {}
function anything() {}          // ignore other jit.world messages (dim, fps, ...)

function bang() {
  if (walking) { walkTick(); return; }
  if (!on) { flush(); return; }
  var a = camAz * Math.PI / 180, fx = -Math.sin(a), fy = Math.cos(a), rx = Math.cos(a), ry = Math.sin(a);
  var base = 0.012 * spd * (camDist / 2.6);
  for (var k in held) {
    var s = base * (held[k] ? 3 : 1);
    if (k === "w") { pend.tx += fx * s; pend.ty += fy * s; }
    else if (k === "s") { pend.tx -= fx * s; pend.ty -= fy * s; }
    else if (k === "d") { pend.tx += rx * s; pend.ty += ry * s; }
    else if (k === "a") { pend.tx -= rx * s; pend.ty -= ry * s; }
    else if (k === "e") pend.tz += s;
    else if (k === "q") pend.tz -= s;
    else if (k === "r") pend.dist -= s * 2.5;
    else if (k === "f") pend.dist += s * 2.5;
    else if (k === "l") pend.az += (held[k] ? 3 : 1) * 1.2 * spd;
    else if (k === "j") pend.az -= (held[k] ? 3 : 1) * 1.2 * spd;
    else if (k === "i") pend.tilt -= (held[k] ? 3 : 1) * 0.8 * spd;
    else if (k === "k") pend.tilt += (held[k] ? 3 : 1) * 0.8 * spd;
  }
  flush();
}

function flush() {
  for (var n in pend) {
    if (Math.abs(pend[n]) > 1e-6) { outlet(0, n, pend[n]); pend[n] = 0; }
  }
}

// ---- walk mode ----
function hd(k) { return held.hasOwnProperty(k); }
function walkTick() {
  var now = new Date().getTime(), dt = W.t ? Math.min(0.05, (now - W.t) / 1000) : 1 / 60; W.t = now;
  if (on) {
    var boost = 0, k;
    for (k in held) if (held[k]) boost = 1;   // a capital letter = shift held
    var turn = 90 * spd * (boost ? 2 : 1) * dt;                        // deg per second via keys
    if (hd('j')) W.yaw += turn; if (hd('l')) W.yaw -= turn;
    if (hd('i')) W.pitch = Math.min(85, W.pitch + turn * 0.7);
    if (hd('k')) W.pitch = Math.max(-85, W.pitch - turn * 0.7);
    if (hd('e')) eyeH = Math.min(EYEMAX, eyeH + 1.2 * dt * spd);
    if (hd('q')) eyeH = Math.max(EYEMIN, eyeH - 1.2 * dt * spd);
    var a = W.yaw * D2R, fx = -Math.sin(a), fy = Math.cos(a), rx = Math.cos(a), ry = Math.sin(a);
    var mx = 0, my = 0;
    if (hd('w')) { mx += fx; my += fy; } if (hd('s')) { mx -= fx; my -= fy; }
    if (hd('d')) { mx += rx; my += ry; } if (hd('a')) { mx -= rx; my -= ry; }
    var m = Math.sqrt(mx * mx + my * my); if (m > 0) { mx /= m; my /= m; }
    var top = 0.9 * spd * (boost ? 2.4 : 1);                           // world units per second
    var lerp = 1 - Math.exp(-dt * (m > 0 ? 9 : 7));                    // inertia: ease toward the wanted velocity
    W.vx += (mx * top - W.vx) * lerp; W.vy += (my * top - W.vy) * lerp;
  }
  W.x += W.vx * dt; W.y += W.vy * dt;
  var r = Math.sqrt(W.x * W.x + W.y * W.y), rmin = potR, rmax = 3.6;   // solid cauldron, and the edge of the floor
  if (r < rmin) { if (r < 1e-4) { W.x = 0; W.y = -rmin; } else { W.x *= rmin / r; W.y *= rmin / r; } }
  else if (r > rmax) { W.x *= rmax / r; W.y *= rmax / r; }
  var sp = Math.sqrt(W.vx * W.vx + W.vy * W.vy);
  W.phase += sp * dt * 7.5;
  emitWalk(sp);
}
function emitWalk(sp) {
  sp = sp || 0;
  var bob = Math.sin(W.phase) * 0.018 * Math.min(1, sp / 0.9) * (eyeH / 1.5);
  var ez = floorZ + eyeH + bob, p = W.pitch * D2R, a = W.yaw * D2R;
  var cp = Math.cos(p);
  outlet(2, "position", W.x, W.y, ez);
  outlet(2, "lookat", W.x + (-Math.sin(a)) * cp, W.y + Math.cos(a) * cp, ez + Math.sin(p));
  outlet(3, "camaz", Math.atan2(W.x, -W.y) / D2R);
}
