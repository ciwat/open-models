#!/usr/bin/env python3
"""Writes herbs.json: the shelf catalog (kitchen herbs + animals + objects + components + nature), 12 items per page.
Recipes are articulated composites of gridshape primitives, in units of the item radius, local frame +x forward, +z up.
usage: python3 make_catalog.py [--out herbs.json]"""
import json, math, sys, os

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = sys.argv[sys.argv.index("--out") + 1] if "--out" in sys.argv else os.path.join(HERE, "herbs.json")

def P(s, o=(0, 0, 0), k=(1, 1, 1), c=None, r=None, arm=None, osc=None, wave=None):
    d = {"s": s, "o": [round(v, 3) for v in o], "k": [round(v, 3) for v in k]}
    if c:
        if len(c) == 4: c = "#" + "".join(ch * 2 for ch in c[1:])
        d["c"] = c
    if r: d["r"] = [round(v, 2) for v in r]
    if arm: d["arm"] = [round(v, 3) for v in arm]
    if osc: d["osc"] = osc
    if wave: d["wave"] = wave
    return d

def OSC(a, amp, f=1.0, ph=0.0): return {"a": list(a), "amp": amp, "f": f, "ph": ph}
def WAVE(amp, k=1.4, f=1.0, ax="y", ph=0.0): return {"ax": ax, "amp": amp, "k": k, "f": f, "ph": ph}
def sph(o, k, c, **kw): return P("sphere", o, k, c, **kw)
def eyes(x, y, z, s=0.09, c="#101010"): return [sph((x, y, z), (s, s, s), c), sph((x, -y, z), (s, s, s), c)]
def rod_across(x, z, half, th, c, amp=0, f=1.0, ph=0.0, axis=(0, 1, 0)):      # a rod across the body = a pair of legs / fins
    return P("cylinder", (x, 0, z), (th, th, half), c, r=(90, 0, 0), osc=OSC(axis, amp, f, ph) if amp else None)
def rod_x(x, half, th, c, z=0.0, y=0.0): return P("cylinder", (x, y, z), (th, th, half), c, r=(0, 90, 0))
def tail(x0, n, step, k0, shrink, c, amp0, amp1, kk=1.5, ax="y"):
    out = []
    for i in range(n):
        t = i / max(1, n - 1)
        kx, ky, kz = k0
        s = 1.0 - shrink * t
        out.append(sph((x0 - i * step, 0, 0), (kx * s, ky * s, kz * s), c, wave=WAVE(amp0 + (amp1 - amp0) * t, kk, 1.0, ax)))
    return out
def serpent(n, x0, step, k, c, head_c, amp0, amp1, kk=1.5, ax="y"):
    out = []
    for i in range(n):
        t = i / max(1, n - 1)
        s = 1.0 - 0.55 * t
        col = head_c if i == 0 else c
        kk_ = (k[0] * (1.25 if i == 0 else 1.0), k[1] * s * (1.2 if i == 0 else 1.0), k[2] * s)
        out.append(sph((x0 - i * step, 0, 0), kk_, col, wave=WAVE(amp0 + (amp1 - amp0) * t, kk, 1.0, ax)))
    return out

def item(id_, label, cat, parts, size, color, behave="float", **kw):
    d = {"id": id_, "label": label, "cat": cat, "size": size, "color": color, "behave": behave, "parts": parts}
    d.update(kw)
    return d
def creature(id_, label, cat, parts, size, color, behave="swim", speed=0.002, beat=0.25, count=(1, 3, 1), **kw):
    d = item(id_, label, cat, parts, size, color, behave, speed=speed, beat=beat, buoyancy=kw.pop("buoyancy", 0.25), drag=kw.pop("drag", 0.4),
             bump=kw.pop("bump", 0.35), occlusion=kw.pop("occlusion", 0.5), stain=kw.pop("stain", 0.03),
             count={"pinch": count[0], "shake": count[1], "pour": count[2]})
    d.update(kw); return d
def thing(id_, label, cat, parts, size, color, count=(3, 8, 3), **kw):
    d = item(id_, label, cat, parts, size, color, "float", buoyancy=kw.pop("buoyancy", 0.2), bump=kw.pop("bump", 0.5), occlusion=kw.pop("occlusion", 0.6),
             stain=kw.pop("stain", 0.04), count={"pinch": count[0], "shake": count[1], "pour": count[2]})
    d.update(kw); return d

# ------------------------------------------------------------------ amphibians, reptiles & fish
C1 = "Amphibians, reptiles & fish"
def newt():
    c = "#b4561f"
    p = [sph((0, 0, 0), (1.0, 0.38, 0.30), c), sph((1.0, 0, 0.03), (0.42, 0.34, 0.26), c)] + eyes(1.2, 0.2, 0.2, 0.08)
    p += tail(-1.0, 3, 0.5, (0.55, 0.2, 0.2), 0.35, "#e08a2a", 0.08, 0.26, 1.6)
    p += [rod_across(0.55, -0.1, 0.62, 0.07, c, 35, 1.0, 0), rod_across(-0.45, -0.1, 0.62, 0.07, c, 35, 1.0, math.pi)]
    return creature("newt", "Newt", C1, p, 0.05, [0.71, 0.34, 0.12], speed=0.0014, beat=0.22)
def axolotl():
    c = "#f2b3b0"
    p = [sph((0, 0, 0), (1.0, 0.42, 0.32), c), sph((0.95, 0, 0.02), (0.55, 0.46, 0.32), c)] + eyes(1.25, 0.28, 0.2, 0.07)
    p += [rod_across(0.8, 0.18, 0.7, 0.04, "#d9577a", 14, 2.0), rod_across(0.7, 0.3, 0.6, 0.04, "#d9577a", 14, 2.0, 1.0)]
    p += tail(-1.0, 3, 0.55, (0.6, 0.12, 0.3), 0.3, "#f4c2c0", 0.1, 0.3, 1.5)
    p += [rod_across(0.5, -0.12, 0.6, 0.07, c, 30, 1.0, 0), rod_across(-0.4, -0.12, 0.6, 0.07, c, 30, 1.0, math.pi)]
    return creature("axolotl", "Axolotl", C1, p, 0.05, [0.95, 0.7, 0.69], speed=0.0012, beat=0.2)
def frog(id_, label, body, belly, eye, size, speed=0.0045):
    p = [sph((0, 0, 0), (0.9, 0.65, 0.5), body), sph((0.75, 0, 0.2), (0.5, 0.5, 0.35), body)]
    p += [sph((0.9, 0.3, 0.5), (0.2, 0.2, 0.2), eye), sph((0.9, -0.3, 0.5), (0.2, 0.2, 0.2), eye)]
    p += [sph((-0.5, 0.55, -0.15), (0.55, 0.2, 0.25), body, osc=OSC((0, 1, 0), 30, 1, 0)), sph((-0.5, -0.55, -0.15), (0.55, 0.2, 0.25), body, osc=OSC((0, 1, 0), 30, 1, 0))]
    p += [rod_across(0.55, -0.25, 0.55, 0.07, belly, 25, 1.0, 0)]
    return creature(id_, label, C1, p, size, [body_ for body_ in [int(body[i:i + 2], 16) / 255 for i in (1, 3, 5)]], behave="hop", speed=speed, beat=0.25, hop=0.015)
