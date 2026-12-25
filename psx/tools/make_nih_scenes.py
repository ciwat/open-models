#!/usr/bin/env python3
"""Write the templates that use NIH 3D models: python tools/make_nih_scenes.py
Get the models first with: python tools/fetch_nih.py"""
import numpy as np
from scene_kit import *
from scene_kit import lit as sh

X = 'museum/nih-'; polar = lambda a, r: (float(r*np.sin(a)), float(r*np.cos(a)))

# 1 --- inside an empty virus shell, daylight coming through the gaps
I, L = [obj(X + 'hpv-capsid', 0, -17, 0, 52, [0, 0, 0], detail='max', tint=[.66, .62, .6])], []
I += [sh('column', 0, 0, 0, (7, .35, 7), (.5, .46, .44)), sh('column', 0, .35, 0, (4.6, .35, 4.6), (.56, .52, .5))]
for r in (6.5, 8.6, 10.7):
    n = int(r*1.5)
    for i in range(n):
        a = (i + .5)*2*np.pi/n
        if abs(np.sin(a)) < .2: continue
        x, z = polar(a, r); I.append(obj(C + 'bench', x, 0, z, 4.6, float(np.degrees(a)) + 180))
for i in range(6):
    x, z = polar(i*np.pi/3 + .5, 12.6); I += [sh('column', x, 0, z, (.4, 2.2, .4), (.3, .27, .27)), sh('sphere', x, 2.2, z, (.4, .5, .4), (1., .8, .5), glow=1.3)]
    if i % 2 == 0: L.append(lamp(x, 3, z, (1., .72, .42), 9, True))
L += [lamp(-9, 14, -6, (1., .92, .8), 19), lamp(10, 10, 5, (.7, .78, 1.), 17), lamp(0, 4.5, 0, (1., .85, .65), 11)]
mv = carried(I, obj(X + 'polio-capsid', 0, 5, 0, 5, detail='high', tint=[3.2, 2.7, 2.2], glow=.18), speed=7, bob=.35, light=(1., .86, .66), reach=13)
scene('capsid-cathedral', dict(floor(17, (.42, .39, .4), tile=2)), look((.93, .85, .72), (.84, .82, .86), (22, 190), (.28, .26, .3), (.5, .44, .36), 55, 40, flicker=.6), I, L, mv,
      spawn=(0, 14, 0), bounds=[-14, -14, 14, 14.6], orbit=(12.5, 5.5, 6), seconds=110)

# 2 --- a hospital at night, one organ kept in each room
I, L = [], []; wall = (.66, .72, .68); organs = [('heart', 1.5, {}), ('brain', 1.3, dict(shell=True)), ('kidney', 1.2, dict(shell=True)), ('lungs', 1.8, {}), ('eye', 1.1, {}), ('liver', 1.5, dict(tint=[2.8, 1.5, 1.2])), ('bronchus', 1.5, {}), None]
for k in range(4):
    z0 = 20 - k*10
    for s in (-1, 1):
        I += [slab(s*3, 0, z0 - 3.3, .25, 3.2, 3.4, 'blank', 3.4, wall), slab(s*3, 0, z0 + 3.3, .25, 3.2, 3.4, 'blank', 3.4, wall), slab(s*3, 2.4, z0, .25, .8, 3.2, 'blank', 3.2, wall), slab(s*6, 0, z0 - 5, 6, 3.2, .2, 'blank', 3, wall), slab(s*9, 0, z0, .25, 3.2, 10, 'blank', 3.3, wall)]
        I.append(sh('box', s*2.86, .9, z0 - 3.3, (.06, .12, 3.4), (.34, .5, .46))); I.append(sh('box', s*2.86, .9, z0 + 3.3, (.06, .12, 3.4), (.34, .5, .46)))
        o = organs[k*2 + (s > 0)]; x = s*6.8; I.append(obj(F + 'bed-single-a', x, 0, z0, 1.05, -90*s)); I.append(sh('box', s*8.8, 1.1, z0 + 2.6, (.1, 1.5, 1.8), (.3, .4, .62), glow=.35))
        if o: I.append(obj(X + o[0], x, 1.35, z0, o[1], 40*k, detail='high' if o[0] in ('heart', 'brain', 'lungs') else 'low', glow=.22, **o[2])); L.append(lamp(x - s*.9, 2.6, z0 + .6, [(1., .55, .45), (1., .78, .55), (.6, .85, 1.)][(k + (s > 0)) % 3], 7.5))
        else: L.append(lamp(x, 2.4, z0, (.4, .5, .75), 6))
    on = k != 1; I.append(sh('box', 0, 3.12, z0, (.5, .08, 3.2), (.92, 1., .94) if on else (.3, .32, .32), glow=.8 if on else 0))
    if on: L.append(lamp(0, 2.7, z0, (.7, .85, .78), 7.5, k == 2))
