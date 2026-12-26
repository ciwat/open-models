#!/usr/bin/env python3
"""nn_cauldron_herbs: nn_cauldron + a herb rack (JSON-driven shelf, pinch/shake/pour, floating 3D herbs that shade and bump the liquid).
 derived from nn_fluid_lab. Max 9 / Jitter (jit.gl.pix solver).
 - circular iron pot (solid wall) around the fluid lab; base liquid fills it
 - parametric superellipse spoon (length/width/roundness/angle/dip), manual or auto-stir
 - 4 emitters, each with its own substance preset (colour + rheology)
usage: python3 build_cauldron_herbs.py [--sim 256] [--visc 12] [--press 30] [--ttype s] [--planes argb|rgba] [--out .]"""
import json, argparse, os, re, math, shutil
ap = argparse.ArgumentParser()
ap.add_argument("--sim", type=int, default=256)
ap.add_argument("--visc", type=int, default=12)
ap.add_argument("--press", type=int, default=30)
ap.add_argument("--ttype", default="s")
ap.add_argument("--planes", default="argb", help="argb: Jitter float matrices are ARGB, textures RGBA -> remap; rgba: no remap")
ap.add_argument("--out", default=".")
ap.add_argument("--mesh-shader", dest="mesh_shader", default="base", choices=["base", "herbs"], help="base: the 3-texture cauldron_surface.jxs (safest); herbs: cauldron_surface_herbs.jxs, also displaces the mesh under herbs (4th texture)")
A = ap.parse_args()
JP = (lambda pl: (pl + 1) % 4) if A.planes == "argb" else (lambda pl: pl)
TT, SIM, DYE, NV, NP, CTX = A.ttype, A.sim, A.sim * 2, A.visc, A.press, "cauldron"
NH = 48                    # max simultaneous herbs (ring buffer in herbs.js)
PFX = "cd_"
def N(g): return PFX + g            # namespaced send/receive/matrix names so this patch can coexist with the lab
APP = {"major": 9, "minor": 0, "revision": 0, "architecture": "x64", "modernui": 1}

# ================================================================ patch model
class P:
    def __init__(self, ns="box", rect=(60, 80, 1200, 800)):
        self.ns, self.rect, self.boxes, self.lines, self.meta, self.n = ns, rect, [], [], {}, 0
        self.open_pres = 0
    def add(self, d, x, y, w, h, nin, nout):
        self.n += 1; i = f"obj-{self.n}"
        d = dict(d); d.update(id=i, patching_rect=[x, y, w, h], numinlets=nin, numoutlets=nout)
        self.boxes.append({"box": d}); self.meta[i] = (nin, nout); return i
    def obj(self, text, nin, nout, x, y, w=None, extra=None):
        d = {"maxclass": "newobj", "text": text, "outlettype": [""] * nout}
        if extra: d.update(extra)
        return self.add(d, x, y, w or max(40, 7 * len(text) + 10), 22, nin, nout)
    def msg(self, text, x, y):
        return self.add({"maxclass": "message", "text": text, "outlettype": [""]}, x, y, max(40, 7 * len(text) + 10), 22, 2, 1)
    def com(self, text, x, y, w=None):
        return self.add({"maxclass": "comment", "text": text}, x, y, w or max(40, 6 * len(text) + 10), 20, 1, 0)
    def flo(self, x, y, w=60, lo=None, hi=None):
        d = {"maxclass": "flonum", "outlettype": ["", "bang"], "parameter_enable": 0}
        if lo is not None: d["minimum"] = lo
        if hi is not None: d["maximum"] = hi
        return self.add(d, x, y, w, 22, 1, 2)
    def tog(self, x, y):
        return self.add({"maxclass": "toggle", "outlettype": ["int"], "parameter_enable": 0}, x, y, 24, 24, 1, 1)
    def btn(self, x, y):
        return self.add({"maxclass": "button", "outlettype": ["bang"], "parameter_enable": 0}, x, y, 24, 24, 1, 1)
    def con(self, a, ao, b, bi):
        self.lines.append({"patchline": {"destination": [b, bi], "source": [a, ao]}})
    def show(self, i, x, y, w=None, h=None):
        for b in self.boxes:
            bx = b["box"]
            if bx["id"] == i:
                r = bx["patching_rect"]
                bx["presentation"] = 1; bx["presentation_rect"] = [x, y, w or r[2], h or r[3]]
                if bx["maxclass"] == "comment": bx["textcolor"] = [0.10, 0.10, 0.15, 1.0]; bx["fontsize"] = 11.0
                return i
        raise KeyError(i)
    def panel(self, x, y, w, h, color=(0.86, 0.87, 0.91, 1.0)):
        return self.add({"maxclass": "panel", "mode": 0, "border": 1, "bordercolor": [0.55, 0.56, 0.6, 1.0],
                         "bgcolor": list(color), "rounded": 6, "background": 1, "presentation": 1,
                         "presentation_rect": [x, y, w, h]}, 4000 + x, y, w, h, 1, 0)
    def pd(self):
        return {"fileversion": 1, "appversion": APP, "classnamespace": self.ns, "rect": list(self.rect),
                "openinpresentation": self.open_pres, "default_fontsize": 12.0, "default_fontface": 0, "default_fontname": "Arial",
                "gridonopen": 1, "gridsize": [15.0, 15.0], "gridsnaponopen": 1, "objectsnaponopen": 1,
                "statusbarvisible": 2, "toolbarvisible": 1, "tallnewobj": 0, "boxanimatetime": 200,
                "enablehscroll": 1, "enablevscroll": 1, "devicewidth": 0.0, "description": "", "digest": "",
                "tags": "", "style": "", "subpatcher_template": "", "boxes": self.boxes, "lines": self.lines}
    def validate(self, path="top"):
        errs = []
        for l in self.lines:
            s, d = l["patchline"]["source"], l["patchline"]["destination"]
            for (i, idx), isout in ((s, True), (d, False)):
                if i not in self.meta: errs.append(f"{path}: unknown id {i}"); continue
                n = self.meta[i][1 if isout else 0]
                if idx >= n: errs.append(f"{path}: {i} {'outlet' if isout else 'inlet'} {idx} >= {n}")
        return errs

SUBS = []
def pix(p, code, nin, x, y, attrs=""):
    g = P("jit.gen", (60, 80, 820, 560))
    ins = [g.obj(f"in {k+1}", 0, 1, 30 + 160 * k, 20) for k in range(nin)]
    cb = g.add({"maxclass": "codebox", "code": code, "outlettype": [""], "fontface": 0,
                "fontname": "<Monospaced>", "fontsize": 12.0}, 30, 70, 760, 420, nin, 1)
    out = g.obj("out 1", 1, 0, 30, 510)
    for k, i in enumerate(ins): g.con(i, 0, cb, k)
    g.con(cb, 0, out, 0)
    return p.add({"maxclass": "newobj", "text": f"jit.gl.pix {CTX} @type float32 {attrs}".strip(),
                  "outlettype": ["jit_gl_texture", ""], "patcher": g.pd()}, x, y, 200, 22, nin, 2)
def subp(p, name, inner, nin, nout, x, y):
    SUBS.append((name, inner))
    return p.add({"maxclass": "newobj", "text": f"p {name}", "outlettype": [""] * nout, "patcher": inner.pd()}, x, y, 130, 22, nin, nout)
def inlet(g, k, x, y):  return g.add({"maxclass": "inlet", "outlettype": [""], "index": k, "comment": ""}, x, y, 30, 30, 0, 1)
def outlet(g, k, x, y): return g.add({"maxclass": "outlet", "index": k, "comment": ""}, x, y, 30, 30, 1, 0)

# ================================================================ tables
# MT: 1D float32 texture, width 25: texel = slot*5 + row, slot 0..3 substances, slot 4 = BASE LIQUID. planes (R,G,B,A):
#  0: tau_y K n m | 1: eta_min eta_max Ea drag | 2: col_r col_g col_b spec | 3: gloss rim wrap glow | 4: level slope_y damp -
KEYS = [("tau_y",0,0),("K",0,1),("n",0,2),("m",0,3),
        ("eta_min",1,0),("eta_max",1,1),("Ea",1,2),("drag",1,3),
        ("col_r",2,0),("col_g",2,1),("col_b",2,2),("spec",2,3),
        ("gloss",3,0),("rim",3,1),("wrap",3,2),("glow",3,3),
        ("level",4,0),("slope_y",4,1),("damp",4,2)]
# ET: width 8: texel = emitter*2 + row. row0: x y r pour | row1: fx fy heat on
# ST: width 2 (spoon): texel0: x y a b | texel1: vx vy theta n
NS = 5
def mtx(i, r): return (i * NS + r + 0.5) / (NS * 5.0)
def etx(e, r): return (e * 2 + r + 0.5) / 8.0
def fetch(prefix, row, inp, n=NS): return "\n".join(f"{prefix}{i} = sample({inp}, vec({mtx(i,row):.4f}, 0.5));" for i in range(n))
def wsum(fn, n=NS): return " + ".join(f"w{i} * {fn(i)}" for i in range(n))
WEIGHTS = """tot = cc.x + cc.y + cc.z + cc.w;
dn = tot + bh + 0.0001;
w0 = cc.x / dn;
w1 = cc.y / dn;
w2 = cc.z / dn;
w3 = cc.w / dn;
w4 = bh / dn;"""
WEIGHTS_SUB = """tot = cc.x + cc.y + cc.z + cc.w;
ds = tot + 0.0001;
w0 = cc.x / ds;
w1 = cc.y / ds;
w2 = cc.z / ds;
w3 = cc.w / ds;"""
EMIT_FETCH = lambda inp: "\n".join(
    f"p{e} = sample({inp}, vec({etx(e,0):.4f}, 0.5));\nq{e} = sample({inp}, vec({etx(e,1):.4f}, 0.5));\n"
    f"d{e} = norm - vec(p{e}.x, p{e}.y);\ng{e} = exp(-dot(d{e}, d{e}) / (p{e}.z * p{e}.z + 0.000001)) * q{e}.w;" for e in range(4))

# ================================================================ gen codeboxes
def solid_src():
    L = ["Param R(0.46);", "Param hs(1.0);", "", "px = 1.0 / dim;", "s0 = sample(in1, norm);",
         f"p0 = sample(in2, vec(0.25, 0.5));", f"q0 = sample(in2, vec(0.75, 0.5));",
         "ax = max(p0.z, 0.0005);", "bx = max(p0.w, 0.0005);", "cs = cos(q0.z);", "sn = sin(q0.z);", "nn = max(q0.w, 1.0);"]
    offs = (("c", 0, 0), ("l", -1, 0), ("r", 1, 0), ("b", 0, -1), ("t", 0, 1))
    # herbs: loop over the HP table (row0: x y radius alive, row3: vx vy) and flag each of the 5 stencil samples
    L += ["hzc = 0.0;", "hzl = 0.0;", "hzr = 0.0;", "hzb = 0.0;", "hzt = 0.0;", "hvx = 0.0;", "hvy = 0.0;",
          "for (k = 0; k < %d; k += 1) {" % NH,
          "  hu = (k + 0.5) / %d.0;" % NH,
          "  ha = sample(in3, vec(hu, 0.125));",
          "  hrr = ha.z * hs * (ha.w > 0.3);",
          "  hr2 = hrr * hrr;",
          "  hdx = norm.x - ha.x;",
          "  hdy = norm.y - ha.y;"]
    for t, ox, oy in offs:
        L += [f"  he{t} = (hdx + ({ox}.0) * px.x) * (hdx + ({ox}.0) * px.x) + (hdy + ({oy}.0) * px.y) * (hdy + ({oy}.0) * px.y);",
              f"  hh{t} = (he{t} < hr2) * (hrr > 0.0005);",
              f"  hz{t} = max(hz{t}, hh{t});"]
    L += ["  if (hhc > 0.5) {", "    hv = sample(in3, vec(hu, 0.875));", "    hvx = hv.x;", "    hvy = hv.y;", "  }", "}"]
    for t, ox, oy in offs:
        L += [f"x{t} = norm.x + ({ox}.0) * px.x - p0.x;", f"y{t} = norm.y + ({oy}.0) * px.y - p0.y;",
              f"u{t} = x{t} * cs + y{t} * sn;", f"v{t} = 0.0 - x{t} * sn + y{t} * cs;",
              f"e{t} = exp(nn * log(max(abs(u{t}) / ax, 0.00001))) + exp(nn * log(max(abs(v{t}) / bx, 0.00001)));",
              f"i{t} = (e{t} < 1.0) * (p0.z > 0.001);",
              f"wx{t} = norm.x + ({ox}.0) * px.x - 0.5;", f"wy{t} = norm.y + ({oy}.0) * px.y - 0.5;",
              f"w{t} = (wx{t} * wx{t} + wy{t} * wy{t}) > (R * R);",
              f"s{t} = clamp(i{t} + w{t} + hz{t}, 0.0, 1.0);"]
    L += ["code = sl + 2.0 * sr + 4.0 * sb + 8.0 * st + 16.0 * ic;",
          "out1 = vec(sc, q0.x * ic + hvx, q0.y * ic + hvy, code + s0.x * 0.0);", ""]
    return "\n".join(L)
SOLID = solid_src()

# ---- herb passes. HP table: NH x 4 texels. row0: x y radius(uv) alive | row1: r g b 1 | row2: bump_amp occlusion stain 0 | row3: vx vy(cells/frame) 1 0
RB = """Param bh(0.25);
Param slosh(0.3);

o = 0.00390625;
s = 0.25 * (sample(in1, norm + vec(o, o)) + sample(in1, norm + vec(0.0 - o, o)) + sample(in1, norm + vec(o, 0.0 - o)) + sample(in1, norm - vec(o, o)));
c = 0.25 * (sample(in2, norm + vec(o, o)) + sample(in2, norm + vec(0.0 - o, o)) + sample(in2, norm + vec(o, 0.0 - o)) + sample(in2, norm - vec(o, o)));
q = sample(in3, norm);
h = min(c.x + c.y + c.z + c.w, 2.0) + bh + slosh * clamp(s.z, -3.0, 3.0);
spf = (q.w > 15.5) * q.x;
out1 = vec(s.x, s.y, h, spf);
"""
# DENT: the surface the eye sees = S_state with each herb's dent added into the pressure plane (the mesh and the lit normals both read pressure * slosh).
# profile = (1 - q/2) exp(-q/2), q = d^2/r^2: a dent whose raised rim returns the displaced liquid (zero net volume). HP row3.w = depth in h units (negative = down)
DENT = """Param slosh(0.3);

s = sample(in1, norm);
dh = 0.0;
for (k = 0; k < @NH@; k += 1) {
  hu = (k + 0.5) / @NH@.0;
  a = sample(in2, vec(hu, 0.125));
  g = sample(in2, vec(hu, 0.875));
  d = norm - vec(a.x, a.y);
  r = max(a.z * 1.15, 0.0005);
  q = dot(d, d) / (r * r);
  dh = dh + g.w * (1.0 - 0.5 * q) * exp(0.0 - 0.5 * q) * (q < 36.0);
}
out1 = vec(s.x, s.y, clamp(s.z, -3.0, 3.0) + dh / max(slosh, 0.05), s.w);
""".replace("@NH@", str(NH))
HSPLAT1 = """hh = 0.0;
occ = 0.0;
fp = 0.0;
for (k = 0; k < @NH@; k += 1) {
  hu = (k + 0.5) / @NH@.0;
  a = sample(in1, vec(hu, 0.125));
  c = sample(in1, vec(hu, 0.625));
  d = norm - vec(a.x, a.y);
  r = max(a.z, 0.0005);
  q = dot(d, d) / (r * r);
  hh = hh + c.x * exp(0.0 - q * 1.5) * a.w;
  occ = max(occ, exp(0.0 - q / 3.5) * c.y * a.w);
  fp = max(fp, (q < 1.0) * a.w);
}
out1 = vec(hh, occ, fp, 0.0);
""".replace("@NH@", str(NH))
# HE table (NH x 4): row0 mix sharp visc shear | row1 swirl radial heat yield | row2 aniso angle react radius-mult
ES_HEAD = """Param fxamt(1.0);

@@INIT@@
for (k = 0; k < @NH@; k += 1) {
  hu = (k + 0.5) / @NH@.0;
  a = sample(in1, vec(hu, 0.125));
  f0 = sample(in2, vec(hu, 0.125));
  f1 = sample(in2, vec(hu, 0.375));
  f2 = sample(in2, vec(hu, 0.625));
  d = norm - vec(a.x, a.y);
  r = max(a.z * f2.w, 0.0005);
  q = dot(d, d) / (r * r);
  w = exp(0.0 - q) * a.w * fxamt;
  rg = sqrt(q) * exp(0.5 - q) * a.w * fxamt;
  dl = sqrt(dot(d, d)) + 0.00001;
  ux = d.x / dl;
  uy = d.y / dl;
@@BODY@@
}
@@OUT@@
"""
ES1 = (ES_HEAD.replace("@@INIT@@", "s0 = 0.0;\ns1 = 0.0;\ns2 = 0.0;\ns3 = 0.0;")
       .replace("@@BODY@@", "  s0 = s0 + w * f0.x;\n  s1 = s1 + w * f0.y;\n  s2 = s2 + w * f0.z;\n  s3 = s3 + w * f0.w;")
       .replace("@@OUT@@", "out1 = vec(s0, s1, s2, s3);").replace("@NH@", str(NH)))