def tadpole():
    p = [sph((0, 0, 0), (0.7, 0.5, 0.45), "#2b2b26"), sph((0.55, 0.28, 0.25), (0.1, 0.1, 0.1), "#d8d8c8"), sph((0.55, -0.28, 0.25), (0.1, 0.1, 0.1), "#d8d8c8")]
    for i in range(4):
        t = i / 3.0
        p.append(sph((-0.8 - 0.5 * i, 0, 0), (0.5 - 0.1 * i, 0.07, 0.2 - 0.04 * i), "#3a3a30", wave=WAVE(0.1 + 0.3 * t, 1.8, 1.0)))
    return creature("tadpole", "Tadpole", C1, p, 0.04, [0.17, 0.17, 0.15], speed=0.0022, beat=0.4, buoyancy=0.1)
def lizard():
    c = "#8aa23c"
    p = [sph((0, 0, 0), (1.1, 0.34, 0.26), c), sph((1.05, 0, 0.02), (0.4, 0.3, 0.24), c)] + eyes(1.2, 0.18, 0.16, 0.07, "#1a1a10")
    p += tail(-1.1, 4, 0.55, (0.6, 0.16, 0.14), 0.6, "#a8c04a", 0.08, 0.3, 1.4)
    p += [rod_across(0.55, -0.1, 0.7, 0.06, c, 35, 1.0, 0), rod_across(-0.5, -0.1, 0.7, 0.06, c, 35, 1.0, math.pi)]
    return creature("lizard", "Lizard", C1, p, 0.045, [0.54, 0.64, 0.24], speed=0.0024, beat=0.3)
def snake():
    return creature("snake", "Snake", C1, serpent(8, 1.2, 0.42, (0.4, 0.26, 0.24), "#6b8f3a", "#547a2c", 0.1, 0.32, 1.4), 0.04, [0.42, 0.56, 0.23], speed=0.0018, beat=0.35, drag=0.3)
def eel():
    return creature("eel", "Eel", C1, serpent(8, 1.4, 0.5, (0.45, 0.17, 0.18), "#4a5a6a", "#3a4858", 0.1, 0.28, 1.2), 0.04, [0.29, 0.35, 0.42], speed=0.0021, beat=0.42, buoyancy=0.1)
def turtle():
    p = [sph((0, 0, 0.1), (0.95, 0.8, 0.45), "#4b7a3a"), sph((0, 0, -0.15), (0.9, 0.75, 0.2), "#c8b878"), sph((1.05, 0, 0), (0.3, 0.24, 0.22), "#7fa860")]
    p += [rod_across(0.5, -0.1, 0.95, 0.09, "#7fa860", 25, 1.0, 0), rod_across(-0.55, -0.1, 0.6, 0.07, "#7fa860", 15, 1.0, math.pi)]
    p += [sph((0.0, 0, 0.5), (0.4, 0.35, 0.1), "#5c8f48")]
    return creature("turtle", "Turtle", C1, p, 0.05, [0.3, 0.48, 0.23], speed=0.001, beat=0.15, drag=0.7)
def croc():
    c = "#4d6b2e"
    p = [sph((0, 0, 0), (1.3, 0.4, 0.3), c), sph((1.6, 0, -0.02), (0.75, 0.22, 0.15), c)] + eyes(1.2, 0.15, 0.28, 0.07, "#d8d030")
    p += tail(-1.3, 4, 0.7, (0.7, 0.28, 0.2), 0.7, "#5c7c38", 0.08, 0.3, 1.2)
    p += [rod_across(0.7, -0.1, 0.65, 0.08, c, 30, 1.0, 0), rod_across(-0.6, -0.1, 0.65, 0.08, c, 30, 1.0, math.pi)]
    return creature("croc", "Crocodile", C1, p, 0.032, [0.3, 0.42, 0.18], speed=0.0016, beat=0.2, drag=0.8)
def fish(id_, label, body, fin, size, extra=None):
    p = [sph((0, 0, 0), (0.8, 0.38, 0.5), body)] + eyes(0.55, 0.28, 0.15, 0.09, "#101010")
    p += [sph((-1.0, 0, 0), (0.55, 0.06, 0.45), fin, wave=WAVE(0.3, 2.2, 1.0)), sph((-0.1, 0, 0.5), (0.4, 0.04, 0.3), fin, wave=WAVE(0.05, 1.0, 1.0)), rod_across(0.25, -0.15, 0.55, 0.06, fin, 25, 2.0)]
    if extra: p += extra
    return creature(id_, label, C1, p, size, [int(body[i:i + 2], 16) / 255 for i in (1, 3, 5)], speed=0.0023, beat=0.45, buoyancy=0.05, drag=0.35)

# ------------------------------------------------------------------ insects & arthropods
C2 = "Insects & arthropods"
def legs3(c, amp=30, xs=(0.4, 0.0, -0.4), half=0.7, z=-0.1, th=0.05):
    return [rod_across(x, z, half, th, c, amp, 1.5, math.pi * (i % 2)) for i, x in enumerate(xs)]
def beetle():
    p = [sph((0, 0, 0.05), (0.8, 0.55, 0.4), "#1f3d2b"), sph((0.9, 0, 0), (0.3, 0.3, 0.25), "#14261a"), P("cylinder", (0, 0, 0.42), (0.02, 0.02, 0.6), "#0c1a10", r=(0, 90, 0))] + legs3("#101810", 28)
    return creature("beetle", "Beetle", C2, p, 0.04, [0.12, 0.24, 0.16], speed=0.0013, beat=0.4)
def ladybug():
    p = [sph((0, 0, 0), (0.75, 0.6, 0.45), "#d12a1a"), sph((0.8, 0, 0), (0.28, 0.3, 0.25), "#111111")]
    p += [sph((0.15, 0.27, 0.36), (0.14, 0.14, 0.08), "#111"), sph((0.15, -0.27, 0.36), (0.14, 0.14, 0.08), "#111"), sph((-0.3, 0, 0.4), (0.14, 0.14, 0.08), "#111")] + legs3("#111", 28, (0.3, 0.0, -0.3), 0.65)
    return creature("ladybug", "Ladybug", C2, p, 0.035, [0.82, 0.16, 0.1], speed=0.0015, beat=0.4)
def ant():
    c = "#2b1a12"
    p = [sph((-0.9, 0, 0), (0.55, 0.4, 0.4), c), sph((0, 0, 0), (0.35, 0.28, 0.28), c), sph((0.7, 0, 0), (0.32, 0.28, 0.26), c)] + legs3(c, 32, (0.25, 0.0, -0.25), 0.75, -0.05, 0.04)
    p += [rod_across(0.95, 0.15, 0.4, 0.025, c, 18, 2.0)]
    return creature("ant", "Ant", C2, p, 0.035, [0.17, 0.1, 0.07], speed=0.0027, beat=0.6, count=(2, 6, 2))
