#!/usr/bin/env python3
"""Contact sheet of the catalog: each recipe drawn as a shaded point cloud (static pose, no oscillation). usage: preview.py herbs.json out_prefix"""
import json, sys, math
import numpy as np
from PIL import Image, ImageDraw, ImageFont
j = json.load(open(sys.argv[1])); H = j["herbs"]; pre = sys.argv[2]
rng = np.random.default_rng(1)
def hexc(c, d):
    if c is None: return d
    if isinstance(c, str): return [int(c[i:i+2], 16)/255 for i in (1,3,5)]
    return c
def unit(shape, n=260):
    u = rng.random(n); v = rng.random(n)
    if shape == "sphere":
        z = 2*u-1; a = 2*math.pi*v; r = np.sqrt(1-z*z); return np.stack([r*np.cos(a), r*np.sin(a), z], 1)
    if shape in ("cylinder", "opencylinder"):
        a = 2*math.pi*v; side = rng.random(n) < 0.75
        r = np.where(side, 1.0, np.sqrt(u)); z = np.where(side, 2*u-1, np.where(rng.random(n)<.5, 1, -1))
        return np.stack([r*np.cos(a), r*np.sin(a), z], 1)
    if shape in ("cube", "opencube"):
        p = rng.random((n,3))*2-1; ax = rng.integers(0,3,n); sg = rng.choice([-1,1], n)
        p[np.arange(n), ax] = sg; return p
    if shape == "torus":
        a = 2*math.pi*u; b = 2*math.pi*v; R, r = 0.75, 0.25
        return np.stack([(R+r*np.cos(b))*np.cos(a), (R+r*np.cos(b))*np.sin(a), r*np.sin(b)], 1)
    if shape == "cone":
        z = 2*u-1; r = (1-z)/2*np.sqrt(v); a = 2*math.pi*rng.random(n); return np.stack([r*np.cos(a), r*np.sin(a), z], 1)
    p = np.stack([rng.random(n)*2-1, rng.random(n)*2-1, np.zeros(n)], 1); return p
def Rz(a): c,s=math.cos(a),math.sin(a); return np.array([[c,-s,0],[s,c,0],[0,0,1]])
def Ry(a): c,s=math.cos(a),math.sin(a); return np.array([[c,0,s],[0,1,0],[-s,0,c]])
def Rx(a): c,s=math.cos(a),math.sin(a); return np.array([[1,0,0],[0,c,-s],[0,s,c]])
def euler(r): rx,ry,rz=[math.radians(v) for v in r]; return Rz(rz)@Ry(ry)@Rx(rx)
def cloud(h):
    pts=[]; cols=[]
    for q in h["parts"]:
        p = unit(q["s"]) * np.array(q["k"]); p = p @ euler(q.get("r",[0,0,0])).T
        p = p + np.array(q["o"]) + np.array(q.get("arm",[0,0,0]))
        pts.append(p); c = hexc(q.get("c"), h["color"]); cols.append(np.tile(np.array(c), (len(p),1)))
    return np.concatenate(pts), np.concatenate(cols)
def view(p, yaw, pitch):
    p = p @ Rz(math.radians(yaw)).T; p = p @ Rx(math.radians(-pitch)).T
    return p
CW, CH = 200, 170
def sheet(items, name):
    cols = 4; rows = math.ceil(len(items)/cols)
    img = Image.new("RGB", (cols*CW, rows*CH), (30,32,38)); d = ImageDraw.Draw(img)
    for n, h in enumerate(items):
        p, c = cloud(h); ext = np.abs(p).max()+1e-6; sc = 62/ext
        q = view(p, -35, 38)
        order = np.argsort(q[:,1]); q = q[order]; cc = c[order]
        cx = (n%cols)*CW + CW//2; cy = (n//cols)*CH + CH//2 + 4
        light = np.clip(0.55 + 0.45*(q[:,2]/ext*0.5+0.5), 0.3, 1.1)
        for (x,y,z),col,l in zip(q, cc, light):
            rgb = tuple(int(min(255, 255*v*l)) for v in col)
            d.ellipse([cx+x*sc-2.2, cy-z*sc-2.2, cx+x*sc+2.2, cy-z*sc+2.2], fill=rgb)
        d.text((cx-CW//2+6, cy-CH//2+4), f"{h['label']}  [{h.get('behave','float')}, {len(h['parts'])}p]", fill=(230,230,230))
    img.save(name)
pages = {}
for h in H: pages.setdefault(h.get("cat",""), []).append(h)
for i,(k,v) in enumerate(pages.items()):
    if k.startswith("Kitchen"): continue
    sheet(v, f"{pre}_{i}.png"); print(f"{pre}_{i}.png", k)