ES2 = (ES_HEAD.replace("@@INIT@@", "s0 = 0.0;\ns1 = 0.0;\ns2 = 0.0;\ns3 = 0.0;")
       .replace("@@BODY@@", "  s0 = s0 + rg * (f1.y * ux - f1.x * uy);\n  s1 = s1 + rg * (f1.y * uy + f1.x * ux);\n  s2 = s2 + w * f1.z;\n  s3 = s3 + w * f1.w;")
       .replace("@@OUT@@", "out1 = vec(s0, s1, s2, s3);").replace("@NH@", str(NH)))
ES3 = (ES_HEAD.replace("@@INIT@@", "s0 = 0.0;\ns1 = 0.0;\ns2 = 0.0;\ns3 = 0.0;")
       .replace("@@BODY@@", "  ca = cos(f2.y);\n  sa = sin(f2.y);\n  s0 = s0 + w * f2.x * ca * ca;\n  s1 = s1 + w * f2.x * ca * sa;\n  s2 = s2 + w * f2.x * sa * sa;\n  s3 = s3 + w * f2.z;")
       .replace("@@OUT@@", "out1 = vec(s0, s1, s2, s3);").replace("@NH@", str(NH)))

HSPLAT2 = """Param hdecal(1.0);
Param hstain(0.25);

cr = 0.0;
cg = 0.0;
cb = 0.0;
cv = 0.0;
for (k = 0; k < @NH@; k += 1) {
  hu = (k + 0.5) / @NH@.0;
  a = sample(in1, vec(hu, 0.125));
  b = sample(in1, vec(hu, 0.375));
  c = sample(in1, vec(hu, 0.625));
  d = norm - vec(a.x, a.y);
  r = max(a.z, 0.0005);
  q = dot(d, d) / (r * r);
  core = (q < 1.0) * a.w * hdecal;
  halo = exp(0.0 - q / 5.0) * c.z * a.w * hstain;
  m = clamp(max(core, halo), 0.0, 1.0);
  cr = cr * (1.0 - m) + b.x * m;
  cg = cg * (1.0 - m) + b.y * m;
  cb = cb * (1.0 - m) + b.z * m;
  cv = cv + m * (1.0 - cv);
}
out1 = vec(cr, cg, cb, cv);
""".replace("@NH@", str(NH))

FORCE = f"""Param dt(1.0);
Param buoy(0.0);
Param grip(1.0);
Param vmax(3.0);
Param reset(0.0);

c = sample(in1, norm);
{EMIT_FETCH('in2')}
pw0 = g0 * ((abs(q0.x) + abs(q0.y)) > 0.001);
pw1 = g1 * ((abs(q1.x) + abs(q1.y)) > 0.001);
pw2 = g2 * ((abs(q2.x) + abs(q2.y)) > 0.001);
pw3 = g3 * ((abs(q3.x) + abs(q3.y)) > 0.001);
gs = pw0 + pw1 + pw2 + pw3;
tx = (q0.x * pw0 + q1.x * pw1 + q2.x * pw2 + q3.x * pw3) / max(gs, 0.0001);
ty = (q0.y * pw0 + q1.y * pw1 + q2.y * pw2 + q3.y * pw3) / max(gs, 0.0001);
ah = q0.z * g0 + q1.z * g1 + q2.z * g2 + q3.z * g3;
kg = clamp(grip * gs, 0.0, 1.0);
vx = c.x + kg * (tx - c.x);
vy = c.y + kg * (ty - c.y) + dt * buoy * c.w;
fe = sample(in3, norm);
te = sample(in4, norm);
txx = clamp(te.x, 0.0, 0.6);
txy = clamp(te.y, -0.6, 0.6);
tyy = clamp(te.z, 0.0, 0.6);
vxn = vx + dt * 0.05 * fe.x - 0.25 * (txx * vx + txy * vy);
vyn = vy + dt * 0.05 * fe.y - 0.25 * (txy * vx + tyy * vy);
vx = vxn;
vy = vyn;
th = c.w + ah;
pz = c.z;
vx = clamp(vx, 0.0 - vmax, vmax);
vy = clamp(vy, 0.0 - vmax, vmax);
okv = (abs(vx) < 100.0) * (abs(vy) < 100.0) * (abs(th) < 100.0) * (abs(pz) < 1000.0);
bad = 1.0 - okv + clamp(reset, 0.0, 1.0);
if (bad > 0.5) {{
  vx = 0.0;
  vy = 0.0;
  th = 0.0;
  pz = 0.0;
}}
out1 = vec(vx, vy, pz, th);
"""

ADV = """Param dt(1.0);

px = 1.0 / dim;
c = sample(in1, norm);
bx = clamp(norm.x - dt * c.x * px.x, 0.5 * px.x, 1.0 - 0.5 * px.x);
by = clamp(norm.y - dt * c.y * px.y, 0.5 * px.y, 1.0 - 0.5 * px.y);
a = sample(in1, vec(bx, by));
out1 = vec(a.x, a.y, c.z, a.w);
"""

RHEO = f"""Param bh(0.25);

px = 1.0 / dim;
c = sample(in1, norm);
l = sample(in1, norm - vec(px.x, 0.0));
r = sample(in1, norm + vec(px.x, 0.0));
b = sample(in1, norm - vec(0.0, px.y));
t = sample(in1, norm + vec(0.0, px.y));
cc = sample(in2, norm);
sc4 = sample(in4, norm);
ex1 = sample(in5, norm);
ex2 = sample(in6, norm);
{WEIGHTS}
{fetch('a', 0, 'in3')}
{fetch('b', 1, 'in3')}
{fetch('e', 4, 'in3')}
damp = {wsum(lambda i: f'e{i}.z')};
tau = max({wsum(lambda i: f'a{i}.x')} + clamp(ex2.w, -1.5, 1.5), 0.0);
kk = exp({wsum(lambda i: f'log(max(a{i}.y, 0.0001))')}) * exp(1.1 * clamp(ex1.z, -1.5, 1.5));
nn = clamp({wsum(lambda i: f'a{i}.z')} + 0.35 * clamp(ex1.w, -1.5, 1.5), 0.25, 1.4);
mm = {wsum(lambda i: f'a{i}.w')};
emin = exp({wsum(lambda i: f'log(max(b{i}.x, 0.0001))')});
emax = exp({wsum(lambda i: f'log(max(b{i}.y, 0.0001))')});
ea = {wsum(lambda i: f'b{i}.z')};
dragc = {wsum(lambda i: f'b{i}.w')};
dudx = (r.x - l.x) * 0.5;
dvdy = (t.y - b.y) * 0.5;
shr = (t.x - b.x + r.y - l.y) * 0.5;
g = sqrt(2.0 * (dudx * dudx + dvdy * dvdy) + shr * shr);
g = max(g, 0.0001);
eta = kk * exp((nn - 1.0) * log(g)) + tau * (1.0 - exp(-mm * g)) / g;
tk = max(1.0 + c.w, 0.05);
eta = eta * exp(ea * (1.0 / tk - 1.0));
eta = clamp(eta, emin, emax);
yl = 1.0 - smoothstep(0.3 * emax, 0.9 * emax, eta);
out1 = vec(mix(eta, emin, sc4.x), g, yl, (damp + dragc * eta * (1.0 - yl)) * (1.0 - sc4.x));
"""

VISC = """Param a(0.5);

px = 1.0 / dim;
s = sample(in2, norm);
rc = sample(in3, norm);
ec = rc.x;
x0 = sample(in1, norm - vec(px.x, 0.0));
x1 = sample(in1, norm + vec(px.x, 0.0));
x2 = sample(in1, norm - vec(0.0, px.y));
x3 = sample(in1, norm + vec(0.0, px.y));
e0 = sample(in3, norm - vec(px.x, 0.0));
e1 = sample(in3, norm + vec(px.x, 0.0));
e2 = sample(in3, norm - vec(0.0, px.y));
e3 = sample(in3, norm + vec(0.0, px.y));
el = 0.5 * (ec + e0.x);
er = 0.5 * (ec + e1.x);
eb = 0.5 * (ec + e2.x);
et = 0.5 * (ec + e3.x);
w = el + er + eb + et;
den = 1.0 + a * w + rc.w;
vx = (s.x + a * (el * x0.x + er * x1.x + eb * x2.x + et * x3.x)) / den;
vy = (s.y + a * (el * x0.y + er * x1.y + eb * x2.y + et * x3.y)) / den;
sl = sample(in4, norm);
out1 = vec(mix(vx, sl.y, sl.x), mix(vy, sl.z, sl.x), s.z, s.w);
"""

DIV = """px = 1.0 / dim;
l = sample(in1, norm - vec(px.x, 0.0));
r = sample(in1, norm + vec(px.x, 0.0));
b = sample(in1, norm - vec(0.0, px.y));
t = sample(in1, norm + vec(0.0, px.y));
dv = 0.5 * ((r.x - l.x) + (t.y - b.y));
out1 = vec(dv, 0.0, 0.0, 1.0);
"""

PRESS = """px = 1.0 / dim;
c = sample(in1, norm);
l = sample(in1, norm - vec(px.x, 0.0));
r = sample(in1, norm + vec(px.x, 0.0));
b = sample(in1, norm - vec(0.0, px.y));
t = sample(in1, norm + vec(0.0, px.y));
dd = sample(in2, norm);
sl = sample(in3, norm);
code = sl.w;
fl = floor(mod(code, 2.0));
fr = floor(mod(floor(code * 0.5), 2.0));
fb = floor(mod(floor(code * 0.25), 2.0));
ft = floor(mod(floor(code * 0.125), 2.0));
pl = mix(l.z, c.z, fl);
pr = mix(r.z, c.z, fr);
pb = mix(b.z, c.z, fb);
pt = mix(t.z, c.z, ft);
p = (pl + pr + pb + pt - dd.x) * 0.25 * (1.0 - sl.x);
p = clamp(p, -50.0, 50.0);
out1 = vec(c.x, c.y, p, c.w);
"""

GRAD = """Param vmax(3.0);

px = 1.0 / dim;
c = sample(in1, norm);
l = sample(in1, norm - vec(px.x, 0.0));
r = sample(in1, norm + vec(px.x, 0.0));
b = sample(in1, norm - vec(0.0, px.y));
t = sample(in1, norm + vec(0.0, px.y));
k = (norm.x > px.x) * (norm.x < 1.0 - px.x) * (norm.y > px.y) * (norm.y < 1.0 - px.y);
sl = sample(in2, norm);
code = sl.w;
fl = floor(mod(code, 2.0));
fr = floor(mod(floor(code * 0.5), 2.0));
fb = floor(mod(floor(code * 0.25), 2.0));
ft = floor(mod(floor(code * 0.125), 2.0));
pl = mix(l.z, c.z, fl);
pr = mix(r.z, c.z, fr);
pb = mix(b.z, c.z, fb);
pt = mix(t.z, c.z, ft);
vx = clamp((c.x - 0.5 * (pr - pl)) * k, 0.0 - vmax, vmax);
vy = clamp((c.y - 0.5 * (pt - pb)) * k, 0.0 - vmax, vmax);
out1 = vec(mix(vx, sl.y, sl.x), mix(vy, sl.z, sl.x), c.z, c.w);
"""

THERM = """Param kd(0.05);
Param cool(0.004);
Param sheat(0.0);

px = 1.0 / dim;
c = sample(in1, norm);
l = sample(in1, norm - vec(px.x, 0.0));
r = sample(in1, norm + vec(px.x, 0.0));
b = sample(in1, norm - vec(0.0, px.y));
t = sample(in1, norm + vec(0.0, px.y));
rr = sample(in2, norm);
he3 = sample(in3, norm);
avg = (l.w + r.w + b.w + t.w) * 0.25;
th = c.w + kd * (avg - c.w) + sheat * rr.x * rr.y * rr.y + 0.012 * clamp(he3.z, -2.0, 2.0);
th = clamp(th * (1.0 - cool), -0.5, 3.0);
out1 = vec(c.x, c.y, c.z, th);
"""

DYE_SRC = """Param dt(1.0);
Param sim(%d.0);
Param reset(0.0);

c = sample(in2, norm);
bx = clamp(norm.x - dt * c.x / sim, 0.0, 1.0);
by = clamp(norm.y - dt * c.y / sim, 0.0, 1.0);
d = sample(in1, vec(bx, by));
okd = (abs(d.x) < 10.0) * (abs(d.y) < 10.0);
f = clamp((reset > 0.5) + (d.w < 0.5) + (1.0 - okd), 0.0, 1.0);
u0 = d.x;
v0 = d.y;
if (f > 0.5) {
  u0 = norm.x;
  v0 = norm.y;
}
out1 = vec(u0, v0, 0.0, 1.0);
""" % SIM

# melting: each herb that is dissolving (HP row2.w = thickness added this frame at its centre, row1.w = substance slot 0..3) feeds that substance
MELT_SRC = """for (k = 0; k < @NH@; k += 1) {
  mu = (k + 0.5) / @NH@.0;
  ma = sample(in8, vec(mu, 0.125));
  mb = sample(in8, vec(mu, 0.375));
  mc = sample(in8, vec(mu, 0.625));
  md = norm - vec(ma.x, ma.y);
  mg = exp(0.0 - dot(md, md) / (2.0 * ma.z * ma.z + 0.000001)) * mc.w;
  hn = hn + mg * vec((mb.w < 0.5), (mb.w > 0.5) * (mb.w < 1.5), (mb.w > 1.5) * (mb.w < 2.5), (mb.w > 2.5));
}""".replace("@NH@", str(NH))

CPASS = f"""Param dt(1.0);
Param sim({SIM}.0);
Param mixdiff(0.02);
Param decay(0.003);
Param sharpen(0.0);
Param react(0.0);
Param react_t(0.0);
Param reset(0.0);

c = sample(in2, norm);
ea1 = sample(in6, norm);
ea3 = sample(in7, norm);
mixl = clamp(mixdiff + 0.2 * clamp(ea1.x, -2.0, 2.0), 0.0, 0.9);
shl = max(sharpen + 0.3 * clamp(ea1.y, 0.0, 2.0), 0.0);
rl = max(react + 0.5 * clamp(ea3.w, 0.0, 2.0), 0.0);
bx = clamp(norm.x - dt * c.x / sim, 0.0, 1.0);
by = clamp(norm.y - dt * c.y / sim, 0.0, 1.0);
h = sample(in1, vec(bx, by));
px = 1.0 / dim;
l = sample(in1, norm - vec(px.x, 0.0));
r = sample(in1, norm + vec(px.x, 0.0));
b = sample(in1, norm - vec(0.0, px.y));
t = sample(in1, norm + vec(0.0, px.y));
tl = l.x + l.y + l.z + l.w;
tr = r.x + r.y + r.z + r.w;
tb = b.x + b.y + b.z + b.w;
tt = t.x + t.y + t.z + t.w;
gx = (tr - tl) * 0.5;
gy = (tt - tb) * 0.5;
slope = sqrt(gx * gx + gy * gy);
cc = h;
{WEIGHTS_SUB}
{fetch('e', 4, 'in3', 4)}
lev = {wsum(lambda i: f'e{i}.x', 4)};
sly = {wsum(lambda i: f'e{i}.y', 4)};
lv = lev * smoothstep(sly, 2.0 * sly + 0.0005, slope);
avg = (l + r + b + t) * 0.25;
hn = h + min(lv + mixl, 0.95) * (avg - h);
{EMIT_FETCH('in4')}
hn = hn + vec(g0 * p0.w, g1 * p1.w, g2 * p2.w, g3 * p3.w);
{MELT_SRC}
cv = rl * (1.0 + react_t * max(c.w, 0.0)) * hn.x * hn.y * dt;
cv = min(cv, 2.0 * min(hn.x, hn.y));
rx = hn.x - 0.5 * cv;
ry = hn.y - 0.5 * cv;
rz = hn.z + cv;
dk = 1.0 - decay;
sol = sample(in5, norm);
rk = (1.0 - clamp(reset, 0.0, 1.0)) * (1.0 - sol.x);
o_x = clamp(rx * dk * rk, 0.0, 2.0);
o_y = clamp(ry * dk * rk, 0.0, 2.0);
o_z = clamp(rz * dk * rk, 0.0, 2.0);
o_w = clamp(hn.w * dk * rk, 0.0, 2.0);
okc = (abs(o_x) < 100.0) * (abs(o_y) < 100.0) * (abs(o_z) < 100.0) * (abs(o_w) < 100.0);
if (okc < 0.5) {{
  o_x = 0.0;
  o_y = 0.0;
  o_z = 0.0;
  o_w = 0.0;
}}
sm = o_x + o_y + o_z + o_w + 0.0001;
shp = 1.0 + shl;
sx = exp(shp * log(o_x / sm + 0.0001));
sy = exp(shp * log(o_y / sm + 0.0001));
sz = exp(shp * log(o_z / sm + 0.0001));
sw = exp(shp * log(o_w / sm + 0.0001));
ssum = sx + sy + sz + sw;
act = clamp(shl * 10000.0, 0.0, 1.0);
out1 = vec(mix(o_x, sx / ssum * sm, act), mix(o_y, sy / ssum * sm, act), mix(o_z, sz / ssum * sm, act), mix(o_w, sw / ssum * sm, act));
"""