def bee():
    p = [sph((-0.5, 0, 0), (0.75, 0.45, 0.45), "#f2c21a"), P("cylinder", (-0.3, 0, 0), (0.46, 0.46, 0.07), "#222", r=(0, 90, 0)), P("cylinder", (-0.65, 0, 0), (0.44, 0.44, 0.07), "#222", r=(0, 90, 0)),
         sph((0.35, 0, 0), (0.42, 0.38, 0.38), "#8a5a10"), sph((0.85, 0, 0), (0.28, 0.28, 0.26), "#222")]
    p += [sph((0.3, 0.1, 0.3), (0.4, 0.6, 0.02), "#cfe8ff", arm=(-0.1, 0.6, 0.05), osc=OSC((1, 0, 0), 55, 4.0)), sph((0.3, -0.1, 0.3), (0.4, 0.6, 0.02), "#cfe8ff", arm=(-0.1, -0.6, 0.05), osc=OSC((-1, 0, 0), 55, 4.0))]
    return creature("bee", "Bee", C2, p, 0.03, [0.95, 0.76, 0.1], behave="fly", speed=0.0035, beat=0.8, alt=2.5, drag=0.1, count=(2, 6, 2), buoyancy=0.0)
def butterfly(id_="butterfly", label="Butterfly", fw="#e8731c", hw="#f2a23a"):
    p = [sph((0, 0, 0), (0.5, 0.1, 0.1), "#2a1a10"), sph((0.55, 0, 0), (0.12, 0.1, 0.1), "#2a1a10")]
    p += [sph((0.1, 0.05, 0.1), (0.5, 0.8, 0.02), fw, arm=(0.05, 0.8, 0), osc=OSC((1, 0, 0), 55, 1.5)), sph((0.1, -0.05, 0.1), (0.5, 0.8, 0.02), fw, arm=(0.05, -0.8, 0), osc=OSC((-1, 0, 0), 55, 1.5)),
          sph((-0.2, 0.05, 0.1), (0.35, 0.5, 0.02), hw, arm=(-0.2, 0.5, 0), osc=OSC((1, 0, 0), 50, 1.5, 0.3)), sph((-0.2, -0.05, 0.1), (0.35, 0.5, 0.02), hw, arm=(-0.2, -0.5, 0), osc=OSC((-1, 0, 0), 50, 1.5, 0.3))]
    return creature(id_, label, C2, p, 0.04, [int(fw[i:i + 2], 16) / 255 for i in (1, 3, 5)], behave="fly", speed=0.0024, beat=0.32, alt=3.5, wander=0.12, drag=0.1, buoyancy=0.0)
def dragonfly():
    p = [sph((0.5, 0, 0), (0.35, 0.25, 0.25), "#1c7fa8"), P("cylinder", (-1.0, 0, 0), (0.12, 0.12, 0.9), "#2ba0c8", r=(0, 90, 0)), sph((0.9, 0, 0), (0.22, 0.24, 0.22), "#2a4a5a")]
    for i, x in enumerate((0.55, 0.2)):
        p += [sph((x, 0.1, 0.2), (0.18, 0.8, 0.02), "#d8f0ff", arm=(0, 0.8, 0), osc=OSC((1, 0, 0), 40, 5.0, i)), sph((x, -0.1, 0.2), (0.18, 0.8, 0.02), "#d8f0ff", arm=(0, -0.8, 0), osc=OSC((-1, 0, 0), 40, 5.0, i))]
    return creature("dragonfly", "Dragonfly", C2, p, 0.035, [0.11, 0.5, 0.66], behave="fly", speed=0.004, beat=0.9, alt=3.0, drag=0.1, buoyancy=0.0)
def spider():
    c = "#2a1a1a"
    p = [sph((-0.2, 0, 0), (0.55, 0.45, 0.4), c), sph((0.55, 0, 0), (0.3, 0.28, 0.26), "#3a2424")]
    for i, (x, yaw) in enumerate(((0.45, 40), (0.2, 14), (-0.05, -14), (-0.3, -40))):
        p.append(P("cylinder", (x, 0, -0.05), (0.04, 0.04, 1.15), c, r=(90, 0, yaw), osc=OSC((0, 0, 1), 14, 2.0, i * 1.6)))
    return creature("spider", "Spider", C2, p, 0.04, [0.16, 0.1, 0.1], behave="skate", speed=0.0034, beat=0.5, count=(1, 4, 1))
def crab():
    c = "#c8321e"
    p = [sph((0, 0, 0), (0.7, 1.0, 0.35), c), sph((0.75, 0.75, 0), (0.35, 0.25, 0.2), c, osc=OSC((0, 0, 1), 15, 1.0)), sph((0.75, -0.75, 0), (0.35, 0.25, 0.2), c, osc=OSC((0, 0, -1), 15, 1.0, 1.5))]
    p += [sph((0.4, 0.2, 0.35), (0.07, 0.07, 0.07), "#101010"), sph((0.4, -0.2, 0.35), (0.07, 0.07, 0.07), "#101010")]
    p += [rod_across(x, -0.1, 1.1, 0.06, c, 20, 1.5, i * 1.5, (1, 0, 0)) for i, x in enumerate((0.2, -0.1, -0.4))]
    return creature("crab", "Crab", C2, p, 0.04, [0.78, 0.2, 0.12], speed=0.0016, beat=0.35, drag=0.6)
def scorpion():
    c = "#7a5a2a"
    p = [sph((0, 0, 0), (0.8, 0.45, 0.28), c), sph((0.9, 0.5, 0), (0.35, 0.2, 0.15), "#6a4a20", osc=OSC((0, 0, 1), 12, 1.0)), sph((0.9, -0.5, 0), (0.35, 0.2, 0.15), "#6a4a20", osc=OSC((0, 0, -1), 12, 1.0))]
    for i, (x, z, s) in enumerate(((-1.0, 0.1, 0.26), (-1.4, 0.35, 0.22), (-1.6, 0.75, 0.2), (-1.45, 1.1, 0.2))): p.append(sph((x, 0, z), (s, s, s), c, wave=WAVE(0.05 * i, 1.0, 1.0)))
    p += [P("cone", (-1.2, 0, 1.35), (0.12, 0.12, 0.3), "#3a2a10", r=(0, -60, 0))] + legs3(c, 28, (0.4, 0.05, -0.3), 0.75, -0.08, 0.045)
    return creature("scorpion", "Scorpion", C2, p, 0.035, [0.48, 0.35, 0.16], speed=0.0015, beat=0.3)