I += [slab(0, 3.2, 5, 18.4, .2, 40, 'ceiling-tile', 2, (.85, .9, .86)), slab(0, 0, 25.1, 18.4, 3.2, .2, 'blank', 3, wall), slab(6, 0, -15, 6.2, 3.2, .2, 'blank', 3, wall), slab(-6, 0, -15, 6.2, 3.2, .2, 'blank', 3, wall)]
I += [obj(F + 'chair-stool', 2.3, 0, 13.6, 1), pic('column', 0, 2.7, -14.9, (.1, .1, .1), 'blank'), sh('box', 0, 0, -21, (7, .02, 12), (.1, .12, .12)), slab(0, 0, -27, 7, 3.4, .2, 'night-windows', 3.4, (.6, .7, .9), glow=.5), slab(-3.5, 0, -21, .2, 3.4, 12, 'blank', 3.4, wall), slab(3.5, 0, -21, .2, 3.4, 12, 'blank', 3.4, wall), slab(0, 3.4, -21, 7.2, .2, 12, 'ceiling-tile', 2, (.6, .65, .62))]
mv = carried(I, obj(X + 'heart', 0, .7, -22, 2, detail='high', glow=.35), speed=8, bob=.08, light=(1., .4, .32), reach=8)
scene('ward-at-night', dict(floor(20, (.42, .5, .47), 'checks', 1, color2=(.52, .58, .54)), bounds=[-9, -27, 9, 25]), look((.025, .04, .045), (0, 0, .01), (7, 48), (.2, .24, .24), (.03, .04, .05), flicker=.8), I, L, mv, spawn=(0, 23, 0),
      path=[[0, 1.8, 23, 0, 1.6, 10], [-.8, 1.7, 13, 5, 1.6, 9.5], [.8, 1.7, 4, -5, 1.6, -.5], [-.6, 1.7, -5, 4, 1.5, -10], [0, 1.7, -14, 0, 1.6, -22], [.6, 1.8, -8, -4, 1.5, -1], [-.6, 1.8, 3, 4, 1.5, 9], [.5, 1.8, 15, -5, 1.6, 20]], seconds=110, max_edge=2)

# 3 --- a forest of folded proteins in the fog
rng = np.random.default_rng(23)
g = dict(floor(80, (.3, .33, .27), 'plain', 3), shape='marsh', height=1.8, feature=26, seed=15, water=-.25, water_color=[.26, .32, .32], colors=dict(path=[.4, .38, .32]), pads=[], paths=[dict(points=[[0, 70], [5, 38], [-4, 12], [6, -14], [-2, -46], [4, -74]], width=4)])
L = [lamp(5, 5, 24, (.7, .95, .75), 14), lamp(-9, 5, -4, (1., .8, .6), 14), lamp(11, 5, -30, (.65, .8, 1.), 15)]; I = [obj(F + 'chair-stool', 3.2, .6, 14, 1)]
scene('protein-forest', g, look((.6, .66, .62), (.42, .5, .5), (9, 66), (.44, .47, .46), (.3, .3, .24), 50, 60, dither=1.2), I, L, spawn=(4, 44, 10), orbit=(24, 13, 5), seconds=130, walk=dict(maxslope=1.2),
      scatter=[dict(model=X + 'gfp', count=44, scale=[6, 12], slope=2, spacing=8.5, sink=.09, tint=[.62, .6, .56]), dict(model=X + 'pembrolizumab', count=20, scale=[13, 21], slope=2, spacing=10, sink=.06, tint=[1., .92, .85], seed=3)])

# 4 --- the gap between two nerve cells
rng = np.random.default_rng(41); I, L = [], []
for i in range(6):
    for j in range(6): I.append(pic('sphere', (i - 2.5)*15 + (j % 2)*5, 14.5 + 1.5*np.sin(i*2 + j), (j - 2.5)*15, (21, 9, 21), 'cells', (3, 2, 1), (.72, .62, .9), i*50 + j*20, glow=.06))
for i in range(13):
    x, z = polar(i*2.4, 6 + i*2.4); up = i % 2
    if i in (5, 6, 7): continue                                                                                             # room for the camera
    I.append(obj(X + 'neuron', x, 0 if up else 17, z, float(rng.uniform(13, 18)), [0 if up else 180, float(rng.uniform(0, 360)), 0], detail='high', tint=[3.2, 2.3, 3.4], glow=.1))
for i in range(75):
    x, z = polar(rng.uniform(0, 6.3), 34*rng.random()**.6); y = float(rng.uniform(1.5, 10)); k = float(rng.uniform(.12, .34)); I.append(sh('crystal', x, y, z, (k, k*1.6, k), (.6, .9, 1.) if i % 4 else (1., .7, .4), glow=1.2))
