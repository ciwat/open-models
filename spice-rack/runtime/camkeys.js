// camkeys.js: keyboard + mouse camera control for the cauldron patch (Max `js` object, ES5)
//
//   keys   W/S forward/back   A/D strafe   Q/E down/up   R/F zoom in/out
//          J/L orbit left/right   I/K tilt up/down   H home (reset camera)
//          hold SHIFT for 3x speed (the capital letter is what the patch sees)
//   mouse  drag in the render window = orbit,  shift-drag = pan the look-at point
//
// inlet:   key <ascii>, keyup <ascii>, mouse x y btn cmd caps shift alt ctrl, az <deg>, dist <d>,
//          speed <v>, sens <v>, enable 0/1, clear, bang (once per frame)
// outlet0: "tx dx" "ty dy" "tz dz" "az da" "tilt dt" "dist dd"   (deltas, added to the camera numbers)
// outlet1: bang when H is pressed (patch resets the camera)

inlets = 1;
outlets = 2;

var held = {};            // lower-case char -> boost flag
var on = 1;
var spd = 1.0;          // key speed multiplier
var sns = 0.35;          // degrees per pixel of mouse orbit
var camAz = 0.0;             // smoothed camera azimuth, degrees (from the patch)
var camDist = 2.6;           // camera distance (speeds scale with it)
var down = 0, lx = 0, ly = 0;
var pend = { tx: 0, ty: 0, tz: 0, az: 0, tilt: 0, dist: 0 };

function enable(v) { on = v ? 1 : 0; if (!on) clear(); }
function speed(v) { spd = Math.max(0.05, +v); }
function sens(v) { sns = Math.max(0.01, +v); }
function clear() { held = {}; down = 0; }
function az(v) { camAz = +v; }
function dist(v) { camDist = Math.max(0.2, +v); }

function chr(a) { return String.fromCharCode(a | 0); }

function key(a) {
  if (!on) return;
  var ch = chr(a), lo = ch.toLowerCase();
  if ((a | 0) === 27) { clear(); return; }                    // ESC releases anything stuck
  if (lo === "h") { outlet(1, "bang"); return; }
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
