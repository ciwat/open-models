#!/usr/bin/env python3
"""Write the city of psx_hulk.maxpat: python tools/make_hulk_scene.py
An ordinary scene file with a "ruin" entry (docs/ruin.md). Its first 16 notes are the body of the creature, in the order psx.hulk.js expects;
the rest are what can be wrecked. "hulk" holds what the creature needs to know of the map. docs/hulk.md describes it."""
import json, os
import numpy as np
from scene_kit import *

def note(n, material, x, y, z, w, h, turn=0, **more):
    while n in [m['note'] for m in N]: n += 1
    return dict(note=n, material=material, pos=[x, y, z], width=round(w, 3), height=h, turn=turn, floor=0., **more)
rng = np.random.default_rng(11)
I, L, N, blocks = [], [], [], []
# --- the body: thigh, shin (left, right), pelvis, chest, arm, fist (left, right), glass left, right, back, crystal left, right, crown ---
def part(n, name, material, w, h, d=0., scale=3., tough=2., big=3., **more): N.append(note(n, material, 0, 0, 0, w, h, part=1, name=name, depth=d, scale=scale, tough=tough, big=big, loud=1.7, repair=.1, **more))
for k, s in enumerate(('left', 'right')):
    part(28 + 5*k, s + ' thigh', 'rebar', 1., 2.5, scale=3, tough=2.2, rods=13); part(29 + 5*k, s + ' foot', 'slab', 1.35, 2.6, 1.6, scale=3.6, tough=2.4)
part(26, 'pelvis', 'slab', 2.7, 1.3, 1.7, scale=4, tough=3, soft=.7); part(24, 'chest', 'slab', 4.2, 2.9, 2.2, scale=4.5, tough=3.4, soft=.3)
for k, s in enumerate(('left', 'right')):
    part(38 + 5*k, s + ' arm', 'rebar', .8, 2.4, scale=2.6, tough=2, rods=11); part(39 + 5*k, s + ' fist', 'slab', 1.5, 2.9, 1.5, scale=3.4, tough=2.2)
part(60, 'left shoulder', 'glass', 2.3, 2.7, .16, scale=3, tough=1.4); part(62, 'right shoulder', 'glass', 2.3, 2.7, .16, scale=2.8, tough=1.4); part(58, 'back plate', 'glass', 3., 3.4, .18, scale=3.4, tough=1.4)
part(67, 'left crystal', 'crystal', 1.5, 2.9, scale=3, tough=6, big=2); part(70, 'right crystal', 'crystal', 1.5, 2.9, scale=2.8, tough=6, big=2); part(74, 'crown', 'crystal', 1.7, 2.8, scale=2.5, tough=6, big=2)
assert len(N) == 16

# --- three by three blocks, a square in the middle; streets run along x and z = -51, -17, 17, 51 ---
H = 60; kerb = (.52, .52, .5); dark = (.2, .2, .22); paint = (.74, .72, .62)
for bx in (-34, 0, 34):
    for bz in (-34, 0, 34): I.append(sh('box', bx, 0, bz, (20, .14, 20), kerb if (bx, bz) != (0, 0) else (.58, .55, .48)))
for s in (-51, -17, 17, 51):
    for k in np.arange(-48, 49, 6.):
        if abs(abs(k) - 17) > 6: I += [sh('box', s, 0, k, (.22, .03, 2.4), paint), sh('box', k, 0, s, (2.4, .03, .22), paint)]
def house(kind, x, z, size, turn, w, d):
    I.append(obj(C + 'building-' + kind, x, .14, z, size, turn)); blocks.append([x - w/2, z - d/2, x + w/2, z + d/2])
# solid buildings fill the corners; the ones on the cross are left for the creature
for bx, bz, kinds in ((-34, -34, 'ac'), (34, -34, 'eg'), (-34, 34, 'bd'), (34, 34, 'fh')):
    sx, sz = np.sign(bx), np.sign(bz)
    house(kinds[0], bx - 4.6, bz + 3*sz, 4.4, 0 if sz < 0 else 180, 8.8, 8.8); house(kinds[1], bx + 4.6, bz + 3*sz, 4.4, 0 if sz < 0 else 180, 8.8, 8.8)
for s in (-1, 1): house('ae'[s > 0], s*40, 4.8, 4.2, -90*s, 8.4, 8.4); house('gc'[s > 0], s*40, -4.8, 4.2, -90*s, 8.4, 8.4); house('db'[s > 0], 4.8, s*40, 4.2, 180 if s > 0 else 0, 8.4, 8.4); house('fh'[s > 0], -4.8, s*40, 4.2, 180 if s > 0 else 0, 8.4, 8.4)
for a in np.linspace(0, 2*np.pi, 29)[:-1]:                          # the rest of the city, out of reach
    r = 74 + rng.uniform(-4, 9); I.append(sh('box', r*np.sin(a), 0, r*np.cos(a), (rng.uniform(8, 15), rng.uniform(13, 40), rng.uniform(8, 13)), tuple(np.array((.36, .38, .4))*rng.uniform(.75, 1.15)), float(np.degrees(a))))
