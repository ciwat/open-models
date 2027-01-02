#!/usr/bin/env python3
"""Write the two maps of psx_hulk.maxpat, the city and the larger testing ground: python tools/make_hulk_scene.py
An ordinary scene file with a "ruin" entry (docs/ruin.md). Its first 16 notes are the body of the creature, in the order psx.hulk.js expects;
the rest are what can be wrecked. "hulk" holds what the creature needs to know of the map. docs/hulk.md describes it."""
import json, os
import numpy as np
from scene_kit import *

def note(n, material, x, y, z, w, h, turn=0, **more):
    while n in [m['note'] for m in N]: n += 1
    return dict(note=n, material=material, pos=[x, y, z], width=round(w, 3), height=h, turn=turn, floor=0., **more)
rng = np.random.default_rng(11); H = 60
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
def house(kind, x, z, size, turn, w, d):
    I.append(obj(C + 'building-' + kind, x, .14, z, size, turn)); blocks.append([x - w/2, z - d/2, x + w/2, z + d/2])
def wreck(n, name, material, x, y, z, w, h, d=0., turn=0, scale=3., links=(), big=3., **more):
    N.append(note(n, material, x, y, z, w, h, turn, name=name, depth=d, scale=scale, tough=1.5, big=big, loud=1.5, repair=0, stays=1, **more)); i = len(N) - 1
    if links: N[i]['links'] = [i + k for k in links]
    return i
def tower(n, name, x, z, turn, mats, w=6.5, d=5.):
    y = .14
    for k, (m, h) in enumerate(mats): wreck(n + 3*k, '%s, floor %d' % (name, k + 1), m, x, y, z, w - .5*k, h, d - .5*k, turn, 4.4 - .6*k, (1,) if k < len(mats) - 1 else ()); y = round(y + h, 2)
f = lambda n: os.path.join(HERE, '..', 'editor', 'templates', n + '.json')
def fresh():
    """An empty map with the body in it."""
    I.clear(); L.clear(); blocks.clear(); del N[16:]
def finish(name, title, **hulk):
    s = json.load(open(f(name)))
    s['ruin'] = dict(title=title, hint='break the crystals, then the chest', action='pull', surface='asphalt', chunks='same', notes=N,
        p=dict(load=.34, brittle=.2, repair=.1, tuning=.2, scale=.5, unreal=.1, coupling=.15, debris=.4, street=.6, tremor=.05, size=.62, crumble=.5),
        hulk=dict(hulk, blocks=[[round(float(v), 2) for v in b] for b in blocks]))
    with open(f(name), 'w') as h: json.dump(s, h, indent=1)

assert len(N) == 16

# ==================== the city ====================
# --- three by three blocks, a square in the middle; streets run along x and z = -51, -17, 17, 51 ---
H = 60; kerb = (.52, .52, .5); dark = (.2, .2, .22); paint = (.74, .72, .62)
for bx in (-34, 0, 34):
    for bz in (-34, 0, 34): I.append(sh('box', bx, 0, bz, (20, .14, 20), kerb if (bx, bz) != (0, 0) else (.58, .55, .48)))
for s in (-51, -17, 17, 51):
    for k in np.arange(-48, 49, 6.):
        if abs(abs(k) - 17) > 6: I += [sh('box', s, 0, k, (.22, .03, 2.4), paint), sh('box', k, 0, s, (2.4, .03, .22), paint)]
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
tower(25, 'exchange', -28.5, 0, 90, [('slab', 4.6), ('glass', 4.4), ('slab', 3.4)], 8); tower(27, 'clinic', 28.5, 0, 90, [('slab', 4.2), ('slab', 3.6), ('glass', 4.)], 8)
tower(36, 'archive', 0, -28.5, 0, [('slab', 4.6), ('glass', 5.)], 8.5); tower(37, 'hotel', 0, 28.5, 0, [('glass', 4.2), ('slab', 4.4)], 8.5)
wreck(47, 'water tower legs', 'rebar', 0, .14, 0, 3., 5.6, scale=4, links=(1,), rods=10); wreck(50, 'water tank', 'timber', 0, 5.74, 0, 3.6, 3.2, scale=3.4, rods=14)
wreck(53, 'billboard', 'sheet', -26, .14, 26.5, 5.5, 4.6, 0, 45, 3); wreck(56, 'greenhouse', 'glass', 26.5, .14, 26, 5, 3.4, 3.6, -45, 3)
wreck(33, 'mast', 'rebar', 26.5, .14, -26, 1.2, 9., scale=5, rods=7); wreck(35, 'chimney', 'slab', -26.5, .14, -26, 2.2, 8.5, 2.2, 0, 5)
assert len(N) == 32 and len({n['note'] for n in N}) == 32, (len(N), len({n['note'] for n in N}))