def snail():
    p = [sph((0, 0, 0), (1.0, 0.3, 0.15), "#c9b28a"), sph((0.95, 0, 0.1), (0.25, 0.22, 0.18), "#c9b28a"), sph((-0.2, 0, 0.45), (0.6, 0.5, 0.55), "#a8683a"), P("torus", (-0.2, 0, 0.45), (0.55, 0.55, 0.3), "#7a4a24", r=(90, 0, 0))]
    p += [P("cylinder", (1.0, 0.12, 0.35), (0.035, 0.035, 0.28), "#b09a74"), P("cylinder", (1.0, -0.12, 0.35), (0.035, 0.035, 0.28), "#b09a74")]
    return creature("snail", "Snail", C2, p, 0.04, [0.66, 0.41, 0.23], speed=0.0006, beat=0.1, drag=0.8)
def caterpillar():
    p = []
    for i in range(7):
        p.append(sph((0.9 - 0.33 * i, 0, 0), (0.28, 0.26, 0.26) if i else (0.3, 0.28, 0.28), "#e07a2c" if i == 0 else ("#7ac143" if i % 2 else "#5fa032"), wave=WAVE(0.14, 2.2, 1.0, "z")))
    return creature("caterpillar", "Caterpillar", C2, p, 0.04, [0.48, 0.76, 0.26], speed=0.0012, beat=0.3)
def grasshopper():
    c = "#8cc63f"
    p = [P("cylinder", (0, 0, 0), (0.28, 0.28, 1.0), c, r=(0, 90, 0)), sph((1.05, 0, 0.1), (0.3, 0.25, 0.25), c), sph((-0.2, 0, 0.3), (0.9, 0.3, 0.03), "#6aa22e")]
    p += [rod_across(-0.4, 0.05, 0.75, 0.06, "#6a9a2a", 40, 1.0, 0), rod_across(0.4, -0.1, 0.5, 0.05, c, 20, 1.0, math.pi), rod_across(1.25, 0.25, 0.3, 0.02, "#444", 10, 2.0)]
    return creature("grasshopper", "Grasshopper", C2, p, 0.04, [0.55, 0.78, 0.25], behave="hop", speed=0.005, beat=0.3, hop=0.017, count=(1, 4, 1))

# ------------------------------------------------------------------ birds, mammals & sea
C3 = "Birds, mammals & sea"
def duckling():
    y = "#f7d94a"
    p = [sph((0, 0, 0), (0.8, 0.55, 0.5), y), sph((0.75, 0, 0.55), (0.35, 0.32, 0.32), y), sph((1.1, 0, 0.5), (0.2, 0.14, 0.07), "#f08a1c"), sph((-0.8, 0, 0.2), (0.2, 0.2, 0.18), y)]
    p += eyes(0.95, 0.2, 0.68, 0.06) + [sph((0.0, 0.5, 0.1), (0.4, 0.12, 0.25), "#f0cc30", osc=OSC((1, 0, 0), 8, 1.0), arm=(0, 0.1, 0)), sph((0.0, -0.5, 0.1), (0.4, 0.12, 0.25), "#f0cc30", osc=OSC((-1, 0, 0), 8, 1.0), arm=(0, -0.1, 0))]
    return creature("duckling", "Duckling", C3, p, 0.045, [0.97, 0.85, 0.29], speed=0.0015, beat=0.2, buoyancy=0.3)
def penguin():
    b = "#1a1a24"
    p = [sph((0, 0, 0.2), (0.7, 0.55, 1.0), b), sph((0.15, 0, 0.2), (0.55, 0.45, 0.85), "#f4f4f4"), sph((0, 0, 1.15), (0.38, 0.35, 0.35), b), sph((0.4, 0, 1.1), (0.2, 0.1, 0.07), "#f08a1c")]
    p += [P("cylinder", (0, 0.55, 0.6), (0.1, 0.1, 0.4), b, arm=(0, 0.15, -0.3), osc=OSC((1, 0, 0), 22, 1.0)), P("cylinder", (0, -0.55, 0.6), (0.1, 0.1, 0.4), b, arm=(0, -0.15, -0.3), osc=OSC((-1, 0, 0), 22, 1.0)),
          sph((0.2, 0.25, -0.75), (0.3, 0.18, 0.08), "#f08a1c", osc=OSC((0, 1, 0), 20, 1.0)), sph((0.2, -0.25, -0.75), (0.3, 0.18, 0.08), "#f08a1c", osc=OSC((0, 1, 0), 20, 1.0, math.pi))]
    return creature("penguin", "Penguin", C3, p, 0.04, [0.1, 0.1, 0.14], speed=0.0011, beat=0.3, buoyancy=0.6, drag=0.5)
def bat():
    b = "#2a2230"
    p = [sph((0, 0, 0), (0.45, 0.3, 0.3), b), sph((0.5, 0, 0.05), (0.25, 0.22, 0.22), b), sph((0.55, 0.12, 0.3), (0.08, 0.06, 0.16), b), sph((0.55, -0.12, 0.3), (0.08, 0.06, 0.16), b)]
    for s_ in (1, -1):
        p.append(sph((0, s_ * 0.1, 0.1), (0.5, 0.7, 0.02), "#3a3040", arm=(0, s_ * 0.7, 0), osc=OSC((s_, 0, 0), 50, 3.0)))
        p.append(sph((0, s_ * 0.1, 0.1), (0.4, 0.6, 0.02), "#3a3040", arm=(-0.05, s_ * 1.5, -0.05), osc=OSC((s_, 0, 0), 50, 3.0, 0.4)))
    return creature("bat", "Bat", C3, p, 0.04, [0.16, 0.13, 0.19], behave="fly", speed=0.0045, beat=0.7, alt=5.0, wander=0.12, drag=0.1, buoyancy=0.0, count=(1, 3, 1))
def hummingbird():
    p = [sph((0, 0, 0), (0.6, 0.28, 0.28), "#2aa86a"), sph((0.65, 0, 0.05), (0.26, 0.24, 0.24), "#c8203a"), P("cylinder", (1.2, 0, 0.05), (0.03, 0.03, 0.5), "#222", r=(0, 90, 0)), sph((-0.75, 0, 0), (0.45, 0.18, 0.03), "#1a6a40")]
    p += [sph((0, 0.05, 0.15), (0.2, 0.6, 0.02), "#cfe8d8", arm=(-0.05, 0.6, 0.1), osc=OSC((1, 0, 0), 60, 5.0)), sph((0, -0.05, 0.15), (0.2, 0.6, 0.02), "#cfe8d8", arm=(-0.05, -0.6, 0.1), osc=OSC((-1, 0, 0), 60, 5.0))]
    return creature("hummingbird", "Hummingbird", C3, p, 0.035, [0.16, 0.66, 0.42], behave="fly", speed=0.0035, beat=1.0, alt=3.0, drag=0.1, buoyancy=0.0)