VIEW_T = """Param mode(7.0);
Param eta_lo(0.01);
Param eta_hi(100.0);
Param gscale(8.0);
Param tmax(1.5);
Param chk(10.0);
Param vscale(2.0);
Param pscale(1.0);
Param hscale(6.0);
Param edge(0.04);
Param lx(-0.4);
Param ly(0.6);
Param lz(0.7);
Param warp_amt(0.35);
Param guides(1.0);
Param bh(0.25);
Param slosh(0.3);
Param expo(2.4);
Param hocc(0.8);
Param hbump(1.0);

d = sample(in1, norm);
s = sample(in2, norm);
r = sample(in3, norm);
cc = sample(in4, norm);
sol = sample(in7, norm);
hz1 = sample(in8, norm);
hz2 = sample(in9, norm);
fxa = sample(in10, norm);
fxb = sample(in11, norm);
fxc = sample(in12, norm);
@@EMIT@@
@@WEIGHTS@@
@@FETCH2@@
@@FETCH3@@
col_r = @@COLR@@;
col_g = @@COLG@@;
col_b = @@COLB@@;
spec = @@SPEC@@;
gloss = @@GLOSS@@;
rim = @@RIM@@;
wrap = @@WRAP@@;
glow = @@GLOW@@;
eta = r.x;
gam = r.y;
yl = r.z;
pdx = d.x - 0.5;
pdy = d.y - 0.5;
r0 = sqrt(pdx * pdx + pdy * pdy);
an = atan2(pdy, pdx);
kr = mod(floor(r0 * chk * 2.0), 2.0);
ks = mod(floor((an + 3.14159265) * 3.8197186), 2.0);
ckp = abs(kr - ks);
t = 0.0;
ramp = 1.0;
cr = 0.0;
cg = 0.0;
cb = 0.0;
if (mode < 0.5) {
  ramp = 0.0;
  base = 0.25 + 0.5 * ckp;
  pl = 1.0 - yl;
  cr = base * (1.0 - 0.5 * pl);
  cg = base * (0.8 - 0.2 * pl);
  cb = base * (0.6 + 0.6 * pl);
} else if (mode < 1.5) {
  t = (log(eta) - log(eta_lo)) / (log(eta_hi) - log(eta_lo));
} else if (mode < 2.5) {
  ramp = 0.0;
  cr = mix(0.1, 1.0, yl);
  cg = mix(0.3, 0.5, yl);
  cb = mix(1.0, 0.1, yl);
} else if (mode < 3.5) {
  t = gam * gscale;
} else if (mode < 4.5) {
  t = s.w / tmax;
} else if (mode < 5.5) {
  ramp = 0.0;
  cr = 0.5 + vscale * s.x;
  cg = 0.5 + vscale * s.y;
  cb = 0.5;
} else if (mode < 6.5) {
  t = 0.5 + pscale * s.z;
} else if (mode < 7.5) {
  ramp = 0.0;
  px = 1.0 / dim;
  hl = sample(in4, norm - vec(px.x, 0.0));
  hr = sample(in4, norm + vec(px.x, 0.0));
  hb = sample(in4, norm - vec(0.0, px.y));
  ht = sample(in4, norm + vec(0.0, px.y));
  h1l = sample(in8, norm - vec(px.x, 0.0));
  h1r = sample(in8, norm + vec(px.x, 0.0));
  h1b = sample(in8, norm - vec(0.0, px.y));
  h1t = sample(in8, norm + vec(0.0, px.y));
  ql = sample(in2, norm - vec(px.x, 0.0));
  qr = sample(in2, norm + vec(px.x, 0.0));
  qb = sample(in2, norm - vec(0.0, px.y));
  qt = sample(in2, norm + vec(0.0, px.y));
  htot = cc.x + cc.y + cc.z + cc.w;
  hll = hl.x + hl.y + hl.z + hl.w + slosh * clamp(ql.z, -3.0, 3.0) + hbump * h1l.x;
  hrr = hr.x + hr.y + hr.z + hr.w + slosh * clamp(qr.z, -3.0, 3.0) + hbump * h1r.x;
  hbb = hb.x + hb.y + hb.z + hb.w + slosh * clamp(qb.z, -3.0, 3.0) + hbump * h1b.x;
  htt = ht.x + ht.y + ht.z + ht.w + slosh * clamp(qt.z, -3.0, 3.0) + hbump * h1t.x;
  rm = smoothstep(0.0, edge, htot) * (1.0 - smoothstep(edge, 6.0 * edge, htot));
  bulge = 1.0 + wrap * rm;
  gx = (hrr - hll) * 0.5 * hscale * bulge;
  gy = (htt - hbb) * 0.5 * hscale * bulge;
  nz = 1.0 / sqrt(gx * gx + gy * gy + 1.0);
  nx = -gx * nz;
  ny = -gy * nz;
  ll = sqrt(lx * lx + ly * ly + lz * lz);
  lxn = lx / ll;
  lyn = ly / ll;
  lzn = lz / ll;
  ndl = max(nx * lxn + ny * lyn + nz * lzn, 0.0);
  hzv = lzn + 1.0;
  hnn = sqrt(lxn * lxn + lyn * lyn + hzv * hzv);
  ndh = max((nx * lxn + ny * lyn + nz * hzv) / hnn, 0.0001);
  sp = spec * exp(gloss * log(ndh)) + 0.35 * spec * exp(0.2 * gloss * log(ndh));
  fr = exp(3.0 * log(max(1.0 - nz, 0.0001)));
  sp = sp * (1.0 - hocc * hz1.y);
  thick = clamp(htot, 0.0, 1.0);
  tint = mix(1.25, 0.8, thick);
  wv = 1.0 + warp_amt * (2.0 * ckp - 1.0);
  lit = (0.25 + 0.75 * ndl) * tint * wv * expo * (1.0 - hocc * hz1.y);
  gl = glow * max(s.w, 0.0);
  sr = col_r * lit + sp + rim * fr + gl * (0.2 + 3.0 * col_r);
  sg = col_g * lit + sp + rim * fr + gl * (0.2 + 3.0 * col_g);
  sb = col_b * lit + sp + rim * fr + gl * (0.2 + 3.0 * col_b);
  cr = sr;
  cg = sg;
  cb = sb;
} else if (mode < 8.5) {
  ramp = 0.0;
  cr = cc.x + cc.w;
  cg = cc.y + cc.w;
  cb = cc.z;
} else if (mode < 9.5) {
  ramp = 0.0;
  cr = col_r;
  cg = col_g;
  cb = col_b;
} else if (mode < 10.5) {
  ramp = 0.0;
  m0v = exp(-dot(d0, d0) / (p0.z * p0.z + 0.000001));
  m1v = exp(-dot(d1, d1) / (p1.z * p1.z + 0.000001));
  m2v = exp(-dot(d2, d2) / (p2.z * p2.z + 0.000001));
  m3v = exp(-dot(d3, d3) / (p3.z * p3.z + 0.000001));
  cr = 0.3 * (m0v + m3v) + g0 + g3;
  cg = 0.3 * (m1v + m3v) + g1 + g3;
  cb = 0.3 * m2v + g2;
} else {
  ramp = 0.0;
  cr = clamp(4.0 * (abs(fxb.x) + abs(fxb.y)) + 2.0 * (fxc.x + fxc.z), 0.0, 1.0);
  cg = clamp(0.5 + 0.3 * fxa.z, 0.0, 1.0);
  cb = clamp(0.5 + 1.2 * fxa.x + 1.0 * fxa.y + 0.3 * fxb.z, 0.0, 1.0);
}
t = clamp(t, 0.0, 1.0);
rr = clamp(t * 3.0, 0.0, 1.0);
rg = clamp(t * 3.0 - 1.0, 0.0, 1.0);
rb = clamp(t * 3.0 - 2.0, 0.0, 1.0);
ofr = clamp(mix(cr, rr, ramp), 0.0, 1.0);
ofg = clamp(mix(cg, rg, ramp), 0.0, 1.0);
ofb = clamp(mix(cb, rb, ramp), 0.0, 1.0);
kb = sol.x * (1.0 - hz1.z);
spf = sol.w > 15.5;
cr1 = mix(ofr, mix(0.045, 0.62, spf), kb);
cg1 = mix(ofg, mix(0.045, 0.64, spf), kb);
cb1 = mix(ofb, mix(0.05, 0.70, spf), kb);
cr1 = cr1 * (1.0 - hz2.w) + hz2.x;
cg1 = cg1 * (1.0 - hz2.w) + hz2.y;
cb1 = cb1 * (1.0 - hz2.w) + hz2.z;
de0 = (sqrt(dot(d0, d0)) - p0.z) / 0.006;
de1 = (sqrt(dot(d1, d1)) - p1.z) / 0.006;
de2 = (sqrt(dot(d2, d2)) - p2.z) / 0.006;
de3 = (sqrt(dot(d3, d3)) - p3.z) / 0.006;
rg0 = exp(0.0 - de0 * de0) * (0.35 + 0.65 * q0.w);
rg1 = exp(0.0 - de1 * de1) * (0.35 + 0.65 * q1.w);
rg2 = exp(0.0 - de2 * de2) * (0.35 + 0.65 * q2.w);
rg3 = exp(0.0 - de3 * de3) * (0.35 + 0.65 * q3.w);
gk = clamp((rg0 + rg1 + rg2 + rg3) * guides, 0.0, 1.0) * 0.85;
out1 = vec(mix(cr1, clamp(rg0 + rg3, 0.0, 1.0), gk), mix(cg1, clamp(rg1 + rg3, 0.0, 1.0), gk), mix(cb1, clamp(rg2, 0.0, 1.0), gk), 1.0);
"""
VIEW = (VIEW_T.replace("@@EMIT@@", EMIT_FETCH("in6")).replace("@@WEIGHTS@@", WEIGHTS)
        .replace("@@FETCH2@@", fetch("m", 2, "in5")).replace("@@FETCH3@@", fetch("n", 3, "in5"))
        .replace("@@COLR@@", wsum(lambda i: f"m{i}.x")).replace("@@COLG@@", wsum(lambda i: f"m{i}.y"))
        .replace("@@COLB@@", wsum(lambda i: f"m{i}.z")).replace("@@SPEC@@", wsum(lambda i: f"m{i}.w"))
        .replace("@@GLOSS@@", wsum(lambda i: f"n{i}.x")).replace("@@RIM@@", wsum(lambda i: f"n{i}.y"))
        .replace("@@WRAP@@", wsum(lambda i: f"n{i}.z")).replace("@@GLOW@@", wsum(lambda i: f"n{i}.w")))