cars = [[x, z, t] for x, z, t in ((-20.6, -8, 0), (-13.6, 9, 180), (13.5, -6, 0), (20.5, 9, 180), (-6, 20.5, 90), (8, 13.6, 270), (6, -20.5, 90), (-9, -13.5, 270), (-20.5, 33, 0), (20.5, -35, 180), (36, 20.6, 90), (-36, -20.6, 270))]
look_ = look((.53, .56, .5), (.2, .27, .31), (22, 96), (.42, .45, .44), (.62, .52, .36), 32, 140)
look_['effects'] = {}
scene('hulk-city', floor(H, (.3, .3, .32), 'plain', 6, color2=(.27, .27, .3)), look_, I, L, spawn=(17, 47, 0), bounds=[-56, -56, 56, 56], max_edge=6, orbit=(50, 24, 5), walk=dict(movespeed=4.2, sprintmult=2.2))
finish('hulk-city', 'Colossus', start=[17, -14, 0], streets=[-51, -17, 17, 51], cars=cars, edge=56, next='hulk-ground', zones=dict(town=[17, 47, 0, 17, -14], park=[8, 10, 45, -8, -10]))

# ==================== the testing ground: 240 m across, four times the city ====================
# North: a town of 7 by 4 blocks. South-west: the yard, open and flat, with a line every 10 m and one wall of each material. South-east: the works. Between them a park.
fresh(); S = [-119, -85, -51, -17, 17, 51, 85, 119]; B = [-102, -68, -34, 0, 34, 68, 102]; H = 128
slab_ = lambda x, z, c=kerb, w=20., d=20.: I.append(sh('box', x, 0, z, (w, .14, d), c))
for bz in B[:4]:
    for bx in B: slab_(bx, bz)
for bz in B[4:]:
    slab_(0, bz, (.34, .42, .28))
    for bx in B[4:]: slab_(bx, bz, (.44, .42, .4))
for s in S:                                                         # lane marks: streets along z in the north and east, along x everywhere but in the yard
    for k in np.arange(-116, 117, 8.):
        if min(abs(k - q) for q in S) < 5: continue
        if s >= -17 or k < 20: I.append(sh('box', s, 0, k, (.24, .03, 2.8), paint))
        if s <= 17 or k > -20: I.append(sh('box', k, 0, s, (2.8, .03, .24), paint))
towers = {(-68, -34): 'bank', (0, -34): 'library', (68, -34): 'school', (-34, -68): 'theatre', (34, -68): 'hospital', (0, -102): 'station', (-102, -68): 'depot', (102, -68): 'court', (-34, 0): 'market', (68, 0): 'museum'}
kinds = iter('acegbdfh'*20)
for bz in B[:4]:
    for bx in B:
        if (bx, bz) in towers or (bx, bz) == (0, 0): continue
        t = 0 if (bx + bz)/34 % 2 else 180; zs = -5 if t == 180 else 5
        for dx in (-4.9, 4.9): house(next(kinds), bx + dx, bz - zs, 4.4, t, 8.8, 8.8)
        w, h = rng.uniform(13, 18), rng.uniform(5, 15); I.append(sh('box', bx, .14, bz + zs, (w, h, 7), tuple(np.array((.4, .4, .41))*rng.uniform(.75, 1.15)))); blocks.append([bx - w/2, bz + zs - 3.5, bx + w/2, bz + zs + 3.5])
for a in np.linspace(0, 2*np.pi, 49)[:-1]:                          # the rim
    x, z = np.sin(a), np.cos(a); r = 139/max(abs(x), abs(z)) + rng.uniform(0, 12); I.append(sh('box', r*x, 0, r*z, (rng.uniform(10, 18), rng.uniform(10, 46), rng.uniform(10, 16)), tuple(np.array((.36, .38, .4))*rng.uniform(.75, 1.15)), float(np.degrees(a))))
for x in (-68, 0, 68):
    for z in (-85, -51, -17): I.append(obj(C + 'streetlight', x + 9.3, .14, z - 7.6, 4.4, 0)); L.append(lamp(x + 9.3, 5, z - 6, (1., .72, .42), 14))