def mouse():
    c = "#b8b2a8"
    p = [sph((0, 0, 0), (0.8, 0.4, 0.35), c), sph((0.8, 0, 0), (0.38, 0.28, 0.26), c), sph((0.8, 0.2, 0.3), (0.18, 0.18, 0.04), "#e8b4b8"), sph((0.8, -0.2, 0.3), (0.18, 0.18, 0.04), "#e8b4b8"), sph((1.15, 0, 0), (0.07, 0.07, 0.07), "#d07a8a")]
    p += tail(-0.9, 3, 0.45, (0.4, 0.06, 0.06), 0.2, "#e8b4b8", 0.1, 0.3, 1.5) + [rod_across(0.4, -0.2, 0.5, 0.06, c, 30, 1.5, 0), rod_across(-0.4, -0.2, 0.5, 0.06, c, 30, 1.5, math.pi)]
    return creature("mouse", "Mouse", C3, p, 0.04, [0.72, 0.7, 0.66], speed=0.003, beat=0.5)
def hedgehog():
    p = [sph((0, 0, 0), (0.9, 0.65, 0.55), "#5a4632"), sph((0.95, 0, -0.05), (0.38, 0.3, 0.28), "#d8b88a"), sph((1.3, 0, -0.05), (0.08, 0.08, 0.08), "#222")]
    for (x, y, z, t) in ((0.0, 0.0, 0.5, 0), (-0.45, 0.28, 0.4, 25), (-0.45, -0.28, 0.4, -25), (0.4, 0.0, 0.45, 15)):
        p.append(P("cone", (x, y, z), (0.16, 0.16, 0.45), "#3a2c1e", r=(t, -20 if x < 0 else 10, 0)))
    p += [rod_across(0.4, -0.35, 0.55, 0.07, "#d8b88a", 25, 1.2, 0)]
    return creature("hedgehog", "Hedgehog", C3, p, 0.045, [0.35, 0.27, 0.19], speed=0.0009, beat=0.25, drag=0.6)
def bunny():
    c = "#f3efe6"
    p = [sph((0, 0, 0), (0.8, 0.55, 0.5), c), sph((0.8, 0, 0.35), (0.4, 0.33, 0.33), c), P("cylinder", (0.75, 0.15, 0.85), (0.09, 0.09, 0.55), c), P("cylinder", (0.75, -0.15, 0.85), (0.09, 0.09, 0.55), c), sph((-0.85, 0, 0.1), (0.2, 0.2, 0.2), "#ffffff")]
    p += [sph((-0.4, 0.45, -0.15), (0.5, 0.2, 0.28), c, osc=OSC((0, 1, 0), 28, 1.0)), sph((-0.4, -0.45, -0.15), (0.5, 0.2, 0.28), c, osc=OSC((0, 1, 0), 28, 1.0)), sph((1.15, 0, 0.35), (0.07, 0.07, 0.07), "#e08a9a")]
    return creature("bunny", "Bunny", C3, p, 0.045, [0.95, 0.94, 0.9], behave="hop", speed=0.0042, beat=0.25, hop=0.016)
def shark():
    b = "#7d8ea0"
    p = [sph((0, 0, 0), (1.5, 0.4, 0.4), b), sph((0.1, 0, -0.15), (1.3, 0.3, 0.25), "#dfe6ec"), P("cone", (-0.1, 0, 0.6), (0.15, 0.05, 0.6), "#6a7a8c", r=(0, -20, 0))]
    p += tail(-1.6, 2, 0.5, (0.45, 0.12, 0.3), 0.3, "#6e7e90", 0.08, 0.22, 1.2) + [sph((-2.2, 0, 0.1), (0.14, 0.08, 0.5), "#6a7a8c", wave=WAVE(0.4, 1.2, 1.0)), rod_across(0.4, -0.2, 0.6, 0.05, b, 12, 1.0)]
    p += eyes(1.2, 0.25, 0.1, 0.05)
    return creature("shark", "Shark", C3, p, 0.03, [0.49, 0.56, 0.63], speed=0.003, beat=0.35, buoyancy=0.0, drag=0.3)
def jellyfish():
    p = [sph((0, 0, 0.3), (0.8, 0.8, 0.5), "#c46aff"), sph((0, 0, 0.1), (0.55, 0.55, 0.3), "#8a3ac8")]
    for i in range(5):
        a = i * 2 * math.pi / 5
        p.append(P("cylinder", (0.45 * math.cos(a), 0.45 * math.sin(a), -0.1), (0.035, 0.035, 0.7), "#d89aff", arm=(0, 0, -0.65), osc=OSC((math.sin(a), -math.cos(a), 0), 22, 1.0, i * 1.1)))
    return creature("jellyfish", "Jellyfish", C3, p, 0.045, [0.77, 0.42, 1.0], speed=0.0007, beat=0.3, buoyancy=0.1, drag=0.9)
def starfish():
    p = [sph((0, 0, 0), (0.4, 0.4, 0.22), "#e8603a")]
    for i in range(5):
        a = i * 72
        p.append(P("cylinder", (0.6 * math.cos(math.radians(a)), 0.6 * math.sin(math.radians(a)), 0), (0.14, 0.14, 0.6), "#e8603a" if i % 2 else "#d8502a", r=(0, 90, a)))
    return creature("starfish", "Starfish", C3, p, 0.045, [0.91, 0.38, 0.23], speed=0.0004, beat=0.1, drag=0.8, buoyancy=0.0)
def octopus():
    p = [sph((0, 0, 0.35), (0.7, 0.6, 0.75), "#c04a7a")] + eyes(0.5, 0.3, 0.4, 0.1, "#f0f0f0")
    for i in range(6):
        a = i * 60
        p.append(P("cylinder", (0.4 * math.cos(math.radians(a)), 0.4 * math.sin(math.radians(a)), -0.1), (0.1, 0.1, 0.55), "#a83a68", r=(0, 130, a), arm=(0, 0, 0), osc=OSC((0, 0, 1), 20, 1.0, i)))
    return creature("octopus", "Octopus", C3, p, 0.04, [0.75, 0.29, 0.48], speed=0.0012, beat=0.3, buoyancy=0.0, drag=0.7)
def whale():
    p = [sph((0, 0, 0), (1.6, 0.6, 0.5), "#3a5a8a"), sph((0.1, 0, -0.2), (1.4, 0.5, 0.3), "#d8e4ee"), sph((-2.0, 0, 0.1), (0.2, 0.8, 0.05), "#2c4870", wave=WAVE(0.3, 1.0, 1.0, "z"))]
    p += [rod_across(0.5, -0.25, 0.8, 0.07, "#2c4870", 14, 0.8)] + eyes(1.2, 0.5, 0.1, 0.05)
    return creature("whale", "Whale", C3, p, 0.028, [0.23, 0.35, 0.54], speed=0.0012, beat=0.15, buoyancy=0.0, drag=0.4)

# ------------------------------------------------------------------ everyday objects
C4 = "Everyday objects"
def hexc(c): return [int(c[i:i + 2], 16) / 255 for i in (1, 3, 5)]
def button():
    p = [P("cylinder", (0, 0, 0), (1, 1, 0.14), "#e8e0d0")] + [P("cylinder", (x, y, 0.02), (0.13, 0.13, 0.14), "#2a2a2a") for x, y in ((0.3, 0.3), (-0.3, 0.3), (0.3, -0.3), (-0.3, -0.3))]
    return thing("button", "Button", C4, p, 0.035, hexc("#e8e0d0"), buoyancy=0.3)