L += [lamp(-8, 5, -9, (.4, .75, 1.), 17, True), lamp(10, 6, -14, (.5, .5, 1.), 17), lamp(4, 5, 12, (1., .6, .4), 13, True)]
mv = carried(I, sh('sphere', 0, 6, 0, (1, 1, 1), (.75, .95, 1.), glow=1.7), 'orbit', 34, 13, 1.6, (.55, .85, 1.), 24)
scene('synapse', dict(floor(42, one), texture='reaction-diffusion', hills=2.4, tile=6, color=[.55, .45, .72]), look((.09, .05, .16), (.03, .01, .07), (8, 54), (.3, .25, .4), (.16, .12, .22), 80, flicker=.9), I, L, mv, spawn=(2, 25, 0), orbit=(21, 6, 6), seconds=110, walk=dict(jumpheight=3.5, gravity=4, movespeed=2.8))

# 5 --- down a windpipe, to where it branches
I, L = [], []; flesh = (.78, .42, .4); ring = (.9, .74, .68)
def pipe(x, z, yaw, length, d):
    I.append(sh('tube', x, -d*.16, z, (length, d, d), flesh, yaw + 90)); a = np.radians(yaw)
    for q in np.arange(-length/2 + 1, length/2, 2.4): I.append(sh('ring', x + q*np.sin(a), -d*.22, z + q*np.cos(a), (d*1.12, d*1.12, 2.4), ring, yaw))
pipe(0, 34, 0, 40, 9)
for s in (-1, 1): pipe(s*4.2, 8, s*162, 14, 5.4)
I += [pic('dome', 0, -.2, 12, (17, 13, 17), 'cells', (4, 2, 1), (.85, .5, .48)), pic('dome', 0, -.4, -22, (58, 44, 58), 'cells', (8, 3, 1), (.5, .3, .34))]
I = [t for t in I if not (t['model'] == 'shape/dome' and t['scale'][0] == 17)]
I += [sh('sphere', x, y, z, (.35,)*3, (1., .8, .6), glow=1.2) for x, y, z in ((-6, 5, -10), (8, 7, -16), (2, 4, -28), (-13, 9, -22), (14, 4, -30))]
for z in (48, 36, 24): L.append(lamp(0, 3.6, z, (1., .55, .42), 10, z == 36))
L += [lamp(-4.6, 2.6, 7, (1., .5, .4), 8), lamp(4.6, 2.6, 7, (1., .5, .4), 8), lamp(0, 9, -8, (1., .72, .6), 24), lamp(-12, 10, -30, (.6, .5, .9), 22)]
mv = carried(I, obj(X + 'lungs', 0, 1, -22, 21, detail='max', tint=[1.5, 1.2, 1.15], glow=.14), speed=0, bob=.5, light=(1., .6, .5), reach=18)
scene('airway', dict(floor(56, (.5, .25, .26), 'plain', 2.5), bounds=[-30, -51, 30, 54]), look((.13, .035, .045), (.05, .01, .02), (8, 66), (.32, .2, .21), (.1, .06, .06), flicker=.4, wobble=1.4), I, L, mv, spawn=(0, 51, 0),
      path=[[0, 3, 52, 0, 2.4, 40], [.8, 2.6, 36, 0, 2.6, 20], [0, 2.6, 19, -4, 2.4, 8], [-4, 2.2, 8.6, -6, 2.6, -4], [-9, 4, -4, -2, 8, -20], [-14, 9, -30, 2, 9, -20], [14, 8, -32, 0, 9, -20], [9, 4, -4, 4, 4, 6], [4, 2.2, 8.6, 1, 2.4, 20], [0, 2.6, 26, 0, 2.4, 44]], seconds=120)

# 6 --- antibodies crossing a grey plain, late in the year
rng = np.random.default_rng(7); I = []
for f, (cx, cy, cz, n, s, yaw) in enumerate(((0, 17, -14, 7, 3.6, 20), (-34, 25, -48, 6, 4.4, 20), (30, 22, -62, 5, 4, 20), (22, 30, 18, 4, 3.4, 20))):
    a = np.radians(yaw)
    for i in range(-n, n + 1):
        u, v = i*s*1.35, abs(i)*s*1.1; I.append(obj(X + 'antibody', cx + u*np.cos(a) - v*np.sin(a) + rng.normal()*.6, cy + rng.normal()*.7, cz - u*np.sin(a) - v*np.cos(a) + rng.normal()*.6, s, [float(rng.normal()*14) - 70, yaw + float(rng.normal()*12), float(rng.normal()*14)], detail='low', tint=[.62, .6, .62]))