for x, z in ((-9, 26), (9, 60), (-9, 94), (26, 42), (60, 76), (94, 42)): I.append(obj(C + 'streetlight', x, .14, z, 4.4, 90)); L.append(lamp(x, 5, z, (1., .72, .42), 14))
for x, z in ((-7, 41), (7, 27), (-6, 75), (6, 109), (7, 73), (-7, 96)): I.append(obj(C + 'bush', x, .14, z, 3.4, float(rng.uniform(0, 360))))
# the yard: x -116 to -24, z 24 to 116. A line every 10 m, a broad one in the middle, and a post with a band for every metre, 12 m high
for k in range(-110, -29, 10): I.append(sh('box', k, 0, 70, (.5 if k == -70 else .16, .03, 92), (.8, .78, .7)))
for k in range(30, 111, 10): I.append(sh('box', -70, 0, k, (92, .03, .5 if k == 70 else .16), (.8, .78, .7)))
for m in range(12): I.append(sh('box', -70, m, 113, (.5, 1, .5), (.85, .25, .15) if m % 2 else (.9, .88, .82)))
def tall(n, name, x, z, turn, mats, w, d): tower(n, name, x, z, turn, mats, w, d)
for i, (m, d) in enumerate((('slab', 1.2), ('glass', .2), ('rebar', 0), ('timber', 0), ('cable', 0), ('sheet', 0), ('crystal', 0))):
    wreck(30 + 3*i, 'test wall, ' + dict(slab='concrete', sheet='cloth').get(m, m), m, -106 + 12*i, .02, 34, 4. if m != 'crystal' else 2.2, 4., d, 0, 3.4, **({} if m not in ('rebar', 'timber', 'cable') else dict(rods=16)))
# towers of the town: the landmark has five floors, and all of them come down with the first
tall(24, 'landmark', 0, 0, 0, [('slab', 4.6), ('slab', 4.), ('glass', 4.), ('glass', 3.6), ('slab', 3.)], 9, 7)
mixes = [[('slab', 4.6), ('glass', 4.6)], [('slab', 4.2), ('slab', 4.), ('glass', 3.6)], [('glass', 4.2), ('slab', 4.4)]]
for i, ((x, z), name) in enumerate(towers.items()): tall(26 + 2*i, name, x, z, 0 if i % 2 else 90, mixes[(0, 2, 0, 1, 0, 2, 0, 2, 0, 1)[i]], 9., 6.5)
# the works
for i, (x, z) in enumerate(((34, 34), (102, 34), (68, 102))): wreck(33 + i, 'chimney %d' % (i + 1), 'slab', x, .14, z, 2.6, 11.5, 2.6, 0, 5.4)
wreck(47, 'water tower legs', 'rebar', 68, .14, 68, 3.2, 6., scale=4, links=(1,), rods=10); wreck(50, 'water tank', 'timber', 68, 6.14, 68, 4., 3.6, scale=3.4, rods=14)
wreck(31, 'mast', 'rebar', 102, .14, 102, 1.3, 11., scale=5, rods=7); wreck(56, 'greenhouse', 'glass', 34, .14, 102, 7, 3.8, 5, 0, 3.4); wreck(53, 'billboard', 'sheet', 68, .14, 34, 7, 5., 0, 0, 3.4)
assert len(N) <= 64 and len({n['note'] for n in N}) == len(N) and max(n['note'] for n in N) < 128, len(N)
for x, z, w in ((29, 72, 7), (102, 64, 8), (96, 74, 7)): I.append(sh('box', x, .14, z, (w, 4.5, 9), (.45, .4, .34))); blocks.append([x - w/2, z - 4.5, x + w/2, z + 4.5])
cars = [[x + 3.6*(1 if t in (90, 180) else -1)*(t % 180 == 0), z + 3.6*(1 if t == 90 else -1)*(t % 180 != 0), t] for x, z, t in
        ((-17, -60, 0), (17, -25, 180), (17, -95, 0), (51, -42, 180), (-51, -30, 0), (-85, -60, 180), (85, -20, 0), (-30, -17, 90), (40, -51, 270), (-60, -85, 90), (95, -51, 270), (30, 17, 90))]
cars += [[-44 + 4*(i % 4), 88 + 7*(i//4), 0] for i in range(8)] + [[42 + 4.5*(i % 3), 64 + 6*(i//3), 90*(i % 2)] for i in range(6)]      # a car park in the yard, a scrapyard in the works
look_ = look((.53, .56, .5), (.2, .27, .31), (34, 150), (.42, .45, .44), (.62, .52, .36), 32, 140); look_['effects'] = {}
scene('hulk-ground', floor(H, (.3, .3, .32), 'plain', 8, color2=(.27, .27, .3)), look_, I, L, spawn=(-17, 44, 0), bounds=[-122, -122, 122, 122], max_edge=9, orbit=(110, 50, 5), walk=dict(movespeed=4.6, sprintmult=2.6))
finish('hulk-ground', 'Testing ground', start=[-17, -8, 0], streets=S, cars=cars, edge=122, next='hulk-city',
       zones=dict(town=[17, 0, 0, 17, -45], yard=[-70, 105, 0, -70, 65], works=[51, 110, 0, 51, 70], park=[0, 62, 0, 17, 30]))
print(len(N) - 16, 'things to wreck,', len(cars), 'cars')