def coin():
    p = [P("cylinder", (0, 0, 0), (1, 1, 0.1), "#d8b04a"), P("cylinder", (0, 0, 0.02), (0.62, 0.62, 0.1), "#b8902c")]
    return thing("coin", "Coin", C4, p, 0.035, hexc("#d8b04a"), buoyancy=-0.3, bump=0.3)
def dice():
    p = [P("cube", (0, 0, 0), (0.8, 0.8, 0.8), "#f4f4ee")] + [sph((x, y, 0.8), (0.12, 0.12, 0.04), "#111") for x, y in ((0.4, 0.4), (-0.4, -0.4), (0.4, -0.4), (-0.4, 0.4), (0, 0))]
    return thing("dice", "Dice", C4, p, 0.035, hexc("#f4f4ee"), buoyancy=-0.4)
def marble():
    p = [sph((0, 0, 0), (1, 1, 1), "#3a7bd5"), P("torus", (0, 0, 0), (0.98, 0.98, 0.16), "#e8f0ff", r=(70, 20, 0))]
    return thing("marble", "Marble", C4, p, 0.03, hexc("#3a7bd5"), buoyancy=-0.2, bump=0.4)
def ring():
    p = [P("torus", (0, 0, 0), (1, 1, 0.8), "#e8c04a"), sph((1.0, 0, 0), (0.22, 0.22, 0.22), "#9ae6ff")]
    return thing("ring", "Ring", C4, p, 0.03, hexc("#e8c04a"), buoyancy=-0.3)
def bottlecap():
    p = [P("cylinder", (0, 0, 0), (1, 1, 0.28), "#c8302a"), P("cylinder", (0, 0, 0.1), (0.8, 0.8, 0.2), "#c0c4c8"), P("torus", (0, 0, 0.1), (0.95, 0.95, 0.2), "#a8241f")]
    return thing("cap", "Bottle cap", C4, p, 0.035, hexc("#c8302a"), buoyancy=0.4)
def pencil():
    p = [rod_x(0, 1.6, 0.1, "#f2c230"), P("cone", (1.75, 0, 0), (0.1, 0.1, 0.3), "#e8c9a0", r=(0, 90, 0)), P("cone", (2.0, 0, 0), (0.04, 0.04, 0.1), "#222", r=(0, 90, 0)), rod_x(-1.65, 0.12, 0.1, "#e88aa0"), rod_x(-1.5, 0.05, 0.105, "#b0b8c0")]
    return thing("pencil", "Pencil", C4, p, 0.022, hexc("#f2c230"), buoyancy=0.6, count=(2, 6, 2))
def lego():
    p = [P("cube", (0, 0, 0), (0.8, 0.8, 0.32), "#d1282a")] + [P("cylinder", (x, y, 0.38), (0.2, 0.2, 0.1), "#d1282a") for x, y in ((0.4, 0.4), (-0.4, 0.4), (0.4, -0.4), (-0.4, -0.4))]
    return thing("lego", "Brick", C4, p, 0.035, hexc("#d1282a"), buoyancy=0.2)
def domino():
    p = [P("cube", (0, 0, 0), (0.5, 1, 0.12), "#f4f1e6"), P("cube", (0, 0, 0.12), (0.45, 0.02, 0.02), "#222")] + [P("cylinder", (x, y, 0.13), (0.09, 0.09, 0.02), "#111") for x, y in ((0, 0.5), (0.2, 0.7), (-0.2, 0.3), (0.2, -0.5), (-0.2, -0.7))]
    return thing("domino", "Domino", C4, p, 0.035, hexc("#f4f1e6"), buoyancy=0.0)
def thimble():
    p = [P("cylinder", (0, 0, 0), (0.6, 0.6, 0.8), "#b8c0c8"), P("torus", (0, 0, -0.75), (0.68, 0.68, 0.3), "#a0a8b0"), sph((0, 0, 0.7), (0.58, 0.58, 0.3), "#c8d0d8")]
    return thing("thimble", "Thimble", C4, p, 0.03, hexc("#b8c0c8"), buoyancy=-0.3, lay=0)
def key():
    p = [P("torus", (-1.0, 0, 0), (0.5, 0.5, 0.4), "#d8b04a", r=(0, 0, 0)), rod_x(0.3, 0.9, 0.08, "#c8a03a"), P("cube", (1.0, 0, -0.12), (0.06, 0.04, 0.12), "#c8a03a"), P("cube", (0.75, 0, -0.12), (0.06, 0.04, 0.12), "#c8a03a")]
    return thing("key", "Key", C4, p, 0.03, hexc("#d8b04a"), buoyancy=-0.5, count=(2, 6, 2))
def icecube():
    p = [P("cube", (0, 0, 0), (0.8, 0.8, 0.8), "#bfe8ff"), sph((0.2, 0.1, 0.2), (0.2, 0.2, 0.2), "#ffffff")]
    return thing("ice", "Ice cube", C4, p, 0.035, hexc("#bfe8ff"), buoyancy=0.5, bump=0.6, occlusion=0.3)

# ------------------------------------------------------------------ hardware & components
C5 = "Hardware & components"
def nut():
    p = [P("cylinder", (0, 0, 0), (0.9, 0.9, 0.4), "#a9b2bb"), P("cylinder", (0, 0, 0.02), (0.45, 0.45, 0.42), "#222")]
    return thing("nut", "Nut", C5, p, 0.03, hexc("#a9b2bb"), buoyancy=-0.5)
def washer():
    p = [P("torus", (0, 0, 0), (1, 1, 0.55), "#c0c8d0")]
    return thing("washer", "Washer", C5, p, 0.03, hexc("#c0c8d0"), buoyancy=-0.4)
def bolt():
    p = [rod_x(0, 1.0, 0.18, "#8a929c"), rod_x(-1.05, 0.2, 0.4, "#6a727c")] + [P("torus", (x, 0, 0), (0.19, 0.19, 0.09), "#767e88", r=(0, 90, 0)) for x in (0.1, 0.4, 0.7)]
    return thing("bolt", "Bolt", C5, p, 0.03, hexc("#8a929c"), buoyancy=-0.5)
def gear():
    p = [P("cylinder", (0, 0, 0), (0.9, 0.9, 0.2), "#e0a030"), P("cylinder", (0, 0, 0.02), (0.3, 0.3, 0.22), "#222")]
    for i in range(7):
        a = i * 360 / 7
        p.append(P("cube", (math.cos(math.radians(a)) * 1.0, math.sin(math.radians(a)) * 1.0, 0), (0.14, 0.14, 0.2), "#e0a030", r=(0, 0, a)))
    return thing("gear", "Gear", C5, p, 0.03, hexc("#e0a030"), buoyancy=-0.3)