I += [obj(X + 'antibody', 2.4, -.25, 12, 3.6, [78, 40, 20], detail='high', tint=[.9, .85, .85]), obj(C + 'bench', -2, 0, 17, 5, 150)]
for i in range(17): I += [sh('box', -30 + i*6, 0, 4 - i*1.4, (.16, 1.5, .16), (.24, .22, .21), float(rng.normal()*6)), sh('box', -27 + i*6, 1.05, 3.3 - i*1.4, (6.1, .07, .07), (.24, .22, .21), 13)]
scene('antibody-migration', dict(floor(120, (.52, .5, .46), 'plain', 4), hills=1.2), look((.64, .64, .66), (.44, .47, .54), (30, 150), (.44, .44, .47), (.34, .31, .28), 22, -50, dither=1.3), I, [lamp(0, 2.4, 14, (1., .84, .66), 8, strength=.6)], spawn=(-1, 30, -6), orbit=(38, 8, 9), seconds=140, walk=dict(movespeed=3.4))

# 7 --- a library of specimens, one to a case
I, L = room(17, 48, 6.5, 'wallpaper', 'concrete', 3, (.42, .44, .5), 4), []
names = [('heart', {}), ('caffeine', dict(turn=[-90, 0, 0])), ('brain', dict(shell=True)), ('antibody', {}), ('lungs', {}), ('gfp', {}), ('eye', {}), ('polio-capsid', dict(tint=[2.6, 2.6, 3.])), ('kidney', dict(shell=True)), ('neuron', dict(tint=[3., 2.4, 3.])), ('liver', dict(tint=[2.8, 1.5, 1.2])), ('hpv-capsid', {}), ('bronchus', {}), ('pembrolizumab', {})]
for i, (m, more) in enumerate(names):
    s = -1 if i % 2 else 1; x, z = s*4.6, 18 - (i//2)*6.1; low = m in ('caffeine', 'antibody', 'kidney', 'liver', 'bronchus', 'eye'); turn = more.pop('turn', [0, i*40, 0])
    I += [sh('box', x, 0, z, (2.6, .95, 2.6), (.24, .15, .1)), sh('box', x, 3.6, z, (2.6, .12, 2.6), (.24, .15, .1)), sh('box', x, 3.5, z, (1.5, .08, 1.5), (1., .93, .78), glow=.9), obj(X + m, x, 1.1, z, 2.05, turn, detail='low' if low else 'high', glow=.08, **more)]
    I += [sh('box', x + a*1.25, .95, z + b*1.25, (.09, 2.65, .09), (.5, .4, .24)) for a in (-1, 1) for b in (-1, 1)]; L.append(lamp(x - s*.5, 3.1, z + .4, [(1., .84, .6), (.75, .88, 1.)][(i//2) % 2], 5.2, i == 9))
I += [obj(F + 'table-medium-long', 0, 0, -20.6, 1), obj(F + 'lamp-table', .9, 1, -20.6, .8), obj(F + 'chair-b', 0, 0, -21.8, 1, 0)]; L.append(lamp(.8, 1.9, -20.2, (1., .74, .42), 6))
scene('specimen-library', dict(floor(24, (.22, .13, .1), 'checks', 1.5, color2=(.13, .09, .08)), bounds=[-8.5, -24, 8.5, 24]), look((.03, .03, .045), (0, 0, 0), (9, 52), (.2, .19, .22), (.03, .03, .04), flicker=.5), I, L, spawn=(0, 22, 0), path=aisle(1.5, 21, -15, 2.2, 1.9), seconds=120, max_edge=2.5)

# 8 --- one protein, enormous, and a chair in front of it
I = [sh('column', 0, 0, 0, (15, .3, 15), (.2, .19, .22)), obj(F + 'chair-b', 0, 0, 14.5, 1, 180), sh('box', 0, 26, 0, (.05, 14, .05), (.3, .3, .34))]
for i in range(24):
    x, z = polar((i + .5)*np.pi/12, 26); I.append(sh('box', x, 0, z, (1.1, 24, 1.1), (.24, .23, .28), i*15 + 7.5))
L = [lamp(9, 9, 13, (1., .88, .72), 27), lamp(-13, 15, 6, (.5, .62, 1.), 27), lamp(0, 3, 14, (1., .85, .66), 6)]
mv = carried(I, obj(X + 'pembrolizumab', 0, 1.6, 0, 23, detail='max', tint=[2.6, 2.3, 2.2], glow=.32), speed=4, bob=.3, light=(.9, .9, 1.), reach=16)
scene('the-fold', floor(30, (.17, .16, .19), 'plain', 2.5), look((.035, .035, .05), (.0, .0, .01), (16, 74), (.24, .23, .28), (.1, .1, .13), flicker=.1), I, L, mv, spawn=(1.6, 21, 4), orbit=(19, 7, 11), seconds=130)