for x, z, t in ((-24, -24, 45), (24, -24, -45), (-24, 24, 135), (24, 24, -135), (-9, 9, 135), (9, -9, -45)): I.append(obj(C + 'streetlight', x, .14, z, 4.4, t)); L.append(lamp(x*.94, 5, z*.94, (1., .72, .42), 13))
for x, z in ((-8, -8), (8, 8), (-44, 25), (44, -25)): I.append(obj(C + 'bush', x, .14, z, 3, 20))
for x, z, t in ((-25, 29, 20), (26, -29, 80)): I.append(obj(C + 'dumpster', x, .14, z, 3, t))

# --- what can be wrecked: notes 16 to 31 ---
def wreck(n, name, material, x, y, z, w, h, d=0., turn=0, scale=3., links=(), big=3., **more):
    N.append(note(n, material, x, y, z, w, h, turn, name=name, depth=d, scale=scale, tough=1.5, big=big, loud=1.5, repair=0, stays=1, **more)); i = len(N) - 1
    if links: N[i]['links'] = [i + k for k in links]
    return i
def tower(n, name, x, z, turn, mats, w=6.5, d=5.):
    y = .14
    for k, (m, h) in enumerate(mats): wreck(n + 3*k, '%s, floor %d' % (name, k + 1), m, x, y, z, w - .5*k, h, d - .5*k, turn, 4.4 - .6*k, (1,) if k < len(mats) - 1 else ()); y = round(y + h, 2)
tower(25, 'exchange', -28.5, 0, 90, [('slab', 4.6), ('glass', 4.4), ('slab', 3.4)], 8); tower(27, 'clinic', 28.5, 0, 90, [('slab', 4.2), ('slab', 3.6), ('glass', 4.)], 8)
tower(36, 'archive', 0, -28.5, 0, [('slab', 4.6), ('glass', 5.)], 8.5); tower(37, 'hotel', 0, 28.5, 0, [('glass', 4.2), ('slab', 4.4)], 8.5)
wreck(47, 'water tower legs', 'rebar', 0, .14, 0, 3., 5.6, scale=4, links=(1,), rods=10); wreck(50, 'water tank', 'timber', 0, 5.74, 0, 3.6, 3.2, scale=3.4, rods=14)
wreck(53, 'billboard', 'sheet', -26, .14, 26.5, 5.5, 4.6, 0, 45, 3); wreck(56, 'greenhouse', 'glass', 26.5, .14, 26, 5, 3.4, 3.6, -45, 3)
wreck(33, 'mast', 'rebar', 26.5, .14, -26, 1.2, 9., scale=5, rods=7); wreck(35, 'chimney', 'slab', -26.5, .14, -26, 2.2, 8.5, 2.2, 0, 5)
assert len(N) == 32 and len({n['note'] for n in N}) == 32, (len(N), len({n['note'] for n in N}))

cars = [[x, z, t] for x, z, t in ((-20.6, -8, 0), (-13.6, 9, 180), (13.5, -6, 0), (20.5, 9, 180), (-6, 20.5, 90), (8, 13.6, 270), (6, -20.5, 90), (-9, -13.5, 270), (-20.5, 33, 0), (20.5, -35, 180), (36, 20.6, 90), (-36, -20.6, 270))]
look_ = look((.53, .56, .5), (.2, .27, .31), (22, 96), (.42, .45, .44), (.62, .52, .36), 32, 140)
look_['effects'] = {}
f = lambda n: os.path.join(HERE, '..', 'editor', 'templates', n + '.json')
scene('hulk-city', floor(H, (.3, .3, .32), 'plain', 6, color2=(.27, .27, .3)), look_, I, L, spawn=(17, 47, 0), bounds=[-56, -56, 56, 56], max_edge=6, orbit=(50, 24, 5), walk=dict(movespeed=4.2, sprintmult=2.2))
s = json.load(open(f('hulk-city')))
s['ruin'] = dict(title='Colossus', hint='break the crystals, then the chest', action='pull', surface='asphalt', chunks='same', notes=N,
    p=dict(load=.34, brittle=.2, repair=.1, tuning=.2, scale=.5, unreal=.1, coupling=.15, debris=.4, street=.6, tremor=.05, size=.62, crumble=.5),
    hulk=dict(start=[17, -14, 0], blocks=[[round(float(v), 2) for v in b] for b in blocks], streets=[-51, -17, 17, 51], cars=cars, edge=56))
with open(f('hulk-city'), 'w') as h: json.dump(s, h, indent=1)