def bearing():
    p = [P("opencylinder", (0, 0, 0), (1, 1, 0.3), "#b8c0c8"), P("opencylinder", (0, 0, 0), (0.55, 0.55, 0.3), "#98a0a8")] + [sph((0.78 * math.cos(i * 1.0472), 0.78 * math.sin(i * 1.0472), 0), (0.2, 0.2, 0.2), "#d8e0e8") for i in range(6)]
    return thing("bearing", "Bearing", C5, p, 0.03, hexc("#b8c0c8"), buoyancy=-0.6)
def spring():
    p = [P("torus", (0, 0, -0.75 + 0.3 * i), (0.7, 0.7, 0.22), "#9aa0aa", r=(8, 0, 0)) for i in range(6)]
    return thing("spring", "Spring", C5, p, 0.03, hexc("#9aa0aa"), buoyancy=-0.2, lay=0)
def resistor():
    p = [P("cylinder", (0, 0, 0), (0.4, 0.4, 0.7), "#d8c090", r=(0, 90, 0))] + [P("cylinder", (x, 0, 0), (0.42, 0.42, 0.06), c, r=(0, 90, 0)) for x, c in ((-0.35, "#6a3a1a"), (-0.12, "#111"), (0.12, "#c8302a"), (0.42, "#d8b04a"))]
    p += [rod_x(1.35, 0.55, 0.04, "#b8c0c8"), rod_x(-1.35, 0.55, 0.04, "#b8c0c8")]
    return thing("resistor", "Resistor", C5, p, 0.03, hexc("#d8c090"), buoyancy=-0.1, count=(2, 6, 2))
def capacitor():
    p = [P("cylinder", (0, 0, 0), (0.5, 0.5, 0.8), "#2060b0"), P("cylinder", (0, 0, 0.8), (0.48, 0.48, 0.05), "#c0c8d0"), P("cube", (0.5, 0, 0), (0.03, 0.14, 0.7), "#d0d0d0"),
         P("cylinder", (0.15, 0, -1.0), (0.04, 0.04, 0.4), "#b8c0c8"), P("cylinder", (-0.15, 0, -1.0), (0.04, 0.04, 0.4), "#b8c0c8")]
    return thing("capacitor", "Capacitor", C5, p, 0.03, hexc("#2060b0"), buoyancy=-0.1)
def chip():
    p = [P("cube", (0, 0, 0), (0.9, 0.5, 0.12), "#222"), sph((-0.7, 0.3, 0.13), (0.08, 0.08, 0.03), "#ddd")]
    for x in (-0.5, 0.0, 0.5):
        p += [P("cube", (x, 0.58, -0.06), (0.07, 0.1, 0.04), "#b8c0c8"), P("cube", (x, -0.58, -0.06), (0.07, 0.1, 0.04), "#b8c0c8")]
    return thing("chip", "IC chip", C5, p, 0.035, hexc("#222222"), buoyancy=0.1)
def led():
    p = [sph((0, 0, 0.1), (0.45, 0.45, 0.55), "#ff3030"), P("cylinder", (0, 0, -0.45), (0.5, 0.5, 0.1), "#d8a0a0"), P("cylinder", (0.12, 0, -1.0), (0.03, 0.03, 0.5), "#b8c0c8"), P("cylinder", (-0.12, 0, -1.0), (0.03, 0.03, 0.5), "#b8c0c8")]
    return thing("led", "LED", C5, p, 0.03, hexc("#ff3030"), buoyancy=-0.1, stain=0.12)
def battery():
    p = [rod_x(0, 1.1, 0.4, "#202020"), rod_x(0.2, 0.55, 0.41, "#e07a1c"), rod_x(1.2, 0.08, 0.15, "#c0c8d0")]
    return thing("battery", "Battery", C5, p, 0.03, hexc("#e07a1c"), buoyancy=-0.3, count=(2, 6, 2))
def screw():
    p = [rod_x(0, 0.9, 0.15, "#c8a860"), rod_x(-0.95, 0.12, 0.42, "#b89850"), P("cube", (-1.08, 0, 0), (0.02, 0.4, 0.04), "#3a3a3a", r=(0, 0, 0)), P("cone", (1.1, 0, 0), (0.15, 0.15, 0.3), "#b89850", r=(0, 90, 0))]
    p += [P("torus", (x, 0, 0), (0.16, 0.16, 0.08), "#a88840", r=(0, 90, 0)) for x in (0.2, 0.5, 0.8)]
    return thing("screw", "Screw", C5, p, 0.03, hexc("#c8a860"), buoyancy=-0.5)

# ------------------------------------------------------------------ nature
C6 = "Nature"
def leaf():
    p = [sph((0, 0, 0), (1.2, 0.6, 0.05), "#4fa83a"), rod_x(0, 1.15, 0.04, "#8ad46a", z=0.04), rod_x(-1.35, 0.25, 0.04, "#6a8a3a")]
    return thing("leaf", "Leaf", C6, p, 0.04, hexc("#4fa83a"), buoyancy=0.6, drag=1.4, count=(3, 10, 3))
def flower():
    p = [sph((0, 0, 0.05), (0.25, 0.25, 0.15), "#f2c230")] + [sph((0.6 * math.cos(math.radians(a)), 0.6 * math.sin(math.radians(a)), 0), (0.4, 0.18, 0.05), "#f27a9a", r=(0, 0, a)) for a in range(0, 360, 60)]
    return thing("flower", "Blossom", C6, p, 0.04, hexc("#f27a9a"), buoyancy=0.7, drag=1.4)
def mushroom():
    p = [sph((0, 0, 0.5), (0.9, 0.9, 0.45), "#c8302a"), P("cylinder", (0, 0, -0.1), (0.28, 0.28, 0.55), "#efe5d0")] + [sph((x, y, 0.88), (0.12, 0.12, 0.05), "#f8f4ec") for x, y in ((0.3, 0.2), (-0.3, 0.3), (0.0, -0.4))]
    return thing("mushroom", "Toadstool", C6, p, 0.035, hexc("#c8302a"), buoyancy=-0.1, lay=0)
def acorn():
    p = [sph((0, 0, -0.1), (0.55, 0.55, 0.8), "#b8863a"), sph((0, 0, 0.5), (0.62, 0.62, 0.35), "#6a4a28"), P("cylinder", (0, 0, 0.9), (0.06, 0.06, 0.18), "#5a3a20")]
    return thing("acorn", "Acorn", C6, p, 0.03, hexc("#b8863a"), buoyancy=0.0)
def shell():
    p = [sph((0, 0, 0), (0.9, 0.9, 0.3), "#f2d8c8")] + [P("cylinder", (0.4 * math.cos(math.radians(a)), 0.4 * math.sin(math.radians(a)), 0.22), (0.05, 0.05, 0.5), "#e0b8a0", r=(0, 90, a)) for a in (0, 40, -40, 80, -80)]
    return thing("shell", "Seashell", C6, p, 0.035, hexc("#f2d8c8"), buoyancy=-0.1)
