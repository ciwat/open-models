// camrig_zup.js: glue between camrig.js (Y up, camera looks down -Z) and this patch (Z up, floor plane = x/y)
//
//   [v8 camrig.js] outlet 0 -> [js camrig_zup.js] inlet
//   outlet 0: converted "quat" / "position" (and lens / clip passthrough) -> [jit.gl.camera]
//   outlet 1: messages for camrig.js: ground, bounds, walls (the cauldron), home
//   outlet 2: <deg> (a bare float): where the camera is, as an azimuth around the cauldron (the rack ring faces it)
//
//   pot <r>     cauldron world radius -> camrig walls (you can't walk through it)
//   floor <z>   world z of the floor   -> camrig "ground"
//   init        put the camera at the home view (3/4 view of the pot) and make it the home
//
// world (x, y, z) = camrig (X, -Z, Y).  The orientation gets the same turn: +90 deg about x.

inlets = 1;
outlets = 3;

var potR = 1.01, floorZ = -0.88, sentAz = 1e9;
var S = Math.SQRT1_2;
var D2R = Math.PI / 180;

function pot(r) { potR = Math.max(0.1, +r); setWalls(); }
function floor(z) { floorZ = +z; setWalls(); }

function setWalls() {
  outlet(1, "ground", floorZ);
  outlet(1, "bounds", -3.7, -3.7, 3.7, 3.7);               // the edge of the floor disc
  outlet(1, "clearwalls");
  var r = potR;                                            // three rectangles that approximate the round pot
  outlet(1, "wall", "potA", -r, -0.55 * r, r, 0.55 * r);
  outlet(1, "wall", "potB", -0.55 * r, -r, 0.55 * r, r);
  outlet(1, "wall", "potC", -0.78 * r, -0.78 * r, 0.78 * r, 0.78 * r);
}

function init() {
  setWalls();
  // 3/4 view: pivot on the liquid, 2.6 away, 40 degrees down  (camrig coords: x, y up, z toward the viewer)
  var d = 2.6, el = 40 * D2R;
  outlet(1, "mode", "orbit");
  outlet(1, "dolly", Math.log(5 / d));                     // camrig starts 5 away
  outlet(1, "teleport", 0, d * Math.sin(el), d * Math.cos(el), 0, -40);
  outlet(1, "sethome");
}

function quat(x, y, z, w) {                                // q_world = q_fix * q_cam, q_fix = +90 deg about x
  var ax = S, aw = S;
  outlet(0, "quat",
    aw * x + ax * w,
    aw * y - ax * z,
    aw * z + ax * y,
    aw * w - ax * x);
}

function position(x, y, z) {
  outlet(0, "position", x, -z, y);
  var az = Math.atan2(x, z) / D2R;                         // = atan2(world x, -world y)
  if (Math.abs(az - sentAz) > 0.25) { sentAz = az; outlet(2, az); }
}

function anything() {                                      // lens_angle, near_clip, far_clip ...
  var a = arrayfromargs(messagename, arguments);
  outlet(0, a);
}