# ================================================================ chains
def visc_chain():
    g = P("box", (60, 80, 900, 600))
    i1, i2, i3, i4 = inlet(g, 1, 20, 10), inlet(g, 2, 200, 10), inlet(g, 3, 380, 10), inlet(g, 4, 470, 10)
    rv = g.obj(f"r {N('visc')}", 1, 1, 560, 10)
    prev, ids = None, []
    for k in range(NV):
        pid = pix(g, VISC, 4, 20 + (k % 4) * 215, 100 + (k // 4) * 60); ids.append(pid)
        g.con(i2, 0, pid, 1); g.con(i3, 0, pid, 2); g.con(i4, 0, pid, 3); g.con(rv, 0, pid, 0)
        if prev: g.con(prev, 0, pid, 0)
        prev = pid
    g.con(i1, 0, ids[0], 0)
    o = outlet(g, 1, 20, 100 + (NV // 4 + 1) * 60); g.con(ids[-1], 0, o, 0)
    return g
def press_chain():
    g = P("box", (60, 80, 900, 700))
    i1, i2, i3 = inlet(g, 1, 20, 10), inlet(g, 2, 200, 10), inlet(g, 3, 380, 10)
    prev, ids = None, []
    for k in range(NP):
        pid = pix(g, PRESS, 3, 20 + (k % 4) * 215, 100 + (k // 4) * 60); ids.append(pid)
        g.con(i2, 0, pid, 1); g.con(i3, 0, pid, 2)
        if prev: g.con(prev, 0, pid, 0)
        prev = pid
    g.con(i1, 0, ids[0], 0)
    o = outlet(g, 1, 20, 100 + (NP // 4 + 1) * 60); g.con(ids[-1], 0, o, 0)
    return g

# ================================================================ top level: solver graph
p = P("box", (30, 60, 1250, 866))
p.open_pres = 1
def recv(group, target, x, y):
    r = p.obj(f"r {N(group)}", 1, 1, x, y); p.con(r, 0, target, 0); return r

wx = 1700
world = p.obj(f"jit.world {CTX} @enable 1 @dim 880 700 @fps 60 @erase_color 0.025 0.02 0.035 1", 1, 3, wx, 20, extra={"outlettype": ["jit_gl_texture", "bang", ""]})
vplane = p.obj(f"jit.gl.videoplane {CTX} @transform_reset 2", 1, 2, wx, 50, extra={"outlettype": ["jit_matrix", ""]})
def gltex(name, dim, y, extra=""):
    return p.obj(f"jit.gl.texture {CTX} @name {name} @type float32 @dim {dim[0]} {dim[1]} {extra}".strip(), 1, 2, wx, y, extra={"outlettype": ["jit_gl_texture", ""]})
tS = gltex("S_state", (SIM, SIM), 80, "@filter linear")
tD = gltex("D_state", (DYE, DYE), 105, "@filter linear")
tC = gltex("C_state", (DYE, DYE), 130, "@filter linear @rectangle 0")
tMT = gltex("MT", (NS * 5, 1), 155, "@filter nearest @rectangle 0")
tET = gltex("ET", (8, 1), 180, "@filter nearest @rectangle 0")
tST = gltex("ST", (2, 1), 205, "@filter nearest @rectangle 0")
mMT = p.obj(f"jit.matrix {N('mt')} 4 float32 {NS*5} 1", 1, 2, wx + 260, 155, extra={"outlettype": ["jit_matrix", ""]})
mET = p.obj(f"jit.matrix {N('et')} 4 float32 8 1", 1, 2, wx + 260, 180, extra={"outlettype": ["jit_matrix", ""]})
mST = p.obj(f"jit.matrix {N('st')} 4 float32 2 1", 1, 2, wx + 260, 205, extra={"outlettype": ["jit_matrix", ""]})
p.con(mMT, 0, tMT, 0); p.con(mET, 0, tET, 0); p.con(mST, 0, tST, 0)
mt_pre = p.obj("prepend setcell", 1, 1, wx + 260, 120); p.con(mt_pre, 0, mMT, 0)
et_pre = p.obj("prepend setcell", 1, 1, wx + 260, 90);  p.con(et_pre, 0, mET, 0)
st_pre = p.obj("prepend setcell", 1, 1, wx + 260, 60);  p.con(st_pre, 0, mST, 0)

p.com("dbg: dump MT/ET to console", 20, 560)
dbg = p.tog(20, 580)
gm = p.obj("gate 1", 2, 1, 70, 580); ge = p.obj("gate 1", 2, 1, 160, 580)
jm = p.obj("jit.iter", 1, 3, 70, 610); je = p.obj("jit.iter", 1, 3, 160, 610)
pm = p.obj("print MT", 1, 0, 70, 640); pe = p.obj("print ET", 1, 0, 160, 640)
p.con(dbg, 0, gm, 0); p.con(dbg, 0, ge, 0); p.con(mMT, 0, gm, 1); p.con(mET, 0, ge, 1)
p.con(gm, 0, jm, 0); p.con(ge, 0, je, 0); p.con(jm, 0, pm, 0); p.con(je, 0, pe, 0)

run_lab = p.com("RUN", 20, 28)
run = p.tog(20, 48)
qm = p.obj("qmetro 16", 2, 1, 20, 78)
fr = p.obj("t b b b b b", 1, 5, 20, 108)
p.con(run, 0, qm, 0); p.con(qm, 0, fr, 0)
p.con(fr, 1, mMT, 0); p.con(fr, 1, mET, 0); p.con(fr, 1, mST, 0)      # push tables to textures each frame

X0 = 330
force = pix(p, FORCE, 4, X0, 160)
adv = pix(p, ADV, 1, X0, 210)
t3 = p.obj(f"t {TT} {TT} {TT}", 1, 3, X0, 260)
rheo = pix(p, RHEO, 6, X0 + 260, 300)
vch = subp(p, "visc_chain", visc_chain(), 4, 1, X0, 350)
t2 = p.obj(f"t {TT} {TT}", 1, 2, X0, 400)
div = pix(p, DIV, 1, X0 + 260, 440)
pch = subp(p, "press_chain", press_chain(), 3, 1, X0, 490)
grad = pix(p, GRAD, 2, X0, 540)
therm = pix(p, THERM, 3, X0, 590)
t4 = p.obj(f"t b {TT}", 1, 2, X0, 640)
msgD1 = p.msg("jit_gl_texture D_state", X0, 690)
dye = pix(p, DYE_SRC, 2, X0, 740)
t5 = p.obj(f"t b {TT}", 1, 2, X0, 790)
msgC1 = p.msg("jit_gl_texture C_state", X0, 840)
cpass = pix(p, CPASS, 8, X0, 890)
t6 = p.obj(f"t b {TT}", 1, 2, X0, 940)
msgD2 = p.msg("jit_gl_texture D_state", X0, 990)
view = pix(p, VIEW, 12, X0, 1040)
msgS = p.msg("jit_gl_texture S_state", X0 - 200, 130)
solid = pix(p, SOLID, 3, X0 - 200, 160)
tsol = p.obj(f"t {TT} {TT}", 1, 2, X0 - 200, 190)
msgS2 = p.msg("jit_gl_texture S_state", X0 - 200, 215)
p.con(fr, 0, msgS, 0); p.con(msgS, 0, solid, 0); p.con(solid, 0, tsol, 0)
p.con(tsol, 0, msgS2, 0); p.con(msgS2, 0, force, 0)
p.con(force, 0, adv, 0); p.con(adv, 0, t3, 0)
p.con(t3, 2, vch, 1); p.con(t3, 1, rheo, 0); p.con(t3, 0, vch, 0)
for tgt, idx in ((vch, 2), (therm, 1), (view, 2)): p.con(rheo, 0, tgt, idx)
p.con(vch, 0, t2, 0); p.con(t2, 1, div, 0); p.con(t2, 0, pch, 0); p.con(div, 0, pch, 1)
p.con(pch, 0, grad, 0); p.con(grad, 0, therm, 0); p.con(therm, 0, t4, 0)
p.con(t4, 1, tS, 0); p.con(t4, 0, msgD1, 0); p.con(msgD1, 0, dye, 0)
p.con(dye, 0, t5, 0); p.con(t5, 1, tD, 0); p.con(t5, 0, msgC1, 0); p.con(msgC1, 0, cpass, 0)
p.con(cpass, 0, t6, 0); p.con(t6, 1, tC, 0); p.con(t6, 0, msgD2, 0); p.con(msgD2, 0, view, 0)
p.con(view, 0, vplane, 0)
for tgt, idx in ((rheo, 3), (vch, 3), (pch, 2), (grad, 1), (cpass, 4), (view, 6)): p.con(tsol, 1, tgt, idx)

cx = X0 + 330
mS = p.msg("jit_gl_texture S_state", cx, 560); mC = p.msg("jit_gl_texture C_state", cx + 160, 560)
mM = p.msg("jit_gl_texture MT", cx, 600);      mE = p.msg("jit_gl_texture ET", cx + 160, 600); mB = p.msg("jit_gl_texture ST", cx + 320, 600)
for t_, i_ in ((dye, 1), (cpass, 1)): p.con(mS, 0, t_, i_)
mSD = p.msg("jit_gl_texture S_disp", cx + 480, 560); p.con(mSD, 0, view, 1)
for t_, i_ in ((rheo, 1), (view, 3)): p.con(mC, 0, t_, i_)
for t_, i_ in ((rheo, 2), (cpass, 2), (view, 4)): p.con(mM, 0, t_, i_)
for t_, i_ in ((force, 1), (cpass, 3), (view, 5)): p.con(mE, 0, t_, i_)
p.con(mB, 0, solid, 1)
lb = p.obj("loadbang", 0, 1, cx, 500); dl = p.obj("delay 600", 2, 1, cx, 530)
ib = p.btn(cx + 100, 500); ib_lab = p.com("init", cx + 130, 502)
p.con(lb, 0, dl, 0)
for m_ in (mS, mC, mM, mE, mB, mSD): p.con(dl, 0, m_, 0); p.con(ib, 0, m_, 0)

recv("force", grad, X0 - 100, 540); recv("sim", force, X0 - 140, 160); recv("force", force, X0 - 100, 185); recv("reset", force, X0 - 20, 185)
recv("sim", adv, X0 - 60, 210); recv("therm", therm, X0 - 60, 590)
recv("sim", dye, X0 - 140, 740); recv("reset", dye, X0 - 60, 765)
recv("sim", cpass, X0 - 140, 890); recv("reset", cpass, X0 - 60, 915); recv("hf", cpass, X0 - 100, 865)
recv("view", view, X0 - 60, 1040); recv("base", rheo, X0 + 470, 300); recv("base", view, X0 - 100, 1065)
recv("pot", solid, X0 - 260, 160)
# ================================================================ herbs: GPU side + js
tHP = gltex("HP", (NH, 4), 230, "@filter nearest @rectangle 0")
tH1 = gltex("H1", (DYE, DYE), 255, "@filter linear @rectangle 0")
tSD = gltex("S_disp", (SIM, SIM), 330, "@filter linear")
tH2 = gltex("H2", (DYE, DYE), 280, "@filter linear @rectangle 0")
mHPx = p.obj(f"jit.matrix {N('hp')} 4 float32 {NH} 4", 1, 2, wx + 260, 230, extra={"outlettype": ["jit_matrix", ""]})
p.con(mHPx, 0, tHP, 0)
HX = X0 + 700
hs1 = pix(p, HSPLAT1, 1, HX, 160, f"@dim {DYE} {DYE}")
hs2 = pix(p, HSPLAT2, 1, HX + 260, 160, f"@dim {DYE} {DYE}")
rbp = pix(p, RB, 3, HX, 330, "@dim 64 64")
dentp = pix(p, DENT, 2, HX + 520, 160, f"@dim {SIM} {SIM}"); tdn = p.obj(f"t {TT}", 1, 1, HX + 520, 210); p.con(dentp, 0, tdn, 0); p.con(tdn, 0, tSD, 0)
th1 = p.obj(f"t {TT}", 1, 1, HX, 210); th2 = p.obj(f"t {TT}", 1, 1, HX + 260, 210)
p.con(hs1, 0, th1, 0); p.con(th1, 0, tH1, 0); p.con(hs2, 0, th2, 0); p.con(th2, 0, tH2, 0)
mHPm = p.msg("jit_gl_texture HP", HX, 120)
p.con(mHPm, 0, hs1, 0); p.con(mHPm, 0, hs2, 0); p.con(mHPm, 0, solid, 2); p.con(mHPm, 0, cpass, 7); p.con(mHPm, 0, dentp, 1)
mH1 = p.msg("jit_gl_texture H1", HX, 560); mH2 = p.msg("jit_gl_texture H2", HX + 140, 560)
p.con(mH1, 0, view, 7); p.con(mH2, 0, view, 8)
for m_ in (mHPm, mH1, mH2): p.con(dl, 0, m_, 0); p.con(ib, 0, m_, 0)
jsx = p.obj("js herbs.js", 1, 2, HX, 460, extra={"outlettype": ["", ""]})
tb1 = p.obj("t b b", 1, 2, HX, 420); mRS = p.msg("jit_gl_texture S_state", HX + 60, 390)
p.con(fr, 4, tb1, 0); p.con(tb1, 1, mRS, 0); p.con(mRS, 0, rbp, 0); p.con(tb1, 0, jsx, 0)       # kick the readback, then tick the herbs
p.con(mC, 0, rbp, 1); p.con(tsol, 1, rbp, 2)
tHE = gltex("HE", (NH, 4), 305, "@filter nearest @rectangle 0")
mHEx = p.obj(f"jit.matrix {N('he')} 4 float32 {NH} 4", 1, 2, wx + 260, 305, extra={"outlettype": ["jit_matrix", ""]})
p.con(mHEx, 0, tHE, 0)
tb2 = p.obj("t b b b b", 1, 4, HX, 500); p.con(jsx, 0, tb2, 0); p.con(tb2, 3, mHEx, 0); p.con(tb2, 2, mHPx, 0); p.con(tb2, 1, mHPm, 0)
mDS = p.msg("jit_gl_texture S_state", HX + 520, 120); p.con(tb2, 0, mDS, 0); p.con(mDS, 0, dentp, 0)      # last: S_state -> the dented copy   # js done: matrix -> HP texture -> splat passes
asr = p.obj(f"jit.gl.asyncread {CTX}", 1, 2, HX + 260, 400, extra={"outlettype": ["jit_matrix", ""]})
p.con(rbp, 0, asr, 0); p.con(asr, 0, jsx, 0)
# keyed effect fields: splat each herb's effect profile into 3 sim-resolution textures that the solver passes read
tE1 = gltex("E1", (SIM, SIM), 330, "@filter linear @rectangle 0")
tE2 = gltex("E2", (SIM, SIM), 355, "@filter linear @rectangle 0")
tE3 = gltex("E3", (SIM, SIM), 380, "@filter linear @rectangle 0")
es1 = pix(p, ES1, 2, HX + 520, 160, f"@dim {SIM} {SIM}"); es2 = pix(p, ES2, 2, HX + 780, 160, f"@dim {SIM} {SIM}"); es3 = pix(p, ES3, 2, HX + 1040, 160, f"@dim {SIM} {SIM}")
for e_, t_, x_ in ((es1, tE1, HX + 520), (es2, tE2, HX + 780), (es3, tE3, HX + 1040)):
    te_ = p.obj(f"t {TT}", 1, 1, x_, 210); p.con(e_, 0, te_, 0); p.con(te_, 0, t_, 0)
    p.con(mHPm, 0, e_, 0); recv("es", e_, x_ - 70, 160)
mHEm = p.msg("jit_gl_texture HE", HX + 140, 120)
for e_ in (es1, es2, es3): p.con(mHEm, 0, e_, 1)
mE1 = p.msg("jit_gl_texture E1", HX + 520, 560); mE2 = p.msg("jit_gl_texture E2", HX + 660, 560); mE3 = p.msg("jit_gl_texture E3", HX + 800, 560)
for t_, i_ in ((force, 2), (rheo, 5), (therm, 2), (view, 10)): p.con(mE2, 0, t_, i_)
for t_, i_ in ((force, 3), (cpass, 6), (view, 11)): p.con(mE3, 0, t_, i_)
for t_, i_ in ((rheo, 4), (cpass, 5), (view, 9)): p.con(mE1, 0, t_, i_)
for m_ in (mHEm, mE1, mE2, mE3): p.con(dl, 0, m_, 0); p.con(ib, 0, m_, 0)
recv("herbs", jsx, HX - 70, 460); recv("rb", rbp, HX - 70, 330); recv("dent", dentp, HX + 460, 160); recv("hs2", hs2, HX + 190, 160); recv("hsolid", solid, X0 - 330, 160)
lbp = p.obj("loadbang", 0, 1, HX + 300, 460); mpl = p.msg("planes " + ("argb" if A.planes == "argb" else "rgba"), HX + 300, 490); msim = p.msg(f"param sim {SIM}", HX + 380, 490)
p.con(lbp, 0, mpl, 0); p.con(lbp, 0, msim, 0); p.con(mpl, 0, jsx, 0); p.con(msim, 0, jsx, 0)
p.com("0 solid(pot wall + spoon)  1 emit  2 advect  3 rheology(4 substances + base liquid)  4 viscous x%d  5 div  6 pressure x%d  7 grad  8 thermal  9 warp-map  10 composition  11 view" % (NV, NP), X0, 140, 1000)

# ================================================================ UI helpers
S = p.show
RANGE_HI = {"dt": 2.0, "a": 2.0, "grip": 1.0, "sharpen": 0.5, "decay": 0.1, "mixdiff": 0.5, "vmax": 10.0,
            "kd": 0.5, "expo": 5.0, "cool": 0.1, "react": 1.0, "react_t": 20.0, "bh": 2.0, "slosh": 3.0, "R": 0.49, "warp_amt": 1.0, "chk": 40.0}
NEG_OK = {"lx", "ly", "lz", "buoy"}
def numctl(label, default, name, groups, x, y, pres=None, lo=None, hi=None, dests=()):
    if isinstance(groups, str): groups = [groups]
    lab = p.com(label, x, y)
    lm = p.obj(f"loadmess {default}", 1, 1, x, y + 20)
    lo_ = lo if lo is not None else (None if name in NEG_OK else 0.0)
    f = p.flo(x, y + 44, lo=lo_, hi=hi if hi is not None else RANGE_HI.get(name))
    p.con(lm, 0, f, 0)
    pre = p.obj(f"prepend param {name}", 1, 1, x, y + 70); p.con(f, 0, pre, 0)
    for k, g_ in enumerate(groups):
        sd = p.obj(f"s {N(g_)}", 1, 0, x + k * 70, y + 96); p.con(pre, 0, sd, 0)
    for d_, i_ in dests: p.con(f, 0, d_, i_)
    if pres: S(lab, pres[0], pres[1], 62, 15); S(f, pres[0], pres[1] + 15, 58, 20)
    return f
def bar_label(text, x, w=60):
    c = p.com(text, x, 530); S(c, x, 24, w, 15); return c
def pulse(label, x, y, name, group, ms):
    lab = p.com(label, x, y)
    b = p.btn(x, y + 20); t = p.obj("t b b", 1, 2, x, y + 50)
    m1 = p.msg(f"param {name} 1", x, y + 80); m0 = p.msg(f"param {name} 0", x + 110, y + 110)
    d = p.obj(f"delay {ms}", 2, 1, x + 110, y + 80); s = p.obj(f"s {N(group)}", 1, 0, x, y + 140)
    p.con(b, 0, t, 0); p.con(t, 1, m1, 0); p.con(t, 0, d, 0); p.con(d, 0, m0, 0); p.con(m1, 0, s, 0); p.con(m0, 0, s, 0)
    return lab, b, t
def vexpr(tpl, names, unp, x, y):
    """expr whose $-args are named; {name} -> $fK in ascending order of `names`; fed from unpack `unp` (outlet idx = names.index)."""
    used = [n for n in names if "{" + n + "}" in tpl]
    txt = tpl
    for k, n in enumerate(used): txt = txt.replace("{" + n + "}", f"$f{k+1}")
    e = p.obj("expr " + txt, len(used), 1, x, y)
    for k, n in enumerate(used): p.con(unp, names.index(n), e, k)
    return e

# ================================================================ control bar
tt0 = p.com("NON-NEWTONIAN CAULDRON   |   4 emitters pour substances, the spoon stirs, the base liquid fills the pot   |   toggle 'pad Y up' if pads feel inverted", 20, 2)
S(tt0, 10, 3, 1200, 18)
S(run_lab, 10, 24, 40, 15); S(run, 10, 40, 24, 24)
bar_label("step", 62, 40); stp = p.btn(62, 548); p.con(stp, 0, fr, 0); S(stp, 62, 40, 24, 24)
l_, b_, clear_t = pulse("CLEAR", 20, 170, "reset", "reset", 300); S(l_, 114, 24, 50, 15); S(b_, 114, 40, 24, 24)
sel = p.obj("sel 1", 2, 2, 60, 48); ob = p.obj("onebang", 2, 1, 60, 78)
p.con(run, 0, sel, 0); p.con(sel, 0, ob, 0); p.con(ob, 0, clear_t, 0)
bar_label("reload", 176, 50); rlb = p.btn(176, 548); S(rlb, 176, 40, 24, 24)
S(ib_lab, 238, 24, 50, 15); S(ib, 238, 40, 24, 24)
bar_label("pad Y up", 300, 60); t_py = p.tog(300, 548); S(t_py, 300, 40, 24, 24)
lm_py = p.obj("loadmess 1", 1, 1, 330, 548); p.con(lm_py, 0, t_py, 0)
spf = p.obj(f"s {N('padflip')}", 1, 0, 300, 578); p.con(t_py, 0, spf, 0)
def padflip_expr(x, y):
    fl = p.obj("expr $f1*(1-$i2)+(1.-$f1)*$i2", 2, 1, x, y); rf = p.obj(f"r {N('padflip')}", 1, 1, x + 100, y - 24)
    p.con(rf, 0, fl, 1); return fl

SX, SY = 700, 150
lb2 = p.obj("loadbang", 0, 1, SX - 90, SY); rdm = p.msg("read presets.json", SX - 90, SY + 25)
dl2 = p.obj("delay 500", 2, 1, SX - 90, SY + 60)
ast = p.obj("delay 350", 2, 1, cx + 100, 530); one = p.msg("1", cx + 100, 560)
p.con(dl, 0, ast, 0); p.con(ast, 0, one, 0); p.con(one, 0, run, 0)

vl_ = bar_label("view", 500, 60)
vm = p.add({"maxclass": "umenu", "outlettype": ["int", "", ""], "parameter_enable": 0,
            "items": ["material", ",", "viscosity", ",", "yielded(plug)", ",", "shear", ",", "temperature", ",",
                      "velocity", ",", "pressure", ",", "substance", ",", "composition", ",", "mat colours", ",", "emitters", ",", "herb fx"]},
           700, 1050, 150, 22, 1, 3)
S(vm, 500, 40, 150, 22)
vpre = p.obj("prepend param mode", 1, 1, 700, 1080); vs = p.obj(f"s {N('view')}", 1, 0, 700, 1108)
p.con(vm, 0, vpre, 0); p.con(vpre, 0, vs, 0)
m7 = p.msg("7", 860, 1050); p.con(dl2, 0, m7, 0); p.con(m7, 0, vm, 0)

# ================================================================ substance slots (menus live in emitter panels + base panel)
PRE_NAMES = ["slime_green", "violet_goo", "ember", "pearl", "brew_base", "chocolate", "ganache", "caramel", "milk", "nougat", "test_newtonian", "milk_chocolate"]
SLOT_DEFAULT = [0, 1, 2, 3, 4]
items = []
for i, n in enumerate(PRE_NAMES): items += [n] + ([","] if i < len(PRE_NAMES) - 1 else [])
first_dict = None; slot_menus = []
def make_slot(s, x, y):
    global first_dict
    um = p.add({"maxclass": "umenu", "outlettype": ["int", "", ""], "parameter_enable": 0, "items": items}, x, y + 22, 130, 22, 1, 3)
    slot_menus.append(um)
    pg = p.obj("prepend get", 1, 1, x, y + 50)
    dc = p.obj(f"dict {N('presets')}", 1, 2, x, y + 76)
    up = p.obj("dict.unpack " + " ".join(k + ":" for k, _, _ in KEYS), 1, len(KEYS) + 1, x, y + 102, w=220)
    p.con(um, 1, pg, 0); p.con(pg, 0, dc, 0); p.con(dc, 0, up, 0)
    if first_dict is None: first_dict = dc; p.con(rdm, 0, dc, 0)
    mi = p.msg(str(SLOT_DEFAULT[s]), x + 140, y + 22); p.con(dl2, 0, mi, 0); p.con(mi, 0, um, 0)
    for j, (k, row, pl) in enumerate(KEYS):
        pk = p.obj(f"pak {s*5+row} 0 plane {JP(pl)} val 0.", 6, 1, x, y + 135 + j * 24, w=150)
        p.con(up, j, pk, 5); p.con(pk, 0, mt_pre, 0)
    return um

# ================================================================ emitters
def et_cell(e, row, plane, x, y):
    pk = p.obj(f"pak {e*2+row} 0 plane {JP(plane)} val 0.", 6, 1, x, y, w=150)
    p.con(pk, 0, et_pre, 0); return pk
cnt = p.obj("counter 0 719", 4, 4, 20, 1225); mul = p.obj("* 0.00872665", 2, 1, 20, 1250)
p.con(fr, 3, cnt, 0); p.con(cnt, 0, mul, 0)
EPOS = [(135, 0.30), (45, 0.30), (225, 0.30), (315, 0.30)]      # (angle deg, radius uv) around the rim
EPOUR = [0.025, 0.025, 0.020, 0.025]
EHEAT = [0.0, 0.0, 0.03, 0.0]
EANG = [0, 180, 90, -90]
for e in range(4):
    bx, by = 20 + e * 420, 1290
    ox_, oy_ = 10 + e * 305, 70
    p.panel(ox_, oy_, 295, 200)
    t_ = p.com(f"EMITTER {e}", bx, by); S(t_, ox_ + 8, oy_ + 4, 200, 16)
    ps = p.add({"maxclass": "pictslider", "outlettype": ["int", "int"], "parameter_enable": 0}, bx, by + 22, 110, 110, 2, 2)
    S(ps, ox_ + 8, oy_ + 24, 112, 112)
    pc = p.com("position", bx, by + 134); S(pc, ox_ + 8, oy_ + 138, 80, 15)
    ux = 0.5 + EPOS[e][1] * math.cos(math.radians(EPOS[e][0])); uy = 0.5 + EPOS[e][1] * math.sin(math.radians(EPOS[e][0]))
    lps = p.obj(f"loadmess {int(round(ux*127))} {int(round((1-uy)*127))}", 1, 1, bx, by + 136); p.con(lps, 0, ps, 0)
    dx = p.obj("/ 127.", 2, 1, bx, by + 162); dy = p.obj("/ 127.", 2, 1, bx + 60, by + 162)
    fy_ = padflip_expr(bx + 60, by + 190)
    px_, py_ = et_cell(e, 0, 0, bx, by + 220), et_cell(e, 0, 1, bx + 160, by + 220)
    p.con(ps, 0, dx, 0); p.con(ps, 1, dy, 0); p.con(dx, 0, px_, 5); p.con(dy, 0, fy_, 0); p.con(fy_, 0, py_, 5)
    def lfe(label, dv, col, row, dests, lo=0.0, hi=None):
        x, y = ox_ + 126 + col * 56, oy_ + 24 + row * 48
        lab = p.com(label, bx + 130 + col * 70, by + 22 + row * 50)
        lm = p.obj(f"loadmess {dv}", 1, 1, bx + 130 + col * 70, by + 40 + row * 50)
        f = p.flo(bx + 130 + col * 70, by + 62 + row * 50, lo=lo, hi=hi)
        p.con(lm, 0, f, 0)
        for d, i in dests: p.con(f, 0, d, i)
        S(lab, x, y, 54, 15); S(f, x, y + 15, 52, 20)
        return f
    pk2 = p.obj("pak 0. 0.", 2, 1, bx + 130, by + 290); un2 = p.obj("unpack 0. 0.", 1, 2, bx + 130, by + 316)
    efx = p.obj("expr $f1*cos($f2*0.0174533)", 2, 1, bx + 130, by + 342); efy = p.obj("expr $f1*sin($f2*0.0174533)", 2, 1, bx + 130, by + 368)
    cfx = et_cell(e, 1, 0, bx, by + 250); cfy = et_cell(e, 1, 1, bx, by + 280)
    lfe("radius", 0.045, 0, 0, [(et_cell(e, 0, 2, bx + 320, by + 220), 5)], 0.005, 0.3)
    lfe("pour", EPOUR[e], 1, 0, [(et_cell(e, 0, 3, bx, by + 310), 5)], 0.0, 1.0)
    lfe("heat", EHEAT[e], 2, 0, [(et_cell(e, 1, 2, bx + 160, by + 250), 5)], 0.0, 1.0)
    lfe("push", 0.0, 0, 1, [(pk2, 0)], 0.0, 3.0)
    lfe("angle", EANG[e], 1, 1, [(pk2, 1)], None, None)
    p.con(pk2, 0, un2, 0)
    for k in range(2): p.con(un2, k, efx, k); p.con(un2, k, efy, k)
    p.con(efx, 0, cfx, 5); p.con(efy, 0, cfy, 5)
    t_on = p.tog(bx + 270, by + 110); S(t_on, ox_ + 126, oy_ + 122, 24, 24)
    lo_ = p.com("on", bx + 270, by + 90); S(lo_, ox_ + 154, oy_ + 127, 30, 15)
    lmo = p.obj("loadmess 1", 1, 1, bx + 270, by + 136); p.con(lmo, 0, t_on, 0)
    p.con(t_on, 0, et_cell(e, 1, 3, bx + 160, by + 280), 5)
    t_au = p.tog(bx + 310, by + 110); S(t_au, ox_ + 190, oy_ + 122, 24, 24)
    la_ = p.com("orbit", bx + 310, by + 90); S(la_, ox_ + 218, oy_ + 127, 60, 15)
    off = e * 1.5708
    ox = p.obj(f"expr 0.5+0.30*cos($f1+{off:.4f})", 1, 1, bx + 270, by + 150)
    oy = p.obj(f"expr 0.5+0.30*sin($f1+{off:.4f})", 1, 1, bx + 270, by + 180)
    for k_, (o_, tgt, ti) in enumerate(((ox, px_, 5), (oy, py_, 5))):
        p.con(mul, 0, o_, 0)
        g = p.obj("gate 1", 2, 1, bx + 330, by + 150 + k_ * 30)
        p.con(t_au, 0, g, 0); p.con(o_, 0, g, 1); p.con(g, 0, tgt, ti)
    sl_lab = p.com("substance", bx, by + 150); S(sl_lab, ox_ + 8, oy_ + 154, 120, 15)
    um = make_slot(e, bx + 400 + 0, 1700 + e * 0)                      # patching position only
    S(um, ox_ + 8, oy_ + 170, 170, 22)

# ================================================================ pot / base panel
p.panel(630, 276, 610, 190, (0.86, 0.89, 0.88, 1.0))
pt_ = p.com("POT + BASE LIQUID", 700, 1500); S(pt_, 638, 280, 300, 16)
POTX = 640
pot_pak = p.obj("pak 0.46 0.7", 2, 1, 1000, 1600); pot_unp = p.obj("unpack 0. 0.", 1, 2, 1000, 1630); p.con(pot_pak, 0, pot_unp, 0)
f_R = numctl("pot radius", 0.46, "R", ["pot", "mesh", "herbs"], 700, 1520, pres=(POTX, 300), lo=0.2, hi=0.49, dests=[(pot_pak, 0)])
f_bh = numctl("base thick", 0.25, "bh", ["base", "mesh", "rb", "herbs"], 800, 1520, pres=(POTX + 66, 300), lo=0.0, hi=2.0)
f_sl = numctl("slosh", 0.3, "slosh", ["view", "mesh", "rb", "herbs", "dent"], 900, 1520, pres=(POTX + 132, 300), lo=0.0, hi=3.0)
f_dp = numctl("pot depth", 0.7, "pdepth", ["herbs"], 1000, 1520, pres=(POTX + 198, 300), lo=0.2, hi=1.5, dests=[(pot_pak, 1)])
numctl("marble", 0.35, "warp_amt", "view", 700, 1700, pres=(POTX, 348), lo=0.0, hi=1.0)
numctl("rings", 10.0, "chk", "view", 800, 1700, pres=(POTX + 66, 348), lo=1.0, hi=40.0)
numctl("guides", 1.0, "guides", "view", 900, 1700, pres=(POTX + 132, 348), lo=0.0, hi=1.0)
bl = p.com("base liquid substance", 700, 1900); S(bl, POTX, 398, 200, 15)
um_base = make_slot(4, 1100, 1900); S(um_base, POTX, 413, 170, 22)
hint = p.com("emitters pour into the base liquid; the spoon stirs it; marble/rings show the stirring as swirls", 700, 1950)
S(hint, POTX, 440, 590, 15)
rlb2 = rlb
rl_dl = p.obj("delay 250", 2, 1, 280, 578)
p.con(rlb, 0, rdm, 0); p.con(rlb, 0, rl_dl, 0)
for um in slot_menus: p.con(rl_dl, 0, um, 0)

# ================================================================ spoon
ox_, oy_ = 10, 276
p.panel(ox_, oy_, 610, 190, (0.89, 0.88, 0.84, 1.0))
st_title = p.com("STIRRING SPOON  (superellipse blade: |u/length|^n + |v/width|^n < 1)", 20, 1800); S(st_title, ox_ + 8, oy_ + 4, 500, 16)
SBX, SBY = 20, 1830
ps = p.add({"maxclass": "pictslider", "outlettype": ["int", "int"], "parameter_enable": 0}, SBX, SBY, 110, 110, 2, 2)
S(ps, ox_ + 8, oy_ + 24, 112, 112); pc = p.com("manual pos (auto off)", SBX, SBY + 112); S(pc, ox_ + 8, oy_ + 138, 120, 15)
lps = p.obj("loadmess 64 64", 1, 1, SBX, SBY + 136); p.con(lps, 0, ps, 0)
sdx = p.obj("/ 127.", 2, 1, SBX, SBY + 162); sdy = p.obj("/ 127.", 2, 1, SBX + 60, SBY + 162)
sfy = padflip_expr(SBX + 60, SBY + 190)
p.con(ps, 0, sdx, 0); p.con(ps, 1, sdy, 0); p.con(sdy, 0, sfy, 0)
def st_cell(row, plane, x, y):
    pk = p.obj(f"pak {row} 0 plane {JP(plane)} val 0.", 6, 1, x, y, w=150); p.con(pk, 0, st_pre, 0); return pk
c_x, c_y = st_cell(0, 0, SBX, SBY + 220), st_cell(0, 1, SBX + 160, SBY + 220)
c_a, c_b = st_cell(0, 2, SBX + 320, SBY + 220), st_cell(0, 3, SBX + 480, SBY + 220)
c_vx, c_vy = st_cell(1, 0, SBX, SBY + 250), st_cell(1, 1, SBX + 160, SBY + 250)
c_th, c_n = st_cell(1, 2, SBX + 320, SBY + 250), st_cell(1, 3, SBX + 480, SBY + 250)
# 9-value spoon state vector for the 3D model: x y th a b dip L al f
V9 = ["x", "y", "th", "a", "b", "dip", "L", "al", "f"]
v9 = p.obj("pak 0.5 0.5 0. 0.12 0.035 1. 0.9 55. 0", 9, 1, SBX + 700, SBY)
v9u = p.obj("unpack 0. 0. 0. 0. 0. 0. 0. 0. 0", 1, 9, SBX + 700, SBY + 30)
p.con(v9, 0, v9u, 0)
def scol(label, dv, col, row, dests, lo=0.0, hi=None, gx=ox_ + 140):
    x, y = gx + col * 66, oy_ + 24 + row * 48
    lab = p.com(label, SBX + 130 + col * 80, SBY + 22 + row * 50)
    lm = p.obj(f"loadmess {dv}", 1, 1, SBX + 130 + col * 80, SBY + 40 + row * 50)
    f = p.flo(SBX + 130 + col * 80, SBY + 62 + row * 50, lo=lo, hi=hi)
    p.con(lm, 0, f, 0)
    for d, i in dests: p.con(f, 0, d, i)
    S(lab, x, y, 64, 15); S(f, x, y + 15, 58, 20)
    return f
# derived-quantity plumbing (eff sizes use dip)
f_len = scol("length", 0.12, 0, 0, [], 0.01, 0.3)
f_wid = scol("width", 0.035, 1, 0, [], 0.01, 0.2)
f_rnd = scol("roundness", 2.5, 2, 0, [(c_n, 5)], 1.0, 12.0)
f_ang = scol("blade angle", 70.0, 3, 0, [], None, None)
f_dip = scol("dip", 1.0, 4, 0, [], 0.0, 1.0)
f_sr = scol("stir radius", 0.22, 0, 1, [], 0.0, 0.42)
f_sv = scol("stir deg/fr", 1.0, 1, 1, [], -6.0, 6.0)
f_wob = scol("wobble", 0.06, 2, 1, [], 0.0, 0.5)
f_hl = scol("handle len", 0.9, 0, 2, [(v9, 6)], 0.1, 2.0)
f_ht = scol("handle tilt", 55.0, 1, 2, [(v9, 7)], 10.0, 80.0)
# effective blade size = size * dip, switched off below dip 0.05
ea_p = p.obj("pak 0.12 1.", 2, 1, SBX + 700, SBY + 120); eb_p = p.obj("pak 0.035 1.", 2, 1, SBX + 800, SBY + 120)
ea_u = p.obj("unpack 0. 0.", 1, 2, SBX + 700, SBY + 150); eb_u = p.obj("unpack 0. 0.", 1, 2, SBX + 800, SBY + 150)
p.con(f_len, 0, ea_p, 0); p.con(f_dip, 0, ea_p, 1); p.con(f_wid, 0, eb_p, 0); p.con(f_dip, 0, eb_p, 1)
p.con(ea_p, 0, ea_u, 0); p.con(eb_p, 0, eb_u, 0)
ea_x = vexpr("{len}*{dip}*({dip}>0.05)", ["len", "dip"], ea_u, SBX + 700, SBY + 180)
eb_x = vexpr("{len}*{dip}*({dip}>0.05)", ["len", "dip"], eb_u, SBX + 800, SBY + 180)
p.con(ea_x, 0, c_a, 5); p.con(eb_x, 0, c_b, 5)
p.con(f_len, 0, v9, 3); p.con(f_wid, 0, v9, 4); p.con(f_dip, 0, v9, 5)
t_follow = p.tog(SBX + 130 + 3 * 80, SBY + 62 + 50); S(t_follow, ox_ + 140 + 3 * 66, oy_ + 24 + 48 + 17, 24, 24)
lfo = p.com("follow", SBX + 130 + 3 * 80, SBY + 22 + 50); S(lfo, ox_ + 140 + 3 * 66, oy_ + 24 + 48, 60, 15)
lmf = p.obj("loadmess 1", 1, 1, SBX + 380, SBY + 40 + 50); p.con(lmf, 0, t_follow, 0)
t_auto = p.tog(SBX + 130 + 4 * 80, SBY + 62 + 50); S(t_auto, ox_ + 140 + 4 * 66, oy_ + 24 + 48 + 17, 24, 24)
lau = p.com("auto stir", SBX + 130 + 4 * 80, SBY + 22 + 50); S(lau, ox_ + 140 + 4 * 66, oy_ + 24 + 48, 60, 15)
lma = p.obj("loadmess 1", 1, 1, SBX + 460, SBY + 40 + 50); p.con(lma, 0, t_auto, 0)
# shape presets menu
lpr = p.com("shape preset", SBX + 130 + 2 * 80, SBY + 22 + 100); S(lpr, ox_ + 140 + 2 * 66, oy_ + 24 + 96, 100, 15)
um_sh = p.add({"maxclass": "umenu", "outlettype": ["int", "", ""], "parameter_enable": 0,
               "items": ["spoon", ",", "ladle", ",", "paddle", ",", "spatula", ",", "rod"]}, SBX + 290, SBY + 112, 110, 22, 1, 3)
S(um_sh, ox_ + 140 + 2 * 66, oy_ + 24 + 96 + 15, 120, 22)
SHAPES = [(0.12, 0.05, 2.0, 70.0), (0.07, 0.07, 2.0, 0.0), (0.14, 0.04, 4.0, 90.0), (0.12, 0.08, 8.0, 70.0), (0.02, 0.02, 2.0, 0.0)]
shsel = p.obj("sel 0 1 2 3 4", 1, 6, SBX + 290, SBY + 140)
shun = []
for k, sh_ in enumerate(SHAPES):
    m = p.msg(" ".join(f"{v}" for v in sh_), SBX + 290 + k * 70, SBY + 170)
    u = p.obj("unpack 0. 0. 0. 0.", 1, 4, SBX + 290 + k * 70, SBY + 196)
    p.con(shsel, k, m, 0); p.con(m, 0, u, 0)
    for j, tgt in enumerate((f_len, f_wid, f_rnd, f_ang)): p.con(u, j, tgt, 0)
p.con(um_sh, 0, shsel, 0)

# ---- stir motion: phase accumulator, position, orientation
phs_f = p.obj("f", 2, 1, SBX, SBY + 300); phs_x = p.obj("expr ($f1+$f2)-360.*floor(($f1+$f2)/360.)", 2, 1, SBX + 40, SBY + 300)
p.con(fr, 3, phs_f, 0); p.con(phs_f, 0, phs_x, 0); p.con(phs_x, 0, phs_f, 1); p.con(f_sv, 0, phs_x, 1)
ppak = p.obj("pak 0. 0.22 0.06", 3, 1, SBX, SBY + 330); pun = p.obj("unpack 0. 0. 0.", 1, 3, SBX, SBY + 360)
p.con(phs_x, 0, ppak, 0); p.con(f_sr, 0, ppak, 1); p.con(f_wob, 0, ppak, 2); p.con(ppak, 0, pun, 0)
sx_e = p.obj("expr 0.5+$f2*(1+$f3*sin(3*$f1*0.0174533))*cos($f1*0.0174533)", 3, 1, SBX, SBY + 390)
sy_e = p.obj("expr 0.5+$f2*(1+$f3*sin(3*$f1*0.0174533))*sin($f1*0.0174533)", 3, 1, SBX + 300, SBY + 390)
for k in range(3): p.con(pun, k, sx_e, k); p.con(pun, k, sy_e, k)
opak = p.obj("pak 70. 0. 1. 1. 1", 5, 1, SBX, SBY + 430); p.con(f_ang, 0, opak, 0); p.con(phs_x, 0, opak, 1); p.con(f_sv, 0, opak, 2)
p.con(t_follow, 0, opak, 3); p.con(t_auto, 0, opak, 4)
oun = p.obj("unpack 0. 0. 0. 0. 0", 1, 5, SBX, SBY + 460); p.con(opak, 0, oun, 0)
th_e = p.obj("expr $f1+$f4*$f5*($f2+($f3>=0.)*180.-90.)", 5, 1, SBX, SBY + 490)
for k in range(5): p.con(oun, k, th_e, k)
th_rad = p.obj("expr $f1*0.0174533", 1, 1, SBX, SBY + 520); p.con(th_e, 0, th_rad, 0); p.con(th_rad, 0, c_th, 5)
p.con(th_e, 0, v9, 2)
# positions: pad (always) + auto (gated)
fxs, fys = p.obj("f 0.5", 2, 1, SBX + 320, SBY + 300), p.obj("f 0.5", 2, 1, SBX + 380, SBY + 330)
xdest = [(c_x, 5), (fxs, 1), (v9, 0)]; ydest = [(c_y, 5), (fys, 1), (v9, 1)]
for d, i in xdest: p.con(sdx, 0, d, i)
for d, i in ydest: p.con(sfy, 0, d, i)
for o_, dl_ in ((sx_e, xdest), (sy_e, ydest)):
    g = p.obj("gate 1", 2, 1, SBX + 600 + (100 if o_ == sy_e else 0), SBY + 360)
    p.con(t_auto, 0, g, 0); p.con(o_, 0, g, 1)
    for d, i in dl_: p.con(g, 0, d, i)
for axis, store, plane in (("x", fxs, 0), ("y", fys, 1)):
    tfv = p.obj("t f f", 1, 2, SBX + 520, SBY + 300 + plane * 90)
    sub = p.obj("- 0.5", 2, 1, SBX + 520, SBY + 325 + plane * 90)
    mv = p.obj(f"* {SIM}.", 2, 1, SBX + 570, SBY + 325 + plane * 90)
    clp = p.obj("clip -3. 3.", 3, 1, SBX + 520, SBY + 350 + plane * 90)
    sld = p.obj("slide 4 4", 3, 1, SBX + 590, SBY + 350 + plane * 90)
    vcell = c_vx if plane == 0 else c_vy
    p.con(fr, 2, store, 0); p.con(store, 0, tfv, 0); p.con(tfv, 1, sub, 0); p.con(tfv, 0, sub, 1)
    p.con(sub, 0, mv, 0); p.con(mv, 0, clp, 0); p.con(clp, 0, sld, 0); p.con(sld, 0, vcell, 5)

# ================================================================ global dynamics + look strips
p.panel(10, 472, 1230, 64, (0.87, 0.89, 0.86, 1.0))
gt = p.com("DYNAMICS / MIXING", 700, 740); S(gt, 18, 473, 300, 14)
GX, GY = 700, 760
G = [("dt", 1.0, "dt", "sim"), ("visc a", 0.5, "a", "visc"), ("buoy", 0.0, "buoy", "force"),
     ("diffuse T", 0.05, "kd", "therm"), ("cool", 0.004, "cool", "therm"), ("shear heat", 0.0, "sheat", "therm"),
     ("mix diff", 0.02, "mixdiff", "hf"), ("sharpen", 0.0, "sharpen", "hf"), ("decay", 0.003, "decay", "hf"), ("grip", 1.0, "grip", "force"),
     ("react 0+1>2", 0.0, "react", "hf"), ("react T", 0.0, "react_t", "hf"), ("max speed", 3.0, "vmax", "force")]
for i, (lab, dv, nm, grp) in enumerate(G):
    numctl(lab, dv, nm, grp, GX + (i % 8) * 100, GY + (i // 8) * 135, pres=(18 + i * 80, 488))
p.panel(10, 540, 1230, 64, (0.89, 0.87, 0.86, 1.0))
vt = p.com("LOOK (substance view)", 700, 1150); S(vt, 18, 541, 300, 14)
VL = [("normals", 6.0, "hscale"), ("edge band", 0.04, "edge"), ("surf lt x", -0.4, "lx"), ("surf lt y", 0.6, "ly"), ("surf lt z", 0.7, "lz"), ("exposure", 2.4, "expo")]
for i, (nm, dv, pn) in enumerate(VL):
    numctl(nm, dv, pn, "view", 870 + (i % 8) * 85, 1170 + (i // 8) * 135, pres=(18 + i * 80, 556))

# ================================================================ 2.5D scene: liquid mesh + pot + spoon + camera
tV = gltex("V_col", (DYE, DYE), 232, "@filter linear @rectangle 0")
p.con(view, 0, tV, 0)
cam = p.obj(f"jit.gl.camera {CTX} @tripod 0 @locklook 1 @position 0 -2.2 2.0 @lookat 0 0 -0.1 @up 0 0 1 @lens_angle 45 @near_clip 0.05 @far_clip 40", 1, 2, wx, 262, extra={"outlettype": ["", ""]})
# ---- three-point light rig (GL lights: pot, spoon, ground) ----
def light_rig(name, pos, col, inten, label, i_pres, ambient_target=False):
    L = p.obj(f"jit.gl.light {CTX} @name {name} @position {pos[0]} {pos[1]} {pos[2]} @diffuse {col[0]*inten:.3f} {col[1]*inten:.3f} {col[2]*inten:.3f} 1 @specular {col[0]*inten:.3f} {col[1]*inten:.3f} {col[2]*inten:.3f} 1 @ambient 0 0 0 1",
              1, 2, wx + 1200, 292 + i_pres * 30, extra={"outlettype": ["", ""]})
    pk = p.obj("pack 0. 0. 0. 1.", 4, 1, wx + 1200, 1800 + i_pres * 60)
    tt = p.obj("t f f f", 1, 3, wx + 1200, 1770 + i_pres * 60)
    f = numctl(label, inten, "lamp", [], wx + 1300, 1700 + i_pres * 150, pres=(18 + (6 + i_pres) * 80, 556), lo=0.0, hi=3.0, dests=[(tt, 0)])
    for k in range(3):
        e_ = p.obj(f"expr $f1*{col[k]}", 1, 1, wx + 1200 + k * 90, 1790 + i_pres * 60)
        p.con(tt, 2 - k, e_, 0); p.con(e_, 0, pk, 2 - k)
    pd_ = p.obj("prepend diffuse", 1, 1, wx + 1200, 1830 + i_pres * 60); ps_ = p.obj("prepend specular", 1, 1, wx + 1300, 1830 + i_pres * 60)
    p.con(pk, 0, pd_, 0); p.con(pk, 0, ps_, 0); p.con(pd_, 0, L, 0); p.con(ps_, 0, L, 0)
    return L
key_l = light_rig("key", (0.0, -3.2, 3.0), (1.0, 0.93, 0.82), 1.0, "key", 0)
fill_l = light_rig("fill", (-2.5, 1.5, 1.8), (0.55, 0.65, 0.90), 0.45, "fill", 1)
rim_l = light_rig("rim", (0.0, 2.8, 1.2), (0.85, 0.90, 1.00), 0.7, "rim", 2)
# ambient (on the fill light)
amb_tt = p.obj("t f f f", 1, 3, wx + 1500, 1770); amb_pk = p.obj("pack 0. 0. 0. 1.", 4, 1, wx + 1500, 1800); amb_pre = p.obj("prepend ambient", 1, 1, wx + 1500, 1830)
numctl("ambient", 0.28, "amb", [], wx + 1500, 1700, pres=(18 + 9 * 80, 556), lo=0.0, hi=1.5, dests=[(amb_tt, 0)])
for k in range(3): p.con(amb_tt, 2 - k, amb_pk, 2 - k)
p.con(amb_pk, 0, amb_pre, 0); p.con(amb_pre, 0, fill_l, 0)
# key light azimuth (orbit the key around the pot)
kaz_tt = p.obj("t f f", 1, 2, wx + 1600, 1770); kaz_pk = p.obj("pak position 0. -3.2 3.0", 4, 1, wx + 1600, 1830)
numctl("key az", 0.0, "kaz", [], wx + 1600, 1700, pres=(18 + 10 * 80, 556), lo=-360.0, hi=360.0, dests=[(kaz_tt, 0)])
kx = p.obj("expr 3.2*sin($f1*0.0174533)", 1, 1, wx + 1600, 1800); ky = p.obj("expr 0-3.2*cos($f1*0.0174533)", 1, 1, wx + 1700, 1800)
p.con(kaz_tt, 1, kx, 0); p.con(kaz_tt, 0, ky, 0); p.con(kx, 0, kaz_pk, 1); p.con(ky, 0, kaz_pk, 2); p.con(kaz_pk, 0, key_l, 0)
MESH_H = (A.mesh_shader == "herbs")
mesh = p.obj(f"jit.gl.gridshape {CTX} @shape plane @dim 160 160 @shader csurf @texture C_state V_col S_disp{' H1' if MESH_H else ''} @lighting_enable 0 @enable 0", 1, 2, wx, 322, extra={"outlettype": ["jit_matrix", ""]})
surf_sh = p.obj(f"jit.gl.shader {CTX} @name csurf @file {'cauldron_surface_herbs.jxs' if MESH_H else 'cauldron_surface.jxs'}", 1, 2, wx + 200, 322, extra={"outlettype": ["", ""]})
recv("mesh", surf_sh, wx - 60, 322)   # param messages go to the shader object, not the gridshape
bar_label("2.5D", 670, 40)
t25 = p.tog(wx, 380); S(t25, 670, 40, 24, 24); lm25 = p.obj("loadmess 1", 1, 1, wx + 40, 380); p.con(lm25, 0, t25, 0)
e_pre = p.obj("prepend enable", 1, 1, wx, 410); p.con(t25, 0, e_pre, 0); p.con(e_pre, 0, mesh, 0)
inv = p.obj("expr 1-$i1", 1, 1, wx + 120, 410); v_pre = p.obj("prepend enable", 1, 1, wx + 120, 440)
p.con(t25, 0, inv, 0); p.con(inv, 0, v_pre, 0); p.con(v_pre, 0, vplane, 0)
bar_label("3D y flip", 720, 60); tflip = p.tog(wx + 200, 380); S(tflip, 720, 40, 24, 24)
numctl("relief", 0.25, "hscale", ["mesh", "herbs"], wx, 470, pres=(790, 24))
# ---- camera rig: its own strip -------------------------------------------------------------------
CAMY = 608
p.panel(10, CAMY, 1230, 68, (0.86, 0.87, 0.92, 1.0))
ct_ = p.com("CAMERA   menu: sliders = presets + turntable   |   walk / fly / orbit (camrig): drag = look or orbit, WASD/arrows move, Q/E down/up, shift sprints, wheel = speed/zoom, Tab next mode, F home, -/= speed", wx, 1900); S(ct_, 18, CAMY + 2, 1210, 14)
CAM_NAMES = ["T", "A", "D", "F", "TX", "TY", "TZ"]               # pak/unpack order
cam_pak = p.obj("pak 50. 0. 2.6 45. 0. 0. -0.1", 7, 1, wx, 2000)
cam_unp = p.obj("unpack 0. 0. 0. 0. 0. 0. 0.", 1, 7, wx, 2030); p.con(cam_pak, 0, cam_unp, 0)
ease_f = numctl("ease ms", 150.0, "ease", [], wx + 900, 1920, pres=(880, CAMY + 18), lo=0.0, hi=3000.0)
CAM_FLO = {}
def cam_ctl(key, label, default, idx, i_pres, lo, hi, via=None):
    """flonum -> pack(value ease) -> line -> cam_pak[idx]; `via` = extra stage object (pak) the flonum feeds instead of the pack"""
    pk = p.obj("pack 0. 150.", 2, 1, wx + 120 * idx, 2100); ln = p.obj(f"line {default} 20", 3, 1, wx + 120 * idx, 2130)
    p.con(ease_f, 0, pk, 1); p.con(pk, 0, ln, 0); p.con(ln, 0, cam_pak, idx)
    f = numctl(label, default, "cam_" + key, [], wx + 120 * idx, 1950, pres=(18 + i_pres * 80, CAMY + 18), lo=lo, hi=hi,
               dests=[(via, 0)] if via else [(pk, 0)])
    CAM_FLO[key] = f
    return pk
# azimuth = user azimuth + turntable phase
az_pk = p.obj("pak 0. 0.", 2, 1, wx + 120, 2170); az_un = p.obj("unpack 0. 0.", 1, 2, wx + 120, 2200); p.con(az_pk, 0, az_un, 0)
az_sum = vexpr("{az}+{ph}", ["az", "ph"], az_un, wx + 120, 2230)
az_pack = cam_ctl("az", "azimuth", 0.0, 1, 3, -360.0, 360.0, via=az_pk)
p.con(az_sum, 0, az_pack, 0)
cam_ctl("tilt", "tilt", 50.0, 0, 2, 8.0, 89.0)
cam_ctl("dist", "distance", 2.6, 2, 4, 0.8, 8.0)
cam_ctl("fov", "fov", 45.0, 3, 5, 15.0, 90.0)
cam_ctl("tx", "pan x", 0.0, 4, 6, -1.5, 1.5)
cam_ctl("ty", "pan y", 0.0, 5, 7, -1.5, 1.5)
cam_ctl("tz", "height", -0.1, 6, 8, -1.0, 1.5)
# turntable
t_turn = p.tog(wx + 100, 2300); S(t_turn, 18 + 9 * 80, CAMY + 34, 24, 24)
tl_ = p.com("turntable", wx + 100, 2280); S(tl_, 738, CAMY + 18, 66, 15)
turn_f = numctl("turn deg/fr", 0.3, "turn", [], wx + 400, 1950, pres=(808, CAMY + 18), lo=-3.0, hi=3.0)
# NOTE: turn speed flonum sits right of the toggle; ease_f / reset follow
tg = p.obj("gate 1", 2, 1, wx + 100, 2330); p.con(t_turn, 0, tg, 0); p.con(fr, 3, tg, 1)
tp_f = p.obj("f", 2, 1, wx + 100, 2360); tp_x = p.obj("expr ($f1+$f2)-360.*floor(($f1+$f2)/360.)", 2, 1, wx + 140, 2360)
p.con(tg, 0, tp_f, 0); p.con(tp_f, 0, tp_x, 0); p.con(tp_x, 0, tp_f, 1); p.con(turn_f, 0, tp_x, 1); p.con(tp_x, 0, az_pk, 1)
# presets (tilt az dist fov panx pany height) + reset
CAM_PRESETS = [("three-quarter", (50.0, 0.0, 2.6, 45.0, 0.0, 0.0, -0.1)), ("top-down", (89.0, 0.0, 3.0, 40.0, 0.0, 0.0, 0.0)),
               ("low side", (76.0, 30.0, 2.4, 50.0, 0.0, 0.0, 0.05)), ("close-up", (55.0, 0.0, 1.4, 38.0, 0.0, 0.0, 0.05)),
               ("over the rim", (35.0, 20.0, 1.9, 55.0, 0.0, 0.0, 0.1)), ("wide", (60.0, -25.0, 4.2, 35.0, 0.0, 0.0, -0.2))]
cl_ = p.com("view preset", wx + 100, 2400); S(cl_, 18, CAMY + 18, 100, 15)
cm = p.add({"maxclass": "umenu", "outlettype": ["int", "", ""], "parameter_enable": 0,
            "items": sum(([n, ","] for n, _ in CAM_PRESETS), [])[:-1]}, wx + 100, 2420, 130, 22, 1, 3)
S(cm, 18, CAMY + 34, 130, 22)
csel = p.obj("sel " + " ".join(str(i) for i in range(len(CAM_PRESETS))), 1, len(CAM_PRESETS) + 1, wx + 100, 2450)
p.con(cm, 0, csel, 0)
CAM_KEYS = ["tilt", "az", "dist", "fov", "tx", "ty", "tz"]
for k, (nm, vals) in enumerate(CAM_PRESETS):
    m = p.msg(" ".join(f"{v}" for v in vals), wx + 100 + k * 160, 2480); u = p.obj("unpack 0. 0. 0. 0. 0. 0. 0.", 1, 7, wx + 100 + k * 160, 2510)
    p.con(csel, k, m, 0); p.con(m, 0, u, 0)
    for j, key in enumerate(CAM_KEYS): p.con(u, j, CAM_FLO[key], 0)
rst_l = p.com("reset", wx + 100, 2560); S(rst_l, 960, CAMY + 18, 40, 15)
rst = p.btn(wx + 100, 2580); S(rst, 960, CAMY + 34, 24, 24)
rm_ = p.msg(" ".join(f"{v}" for v in CAM_PRESETS[0][1]), wx + 140, 2580); ru_ = p.obj("unpack 0. 0. 0. 0. 0. 0. 0.", 1, 7, wx + 140, 2610)
zp = p.msg("0", wx + 300, 2580)
p.con(rst, 0, rm_, 0); p.con(rm_, 0, ru_, 0); p.con(rst, 0, zp, 0); p.con(zp, 0, tp_f, 1); p.con(zp, 0, az_pk, 1)
for j, key in enumerate(CAM_KEYS): p.con(ru_, j, CAM_FLO[key], 0)
# ---- camrig.js (your camrig repo): walk / fly / orbit with mouse + keys, through camrig_zup.js (camrig is Y up, this scene is Z up) ----
CKY = 2700
ck = p.obj("v8 camrig.js", 1, 3, wx, CKY, extra={"outlettype": ["", "", ""]})
zup = p.obj("js camrig_zup.js", 1, 3, wx, CKY + 60, extra={"outlettype": ["", "", ""]})
p.con(ck, 0, zup, 0); p.con(zup, 1, ck, 0)                 # zup also sends camrig its walls / ground / home
p.con(world, 1, ck, 0); p.con(world, 2, ck, 0)             # jit.world draw bang + mouse/wheel dump
key_o = p.obj("key", 1, 4, wx + 200, CKY - 60, extra={"outlettype": ["int", "int", "int", "int"]}); keyup_o = p.obj("keyup", 1, 4, wx + 280, CKY - 60, extra={"outlettype": ["int", "int", "int", "int"]})
kpre = p.obj("prepend keydown", 1, 1, wx + 200, CKY - 30); kupre = p.obj("prepend keyup", 1, 1, wx + 280, CKY - 30)
p.con(key_o, 0, kpre, 0); p.con(kpre, 0, ck, 0); p.con(keyup_o, 0, kupre, 0); p.con(kupre, 0, ck, 0)
mods = p.obj("modifiers 20", 1, 6, wx + 380, CKY - 60, extra={"outlettype": ["int"] * 6}); mchg = p.obj("change", 1, 1, wx + 380, CKY - 30); mpre = p.obj("prepend sprint", 1, 1, wx + 380, CKY)
p.con(mods, 0, mchg, 0); p.con(mchg, 0, mpre, 0); p.con(mpre, 0, ck, 0)
lb_c = p.obj("loadbang", 1, 1, wx + 500, CKY - 90)
setw = p.msg("sendwindow idlemouse 1, sendwindow mousewheel 1", wx + 500, CKY - 60); p.con(lb_c, 0, setw, 0); p.con(setw, 0, world, 0)
setv = p.msg("viewsize 880 700, lens 45, clip 0.05 40", wx + 760, CKY - 60); p.con(lb_c, 0, setv, 0); p.con(setv, 0, ck, 0)
dl_c = p.obj("delay 600", 2, 1, wx + 500, CKY - 30); init_m = p.msg("init", wx + 500, CKY); p.con(lb_c, 0, dl_c, 0); p.con(dl_c, 0, init_m, 0); p.con(init_m, 0, zup, 0)
# the camera mode: sliders (the preset/turntable rig below) or one of camrig's three modes
mode_m = p.add({"maxclass": "umenu", "outlettype": ["int", "", ""], "parameter_enable": 0, "items": ["sliders", ",", "walk", ",", "fly", ",", "orbit"]}, wx + 700, CKY, 60, 22, 1, 3)
S(mode_m, 1000, CAMY + 34, 54, 22)
mode_l = p.com("camera", wx + 700, CKY - 50); S(mode_l, 1000, CAMY + 18, 54, 15)
mlm = p.obj("loadmess 0", 1, 1, wx + 700, CKY - 30); p.con(mlm, 0, mode_m, 0)
m_t = p.obj("t b i", 1, 2, wx + 700, CKY + 30); p.con(mode_m, 0, m_t, 0)
sl_e = p.obj("expr $i1==0", 1, 1, wx + 700, CKY + 60); rg_e = p.obj("expr $i1>0", 1, 1, wx + 800, CKY + 60)
p.con(m_t, 1, sl_e, 0); p.con(m_t, 1, rg_e, 0)
ll_m = p.obj("prepend locklook", 1, 1, wx + 700, CKY + 90); p.con(sl_e, 0, ll_m, 0); p.con(ll_m, 0, cam, 0)   # sliders aim at a look-at point; camrig sets the rotation itself
en_m = p.obj("prepend enable", 1, 1, wx + 800, CKY + 90); p.con(rg_e, 0, en_m, 0); p.con(en_m, 0, ck, 0)
msel = p.obj("sel 1 2 3", 1, 4, wx + 900, CKY + 60); p.con(m_t, 1, msel, 0)
for k_, nm_ in enumerate(("walk", "fly", "orbit")):
    mm_ = p.msg(f"mode {nm_}", wx + 900 + 70 * k_, CKY + 90); p.con(msel, k_, mm_, 0); p.con(mm_, 0, ck, 0)
gate_orb = p.obj("gate 1", 2, 1, wx + 700, CKY + 120); p.con(sl_e, 0, gate_orb, 0)     # slider pose -> camera
gate_caz = p.obj("gate 1", 2, 1, wx + 800, CKY + 120); p.con(sl_e, 0, gate_caz, 0)     # slider azimuth -> rack
gate_cr = p.obj("gate 1", 2, 1, wx + 900, CKY + 120); p.con(rg_e, 0, gate_cr, 0)       # camrig pose -> camera
gate_crz = p.obj("gate 1", 2, 1, wx + 1000, CKY + 120); p.con(rg_e, 0, gate_crz, 0)    # camrig azimuth -> rack
p.con(zup, 0, gate_cr, 1); p.con(gate_cr, 0, cam, 0); p.con(zup, 2, gate_crz, 1)
# world-space facts camrig needs: floor height and cauldron radius (-> walls, ground)
fl_e = vexpr("0.12-{D}-0.3", ["R", "D"], pot_unp, wx + 1100, CKY + 30); fl_p = p.obj("prepend floor", 1, 1, wx + 1100, CKY + 60); p.con(fl_e, 0, fl_p, 0); p.con(fl_p, 0, zup, 0)
pr_e = vexpr("2.2*{R}", ["R", "D"], pot_unp, wx + 1200, CKY + 30); pr_p = p.obj("prepend pot", 1, 1, wx + 1200, CKY + 60); p.con(pr_e, 0, pr_p, 0); p.con(pr_p, 0, zup, 0)
# lens through camrig too, so it knows the field of view
fov_c = p.obj("prepend lens", 1, 1, wx + 1300, CKY + 30); p.con(CAM_FLO["fov"], 0, fov_c, 0); p.con(fov_c, 0, ck, 0)
for lbl_, nm_, dflt_, px_, wy_ in (("move", "movespeed", 2.0, 1058, 1400), ("look", "looksens", 0.25, 1110, 1500), ("eye", "eyeheight", 1.65, 1161, 1600)):
    fl_ = p.flo(wx + wy_, CKY, lo=0.01 if nm_ != "eyeheight" else 0.2, hi=20.0 if nm_ == "movespeed" else (2.0 if nm_ == "looksens" else 5.0)); S(fl_, px_, CAMY + 34, 48, 20)
    lm_ = p.obj(f"loadmess {dflt_}", 1, 1, wx + wy_, CKY - 30); p.con(lm_, 0, fl_, 0)
    pp_ = p.obj(f"prepend {nm_}", 1, 1, wx + wy_, CKY + 30); p.con(fl_, 0, pp_, 0); p.con(pp_, 0, ck, 0)
    ll_ = p.com(lbl_, wx + wy_, CKY - 50); S(ll_, px_, CAMY + 18, 50, 15)

# camera outputs: position (orbit about the look-at point), lookat, lens angle
cx_e = vexpr("{TX}+{D}*sin({T}*0.0174533)*sin({A}*0.0174533)", CAM_NAMES, cam_unp, wx + 600, 2000)
cy_e = vexpr("{TY}-{D}*sin({T}*0.0174533)*cos({A}*0.0174533)", CAM_NAMES, cam_unp, wx + 800, 2000)
cz_e = vexpr("{TZ}+{D}*cos({T}*0.0174533)", CAM_NAMES, cam_unp, wx + 1000, 2000)
cam_out = p.obj("pak position 0. 0. 0.", 4, 1, wx + 800, 2050)
p.con(cx_e, 0, cam_out, 1); p.con(cy_e, 0, cam_out, 2); p.con(cz_e, 0, cam_out, 3)
cam_look = p.obj("pak lookat 0. 0. 0.", 4, 1, wx + 1200, 2050)
for j in range(3): p.con(cam_unp, 4 + j, cam_look, 1 + j)
fov_pre = p.obj("prepend lens_angle", 1, 1, wx + 1400, 2050); p.con(cam_unp, 3, fov_pre, 0)
p.con(cam_out, 0, gate_orb, 1); p.con(cam_look, 0, gate_orb, 1); p.con(gate_orb, 0, cam, 0); p.con(fov_pre, 0, cam, 0)
caz_pre = p.obj("prepend param camaz", 1, 1, wx + 1400, 2100); caz_s = p.obj(f"s {N('herbs')}", 1, 0, wx + 1400, 2130)   # the rack ring faces the camera
p.con(cam_unp, 1, gate_caz, 1); p.con(gate_caz, 0, caz_pre, 0); p.con(gate_crz, 0, caz_pre, 0); p.con(caz_pre, 0, caz_s, 0)
p.con(m_t, 0, cam_pak, 0)   # back to sliders: re-send the orbit pose (the pak outputs on bang)

# pot geometry (world: plane spans -1..1, so world radius = 2*R). unpack outlets: R, depth
ZT = 0.12
def gshape(shape, color, dim="32 32", extra=""):
    return p.obj(f"jit.gl.gridshape {CTX} @shape {shape} @dim {dim} @color {color} @lighting_enable 1 @smooth_shading 1 @enable 0 {extra}".strip(),
                 1, 2, wx + 600, 800, extra={"outlettype": ["jit_matrix", ""]})
parts = []
def pot_part(shape, color, pos, scl, dim="32 32"):
    g = gshape(shape, color, dim); parts.append(g)
    for attr, v in (("position", pos), ("scale", scl)):
        pk = p.obj(f"pak {attr} 0. 0. 0.", 4, 1, wx + 600, 850)
        for k, c_ in enumerate(v):
            if isinstance(c_, str):
                e_ = vexpr(c_, ["R", "D"], pot_unp, wx + 700 + k * 120, 850 + len(parts) * 30); p.con(e_, 0, pk, k + 1)
            else:
                m_ = p.msg(f"{c_}", wx + 700 + k * 120, 850 + len(parts) * 30); p.con(m_, 0, pk, k + 1)
                lbm = p.obj("loadmess bang", 1, 1, wx + 500, 850)  # placeholder removed below
                p.boxes.pop(); p.meta.pop(lbm)
                INITMSGS.append(m_)
        p.con(pk, 0, g, 0)
    return g
INITMSGS = []
IRON = "0.07 0.07 0.08 1"
pot_part("opencylinder", IRON, (0.0, 0.0, f"{ZT}-{{D}}*0.5"), (f"2.1*{{R}}", f"2.1*{{R}}", "{D}*0.5"), "48 8")
pot_part("opencylinder", "0.14 0.14 0.15 1", (0.0, 0.0, f"{ZT}-0.02"), ("2.2*{R}", "2.2*{R}", 0.03), "48 2")   # lip ring (open: never covers the liquid)
pot_part("circle", "0.04 0.04 0.045 1", (0.0, 0.0, f"{ZT}-{{D}}"), ("2.1*{R}", "2.1*{R}", 1.0), "48 2")
for k in range(3):
    a_ = math.radians(90 + 120 * k)
    pot_part("sphere", IRON, (f"{1.5*math.cos(a_):.4f}*{{R}}", f"{1.5*math.sin(a_):.4f}*{{R}}", f"{ZT}-{{D}}-0.12"), (0.12, 0.12, 0.2), "16 16")
pot_part("circle", "0.09 0.075 0.06 1", (0.0, 0.0, f"{ZT}-{{D}}-0.3"), (4.0, 4.0, 1.0), "32 2")
for g in parts:
    en = p.obj("prepend enable", 1, 1, wx + 600, 800); p.con(t25, 0, en, 0); p.con(en, 0, g, 0)
# fire the constant messages in the pot parts (floats) once
lb3 = p.obj("loadbang", 0, 1, wx + 500, 800)
for m_ in INITMSGS: p.con(lb3, 0, m_, 0)

# spoon 3D: bowl (sphere/cube) + handle (cylinder)
bowl = p.obj(f"jit.gl.gridshape {CTX} @shape sphere @dim 24 24 @color 0.78 0.79 0.84 1 @lighting_enable 1 @smooth_shading 1 @enable 0", 1, 2, wx + 600, 1200, extra={"outlettype": ["jit_matrix", ""]})
hand = p.obj(f"jit.gl.gridshape {CTX} @shape cylinder @dim 16 4 @color 0.55 0.38 0.2 1 @lighting_enable 1 @smooth_shading 1 @enable 0", 1, 2, wx + 600, 1230, extra={"outlettype": ["jit_matrix", ""]})
for g in (bowl, hand):
    en = p.obj("prepend enable", 1, 1, wx + 600, 1260); p.con(t25, 0, en, 0); p.con(en, 0, g, 0)
p.con(tflip, 0, v9, 8)
WY = "(2*({y}+{f}*(1-2*{y}))-1)"
THW = "({th}*(1-2*{f}))"
RAD = "0.0174533"
def v9e(tpl, x, y): return vexpr(tpl, V9, v9u, x, y)
b_x = v9e("2*{x}-1", wx + 600, 1300); b_y = v9e(WY, wx + 700, 1300); b_z = v9e("0.07+(1-{dip})*0.6", wx + 800, 1300)
bpos = p.obj("pak position 0. 0. 0.", 4, 1, wx + 700, 1340)
p.con(b_x, 0, bpos, 1); p.con(b_y, 0, bpos, 2); p.con(b_z, 0, bpos, 3); p.con(bpos, 0, bowl, 0)
b_sx = v9e("2*{a}", wx + 600, 1380); b_sy = v9e("2*{b}", wx + 700, 1380)
bscl = p.obj("pak scale 0. 0. 0.04", 4, 1, wx + 700, 1420)
p.con(b_sx, 0, bscl, 1); p.con(b_sy, 0, bscl, 2); p.con(bscl, 0, bowl, 0)
b_rz = v9e(THW, wx + 900, 1380)
brot = p.obj("pak rotatexyz 0. 0. 0.", 4, 1, wx + 900, 1420); p.con(b_rz, 0, brot, 3); p.con(brot, 0, bowl, 0)
box_n = p.obj("expr $f1>=5.", 1, 1, wx + 1000, 1380); p.con(f_rnd, 0, box_n, 0)
box_s = p.obj("sel 0 1", 1, 3, wx + 1000, 1410); m_sp = p.msg("shape sphere", wx + 1000, 1440); m_cu = p.msg("shape cube", wx + 1100, 1440)
p.con(box_n, 0, box_s, 0); p.con(box_s, 0, m_sp, 0); p.con(box_s, 1, m_cu, 0); p.con(m_sp, 0, bowl, 0); p.con(m_cu, 0, bowl, 0)
# handle: starts at the trailing end of the bowl, rises at `tilt` degrees, length L
CA = "cos({al}*0.0174533)"; SA = "sin({al}*0.0174533)"
h_x = v9e(f"(2*{{x}}-1)-cos({THW}*{RAD})*(1.4*{{a}}+{CA}*{{L}}*0.5)", wx + 600, 1480)
h_y = v9e(f"{WY}-sin({THW}*{RAD})*(1.4*{{a}}+{CA}*{{L}}*0.5)", wx + 800, 1480)
h_z = v9e(f"0.07+(1-{{dip}})*0.6+{SA}*{{L}}*0.5", wx + 1000, 1480)
hpos = p.obj("pak position 0. 0. 0.", 4, 1, wx + 800, 1520)
p.con(h_x, 0, hpos, 1); p.con(h_y, 0, hpos, 2); p.con(h_z, 0, hpos, 3); p.con(hpos, 0, hand, 0)
h_sz = v9e("{L}*0.5", wx + 600, 1560)
hscl = p.obj("pak scale 0.03 0.03 0.5", 4, 1, wx + 700, 1600); p.con(h_sz, 0, hscl, 3); p.con(hscl, 0, hand, 0)
h_ang = v9e("90-{al}", wx + 600, 1640)
h_ax = v9e(f"sin({THW}*{RAD})", wx + 800, 1640); h_ay = v9e(f"0-cos({THW}*{RAD})", wx + 1000, 1640)
hrot = p.obj("pak rotate 0. 0. 0. 0.", 5, 1, wx + 800, 1680)
p.con(h_ang, 0, hrot, 1); p.con(h_ax, 0, hrot, 2); p.con(h_ay, 0, hrot, 3); p.con(hrot, 0, hand, 0)

# ================================================================ herb rack UI
RY = 684
p.panel(10, RY, 1230, 172, (0.90, 0.88, 0.84, 1.0))
t_ = p.com("HERB RACK", 400, 3000); S(t_, 18, RY + 2, 80, 14)
st_ = p.com("", 400, 3020, 400); S(st_, 100, RY + 2, 420, 14); p.con(jsx, 1, st_, 0)
sl_ = p.com("", 400, 3040, 400); S(sl_, 520, RY + 2, 470, 14); p.boxes[-1]["box"]["varname"] = "herb_sel"
SLOTW = 82
for i in range(12):
    lb_ = p.com("", 400 + i * 90, 3100)
    p.boxes[-1]["box"].update({"varname": f"herb_lbl_{i}", "bgcolor": [0.82, 0.83, 0.86, 1.0], "fontsize": 10.0, "textjustification": 1, "textcolor": [0.05, 0.05, 0.08, 1.0]})
    S(lb_, 18 + i * SLOTW, RY + 20, SLOTW - 3, 20)
    bt_ = p.btn(400 + i * 90, 3130); S(bt_, 18 + i * SLOTW + 29, RY + 42, 20, 20)
    ms_ = p.msg(f"select {i}", 400 + i * 90, 3160); p.con(bt_, 0, ms_, 0); p.con(ms_, 0, jsx, 0)
hx0 = 1012
def act_btn(label, text, x, y, px, py):
    b = p.btn(x, y); S(b, px, py, 24, 24); l = p.com(label, x + 30, y); S(l, px + 28, py + 4, 56, 15)
    m = p.msg(text, x, y + 40); p.con(b, 0, m, 0); p.con(m, 0, jsx, 0); return b
act_btn("pinch", "add pinch", 700, 3200, hx0, RY + 20)
act_btn("shake", "add shake", 800, 3200, hx0 + 92, RY + 20)
pour_t = p.tog(700, 3260); S(pour_t, hx0, RY + 48, 24, 24); pl_ = p.com("pour", 730, 3260); S(pl_, hx0 + 28, RY + 52, 56, 15)
pm_ = p.msg("pour $1", 700, 3290); p.con(pour_t, 0, pm_, 0); p.con(pm_, 0, jsx, 0)
act_btn("clear", "clear", 800, 3260, hx0 + 92, RY + 48)
act_btn("reload", "reload", 700, 3330, hx0, RY + 76)
shelf_t = p.tog(800, 3330); S(shelf_t, hx0 + 92, RY + 76, 24, 24); sh_l = p.com("shelf", 830, 3330); S(sh_l, hx0 + 120, RY + 80, 56, 15)
sm_ = p.msg("shelf $1", 800, 3360); p.con(shelf_t, 0, sm_, 0); p.con(sm_, 0, jsx, 0)
lm_sh = p.obj("loadmess 1", 1, 1, 860, 3330); p.con(lm_sh, 0, shelf_t, 0)
HS = [("amount", 1.0, "amount", ["herbs"], 0.1, 6.0), ("spread", 0.05, "spread", ["herbs"], 0.0, 0.3), ("drop x", 0.5, "dropx", ["herbs"], 0.1, 0.9),
      ("drop y", 0.5, "dropy", ["herbs"], 0.1, 0.9), ("drop h", 0.55, "droph", ["herbs"], 0.1, 1.5), ("herb size", 1.0, "sizex", ["herbs"], 0.3, 3.0),
      ("gravity", 1.0, "grav", ["herbs"], 0.0, 3.0), ("carry", 1.0, "carry", ["herbs"], 0.0, 3.0), ("bump", 1.0, "hbump", (["mesh", "view", "herbs"] if A.mesh_shader == "herbs" else ["view", "herbs"]), 0.0, 3.0),
      ("occlude", 0.8, "hocc", ["view"], 0.0, 1.5), ("stain", 0.25, "hstain", ["hs2"], 0.0, 1.0), ("herb push", 1.0, "hs", ["hsolid"], 0.0, 2.0)]
for i, (lab, dv, nm, grp, lo, hi) in enumerate(HS):
    numctl(lab, dv, nm, grp, 400 + (i % 8) * 100, 3400 + (i // 8) * 135, pres=(18 + i * 80, RY + 70), lo=lo, hi=hi)
fxl_ = p.com("KEYED MIXING EFFECTS  (each herb gets a random mix / blend / viscosity / swirl / tensor profile; view menu > herb fx shows the field)", 400, 3790); S(fxl_, 18, RY + 112, 760, 14)
numctl("fx amount", 1.0, "fxamt", ["es"], 400, 3900, pres=(18, RY + 128), lo=0.0, hi=2.0)
numctl("fx seed", 0.0, "fxseed", ["herbs"], 500, 3900, pres=(98, RY + 128), lo=0.0, hi=9999.0)
# melting + shelf ring controls (right end of the rack strip)
numctl("melt 0/1", 0.0, "melt", ["herbs"], 600, 3960, pres=(790, RY + 128), lo=0.0, hi=1.0)
numctl("melt sec", 12.0, "meltsec", ["herbs"], 700, 3960, pres=(856, RY + 128), lo=0.5, hi=120.0)
numctl("melt amt", 1.0, "meltamt", ["herbs"], 800, 3960, pres=(922, RY + 128), lo=0.0, hi=4.0)
numctl("melt into", -1.0, "meltinto", ["herbs"], 900, 3960, pres=(988, RY + 128), lo=-1.0, hi=3.0)
numctl("rack arc", 220.0, "shelfspan", ["herbs"], 1000, 3960, pres=(1054, RY + 128), lo=60.0, hi=330.0)
numctl("follow cam", 1.0, "shelffollow", ["herbs"], 1100, 3960, pres=(1120, RY + 128), lo=0.0, hi=1.0)
numctl("dent", 1.5, "dent", ["herbs"], 1200, 3960, pres=(1184, RY + 128), lo=0.0, hi=5.0)
rr_b = p.btn(600, 3900); S(rr_b, 188, RY + 140, 24, 24); rr_l = p.com("reroll", 630, 3900); S(rr_l, 216, RY + 144, 50, 15)
rr_m = p.msg("reroll", 600, 3930); p.con(rr_b, 0, rr_m, 0); p.con(rr_m, 0, jsx, 0)
# shelf paging: 12 items per page, any number of pages (the page label shows the category)
pv_b = p.btn(760, 3900); S(pv_b, 330, RY + 140, 24, 24); pv_l = p.com("prev", 790, 3900); S(pv_l, 358, RY + 144, 36, 15)
pv_m = p.msg("prevpage", 760, 3930); p.con(pv_b, 0, pv_m, 0); p.con(pv_m, 0, jsx, 0)
nx_b = p.btn(860, 3900); S(nx_b, 400, RY + 140, 24, 24); nx_l = p.com("next", 890, 3900); S(nx_l, 428, RY + 144, 36, 15)
nx_m = p.msg("nextpage", 860, 3930); p.con(nx_b, 0, nx_m, 0); p.con(nx_m, 0, jsx, 0)
pg_ = p.com("", 960, 3900, 400); S(pg_, 480, RY + 144, 300, 15); p.boxes[-1]["box"]["varname"] = "herb_page"
# 3D y flip -> js (herbs follow the same mapping as the spoon); 2D view paints herb decals, 2.5D leaves that to the 3D objects
yf_pre = p.obj("prepend param yflip", 1, 1, 400, 3800); yf_s = p.obj(f"s {N('herbs')}", 1, 0, 400, 3830)
p.con(tflip, 0, yf_pre, 0); p.con(yf_pre, 0, yf_s, 0)
hd_pre = p.obj("prepend param hdecal", 1, 1, 560, 3800); hd_s = p.obj(f"s {N('hs2')}", 1, 0, 560, 3830)
p.con(inv, 0, hd_pre, 0); p.con(hd_pre, 0, hd_s, 0)
mn_ = p.add({"maxclass": "umenu", "outlettype": ["int", "", ""], "parameter_enable": 0}, 700, 3800, 140, 22, 1, 3)
p.boxes[-1]["box"]["varname"] = "herb_menu"
mp_ = p.obj("prepend selectg", 1, 1, 700, 3830); p.con(mn_, 0, mp_, 0); p.con(mp_, 0, jsx, 0)

# ================================================================ write + validate
errs = p.validate("top")
for name, g in SUBS: errs += g.validate(name)
root = {"patcher": dict(p.pd(), dependency_cache=[], autosave=0)}
os.makedirs(A.out, exist_ok=True)
json.dump(root, open(os.path.join(A.out, "nn_cauldron_herbs.maxpat"), "w"), indent=1)

def mk(**k): return k
PRE = {
 "brew_base": mk(tau_y=0.0, K=0.30, n=0.95, m=40.0, eta_min=0.05, eta_max=4.0, Ea=0.4, drag=0.0, damp=0.012, col_r=0.12, col_g=0.46, col_b=0.40, spec=1.0, gloss=140.0, rim=0.7, wrap=0.3, glow=0.35, level=0.0, slope_y=0.0),
 "slime_green": mk(tau_y=0.35, K=0.9, n=0.75, m=40.0, eta_min=0.08, eta_max=30.0, Ea=1.2, drag=0.06, damp=0.012, col_r=0.12, col_g=0.85, col_b=0.18, spec=0.9, gloss=70.0, rim=0.6, wrap=1.0, glow=1.0, level=0.08, slope_y=0.01),
 "violet_goo": mk(tau_y=0.9, K=2.0, n=0.5, m=40.0, eta_min=0.1, eta_max=50.0, Ea=1.0, drag=0.1, damp=0.012, col_r=0.45, col_g=0.08, col_b=0.75, spec=0.8, gloss=55.0, rim=0.8, wrap=1.2, glow=0.8, level=0.05, slope_y=0.01),
 "ember": mk(tau_y=0.5, K=1.5, n=0.8, m=40.0, eta_min=0.08, eta_max=40.0, Ea=3.0, drag=0.05, damp=0.012, col_r=1.0, col_g=0.32, col_b=0.04, spec=0.7, gloss=40.0, rim=0.6, wrap=1.0, glow=1.5, level=0.06, slope_y=0.01),
 "pearl": mk(tau_y=0.0, K=0.05, n=1.0, m=40.0, eta_min=0.02, eta_max=1.0, Ea=0.0, drag=0.0, damp=0.012, col_r=0.92, col_g=0.92, col_b=0.88, spec=0.6, gloss=35.0, rim=0.6, wrap=0.5, glow=0.0, level=0.3, slope_y=0.0),
 "chocolate": mk(tau_y=1.2, K=0.6, n=0.6, m=40.0, eta_min=0.05, eta_max=60.0, Ea=0.8, drag=0.15, damp=0.02, col_r=0.22, col_g=0.10, col_b=0.05, spec=1.0, gloss=90.0, rim=0.5, wrap=1.5, glow=0.0, level=0.02, slope_y=0.03),
 "ganache": mk(tau_y=0.6, K=0.4, n=0.7, m=40.0, eta_min=0.05, eta_max=40.0, Ea=2.5, drag=0.15, damp=0.02, col_r=0.12, col_g=0.05, col_b=0.03, spec=0.9, gloss=60.0, rim=0.4, wrap=1.0, glow=0.6, level=0.06, slope_y=0.015),
 "caramel": mk(tau_y=0.05, K=8.0, n=0.95, m=20.0, eta_min=0.1, eta_max=120.0, Ea=1.5, drag=0.05, damp=0.05, col_r=0.65, col_g=0.34, col_b=0.08, spec=0.8, gloss=50.0, rim=0.8, wrap=1.5, glow=0.0, level=0.04, slope_y=0.01),
 "milk": mk(tau_y=0.0, K=0.02, n=1.0, m=40.0, eta_min=0.005, eta_max=0.5, Ea=0.0, drag=0.0, damp=0.03, col_r=0.92, col_g=0.92, col_b=0.88, spec=0.6, gloss=30.0, rim=0.6, wrap=0.5, glow=0.0, level=0.5, slope_y=0.0),
 "nougat": mk(tau_y=2.0, K=1.5, n=0.4, m=30.0, eta_min=0.1, eta_max=100.0, Ea=1.0, drag=0.3, damp=0.05, col_r=0.85, col_g=0.78, col_b=0.62, spec=0.15, gloss=10.0, rim=0.1, wrap=0.2, glow=0.0, level=0.0, slope_y=0.05),
 "test_newtonian": mk(tau_y=0.0, K=0.5, n=1.0, m=40.0, eta_min=0.05, eta_max=10.0, Ea=0.0, drag=0.0, damp=0.02, col_r=0.6, col_g=0.6, col_b=0.65, spec=0.5, gloss=40.0, rim=0.3, wrap=0.5, glow=0.0, level=0.2, slope_y=0.0),
 "milk_chocolate": mk(tau_y=0.9, K=0.5, n=0.65, m=40.0, eta_min=0.05, eta_max=50.0, Ea=1.0, drag=0.15, damp=0.02, col_r=0.42, col_g=0.22, col_b=0.10, spec=0.9, gloss=70.0, rim=0.5, wrap=1.2, glow=0.0, level=0.03, slope_y=0.025),
}
json.dump(PRE, open(os.path.join(A.out, "presets.json"), "w"), indent=1)

JXS = """<jittershader name="cauldron_surface_herbs">
	<description>Liquid surface: displaced by base thickness + substance thickness + slosh (pressure); discards outside the pot radius.</description>
	<param name="heightTex" type="int" default="0" />
	<param name="colorTex" type="int" default="1" />
	<param name="pressTex" type="int" default="2" />
	<param name="hscale" type="float" default="0.25" />
	<param name="bh" type="float" default="0.25" />
	<param name="slosh" type="float" default="0.3" />
	<param name="R" type="float" default="0.46" />
	<param name="hTex" type="int" default="3" />
	<param name="hbump" type="float" default="1.0" />
	<language name="glsl" version="1.2">
		<bind param="heightTex" program="vp" />
		<bind param="pressTex" program="vp" />
		<bind param="hscale" program="vp" />
		<bind param="bh" program="vp" />
		<bind param="slosh" program="vp" />
		<bind param="hTex" program="vp" />
		<bind param="hbump" program="vp" />
		<bind param="colorTex" program="fp" />
		<bind param="R" program="fp" />
		<program name="vp" type="vertex">
<![CDATA[
uniform sampler2D heightTex;
uniform sampler2D pressTex;
uniform sampler2D hTex;
uniform float hbump;
uniform float hscale;
uniform float bh;
uniform float slosh;
varying vec2 uv;
void main()
{
	uv = gl_MultiTexCoord0.xy;
	vec4 c = texture2DLod(heightTex, uv, 0.0);
	float pr = clamp(texture2DLod(pressTex, uv, 0.0).z, -3.0, 3.0);
	float h = min(c.x + c.y + c.z + c.w, 2.0) + bh + slosh * pr + hbump * texture2DLod(hTex, uv, 0.0).x;
	vec4 pos = gl_Vertex;
	pos.z += h * hscale;
	gl_Position = gl_ModelViewProjectionMatrix * pos;
}
]]>
		</program>
		<program name="fp" type="fragment">
<![CDATA[
uniform sampler2D colorTex;
uniform float R;
varying vec2 uv;
void main()
{
	vec2 d = uv - vec2(0.5);
	if (dot(d, d) > R * R) discard;
	gl_FragColor = texture2D(colorTex, uv);
}
]]>
		</program>
	</language>
</jittershader>
"""
open(os.path.join(A.out, "cauldron_surface_herbs.jxs"), "w").write(JXS)
JXS_BASE = (JXS.replace("cauldron_surface_herbs", "cauldron_surface")
            .replace('\t<param name="hTex" type="int" default="3" />\n', "").replace('\t<param name="hbump" type="float" default="1.0" />\n', "")
            .replace('\t\t<bind param="hTex" program="vp" />\n', "").replace('\t\t<bind param="hbump" program="vp" />\n', "")
            .replace("uniform sampler2D hTex;\n", "").replace("uniform float hbump;\n", "")
            .replace(" + hbump * texture2DLod(hTex, uv, 0.0).x", ""))
assert "hTex" not in JXS_BASE and "hbump" not in JXS_BASE
open(os.path.join(A.out, "cauldron_surface.jxs"), "w").write(JXS_BASE)
HERE = os.path.dirname(os.path.abspath(__file__))
for fn in ("herbs.js", "herbs.json", "camrig.js", "camrig_zup.js"):
    if os.path.abspath(HERE) != os.path.abspath(A.out) and os.path.exists(os.path.join(HERE, fn)): shutil.copy(os.path.join(HERE, fn), os.path.join(A.out, fn))
print("boxes:", len(p.boxes), "lines:", len(p.lines), "| validation:", errs if errs else "none")