def pebble():
    p = [sph((0, 0, 0), (0.9, 0.7, 0.5), "#7a7770"), sph((0.5, 0.3, 0.2), (0.4, 0.35, 0.3), "#8a8780")]
    return thing("pebble", "Pebble", C6, p, 0.03, hexc("#7a7770"), buoyancy=-0.8)
def feather():
    p = [sph((0, 0, 0), (1.1, 0.28, 0.02), "#f2eee6"), rod_x(0, 1.3, 0.03, "#e8e4dc", z=0.02)]
    return thing("feather", "Feather", C6, p, 0.045, hexc("#f2eee6"), buoyancy=1.0, drag=1.6, count=(3, 8, 3))
def raspberry():
    ps = [sph((0, 0, 0.1), (0.5, 0.5, 0.5), "#b8143a")] + [sph((0.5 * math.cos(a), 0.5 * math.sin(a), 0.0), (0.35, 0.35, 0.35), "#c81c46") for a in [i * 1.0472 for i in range(6)]] + [sph((0, 0, 0.55), (0.3, 0.3, 0.2), "#d82a54")]
    return thing("raspberry", "Raspberry", C6, ps, 0.03, hexc("#b8143a"), buoyancy=0.1, stain=0.15)
def gem():
    p = [P("cone", (0, 0, 0.25), (0.9, 0.9, 0.5), "#7fe0ff"), P("cone", (0, 0, -0.2), (0.9, 0.9, 0.45), "#5ac8f0", r=(180, 0, 0))]
    return thing("gem", "Gem", C6, p, 0.03, hexc("#7fe0ff"), buoyancy=-0.6, stain=0.1)
def bone():
    p = [rod_x(0, 1.0, 0.14, "#efe6cf")] + [sph((sx * 1.05, sy * 0.15, 0), (0.22, 0.22, 0.22), "#efe6cf") for sx in (1, -1) for sy in (1, -1)]
    return thing("bone", "Bone", C6, p, 0.035, hexc("#efe6cf"), buoyancy=-0.2, count=(2, 6, 2))
def twig():
    p = [rod_x(0, 1.4, 0.06, "#6a4a28"), P("cylinder", (0.2, 0.2, 0), (0.04, 0.04, 0.5), "#6a4a28", r=(0, 0, -40) if False else (0, 90, 40)), sph((0.7, 0.55, 0), (0.28, 0.12, 0.03), "#4fa83a"), sph((1.25, 0, 0.02), (0.25, 0.1, 0.03), "#5fb84a")]
    return thing("twig", "Twig", C6, p, 0.04, hexc("#6a4a28"), buoyancy=0.7, drag=1.3)

CATALOG = [newt, axolotl, lambda: frog("frog", "Frog", "#4f9d2d", "#8acd5a", "#e8e04a", 0.045),
           lambda: frog("treefrog", "Tree frog", "#7fe34a", "#d8f09a", "#d8301a", 0.032, 0.0052), tadpole, lizard, snake, eel, turtle, croc,
           lambda: fish("goldfish", "Goldfish", "#ff8a1c", "#ffb04a", 0.04),
           lambda: fish("koi", "Koi", "#f4f0e8", "#f0d8c0", 0.045, [sph((0.1, 0, 0.3), (0.35, 0.3, 0.2), "#e8402a")]),
           beetle, ladybug, ant, bee, butterfly, dragonfly, spider, crab, scorpion, snail, caterpillar, grasshopper,
           duckling, penguin, bat, hummingbird, mouse, hedgehog, bunny, shark, jellyfish, starfish, octopus, whale,
           button, coin, dice, marble, ring, bottlecap, pencil, lego, domino, thimble, key, icecube,
           nut, washer, bolt, gear, bearing, spring, resistor, capacitor, chip, led, battery, screw,
           leaf, flower, mushroom, acorn, shell, pebble, feather, raspberry, gem, bone, twig]
# the 12th nature slot: a snowflake, three crossing rods
def snow():
    p = [P("cylinder", (0, 0, 0), (0.04, 0.04, 1.0), "#dff4ff", r=(0, 90, a)) for a in (0, 60, 120)] + [sph((0, 0, 0), (0.12, 0.12, 0.05), "#ffffff")]
    return thing("snow", "Snowflake", C6, p, 0.04, hexc("#dff4ff"), buoyancy=0.9, drag=1.5, occlusion=0.2)
CATALOG.append(snow)

def kitchen():
    path = os.path.join(HERE, "herbs_kitchen.json")
    j = json.load(open(path))
    hs = j["herbs"]
    for h in hs: h["cat"] = "Kitchen herbs & spices"
    return j.get("_doc"), hs

if __name__ == "__main__":
    doc, ks = kitchen()
    items = [f() for f in CATALOG]
    extra = []                                   # sample packs: herbs_pack_*.json next to this script (OBJ models, see models/)
    for fn in sorted(os.listdir(HERE)):
        if fn.startswith("herbs_pack_") and fn.endswith(".json"): extra += json.load(open(os.path.join(HERE, fn)))["herbs"]
    allh = ks + items + extra
    cats = {}
    for h in allh: cats[h.get("cat")] = cats.get(h.get("cat"), 0) + 1
    ids = [h["id"] for h in allh]
    assert len(ids) == len(set(ids)), [i for i in ids if ids.count(i) > 1]
    # 12 items per page: pad check
    for c, n in cats.items(): assert n == 12, (c, n)
    DOC = ["The shelf shows 12 items per page; any number of pages. The first object list found in this file is used (keys tried: herbs, objects, spices, items, rack, list, shelf).",
           "Each item: id, label, cat, size (world radius), color, behave (float|swim|skate|hop|fly), speed (uv/frame), beat (animation rate), alt (fly height in radii), hop, wander, buoyancy, drag, tumble, bump, occlusion, stain,",
           "count {pinch, shake, pour}, shape+squash (single primitive) OR parts [...] (articulated composite, see below), model (an OBJ for jit.gl.model instead of primitives), fxkey, fx.",
           "part: {s: sphere|cube|cylinder|opencylinder|cone|torus|plane|circle, o:[x,y,z] hinge, k:[sx,sy,sz] radii, c: '#rrggbb', r:[rx,ry,rz] deg, arm:[x,y,z] hinge->centre,",
           "       osc: {a:[x,y,z], amp deg, f, ph} swing about the hinge, wave: {ax:'y'|'z', amp, k, f, ph} travelling body wave}. Units are the item radius; local +x is forward, +z up.",
           "melting (the rack's 'melt' switch): every item dissolves when it touches the liquid unless melt:false; meltsec multiplies the time to melt; meltsub 0..3 picks the substance it dissolves into (default: by item id).",
           "fx: see the keyed-effects note (fxkey, fx:false, fx:{mix,sharp,visc,shear,yield,swirl,radial,heat,aniso,react,rmul,angle})."]
    out = {"_doc": DOC, "herbs": allh}
    json.dump(out, open(OUT, "w"), indent=0, separators=(",", ":"))
    print(len(allh), "items,", len(cats), "pages:", cats, "->", OUT, os.path.getsize(OUT), "bytes")
