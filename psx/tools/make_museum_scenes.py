#!/usr/bin/env python3
"""Write the 53 museum-scan scene templates: python tools/make_museum_scenes.py [scene ...]
The briefs are in data/museum_scenes.json. Open the results in the scene editor under "Start from a copy"."""
import sys
import numpy as np
import scene_kit
from scene_kit import *
from scene_kit import lit as sh
from psx_terrain import height_function

H = 'kaykit/medieval-hexagon-pack-'; ROCKS = [H + 'rock-single-a', H + 'rock-single-b']; TREES = [H + 'tree-single-a', H + 'tree-single-b']; REEDS = [H + 'waterplant-a', H + 'waterplant-b', H + 'waterplant-c']
sodium = (1., .62, .24); cold = (.6, .75, 1.); day = (.85, .9, .95)
def scene(name, *a, **k):
    if len(sys.argv) < 2 or name in sys.argv[1:]: scene_kit.scene(name, *a, **k)
def m(name, x, y, z, size, turn=0, detail='high', **more): return obj('museum/' + name, x, y, z, size, turn, detail=detail, **more)
def land(half, shape, height, feature, seed, color, tile=3, **more):
    """A landform and a function for its height."""
    g = dict(dict(kind='plain', bounds=[-half, -half, half, half], tile=tile, shape=shape, height=height, feature=feature, seed=seed, color=list(color), color2=list(color), colors={}, pads=[], paths=[], hills=0), **more)
    h = height_function(g); return g, lambda x, z: float(h(np.float64(x), np.float64(z)))
def ring(r, up, look_y, y=None, centre=(0, 0), look=None, start=0., sweep=360., n=14):
    """Camera stops on a circle, or on part of one, always above the ground."""
    P = []; lx, lz = look or centre
    for a in np.radians(start + np.linspace(0, sweep, n, endpoint=sweep < 360)):
        x, z = centre[0] + r*np.sin(a), centre[1] + r*np.cos(a); b = 0
        if y: b = max(y(centre[0] + k*np.sin(a + d), centre[1] + k*np.cos(a + d)) for k in (r*.94, r, r*1.06) for d in (-.12, 0, .12))
        P.append([round(float(v), 2) for v in (x, b + up, z, lx, look_y, lz)])
    return P + P[::-1][1:-1] if sweep < 360 else P
def there(*stops): return [list(s) for s in stops] + [list(s) for s in stops[::-1][1:-1]]
def street(I, L, x, y, z, turn=0, color=sodium, on=True, flicker=False, reach=13):
    a = np.radians(turn); I.append(obj(C + 'streetlight', x, y, z, 4.8, turn)); hx, hz = float(x - 1.05*np.cos(a)), float(z + 1.05*np.sin(a))
    if on: I.append(sh('box', hx, y + 4.28, hz, (.5, .12, .3), color, turn, glow=1.3)); L.append(lamp(hx, float(y + 4), hz, color, reach, flicker))
def rod(a, b, w, color, **more):
    """A thin box from one point to another."""
    a, b = np.asarray(a, float), np.asarray(b, float); d = b - a; n = np.linalg.norm(d); p = np.arcsin(np.clip(d[1]/n, -1, 1)); q = np.arctan2(d[0], d[2]); up = np.array([-np.sin(p)*np.sin(q), np.cos(p), -np.sin(p)*np.cos(q)])
    c = (a + b)/2 - up*w/2; return sh('box', *c, (w, w, n), color, [float(-np.degrees(p)), float(np.degrees(q)), 0], **more)
def chapel(x, y, z, s, c, **more):
    """The chapel scan, door towards +z, inside plain stone walls: the scan is of the inside only."""
    W = lambda a, b, d, ww, hh, dd: slab(x + a*s, y + b*s, z + d*s, ww*s, hh*s, dd*s, 'concrete', .22*s, c)
    return [m('chapel', x, y - .1, z, s, 90, 'max', **more), W(-.3, 0, -.14, .03, 1., .66), W(.3, 0, -.14, .03, 1., .66), W(0, 0, -.48, .63, 1., .03), W(-.215, 0, .19, .2, 1., .03), W(.215, 0, .19, .2, 1., .03), W(0, .42, .19, .24, .58, .03),
            pic('ramp', x + .17*s, y + s, z - .14*s, (.76*s, .3*s, .34*s), 'blank', color=(c[0]*.5, c[1]*.45, c[2]*.45), turn=[0, 90, 0]), pic('ramp', x - .17*s, y + s, z - .14*s, (.76*s, .3*s, .34*s), 'blank', color=(c[0]*.5, c[1]*.45, c[2]*.45), turn=[0, -90, 0]),
            pic('box', x, y + .62*s, z + .206*s, (.12*s, .22*s, .01*s), 'stained-glass', color=(1.2, 1., .8), glow=.7), sh('box', x, y + 1.3*s, z + .12*s, (.018*s, .17*s, .018*s), (.2, .19, .2)), sh('box', x, y + 1.41*s, z + .12*s, (.09*s, .018*s, .018*s), (.2, .19, .2))]\
        + [pic('box', x + q*.318*s, y + .45*s, z + d*s, (.01*s, .26*s, .1*s), 'stained-glass', color=(1.2, 1., .8), glow=.6) for q in (-1, 1) for d in (-.32, -.02)]
def rng(k): return np.random.default_rng(k)
def polar(a, r): return float(r*np.sin(a)), float(r*np.cos(a))

# 1 --- the mourner has fallen behind his funeral
g, y = land(75, 'hills', 5, 46, 4, (.78, .8, .86), 2.5, colors=dict(path=[.62, .64, .72]), pads=[[0, -8, 5]], paths=[dict(points=[[0, 70], [2, 34], [0, -8], [-5, -34], [3, -70]], width=5)])
I = [m('mourner', 0, y(0, -8), -8, 3.2, 180, 'max', tint=[.8, .76, .72])]
mid = lambda z: float(np.interp(z, [-70, -34, -8, 34, 70], [3, -5, 0, 2, 0]))
for i in range(74):
    z = 30 - i*1.25
    if abs(z + 8) < 1.6: continue
    s = -1 if i % 2 else 1; x = mid(z) + .24*s; I.append(sh('box', x, y(x, z) - .13, z, (.26, .17, .55), (.33, .35, .44), s*6))
    if z < -10:                                                                                                          # the others, ahead of him
        for k in (-1.3, 1.2): I.append(sh('box', mid(z) + k + .2*s, y(mid(z) + k, z) - .13, z + .5*s, (.24, .17, .5), (.36, .38, .47)))
r = rng(2)
for i in range(13):
    x = float(r.choice([-1, 1])*r.uniform(7, 30)); z = float(r.uniform(-62, 40)); s = float(r.uniform(5, 9)); I.append(sh('dendrite', x, y(x, z) - .2, z, (s, s, s), (.2, .18, .21), i*77))
for x in (-6.4, .4): I.append(sh('box', x - 2, y(-5, -46) - .2, -46, (.8, 4.4, .8), (.3, .29, .33)))
I += [sh('box', -5, y(-5, -46) + 4, -46, (8, .5, .9), (.3, .29, .33)), m('ritual-bell', -5, y(-5, -46) + 2.7, -46, 1.2, 0, 'low')]
scene('the-last-mourner', g, look((.62, .64, .72), (.36, .39, .5), (12, 74), (.42, .44, .52), (.24, .22, .24), 22, -50, dither=1.2), I, [lamp(-5, y(-5, -46) + 3, -44, warm, 9, True), lamp(1.5, y(0, -8) + 3, -5, (.8, .84, 1.), 9, strength=.25)], spawn=(1.2, 9, 2),
      path=[[2, y(2, 26) + 2.4, 26, 0, 2.6, -8], [4, y(4, 8) + 2.2, 8, 0, 3, -9], [3.4, y(3, -3) + 1.6, -3, 0, 3, -9], [4.6, y(5, -14) + 2, -14, 0, 3.4, -8], [-1, y(-1, -20) + 2.6, -20, -5, 3, -46], [-5, y(-5, -8) + 3, -6, 0, 3, -10], [-6, y(-6, 10) + 4, 12, 0, 2.6, -10]], seconds=100, walk=dict(movespeed=2.2))

# 2 --- forty of them, and a light
g, y = land(150, 'hills', 3.5, 80, 9, (.42, .42, .45), 5)
line = lambda q: (float(16*np.sin(q*4.4)*(1 - q)), float(72 - 190*q)); I, L = [], []
for i in range(40):
    q = i/46; (x, z), (x2, z2) = line(q), line(q + .01); I.append(m('mourner', x, y(x, z), z, 3.1 + .35*np.sin(i*2.3), float(np.degrees(np.arctan2(x2 - x, z2 - z))), 'low'))
    if i % 7 == 3: I += [sh('box', x + .95, y(x, z), z, (.09, 3.3, .09), (.2, .17, .16)), sh('sphere', x + .95, y(x, z) + 3.2, z, (.42, .5, .42), warm, glow=1.3)]; L.append(lamp(x + 1, y(x, z) + 3, z, warm, 9, True))
mv = carried(I, sh('sphere', 0, y(0, -132) + 9, -132, (13, 13, 13), (1., .95, .84), glow=2), bob=.6, speed=2, light=(1., .9, .7), reach=60)
scene('procession', g, look((.5, .5, .53), (.22, .22, .27), (26, 330), (.4, .4, .44), (.26, .25, .27), 35, 180, dither=1.3), I, L, mv, spawn=(7, 80, 6), seconds=130, walk=dict(movespeed=3.4), max_edge=4,
      path=[[14, y(14, 88) + 3, 88, 2, 3, 40], [22, y(22, 50) + 4, 50, 6, 3, 20], [24, y(24, 0) + 3, 4, 2, 3, -24], [12, y(12, -50) + 4, -50, 0, 6, -130], [-10, y(-10, -62) + 7, -62, 4, 2, 0], [-26, y(-26, -10) + 12, -10, 2, 2, 20], [-22, y(-22, 50) + 7, 50, 4, 2, 0]])

# 3 --- a rider with no one inside him, parked
I, L = [], []
for i in range(9):
    for z in (8, -12): I.append(sh('box', -16 + i*4, .01, z, (.14, .03, 5.4), (.74, .74, .7)))
I += [m('armor-horse', 2, 0, -12, 4.7, -35, 'max'), slab(-6, 0, -29, 38, 5, 9, 'concrete', 4, (.62, .6, .56)), sh('box', -6, 5, -28, (40, .5, 12.4), (.3, .3, .33))]
for i in range(7): I.append(pic('box', -21.5 + i*5, .7, -24.4, (4.2, 3, .1), 'night-windows' if i == 5 else 'blank', color=(.75, .7, .6) if i == 5 else (.07, .08, .11), glow=.3 if i == 5 else .02)); I.append(sh('box', -24 + i*5, 0, -24.4, (.3, 5, .4), (.36, .35, .35)))
I += [sh('box', 18, 0, -20, (.7, 13, .7), (.28, .28, .3)), sh('box', 18, 9, -20, (5.4, 4, .5), (.14, .2, .42)), sh('sphere', 16.9, 10, -19.7, (1.6, 1.6, .3), (.85, .3, .2), glow=.5), obj(C + 'dumpster', -20, 0, -20, 4.4, 20), obj(C + 'bench', -9, 0, -21.6, 5), obj(C + 'trash-a', -6.4, 0, -20.6, 6), sh('box', 0, .1, -45, (190, 1.2, .3), (.5, .5, .52)), sh('box', 0, .1, -63, (190, 1.2, .3), (.5, .5, .52))]
for i, x in enumerate((-15, 9)): street(I, L, x, 0, -2 + i*3, 180*i, flicker=i == 1, reach=15)
for x in (-60, -30, 30, 60): street(I, L, x, 0, -47, 90, (1., .7, .4), reach=16)
mv = carried(I, sh('box', 0, .8, -92, (3.4, 3.6, 11), (.7, .68, .62), glow=.35), 'orbit', 11, 38, light=(1., .93, .8), reach=34)
scene('rider-no-rider', dict(floor(95, (.17, .17, .19), 'plain', 5), bounds=[-95, -110, 95, 30]), look((.045, .045, .07), (.01, .01, .03), (18, 150), (.36, .36, .44), (.14, .15, .2), stars=.4, flicker=.7), I, L + [lamp(4, 4, -7, (.85, .88, 1.), 13, strength=1.5), lamp(-1, 3, -9, (1., .7, .4), 9)], mv, spawn=(3.4, 1, 6), bounds=[-34, -42, 34, 28], seconds=100,
      path=[[4, 1.8, 16, 2, 2, -12], [11, 2, -3, 2, 2.4, -12], [6.5, 1.5, -7, 1.6, 2.6, -12.4], [2, 2.4, -19, 2, 2, -8], [-5, 2, -15, 3, 2.2, -12], [-9, 3, 6, 8, 2, -22]])

# 4 --- a battlefield that has gone back to the birds
g, y = land(120, 'marsh', 2.3, 34, 12, (.36, .38, .26), 3, water=.1, water_color=[.4, .45, .46], colors=dict(shore=[.3, .28, .2], path=[.42, .39, .28]), pads=[[0, -10, 11, -1.4], [9, 26, 6, .8]], paths=[dict(points=[[14, 90], [9, 26], [16, 2], [12, -34], [-10, -80]], width=4)])
I, L = [m('armor-horse', 0, -1.6, -10, 7.4, 10, 'max', tint=[1.15, 1.1, 1.])], [lamp(3, 3, -5, (.95, .9, .75), 11)]; r = rng(8)
for i in range(38):
    x, z = r.uniform(-46, 46), r.uniform(-62, 40); I.append(sh('column', x, y(x, z) - .5, z, (.12, float(r.uniform(2.4, 5.4)), .12), (.28, .23, .19), [float(r.normal()*22), 0, float(r.normal()*22)]))
for i, (x, z) in enumerate(((17, 12), (6, 18), (18, -27), (-14, 2), (-20, -30), (22, -46))): I.append(obj(D + ('banner-thin-brown', 'sword-shield-broken', 'banner-thin-white')[i % 3], x, y(x, z) + (.2 if i % 3 == 1 else -.2), z, 1.2, [0, i*50, 14]))
for i in range(14):                                                                                                       # birds going over
    x, z, h = -30 + i*2.6 + 3*(i % 3), -44 - abs(i - 7)*2.2, 17 + (i % 3); I += [sh('box', x - .5, h, z, (1.1, .06, .3), (.14, .13, .14), [0, 0, -22]), sh('box', x + .5, h, z, (1.1, .06, .3), (.14, .13, .14), [0, 0, 22])]
scene('armour-in-the-reeds', g, look((.7, .71, .68), (.46, .52, .58), (12, 96), (.5, .5, .5), (.38, .35, .28), 24, 60, dither=1.2), I, L, spawn=(9, 24, 14), path=ring(15, 3.4, 1.8, y, (0, -10), start=150, sweep=300), seconds=120, walk=dict(movespeed=3),
      scatter=[dict(models=REEDS, count=900, scale=[5, 12], height=[-1.2, .9], slope=2, solid=False), dict(models=[H + 'tree-single-b-cut'], count=30, scale=[4, 8], height=[.3, 4], slope=1.5)])

# 5 --- one bell, just after
I, L = room(9, 11, 4.6, 'planks', 'planks', 2.4, (.62, .56, .52), 2.4), []
I += [slab(0, 0, -2, 2.6, .35, 2.6, 'planks', 1.3, (.8, .7, .6)), slab(0, .35, -2, 1.5, .5, 1.5, 'planks', 1.5, (.55, .48, .44))]
I += [slab(x, 0, z, .36, 4.6, .36, 'planks', 2.4, (.5, .44, .4)) for x in (-4.2, 4.2) for z in (-5, 0, 5)] + [slab(0, 4.2, z, 9, .4, .36, 'planks', 2.4, (.5, .44, .4)) for z in (-5, 0, 5)]
I += [obj(F + 'pillow-a', 0, .1, 1.6, 1.3), sh('box', 0, 1.4, -5.45, (1.9, 2.1, .1), (.42, .5, .68), glow=.35)] + [sh('box', x, 1.4, -5.38, (.06, 2.1, .08), (.16, .13, .12)) for x in (-.5, 0, .5)]
mv = carried(I, m('ritual-bell', 0, .85, -2, 1.9, 0, 'max', tint=[1.9, 1.75, 1.35], glow=.12), speed=2, light=(1., .74, .4), reach=7)
scene('one-bell', dict(floor(5.5, one), texture='planks', color=[.6, .52, .46], bounds=[-4.5, -5.5, 4.5, 5.5], tile=1.6), look((.03, .024, .02), (0, 0, 0), (5, 26), (.2, .18, .18), (.03, .03, .05), flicker=1.4), I, [lamp(1.4, 2.4, -.6, (1., .76, .42), 7, True), lamp(-1.6, 2.8, -.8, (1., .7, .36), 6, .4), lamp(0, 2.2, -4.6, cold, 4)], mv, spawn=(0, 4.2, 0),
      path=[[2.6, 1.8, 3.6, 0, 1.6, -2], [0, 1.4, 1.2, 0, 1.8, -2], [-2.6, 1.6, .2, 0, 1.8, -2], [-3, 2.6, -3.4, 0, 1.5, -1.6], [-3, 1.8, 2.4, 0, 1.6, -2]], seconds=60, max_edge=1.2)

# 6 --- every size of bell, over cloud
g, y = land(150, 'valley', 34, 70, 6, (.86, .88, .95), 5, colors=dict(steep=[.7, .74, .85], path=[.94, .93, .95]), steep=.7)
V = lambda z: float(150*.22*np.sin(z/150*2.6 + 6)); g['paths'] = [dict(points=[[V(z), z] for z in range(140, -141, -28)], width=7)]; h_ = height_function(g); y = lambda x, z: float(h_(np.float64(x), np.float64(z)))
I, L = [], []; r = rng(16)
for i in range(150):
    z = float(r.uniform(-110, 112)); x = V(z) + float(r.normal()*17); s = float(1.1 + 11*r.random()**3.2); b = y(x, z) + 3.4 + 3*s*.3 + 30*float(r.random())**1.3; I.append(m('ritual-bell' if i % 3 else 'bell', x, b, z, s, i*37, 'low' if s < 6 else 'high', tint=[1.5, 1.45, 1.3])); I.append(sh('box', x, b + s*.98, z, (.05, 60, .05), (.6, .6, .66)))
I += [obj(H + 'cloud-big', V(z) + 26*np.sin(z), y(V(z), z) + 9 + 6*np.sin(z*3), z, 5 + 2*np.sin(z*2), z*3) for z in range(-100, 101, 22)]
scene('ten-thousand-bells', g, look((.88, .86, .92), (.5, .6, .84), (24, 190), (.56, .56, .64), (.42, .38, .32), 40, 40), I, [lamp(V(z), y(V(z), z) + 7, z, (1., .86, .7), 16, strength=.3) for z in (90, 0, -90)], spawn=(V(104), 104, 0), seconds=130, max_edge=0,
      path=there(*[[V(z) + 1.5*np.sin(z), y(V(z), z) + 2.6, z, V(z - 26), y(V(z - 26), z - 26) + 7, z - 26] for z in range(112, -101, -26)]), walk=dict(movespeed=4, maxslope=1.2))

# 7 --- the earth-touching Buddha, from the bus stop
I, L = [], []; W = (.42, .47, .5)
for i in range(-7, 8): I += [sh('box', i*24, -.3, 0, (1.7, .75, 330), (.24, .3, .16)), sh('box', 0, -.3, i*24, (330, .75, 1.7), (.24, .3, .16))]
I.append(m('buddha-witness', 0, -1, -112, 100, 0, 'max', tint=[1.75, 1.7, 1.7]))
I += [sh('box', 12, -.3, 72, (7, .8, 170), (.36, .33, .3)), sh('box', 5.6, .45, 66, (4.6, .14, 2.8), (.6, .59, .56)), sh('box', 5.6, 3, 66, (4.6, .16, 3), (.24, .36, .4)), slab(3.5, .5, 66, .12, 2.5, 2.8, 'blank', 2.5, (.5, .62, .66)), obj(C + 'bench', 4.6, .59, 66, 6, 90), sh('box', 8.6, .4, 69, (.1, 3, .1), (.8, .8, .78)), sh('column', 8.6, 3.2, 69, (.9, .1, .9), (.85, .4, .2), [90, 0, 0], glow=.3), pic('box', 5.6, 1, 64.62, (1.2, 1.7, .08), 'departures', glow=.5)]
I += [sh('box', 7.7, .5, z, (.12, 2.6, .12), (.24, .36, .4)) for z in (64.8, 67.2)]
street(I, L, 15.4, .5, 60, 0, (1., .8, .5)); I += [sh('dendrite', x, -.4, z, (s, s, s), (.16, .17, .15), x*9) for x, z, s in ((-20, 30, 9), (-31, 24, 7), (38, 12, 8), (-60, -10, 12), (62, -20, 13), (34, -34, 9))]
g, y = land(170, 'flat', 1, 60, 1, (.3, .33, .28), 8, water=.02, water_color=[.66, .62, .62])
g['pads'] = [[0, 0, 400, -.35]]
scene('earth-witness', g, look((.88, .72, .62), (.42, .5, .68), (40, 330), (.5, .46, .5), (.62, .42, .3), 12, -70, bits=5), I, L, spawn=(11, 76, 6, .6), seconds=130, max_edge=8, walk=dict(movespeed=4.4),
      path=[[13, 3, 88, 0, 26, -112], [12, 3.8, 71, 0, 34, -112], [2, 6, 40, 0, 40, -112], [-34, 12, 0, 0, 44, -112], [-52, 30, -40, 4, 60, -112], [0, 9, -58, 0, 56, -112], [54, 26, -36, 0, 52, -112], [40, 10, 20, 0, 40, -112]])

# 8 --- under the motorway
I, L = [slab(0, 8.6, 0, 26, 1.6, 120, 'concrete', 5, (.62, .61, .6)), sh('box', -12.6, 10.2, 0, (.5, 1.1, 120), (.45, .45, .46)), sh('box', 12.6, 10.2, 0, (.5, 1.1, 120), (.45, .45, .46))], []
for z in range(-48, 49, 24):
    for x in (-8, 8): I.append(slab(x, 0, z + 6, 2.2, 7.4, 2.2, 'concrete', 3, (.72, .7, .67)))
    I.append(slab(0, 7.4, z + 6, 22, 1.2, 2.6, 'concrete', 4, (.6, .59, .58)))
I += [slab(0, 0, -11, 3.6, .5, 2.6, 'concrete', 2), m('bodhisattva', 0, .5, -11, 3.4, 0, 'max', tint=[1.15, 1.05, .95])]; r = rng(4)
for i, (x, z, a) in enumerate(((-4.6, -9, 40), (4.4, -8, -30), (-6, -2, 80), (5.6, -1.6, 100), (-4.2, 3.6, 15), (6.4, 5, -10), (-6.4, -15, 0))):
    I += [sh('tube', x, 0, z, (2, .52, .8), [(.24, .34, .5), (.5, .24, .2), (.3, .42, .3), (.5, .44, .3)][i % 4], a), obj(F + 'pillow-b', x + 1.15*np.cos(np.radians(a)), .1, z - 1.15*np.sin(np.radians(a)), .9, a), sh('box', x, .005, z, (2.8, .05, 1.5), (.5, .4, .28), a)]
for i in range(26): x, z = polar(r.uniform(-1.2, 1.2), r.uniform(1.8, 4)); I.append(sh('column', x, 0, z - 10.6, (.13, .17, .13), (.9, .88, .84)))
for i in range(6): I.append(obj(D + 'candle-lit' if i % 2 else D + 'candle-melted', -1.5 + i*.6, .5 if abs(i - 2.5) > 2 else 0, -9.4, .45))
I += [obj(C + 'dumpster', 10.6, 0, -20, 4.2, -80), obj(C + 'car-hatchback', -10.6, .3, 16, 4.4, 10), obj(D + 'box-large', 3.2, 0, -14.6, .8, 20), sh('box', 0, .1, -62, (60, 5, .4), (.12, .12, .14))]
street(I, L, 3.7, 0, -10, 20, reach=14); L += [lamp(0, 1.6, -8.6, warm, 5, True), lamp(-9, 6, 26, (.5, .6, .8), 14), lamp(6, 5, 40, (.5, .6, .8), 14)]
scene('compassion-underpass', dict(floor(60, one), texture='concrete', color=[.42, .4, .4], bounds=[-26, -60, 26, 60], tile=4), look((.05, .055, .08), (.01, .01, .03), (12, 90), (.33, .33, .4), (.1, .12, .17), 40, 90, stars=.2, flicker=.7), I, L, spawn=(0, 11, 0), bounds=[-24, -34, 24, 48], seconds=90,
      path=[[2, 1.8, 13, 0, 1.8, -11], [-1.6, 1.6, 2, 0, 2, -11], [-2.6, 1.3, -5.6, 0, 2.2, -11], [2.4, 1.6, -6, 0, 2.4, -11], [3.4, 2.8, 6, -3, 1, -8], [6, 4, 26, 0, 1.6, -6]])

# 9 --- rain on a stele
g, y = land(70, 'hills', 9, 40, 21, (.2, .29, .16), 2.6, colors=dict(path=[.32, .26, .18], steep=[.26, .22, .16]), pads=[[0, -6, 9]], paths=[dict(points=[[10, 66], [4, 30], [0, 6], [0, -6]], width=3.4)]); b = y(0, -6)
I = [m('sakyamuni-stele', 0, b - .5, -6, 5.4, 6, 'max', tint=[.95, 1., .85])]; r = rng(3)
for x, z, s, t in ((-2, -6.6, 6, [172, 20, 0]), (2.1, -6.6, 5, [176, 120, 6]), (.3, -7.6, 7, [180, 220, 0])): I.append(sh('dendrite', x, b + s*.93, z, (s, s, s), (.24, .19, .13), t))
I += [sh('sphere', x, b - .4*s, z, (s*1.6, s, s*1.4), (.26, .33, .18), i*40) for i, (x, z, s) in enumerate(((-2.6, -4.6, 1.5), (3, -5, 1.2), (1.6, -3.9, .7), (-1.1, -3.6, .5), (4.4, -8, 2)))]
for i in range(120): x, z = r.uniform(-17, 17), r.uniform(-20, 24); I.append(sh('box', x, b + float(r.uniform(3.4, 13)), z, (.025, float(r.uniform(.7, 1.5)), .025), (.7, .78, .84), [4, 0, 5], glow=.15))
scene('monsoon-stele', g, look((.36, .45, .42), (.24, .32, .34), (9, 58), (.38, .43, .41), (.16, .19, .17), 60, 0, flicker=.3), I, [lamp(1.6, b + 4, -1.6, (.75, .9, .85), 11), lamp(-4, b + 3, -3, (.6, .8, .7), 8)], spawn=(1.5, 19, 0), seconds=95, walk=dict(movespeed=2.2),
      scatter=[dict(models=TREES, count=520, scale=[6, 13], slope=1.4, spacing=2.6), dict(models=REEDS, count=260, scale=[3, 7], slope=1.4, solid=False), dict(models=ROCKS, count=70, scale=[4, 12], slope=2)],
      path=[[3, y(3, 20) + 2.2, 20, 0, b + 2, -6], [2.2, b + 1.7, 5, 0, b + 2.6, -6], [2.4, b + 1.4, .4, 0, b + 3, -6], [-2.8, b + 1.6, .2, 0, b + 2.8, -6], [-4, b + 3, 3, 0, b + 2, -6], [0, b + 4, 9, 0, b + 2.4, -6]])

# 10 --- the sorting office, everything delivered but this
I, L = room(15, 17, 4.6, 'planks', 'ceiling-tile', 2.6, (.7, .64, .56), 2), []
I += [pic('box', s*7.3, .5, 0, (.3, 3.6, 16.6), 'pigeonholes', (1, 2, 8)) for s in (-1, 1)] + [pic('box', 0, .5, -8.3, (14.4, 3.6, .3), 'pigeonholes', (7, 2, 1))]
I += [slab(0, 0, -4.4, 9, 1.05, 1, 'planks', 2, (.8, .66, .5)), sh('box', 0, 1.05, -4.4, (9.3, .08, 1.3), (.3, .2, .14)), m('mercury', -.4, 0, -6, 2.5, 6, 'max', tint=[1.7, 1.65, 1.5]), sh('box', 2.7, 1.13, -4.3, (.4, .28, .3), (.7, .56, .28)), obj(F + 'lamp-table', -3, 1.13, -4.5, .9)]
r = rng(7)
for i in range(34): x, z = r.uniform(-5.6, 5.6), r.uniform(-2.6, 7); I.append(sh('box', x, .01 + .002*i, z, (.24, .012, .16), (.88, .85, .76), float(r.uniform(0, 180))))
I += [sh('box', .5, 1.13, -4.1, (.26, .012, .17), (.95, .92, .84), 12, glow=.2)]
for x in (-4, 4): I += [slab(x, 0, 3, 2.6, .85, 1.5, 'planks', 2, (.6, .5, .4)), obj(D + 'crates-stacked', x*1.25, 0, 6.6, .55, x*8)]
for z in (-4.4, 1, 6): I += [sh('box', 0, 3.6, z, (.05, 1, .05), (.2, .2, .2)), sh('dome', 0, 3.3, z, (.9, .4, .9), (.2, .3, .24)), sh('sphere', 0, 3.16, z, (.26, .26, .26), warm, glow=1.6)]; L.append(lamp(0, 2.9, z, (1., .8, .5), 9, z == 6))
I.append(pic('column', 0, 4.24, -8.05, (.7, .1, .7), 'clock', turn=[90, 0, 0], glow=.3))
scene('unmailed', dict(floor(9, one), texture='planks', color=[.55, .48, .42], bounds=[-7.5, -8.5, 7.5, 8.5], tile=2), look((.07, .055, .04), (0, 0, 0), (8, 40), (.27, .25, .23), (.04, .04, .05), flicker=.4), I, L + [lamp(-3, 2, -4.2, warm, 5)], spawn=(0, 6.4, 0), seconds=80, max_edge=1.8,
      path=[[3.4, 1.9, 6.4, -1, 1.5, -5], [1, 1.7, 1, -.4, 1.8, -6], [-1.4, 1.7, -2.4, -.4, 1.9, -6], [-5.4, 1.8, -1, 0, 1.4, -5], [-5.4, 2.6, 5.4, 4, 1.4, -4]])

# 11 --- the gallery under the water
I, L = [], []; hall = (.7, .74, .72)
for s in (-1, 1):
    I += [slab(s*15, 0, 0, .8, 13, 64, 'marble', 5, hall), sh('box', s*14.4, 10.4, 0, (.5, .8, 64), (.6, .64, .6))]
    for i in range(6): z = 25 - i*10; I += [sh('column', s*9, 0, z, (1.9, .5, 1.9), hall), pic('column', s*9, .5, z, (1.35, 10, 1.35), 'marble', (3, 1, 1), hall), slab(s*9, 10.5, z, 2, .7, 2, 'marble', 2, hall)]; I.append(slab(0, 12.6, z, 30, .7, .8, 'marble', 4, hall))
I += [slab(s*9, 11.2, 0, 1.6, 1.4, 64, 'marble', 4, hall) for s in (-1, 1)] + [slab(0, 0, -32.4, 30, 13, .8, 'marble', 5, hall), slab(-10.5, 0, 32.4, 9, 13, .8, 'marble', 5, hall), slab(10.5, 0, 32.4, 9, 13, .8, 'marble', 5, hall), slab(0, 8, 32.4, 12, 5, .8, 'marble', 5, hall), pic('box', 0, 29, 0, (120, .3, 120), 'caustics', (12, 1, 12), glow=.9, color=(.75, 1., 1.))]
for i, (n, x, z, s) in enumerate((('venus-milo', 0, -24, 6.4), ('apollo', -5, -9, 5), ('discobolus', 5, -9, 4.6), ('kore', -5, 9, 4.8), ('kore', 13, 0, 3.6), ('apollo', 13, -20, 3.8), ('discobolus', -13, -20, 3.4), ('venus-milo', -13, 0, 3.8))):
    t = 0 if abs(x) < 10 else -90*np.sign(x); I += [slab(x, 0, z, 2.3, 1.3, 2.3, 'marble', 2.3, (.8, .84, .8)), m(n, x, 1.3, z, s, float(t), 'high' if i < 5 else 'low', tint=[.8, .95, .92])]
    if i < 6: L.append(lamp(x*.8, 7, z + 3, (.55, .95, .95), 12, True))
r = rng(9)
for i in range(46): x, z = r.uniform(-13, 13), r.uniform(-30, 30); s = float(r.uniform(.08, .34)); I.append(sh('sphere', x, float(r.uniform(3, 12)), z, (s, s, s), (.8, 1., 1.), glow=.5))
for i in range(30): x, z = float(r.choice([-1, 1])*r.uniform(10.5, 13.8)), r.uniform(-30, 30); s = float(r.uniform(4, 10)); I.append(obj(REEDS[i % 3], x, 0, z, s, i*50, glow=.05))
mv = carried(I, obj(D + 'chest-gold', 0, 5.4, 10, .7), speed=6, bob=.8, light=(.6, 1., 1.), reach=9)
scene('drowned-gallery', dict(floor(60, one), texture='caustics', color=[.42, .55, .54], tile=6), look((.06, .24, .27), (.1, .4, .44), (8, 72), (.28, .4, .42), (.24, .36, .34), 75, 0, flicker=1.3, wobble=1.5), I, L, mv, spawn=(0, 27, 0), seconds=110, max_edge=3, walk=dict(gravity=2.6, jumpheight=3.4, movespeed=2.4),
      path=[[0, 2.6, 40, 0, 5, 0], [2, 3, 24, -5, 4, 8], [-1, 4, 2, 5, 4.4, -9], [1.6, 4, -13, 0, 5.4, -24], [-4, 7, -17, 0, 5, -24], [0, 7.4, 0, 0, 4, 18], [-3, 5, 20, 3, 4, -10]])

# 12 --- casts facing the wall
I, L = room(17, 23, 3.5, 'brick', 'concrete', 2.2, (.72, .68, .66), 3), []; r = rng(12)
I += [slab(x, 0, z, .7, 3.5, .7, 'brick', 1.4, (.6, .56, .54)) for x in (-3.4, 3.4) for z in (-6, 1, 8)]
casts = [('doryphoros', 2.5), ('memnon', 1.5), ('kore', 2.4), ('venus-milo', 2.5), ('artemision', 2.3)]; k = 0
def tag(x, t, z): return [rod((x, t, z), (x + .12, t - .4, z + .1), .025, (.6, .5, .36)), sh('box', x + .12, t - .62, z + .1, (.2, .26, .02), (.86, .8, .62), 20)]
for s in (-1, 1):
    for i in range(6):
        n, h = casts[(k*3 + 1) % 5]; k += 1; x, z = s*(6.7 + .4*np.sin(k*2)), 8.4 - i*3.3; I.append(m(n, x, 0, z, h, 90*s + 14*np.sin(k*5), 'low' if i % 2 else 'high', tint=[.86, .83, .78])); I += tag(x - s*.55, h*.62, z)
for i, x in enumerate((-4.6, -1.6, 1.4, 4.4)): n, h = casts[i]; I.append(m(n, x, 0, -9.4, h, 180, 'high' if i != 1 else 'low', tint=[.86, .83, .78])); I += tag(x + .3, h*.6, -8.9)
I += [slab(0, 0, -5.4, 1.1, .5, 1.1, 'planks', 1.1), m('memnon', 0, .5, -5.4, 1.5, 0, 'max', tint=[1., .97, .9])] + tag(.35, 1.5, -5)
I += [obj(D + 'crates-stacked', -1.6, 0, 9.4, .6, 15), obj(D + 'box-large', 1.6, 0, 9.8, .7, 40), slab(0, 0, -11.35, 1.6, 2.4, .1, 'planks', 1.6)]
for z, on in ((6, 1), (-1, 0), (-4.2, 1)): I += [sh('box', 0, 3.1, z, (.03, .4, .03), (.1, .1, .1)), sh('sphere', 0, 2.94, z, (.2, .24, .2), warm if on else (.3, .3, .3), glow=1.8*on)]; L += [lamp(0, 2.7, z, (1., .82, .56), 8.5, z == 6)]*on
scene('cast-store', dict(floor(12, one), texture='concrete', color=[.6, .57, .54], bounds=[-8.5, -11.5, 8.5, 11.5], tile=3), look((.035, .03, .03), (0, 0, 0), (8, 44), (.34, .32, .32), (.03, .03, .04), flicker=.8), I, L, spawn=(0, 7.4, 0), seconds=80, max_edge=1.6,
      path=[[0, 1.7, 7.6, 0, 1.3, -5], [-1.6, 1.6, 3, -7, 1.2, -1], [1.2, 1.5, -.6, 7, 1.2, -5], [.8, 1.4, -2.6, 0, 1.3, -5.4], [-1.8, 1.6, -3.4, 0, 1.3, -5.4], [-1.4, 2, 5, 6, 1.2, 0]])

# 13 --- the discus is the moon
I, L = [], []; n = 36
for i in range(n):
    a = (i + .5)*2*np.pi/n
    if abs(np.sin(a)) < .2 and np.cos(a) > 0: continue
    for k in range(5): x, z = 1.25*(25 + k*2.6)*np.sin(a)*.86, 1.25*(25 + k*2.6)*np.cos(a); I.append(sh('box', x, 0, z, (7.4 + k*.8, .9*(k + 1), 3.4), [(.44, .43, .48), (.36, .36, .42)][(i*7 + k*3) % 5 == 0], float(np.degrees(a))))
I += [sh('column', 0, 0, -4, (7, .5, 7), (.5, .49, .52)), sh('column', 0, .5, -4, (4.6, 1., 4.6), (.56, .55, .57)), m('discobolus', 0, 1.5, -4, 7, 0, 'max', tint=[.92, .95, 1.05])]
for r0 in (13, 17, 21): I += [sh('box', r0*np.sin(a), .01, r0*1.25*np.cos(a), (.12, .04, r0*.19), (.7, .68, .66), float(np.degrees(a)) + 90) for a in np.linspace(0, 2*np.pi, 36, endpoint=False)]
for i in range(4): a = i*np.pi/2 + .8; x, z = 34*np.sin(a), 41*np.cos(a); I += [sh('box', x, 0, z, (.7, 17, .7), (.22, .22, .27)), sh('box', x*.98, 16, z*.98, (4.4, 2.6, .5), (.2, .2, .25), float(np.degrees(a)))]
r = rng(5)
for i in range(60): x, z = polar(r.uniform(0, 6.3), r.uniform(5, 22)); I.append(obj(REEDS[i % 3], x, 0, z, float(r.uniform(1.5, 4)), i*31))
I.append(pic('sphere', -44, 23, -118, (34, 34, 34), 'moon', color=(1., .97, .9), glow=.8))
scene('throw', dict(floor(62, (.26, .27, .25), 'plain', 4)), look((.07, .08, .14), (.015, .02, .06), (30, 260), (.28, .3, .4), (.4, .43, .52), 26, 200, stars=1), I, [lamp(-3, 7, 1, (.8, .86, 1.), 15), lamp(4, 4, 2, (.6, .7, 1.), 12)], spawn=(3.4, 17, 0), seconds=100,
      path=ring(17, 3.2, 5, None, (0, -4), start=-60, sweep=170), max_edge=4)

# 14 --- the god at the end of the pier
g, y = land(140, 'marsh', 1.1, 22, 6, (.2, .27, .3), 5, water=2.1, water_color=[.3, .4, .45]); I, L = [], []; r = rng(14)
for i in range(20):
    z = 92 - i*6; gone = i in (12, 15); tilt = 0 if i < 9 else float(r.normal()*3.4); I.append(pic('box', 0, 3.1 if not gone else 1.6, z, (7, .6, 5.9), 'concrete', (2, 1, 2), (.68, .68, .68), [0, 0, tilt]))
    if i % 2 == 0: I += [pic('column', x, -1, z, (.9, 4.2, .9), 'concrete', (2, 2, 1), (.44, .48, .46)) for x in (-2.6, 2.6)]
    if i < 11: I += [sh('box', s*3.4, 3.7, z, (.08, 1, .08), (.5, .36, .28)) for s in (-1, 1)] + [sh('box', s*3.4, 4.6, z, (.07, .07, 6), (.5, .36, .28)) for s in (-1, 1)]
I += [slab(0, 0, -33, 15, 4.2, 12, 'concrete', 4, (.6, .6, .62)), m('artemision', 0, 4.1, -33, 27, 180, 'max', tint=[.52, .62, .58])]
for i in range(26): x, z = float(r.choice([-1, 1])*r.uniform(9, 24)), r.uniform(-60, 10); s = float(r.uniform(2, 4.4)); I.append(sh('box', x, .3, z, (s, s, s), (.42, .43, .44), [float(r.uniform(0, 60)), float(r.uniform(0, 90)), 20]))
for i in range(9): I.append(pic('box', float(r.normal()*6), .7, -62 - i*9, (180, 1.6 + i*.55, 3.4), 'caustics', (24, 1, 1), (.42, .55, .62), glow=.06))
street(I, L, -3, 3.7, 62, 180, on=False); street(I, L, 3, 3.7, 38, 0, (1., .8, .5), flicker=True); L.append(lamp(0, 9, -24, (.7, .82, .95), 24))
scene('god-of-the-sea-wall', g, look((.52, .58, .62), (.26, .33, .42), (30, 230), (.42, .46, .52), (.42, .4, .38), 30, 150, bits=5), I, L, spawn=(0, 84, 0, 3.9), seconds=120, walk=dict(movespeed=3.6), max_edge=5,
      path=[[1.4, 5.6, 88, 0, 13, -33], [0, 5.8, 44, 0, 15, -33], [-20, 8, 6, 0, 17, -33], [-36, 13, -34, 0, 17, -33], [-20, 20, -78, 0, 18, -30], [22, 12, -76, 0, 18, -33], [38, 9, -24, 0, 16, -33], [18, 7, 30, 0, 14, -33]])

# 15 --- lost property
I, L = room(12, 15, 3.6, 'wallpaper', 'ceiling-tile', 2, (.66, .72, .66), 2), []; r = rng(6)
def glove(x, y, z, t):
    c = [(.5, .2, .2), (.2, .28, .44), (.25, .25, .27), (.6, .48, .3), (.3, .42, .3), (.7, .68, .64)][int(r.integers(0, 6))]; s, k = np.sin(np.radians(t)), np.cos(np.radians(t))
    c = [v*1.35 for v in c]; return [sh('box', x, y, z, (.27, .11, .3), c, t), sh('box', x + .28*s, y, z + .28*k, (.24, .1, .28), c, t), sh('box', x + .19*k, y, z - .19*s, (.1, .1, .22), c, t + 30)]
for row, z in enumerate((-6.7, -1.2, 2.2)):
    for x0 in ((-3.8, 0, 3.8) if row == 0 else (-4, 4)):
        for h in (.5, 1.2, 1.9, 2.6):
            I.append(sh('box', x0, h, z, (3.4, .06, .7), (.44, .44, .42)))
            if h < 2.5: I += [q for x in (-1, .1, 1.1) if r.random() < .75 for q in glove(x0 + x, h + .06, z + .06, float(r.uniform(-30, 30)))]
        I += [sh('box', x0 + s*1.7, 0, z, (.06, 3, .7), (.34, .34, .34)) for s in (-1, 1)]
I += [slab(0, 0, -3.4, 3.6, 1, .9, 'planks', 1.8, (.8, .7, .6)), m('venus-milo', 0, 0, -4.7, 2.3, 0, 'max', tint=[1., .96, .9]), sh('column', 1.2, 1, -3.4, (.2, .1, .2), (.85, .7, .3)), obj(F + 'lamp-table', -1.3, 1, -3.5, .7), sh('box', .2, 1.01, -3.3, (.34, .02, .26), (.9, .88, .8), 8), obj(F + 'chair-b', -4.2, 0, 5.6, .9, 150), obj(F + 'chair-b', -3, 0, 5.9, .9, 180)] + glove(.6, 1.01, -3.2, 170)
for x, z, on in ((0, 4.4, 1), (0, -.2, 0), (0, -4.6, 1)): I.append(sh('box', x, 3.55, z, (1.9, .07, .5), one if on else (.4, .42, .4), glow=.9*on)); L += [lamp(x, 3, z, (.86, .95, .8), 8.5, z > 0)]*on
scene('without-arms', dict(floor(8, (.44, .46, .42), 'checks', 1, color2=(.54, .55, .5)), bounds=[-6, -7.5, 6, 7.5]), look((.1, .11, .1), (0, 0, 0), (8, 40), (.27, .29, .27), (.04, .05, .05), flicker=.8), I, L + [lamp(-1.3, 1.9, -3.1, warm, 4.5)], spawn=(0, 6, 0), seconds=75, max_edge=1.6,
      path=[[1.2, 1.7, 6.3, 0, 1.4, -4], [.6, 1.6, 2, 0, 1.6, -4.7], [-1, 1.6, -1.6, 0, 1.7, -4.7], [1.3, 1.5, -1.4, .2, 1.6, -4.7], [1.4, 2.2, 4, -4, 1.4, 1]])

# 16 --- the last number called was 476
I, L = room(21, 16, 3.7, 'wallpaper', 'ceiling-tile', 2.2, (.75, .73, .68), 2), []
busts = [('augustus', 1.15, .5), ('trajan', 1.2, .5), ('marcus-old', 1.9, -.38), ('maximian', 1.8, -.28), ('tranquillina', 1.9, -.38)]; seats = {(0, 1): 0, (0, 5): 1, (1, 3): 2, (2, 0): 3, (2, 6): 4}
for row in range(4):
    for k in range(7):
        x, z = (k - 3)*1.9, -1.8 + row*2.6; I.append(obj(F + 'chair-c', x, 0, z, 1, 180))
        if (row, k) in seats: n, s, h = busts[seats[row, k]]; I.append(m(n, x, h, z, s, 180, 'high', tint=[1.02, .98, .92]))
I += [pic('box', 0, 2.1, -7.85, (2, 1.4, .14), 'ticket-476', glow=.9), sh('box', 0, 0, -6.4, (8, 1.15, .8), (.42, .36, .3)), sh('box', 0, 1.15, -6.4, (8.2, .07, 1), (.66, .62, .55)), sh('box', 0, 1.22, -6.6, (8, 1.2, .05), (.5, .62, .62)), sh('box', 9.4, 0, 1, (.5, 1.2, .5), (.7, .2, .16)), sh('box', 9.1, 1, 1, (.1, .1, .2), (.95, .95, .9)), obj(F + 'cactus-medium-b', -9.6, 0, -6.6, 1.4), pic('column', -10.4, 2.5, 1, (1, .1, 1), 'clock', turn=[0, 0, -90], glow=.2), sh('box', 0, 2.95, 7.9, (1.6, .3, .1), (.3, .8, .45), glow=.9), sh('box', 0, 0, 7.93, (1.7, 2.6, .1), (.36, .38, .4))]
for x in (-6, 0, 6):
    for z in (-4, 3): on = (x, z) != (6, 3); I.append(sh('box', x, 3.65, z, (1.9, .07, 1.9), one if on else (.32, .32, .32), glow=.8*on)); L += [lamp(x, 3.1, z, (.92, .95, .82), 8.5, x < 0 and z > 0)]*on
scene('emperors-waiting-room', dict(floor(12, one), texture='carpet', color=[.9, 1., 1.1], bounds=[-10.5, -8, 10.5, 8], tile=2), look((.12, .12, .11), (0, 0, 0), (10, 52), (.3, .3, .28), (.04, .05, .06), flicker=.7), I, L + [lamp(0, 2.6, -6.8, (1., .3, .2), 5)], spawn=(7.4, -4.6, 128), seconds=85, max_edge=1.8,
      path=[[7.4, 1.9, -4.7, -1, 1, 1.4], [0, 1.8, -5, 0, 1., 3], [-7.6, 1.7, -4.4, 1, 1.1, 2], [-7.6, 1.8, 5, 0, 1.1, 0], [2, 2.3, 7, 0, 1.6, -8], [8.6, 2, 6.6, 0, 1.4, -4]])

# 17 --- the old emperor's tent
g, y = land(60, 'hills', 4, 34, 8, (.74, .77, .86), 2.4, pads=[[0, -4, 13, 1]], colors=dict(path=[.5, .5, .55]), paths=[dict(points=[[3, 56], [1, 24], [0, 6]], width=3)])
I, L = [], []; c = (.58, .5, .4)
for s in (-1, 1): I += [slab(s*2.6, 1 + 1.55, -5, 6, .1, 10, 'blank', 6, c), slab(s*4.6, 1, -5, .1, 1.5, 10, 'blank', 6, c)]; I[-2] = pic('box', s*2.35, 3.45, -5, (5.4, .1, 10), 'blank', color=c, turn=[0, 0, -s*33])
I += [slab(0, 1, -10, 9.2, 1.6, .1, 'blank', 6, (.5, .43, .35)), sh('box', 0, 2.6, -10, (6.4, 1, .1), (.5, .43, .35)), sh('box', 0, 3.6, -10, (3.2, 1.1, .1), (.5, .43, .35)), sh('column', 0, 1, -9, (.2, 4, .2), (.32, .24, .18)), sh('column', -1.9, 1, -.2, (.16, 3.4, .16), (.32, .24, .18)), sh('column', 1.9, 1, -.2, (.16, 3.4, .16), (.32, .24, .18)), slab(0, 1, -5, 9, .06, 9.8, 'carpet', 2, (1.2, .6, .5))]
I += [obj(D + 'table-medium', -2.4, 1.06, -6, .95, 0), obj(D + 'candle-lit', -2.8, 2, -6.2, .7), sh('box', -2.2, 2.02, -5.8, (.5, .02, .36), (.93, .88, .74), 14), obj(D + 'chair', -2.4, 1.06, -4.6, .9, 170), m('marcus-old', 1.7, 1.06, -6.6, 2.7, -16, 'max', tint=[1.05, 1., .92]), obj(D + 'bed-floor', 3.2, 1.06, -3.4, .7, 0), obj(D + 'sword-shield', -4, 1.6, -8.8, .8, 40), obj(D + 'trunk-medium-a', -3.4, 1.06, -2.2, .8, 80)]
r = rng(11)
for i in range(14): x, z = polar(i*.45 - 3.1, 30 + 6*np.sin(i*3)); I.append(obj(H + 'tent', x, y(x, z), z, 5, float(np.degrees(np.arctan2(x, z))) + 180)) if abs(x) > 8 else None
I = [q for q in I if q]
for x, z in ((-9, 9), (10, 7), (4, 17)): I += [sh('column', x, y(x, z), z, (.12, 2, .12), (.25, .18, .13)), obj(D + 'torch-lit', x, y(x, z) + 2, z, .7)]; L.append(lamp(x, y(x, z) + 3, z, warm, 9, True))
scene('old-marcus', g, look((.13, .15, .24), (.03, .04, .1), (10, 66), (.27, .3, .42), (.2, .24, .34), 35, 60, stars=.7), I, L + [lamp(-2, 3, -5.4, (1., .72, .4), 9.5, True), lamp(1.5, 3.2, -3.8, (1., .8, .55), 6)], spawn=(1, 14, 0), seconds=85, walk=dict(movespeed=2.2), max_edge=2,
      scatter=[dict(models=['shape/dendrite'], count=40, scale=[4, 7], slope=2, spacing=5, color=[.2, .19, .22])],
      path=[[1, y(1, 18) + 2.4, 18, 0, 2.6, -5], [.8, 2.9, 4, .6, 2.6, -7], [0, 2.8, -1.6, 1.6, 2.8, -6.6], [-.4, 2.7, -3.6, 1.7, 2.9, -6.6], [.6, 2.8, -2, -2.4, 2.2, -6], [-1, 3.2, 5, 0, 2.4, -6]])

# 18 --- hills that are a face, struck like a coin
g, y = land(200, 'dunes', 9, 62, 5, (.68, .5, .33), 4.5, colors=dict(steep=[.56, .39, .27]), steep=.5)
I = [m('nero-mirror', 0, -10.5, -46, 240, [-90, 0, 0], 'max', tint=[1.6, 1.35, 1.05]), m('augustus', -34, -20, 72, 84, [-62, 30, 0], 'max', tint=[1.05, .8, .56])]
for x, z in ((14, 112), (20, 90), (30, 66)): I.append(obj(C + 'streetlight', x, y(x, z) - .8, z, 4.6, x*7))
I += [obj(C + 'car-stationwagon', 26, y(26, 112) - .4, 112, 4.6, [8, 60, 12])]
scene('coin-weather', g, look((.86, .69, .52), (.38, .42, .58), (60, 420), (.46, .4, .4), (.66, .5, .34), 18, 75), I, [lamp(20, y(20, 104) + 4, 104, warm, 14)], spawn=(20, 122, 22), path=ring(128, 34, 6, y, (0, -14)), seconds=150, walk=dict(movespeed=6, sprintmult=3, maxslope=1.6), max_edge=0)

# 19 --- the gym closed before the labours were done
I, L = room(18, 24, 4.6, 'brick', 'concrete', 2.4, (.6, .56, .54), 3), []; steel = (.4, .4, .43)
I += [sh('box', -8.85, .5, 8 - i*4, (.1, 2.7, 3.7), (.42, .46, .48), glow=.08) for i in range(5)] + [slab(0, .6, -11.6, 4.4, .5, .9, 'concrete', 2), m('hercules-geryon', 0, 1.1, -11.4, 3.4, 0, 'max', tint=[1.05, 1., .95])]
for i, z in enumerate((6, 1.6, -2.8)):
    I += [sh('box', -5.4, .5, z, (.6, .16, 2.2), (.36, .14, .12)), sh('box', -5.4, 0, z + .8, (.5, .5, .1), steel), sh('box', -5.4, 0, z - .8, (.5, .5, .1), steel)] + [sh('box', -5.4 + s*.75, 0, z - 1.1, (.1, 1.3, .1), steel) for s in (-1, 1)]
    if i != 1: I.append(sh('tube', -5.4, 1.3, z - 1.1, (2.4, .07, .07), (.6, .6, .62))); I += [sh('tube', -5.4 + s*1.05, 1.03, z - 1.1, (.16, .6, .6), (.12, .12, .13)) for s in (-1, 1)]
r = rng(3)
for i in range(11): x, z = r.uniform(1.6, 7.6), r.uniform(-9, 9); I.append(sh('tube', x, 0 if i % 3 else .0, z, (.14, .5, .5), (.13, .13, .15), [0, float(r.uniform(0, 90)), 0 if i % 3 == 0 else 90]))
I += [sh('box', 6, 4.2, z, (.05, .5, .05), steel) for z in (4, -1)] + [sh('column', 6, 1.7, z, (.75, 2.5, .75), (.32, .13, .1)) for z in (4, -1)] + [sh('box', 5.4, .02, -6.4, (4.6, .08, 5), (.17, .2, .3)), obj(F + 'chair-stool', 2.6, 0, -9, 1), sh('box', 8.85, 2.6, 2, (.1, 1.2, 9), (.3, .36, .46), glow=.35), pic('column', 0, 3.7, 11.86, (.9, .1, .9), 'clock', turn=[90, 0, 0])]
I += [sh('box', 1.6, 3.4, -8.6, (.03, 1.2, .03), (.1, .1, .1)), sh('sphere', 1.6, 3.2, -8.6, (.22, .26, .22), warm, glow=1.8)]; L += [lamp(1.4, 3, -8.3, (1., .82, .52), 11, True), lamp(7, 3, 2, (.45, .55, .8), 10), lamp(-4, 3, 8, (.4, .48, .66), 8)]
scene('ten-labours-later', dict(floor(12, one), texture='planks', color=[.62, .54, .48], bounds=[-9, -12, 9, 12], tile=2.4), look((.05, .05, .06), (0, 0, 0), (9, 54), (.4, .39, .42), (.05, .06, .08), flicker=.7), I, L, spawn=(.4, 5, 0), seconds=80, max_edge=1.8,
      path=[[2, 1.8, 10, 0, 2, -11], [-1.4, 1.7, 3, -5, 1, -1], [-1.8, 1.7, -4, 0, 2.6, -11.4], [1, 1.6, -7.4, 0, 2.8, -11.4], [3.4, 1.8, -2, 6, 2.4, 3], [2.6, 2.6, 6, -4, 1, 0]])

# 20 --- the morning after
I, L = room(24, 34, 8, 'wallpaper', 'concrete', 3, (.86, .74, .66), 4), []; r = rng(20)
for i in range(5):
    z = 13 - i*6.5; I += [sh('box', 11.95, 1, z, (.12, 5.4, 2.6), (1., .92, .74), glow=.75), sh('box', 11.8, 3.6, z, (.16, .1, 2.6), (.4, .3, .24)), sh('box', 11.8, 1, z, (.16, 5.4, .1), (.4, .3, .24)), pic('box', 5, .012, z - 1.4, (8, .015, 2.2), 'blank', color=(.95, .74, .5), turn=0, glow=.16)]; L.append(lamp(9, 4, z, (1., .84, .6), 11))
for x in (-6.4, .4):
    for z in (9, 0): 
        I += [slab(x, .92, z, 2.2, .1, 7.4, 'blank', 4, (.9, .88, .84)), slab(x, .3, z, 2, .62, 7.2, 'blank', 4, (.82, .8, .78))]
        for k in range(8): q = float(r.uniform(-3.3, 3.3)); I.append(obj(D + ('bottle-a-green', 'bottle-b-brown', 'plate', 'plate-stack', 'candle-melted', 'bottle-a-brown')[int(r.integers(0, 6))], x + float(r.uniform(-.8, .8)), 1.02, z + q, .5, k*50))
        for k in range(6): s = -1 if k % 2 else 1; down = r.random() < .3; I.append(obj(D + 'chair', x + s*(1.7 + .5*r.random()), .4 if down else 0, z - 2.6 + (k//2)*2.6, .9, [80 if down else 0, 90*s + float(r.normal()*22) + 180, 0]))
for i in range(26):                                                                                                      # streamers
    x, z = r.uniform(-10, 10), r.uniform(-12, 14); c = [(.8, .3, .3), (.9, .75, .35), (.35, .55, .6), (.8, .6, .7)][i % 4]
    I.append(rod((x, 8, z), (x + r.normal()*2.4, 3.4 + 2*r.random(), z + r.normal()*2.4), .07, c)); I.append(sh('box', r.uniform(-11, 11), .012, r.uniform(-14, 15), (.09, .02, 2.4), c, float(r.uniform(0, 180))))
for i in range(15): s = float(r.uniform(.4, .75)); I.append(sh('sphere', r.uniform(-11, 11), 0 if i % 4 else 7.2, r.uniform(-14, 15), (s, s*1.1, s), [(.75, .35, .35), (.85, .72, .4), (.5, .6, .72)][i % 3]))
I += [slab(0, 0, -13.4, 10, .6, 5, 'planks', 2.4), m('bacchus', 0, .6, -13.4, 4.2, 0, 'max', tint=[1.05, 1., .95]), obj(D + 'keg', -3, .6, -13.8, 1, 30), obj(D + 'chair', 2.8, .6, -12.6, 1, -30)]
mv = carried(I, sh('sphere', 0, 6, 3, (1.4, 1.4, 1.4), (.8, .82, .86), glow=.3), speed=8, light=(1., .92, .8), reach=9)
scene('bacchus-after', dict(floor(17, one), texture='planks', color=[.8, .66, .54], bounds=[-12, -17, 12, 17], tile=2.6), look((.4, .34, .29), (.2, .18, .18), (14, 74), (.36, .32, .32), (.08, .07, .06), flicker=.1), I, L + [lamp(0, 5, -9.6, (1., .86, .68), 10)], mv, spawn=(4.6, 14.6, 12), seconds=95, max_edge=2.4,
      path=[[4.8, 2.2, 15, 0, 2.2, -10], [4, 2, 5, -4, 1.2, 0], [3.4, 2, -5, 0, 3, -13], [-2, 1.9, -8.6, 0, 3.2, -13.4], [-3, 2, -4, -6, 1, 3], [-3, 2.8, 6, 6, 2, 0], [-3, 4.4, 14, 2, 1, -4]])

# 21 --- Rosa, with the furniture asleep
I, L = room(12, 14, 3.4, 'wallpaper', 'concrete', 2, (.74, .7, .72), 4), []; sheet = (.86, .85, .83)
for x in (-3.2, 2.6):
    for k in range(9): I.append(sh('box', x, .9 + k*.22, -6.9, (1.7, .035 if k % 3 else .06, .1), (1., .95, .82), glow=1.2))
    for k in range(5): I.append(sh('box', x*.9, .012, -4.8 + k*1.05, (1.7, .015, .13), (1., .93, .76), glow=.5))
    I += [sh('box', x + s*.92, .8, -6.9, (.12, 2.2, .16), (.4, .36, .34)) for s in (-1, 1)]; L.append(lamp(x, 2, -5.6, (1., .92, .76), 6.5))
I += [sh('box', -4.4, 0, 1.6, (1.6, .8, 3.2), sheet), sh('box', -5.2, .8, 1.6, (.5, .7, 3.2), sheet), sh('box', 4.6, 0, 2.4, (1.2, 2, 2.4), sheet), sh('column', 2.6, 0, 5, (1.7, .85, 1.7), sheet), sh('dome', 3, 0, -1.6, (1.4, 1.5, 1.4), sheet, 180), sh('box', -4.6, 0, -4.4, (1.2, 2.7, .5), sheet), sh('box', -2.4, 0, 5.8, (3, .5, 1.3), sheet), sh('box', -2.4, .5, 6.3, (3, 1.1, .4), sheet)]
I += [slab(0, 0, -2.4, 1, 1.05, 1, 'planks', 1, (.7, .55, .45)), m('loewenfeld', 0, 1.05, -2.4, 1.45, 0, 'max', tint=[1., .96, .9]), obj(F + 'rug-rectangle-a', 0, .01, .8, 1.3, 90), obj(F + 'pictureframe-large-b', 5.9, 1.9, -2, 1, -90), sh('box', -5.95, 1.4, -1.6, (.04, 1.3, 1), (.62, .56, .52)), sh('box', 0, 0, 6.95, (1.2, 2.5, .1), (.5, .44, .4))]
scene('rosa', dict(floor(8, one), texture='planks', color=[.86, .72, .6], bounds=[-6, -7, 6, 7], tile=1.8), look((.17, .15, .16), (0, 0, 0), (7, 34), (.29, .27, .3), (.05, .05, .05), flicker=.1), I, L + [lamp(.8, 2.4, -.8, (1., .9, .78), 5)], spawn=(.6, 5.4, 0), seconds=75, max_edge=1.2,
      path=[[1.4, 1.7, 5.6, 0, 1.5, -2.4], [1, 1.6, 1, 0, 1.7, -2.4], [-1.2, 1.6, -.6, 0, 1.75, -2.4], [-2.2, 1.7, -3.4, 0, 1.7, -2.2], [-2, 2.2, 3.4, 3, 1, -2]])

# 22 --- a mountain with her face
g, y = land(200, 'mountains', 40, 70, 14, (.82, .85, .92), 4.5, colors=dict(steep=[.36, .36, .42], path=[.7, .72, .8]), steep=1.1, pads=[[26, 118, 14, 9], [6, 26, 48, 11], [0, -72, 36, 13]], paths=[dict(points=[[26, 118], [10, 80], [18, 40], [2, 6], [4, -30]], width=6)])
I, L = [m('highlander', 0, 2, -86, 128, 8, 'max', tint=[.92, .95, 1.1])], []; P = [(34, 104), (44, 58), (54, 8), (62, -46), (74, -112), (92, -180)]; tops = []
for i, (x, z) in enumerate(P):
    b = y(x, z); t = b + 20 + i*9; tops.append((x, t, z)); I += [pic('box', x, b - 3, z, (1.4, t - b + 3, 1.4), 'blank', color=(.34, .36, .42)), sh('box', x, t, z, (9, .8, 1.2), (.4, .42, .5))]
for a, b in zip(tops, tops[1:]):
    for s in (-3.8, 3.8): I.append(rod((a[0] + s, a[1], a[2]), (b[0] + s, b[1], b[2]), .16, (.14, .14, .18)))
    c = [(p + q)/2 for p, q in zip(a, b)]; I += [sh('box', c[0] - 3.8, c[1] - 4.6, c[2], (2.6, 2.6, 4), (.75, .22, .18)), sh('box', c[0] - 3.8, c[1] - 2, c[2], (.2, 2, .2), (.2, .2, .24)), sh('box', c[0] - 3.8, c[1] - 3.6, c[2], (2.7, 1., 3.2), (1., .86, .55), glow=.8)]
b = 9; I += [slab(30, b, 124, 11, 5, 8, 'planks', 3, (.8, .7, .62)), sh('box', 30, b + 5, 124, (13, .7, 10), (.86, .88, .95)), sh('box', 27.6, b + 1.2, 119.9, (4, 2, .1), (1., .82, .5), glow=1), obj(C + 'bench', 20, b, 116, 5.4, 160)]; L.append(lamp(27, b + 2.6, 117.6, warm, 12))
scene('snow-line', g, look((.74, .79, .88), (.3, .44, .72), (70, 400), (.46, .5, .6), (.62, .54, .46), 32, 60), I, L, spawn=(20, 104, 8), seconds=150, walk=dict(movespeed=5.5, sprintmult=3, maxslope=1.2), max_edge=0,
      path=[[10, 27, 114, 0, 60, -86], [12, y(12, 84) + 9, 84, 0, 66, -86], [-34, y(-34, 40) + 26, 40, 0, 74, -86], [-56, max(y(-56, -10), 10) + 50, -10, 0, 86, -86], [0, 84, -6, 2, 92, -86], [48, 70, -2, 6, 80, -86], [66, 52, 60, 0, 60, -86], [46, 32, 104, 0, 60, -86]],
      scatter=[dict(models=TREES, count=700, scale=[5, 10], height=[2, 24], slope=.8, spacing=3, seed=2)])

# 23 --- the road goes on underneath
g, y = land(160, 'hills', 11, 70, 13, (.4, .4, .25), 4, water=0, water_color=[.34, .42, .46], colors=dict(shore=[.5, .45, .36], path=[.24, .24, .26], steep=[.4, .36, .3]), pads=[[8, 26, 11, 1.8], [0, -92, 78, -5], [0, 90, 24, 5]], paths=[dict(points=[[-4, 150], [0, 90], [0, 26], [0, -4], [0, -150]], width=7)])
I, L = [m('wagon', 9.4, y(9.4, 24) - 1.5, 24, 8.4, 24, 'max')], []
for i in range(19):
    z = 118 - i*13; b = y(5.4, z); street(I, L, 5.4 if i % 2 else -5.4, b, z, 0 if i % 2 else 180, on=z > -20 and i % 3 != 1, flicker=i == 9, reach=12)
for i in range(30): z = 140 - i*7; I.append(sh('box', 0, y(0, z) + .02, z, (.2, .05, 3), (.78, .76, .66)))
I += [sh('box', s*3 , y(3, -3) + .1, -3.4, (2.4, .9, .15), (.85, .85, .8)) for s in (-.8, .8)] + [sh('box', s*3 + k, y(3, -3) + .15, -3.3, (.4, .8, .1), (.75, .15, .12), glow=.2) for s in (-.8, .8) for k in (-.7, .1, .9)]
I += [obj(D + 'barrel-small', 6, y(6, 27), 27, .7), obj(D + 'stool', 5.4, y(5.4, 22), 22, .8), sh('cluster', 4.6, y(4.6, 24.6), 24.6, (.9, .9, .9), (1., .5, .16), glow=1.2), obj(H + 'building-church-blue', -26, -9, -74, 11, 20), obj(H + 'building-home-a-blue', 22, -7.4, -60, 8, 70)]; L.append(lamp(4.6, y(4.6, 24.6) + 1.2, 24.6, (1., .55, .22), 9, True))
scene('road-ending', g, look((.56, .5, .53), (.25, .27, .4), (24, 190), (.38, .37, .44), (.42, .32, .28), 12, -100), I, L, spawn=(-1, 40, -14), seconds=130, walk=dict(movespeed=3.6), max_edge=4, scatter=[dict(models=TREES, count=170, scale=[4, 8], height=[4.5, 20], slope=.9, spacing=4), dict(models=REEDS, count=260, scale=[4, 8], height=[-.9, .5], slope=1, solid=False)],
      path=[[2, y(2, 78) + 3, 78, 2, 3, 20], [0, y(0, 44) + 2.4, 44, 8, 3, 24], [1, y(1, 16) + 2.2, 16, 8, 2.4, 24], [-1, 2.6, -8, 0, .6, -60], [2, 7, -46, -10, 0, -80], [-12, 11, -10, 4, 2, 24], [-7, 11, 40, 6, 2, 10]])

# 24 --- the same gate again
I, L = [], []; r = rng(9); one_ = [(float(r.choice([-1, 1])*r.uniform(5, 13)), float(r.uniform(-18, 18)), float(r.uniform(4, 8)), float(r.uniform(0, 360))) for _ in range(6)]
for i in range(8):
    z = 24 - i*40
    I += [sh('box', x, 0, z, (.24, 1.7, .24), (.3, .26, .22)) for x in (-2.1, 2.1)] + [rod((2.1, h, z), (4.2, h, z - 2.8), .1, (.36, .31, .26)) for h in (.35, .8, 1.25)]
    for s in (-1, 1): I += [obj(H + 'fence-wood-straight', s*(3.6 + k*2.2), .05, z - 2.1, 2, 90) for k in range(6)]
    I += [m('wooden-bicycle', -3.4, 0, z + .5, 2.3, [0, 84, 0], 'high', tint=[1.3, 1.25, 1.1]), obj(C + 'bench', 4.4, 0, z + 9, 5, -90)]; street(I, L, 3, 0, z + 11, 0, (1., .86, .62), flicker=i % 3 == 2, reach=12)
    I += [sh('dendrite', x, -.1, z + q, (s, s, s), (.24, .23, .24), a) for x, q, s, a in one_]
scene('wooden-bicycle', dict(floor(20, (.36, .39, .3), 'plain', 4), bounds=[-30, -300, 30, 60]), look((.64, .66, .66), (.5, .53, .56), (5, 36), (.46, .47, .48), (.24, .24, .22), 50, 0, dither=1.3), I, L, spawn=(-.6, 32, 0), seconds=140, max_edge=4, walk=dict(movespeed=3, sprintmult=3),
      path=there(*[[.6*np.sin(z), 1.8, z, -1.2, 1.3, z - 22] for z in range(50, -231, -28)]))

# 25 --- the drowned village keeps a light on
g, y = land(110, 'hills', 7, 44, 18, (.22, .3, .25), 3.5, colors=dict(path=[.36, .36, .3]), pads=[[0, -14, 17, 2], [0, 34, 10, 2]], paths=[dict(points=[[4, 104], [0, 34], [0, 4], [-24, -22], [-40, -70]], width=5)])
I, L = chapel(0, 2, -16, 17, (.7, .74, .68), tint=[1.1, 1.15, 1.05]), [lamp(0, 5, -15, (1., .72, .36), 13, True), lamp(0, 5, -4, (1., .74, .4), 17, True, 1.5)]
for i, (n, x, z, t) in enumerate((('a', -19, 14, 60), ('b', 18, 18, -70), ('a', 36, -2, -100), ('b', -30, -12, 80), ('a', -16, 36, 120), ('b', 16, 42, 220), ('a', -50, -46, 40), ('b', 34, -40, -30))): I.append(obj(H + 'building-home-%s-blue' % n, x, y(x, z) - .2, z, 8, t))
I += [obj(H + 'building-well-blue', 7, y(7, 8), 8, 5), obj(C + 'streetlight', -4, y(-4, 24), 24, 4.8, 190), sh('sphere', 15, 37.4, -30, (4, 4, 13), (.05, .1, .1), 30), sh('sphere', 0, 5.2, -15, (.5, .6, .5), warm, glow=1.8)]
r = rng(4)
for i in range(40): x, z = r.uniform(-26, 26), r.uniform(-30, 40); s = float(r.uniform(.1, .4)); I.append(sh('sphere', x, float(r.uniform(6, 24)), z, (s, s, s), (.7, 1., .95), glow=.4))
scene('chapel-in-the-reservoir', g, look((.05, .17, .17), (.06, .28, .28), (9, 84), (.32, .44, .43), (.16, .28, .25), 60, 20, flicker=1.2, wobble=1.4), I, L, spawn=(1, 22, 0), path=ring(26, 9, 7, y, (0, -14), start=-60, sweep=115), seconds=110, walk=dict(gravity=2.6, jumpheight=4, movespeed=2.6), max_edge=4,
      scatter=[dict(models=REEDS, count=700, scale=[6, 20], slope=1.5, solid=False), dict(models=['shape/dendrite'], count=26, scale=[7, 11], slope=1.5, spacing=6, color=[.14, .19, .15])])

# 26 --- the same chapel, no water, no air
g, y = land(150, 'craters', 9, 50, 7, (.46, .45, .45), 4, texture='moon', pads=[[0, -20, 24]]); b = y(0, -20)
I = chapel(0, b, -20, 21, (.86, .84, .8), tint=[1.05, 1.03, 1.]) + [pic('sphere', -58, 64, -230, (78, 78, 78), 'earth', turn=[18, 200, 12], glow=.75), sh('sphere', 0, b + 4.4, -19, (.6, .7, .6), warm, glow=1.8)]
I += [obj('nasa/apollo-lunar-module', 34, y(34, 14) - .1, 14, 7, 40, detail='high'), obj(C + 'bench', -9, b, -4, 5, 150)]
for i in range(30): x, z = 1.2 + .5*np.sin(i*.4) + (.2 if i % 2 else -.2) + i*1., -4 + i*.62; I.append(sh('box', x, y(x, z) - .1, z, (.26, .15, .5), (.2, .2, .21), 60))
scene('chapel-on-the-moon', g, look((.02, .02, .03), (0, 0, .01), (90, 700), (.2, .21, .27), (.86, .82, .76), 28, -38, stars=1), I, [lamp(0, b + 5, -19, (1., .74, .4), 15), lamp(0, b + 3, -7, (1., .76, .45), 10)], spawn=(9, 40, 8), path=ring(52, 10, 14, y, (0, -18)), seconds=120, max_edge=0, walk=dict(gravity=2.4, jumpheight=3, movespeed=3.4),
      scatter=[dict(models=ROCKS, count=260, scale=[2, 16], slope=1.5)])

# 27 --- a crossroads with no traffic
I, L = [sh('box', 0, .01, 0, (7, .04, 150), (.17, .17, .19)), sh('box', 0, .015, 0, (150, .04, 7), (.17, .17, .19))], []
for i in range(-9, 10):
    if abs(i) > 1: I += [sh('box', 0, .04, i*7, (.18, .03, 3), (.74, .72, .62)), sh('box', i*7, .045, 0, (3, .03, .18), (.74, .72, .62))]
I += [sh('box', k*1.1 - 2.75, .04, s*5, (.55, .03, 2), (.74, .72, .66)) for k in range(6) for s in (-1, 1)]
I += [slab(-7.6, 0, -8, 2.6, 1, 2.6, 'concrete', 1.6), m('christ-nazareth', -7.6, 1, -8, 3.3, 150, 'max', tint=[.92, .86, .78])] + [sh('box', -7.6 + a, 0, -8 + b, (.16, 5, .16), (.3, .22, .17)) for a in (-1.2, 1.2) for b in (-1.2, 1.2)]
I += [sh('ramp', -7.6, 5, -7.25, (3.4, 1.4, 1.5), (.34, .2, .16)), sh('ramp', -7.6, 5, -8.75, (3.4, 1.4, 1.5), (.34, .2, .16), 180)] + [obj(D + 'candle-lit' if i % 2 else D + 'candle-thin', -8.5 + i*.36, 1 if abs(i - 2.5) > 1.6 else 0, -6.4 if 0 < i < 5 else -7, .42) for i in range(6)]
for x, z, t, c in ((4.4, -5, 0, (.95, .14, .1)), (-4.4, 4.8, 180, (.95, .14, .1)), (-4.4, -4.8, 270, (.2, .95, .4)), (4.4, 5, 90, (.2, .95, .4))):
    a = np.radians(t); f = (np.sin(a), np.cos(a)); I += [sh('column', x, 0, z, (.16, 3.4, .16), (.24, .25, .26)), sh('box', x, 3, z, (.5, 1.5, .42), (.1, .11, .11), t)]
    I += [sh('sphere', x + .22*f[0], 4.02 - .44*k, z + .22*f[1], (.32, .32, .16) if t % 180 == 0 else (.16, .32, .32), (c if (k == 0) == (c[0] > .5) and k != 1 else (.16, .16, .15)), glow=1.4 if (k == 0) == (c[0] > .5) and k != 1 else 0) for k in range(3)]; L.append(lamp(float(x + 1.2*f[0]), 3.4, float(z + 1.2*f[1]), c, 9, True))
street(I, L, 9, 0, 6, 0, (1., .8, .55)); r = rng(17)
for i in range(16):
    x = -70 + i*9.4; I += [sh('box', x, 0, -13, (.2, 8, .2), (.22, .18, .16)), sh('box', x, 7.2, -13, (.14, .14, 1.8), (.22, .18, .16))]
    if i: I += [sh('box', x - 4.7, 7.3 - .25, -13 + k, (9.4, .05, .05), (.1, .1, .11)) for k in (-.8, .8)]
for i in range(18): x, z = float(r.choice([-1, 1])*r.uniform(14, 66)), float(r.choice([-1, 1])*r.uniform(16, 66)); q = float(r.uniform(5, 9)); I.append(sh('dendrite', x, -.1, z, (q, q, q), (.17, .16, .18), i*50))
scene('sorrow-at-the-junction', dict(floor(75, (.3, .3, .23), 'plain', 4)), look((.42, .38, .42), (.18, .2, .32), (18, 100), (.36, .35, .42), (.3, .24, .22), 9, -80, flicker=1.4), I, L + [lamp(-6.6, 3, -5.4, warm, 7, True)], spawn=(1.6, 11, 22), seconds=95, max_edge=4,
      path=[[2, 2, 15, -6, 2, -8], [-1.6, 1.8, 3, -7.6, 2.6, -8], [-5.4, 1.9, -1.2, -7.6, 2.9, -8], [-1.8, 2.3, -3, -7.6, 2.6, -8], [1, 4, -20, -5, 2, -4], [14, 5, -4, -6, 2, -6], [12, 3.4, 14, -5, 2, -5]])

# 28 --- saints, half unpacked
I, L = room(20, 22, 6, 'brick', 'concrete', 2.6, (.72, .68, .66), 4), []; straw = (.78, .64, .34); r = rng(28)
I += [slab(0, 0, -6, 20, 1.1, 10, 'concrete', 3), sh('steps', 8.4, 0, .1, (2.6, 1.1, 2.2), (.5, .5, .48)), sh('box', 0, 1.1, -10.9, (6, .5, .1), (1., .95, .84), glow=1.4)] + [sh('box', 0, 1.7 + i*.42, -10.85, (6.2, .38, .14), (.46, .5, .52)) for i in range(8)]
def crate(x, y, z, w, h, t=0):
    a = np.radians(t); f = lambda p, q: (x + p*np.cos(a) + q*np.sin(a), z - p*np.sin(a) + q*np.cos(a)); out = [slab(x, y, z, w, .1, w, 'planks', 1.4, (.95, .8, .62), turn=t)]
    for p, q, ww, dd, hh in ((-w/2, 0, .1, w, h), (w/2, 0, .1, w, h), (0, -w/2, w, .1, h), (0, w/2, w, .1, h*.28)): u, v = f(p, q); out.append(slab(u, y, v, ww, hh, dd, 'planks', 1.4, (.95, .8, .62), turn=t))
    for i in range(16): u, v = f(float(r.uniform(-w*.65, w*.65)), float(r.uniform(-w*.4, w*.95))); out.append(sh('box', u, y + (.1 if abs(v - z) < w/2 else .02), v, (.05, .1 + .25*r.random(), .9), straw, float(r.uniform(0, 180))))
    return out
I += crate(-4.2, 1.1, -5.2, 2, 1.5, 12) + crate(3.6, 1.1, -6, 2, 1.2, -16) + crate(-.2, 1.1, -8.3, 1.7, .9, 4) + crate(-6, 0, 4, 1.7, 1.2, 60)
I += [m('st-anna', -4.2, 1.2, -5.2, 3.3, 48, 'max', tint=[.96, .9, .84]), m('aaron', 3.6, 1.2, -6, 3.4, 138, 'high', tint=[1.1, 1.05, 1.]), m('angel', -.2, 1.2, -8.3, 2.7, 0, 'high', tint=[1.2, 1.1, .9], glow=.06), m('st-anna', -6, .1, 4, 2.2, 120, 'max', tint=[.96, .9, .84])]
I += [obj(D + 'crates-stacked', 7.4, 1.1, -8, .9, 10), obj(D + 'crates-stacked', -8, 1.1, -8.6, .9, 40), obj(D + 'box-large', 6.8, 0, 6.8, 1, 25), obj(D + 'box-large', 8, 0, 4.9, .8, -8), sh('box', 1.6, 1.1, -3.4, (.4, .8, .1), (.8, .5, .2)), sh('box', 4.6, 0, 5.4, (2.4, .16, 1.4), (.6, .48, .34), 30), sh('box', 5.3, .16, 4.6, (.1, 1.1, .8), (.7, .2, .16), 30)]
for x, z, on in ((-4, -3, 1), (4, -3, 1), (0, 6, 0)): I += [sh('box', x, 5, z, (.05, 1, .05), (.1, .1, .1)), sh('dome', x, 4.7, z, (1.1, .5, 1.1), (.26, .28, .3)), sh('sphere', x, 4.5, z, (.3, .3, .3), warm if on else (.3, .3, .3), glow=1.7*on)]; L += [lamp(x, 4.1, z, (1., .82, .56), 12, x > 0)]*on
scene('saints-in-storage', dict(floor(11, one), texture='concrete', color=[.62, .6, .58], bounds=[-10, -11, 10, 11], tile=3), look((.09, .08, .08), (0, 0, 0), (10, 50), (.3, .28, .29), (.04, .04, .05), flicker=.6), I, L + [lamp(0, 2, -9.6, (1., .92, .78), 8)], spawn=(0, 7.6, 0), seconds=85, max_edge=2,
      path=[[2.4, 2.2, 9, 0, 2.6, -6], [0, 2.4, 1.4, -2, 2.8, -6], [-1.2, 3, -2.4, 3.4, 3, -6], [1, 3, -3, -4, 3, -5.4], [.8, 2.9, -4.4, -.2, 2.8, -8.3], [4, 3.4, 2, -2, 2.4, -6]])

# 29 --- the guide has not come back
g, y = land(190, 'mountains', 52, 74, 31, (.5, .47, .46), 4.2, colors=dict(high=[.84, .87, .94], steep=[.36, .34, .36], path=[.58, .53, .48]), high=40, steep=1.15, pads=[[0, 0, 9, 66], [0, 46, 14, 40]], paths=[dict(points=[[0, 7], [16, 20], [2, 36], [-20, 60], [0, 96], [40, 110]], width=5)])
I, L = [], []; t = y(0, 0); r = rng(5)
for i in range(26): a = i*2.4; q = 2.3*(1 - i/26)**.7; x, z = polar(a, q); w = .75 + .4*r.random(); I.append(sh('box', x, t + 1.5*(i/26)**1.5 - .15, z, (w, .5, w*.8), [(.46, .44, .43), (.4, .39, .4)][i % 2], float(r.uniform(0, 90))))
I += [m('guides-bag', 0, t + 1.7, 0, 2, 20, 'max', tint=[1.35, 1.2, 1.05]), sh('column', -1.6, t, -.8, (.08, 3.6, .08), (.36, .26, .2), [6, 0, 9]), sh('box', -1.7, t + 2.9, -.8, (.9, .5, .04), (.75, .2, .16), 20)]
P = [(.8, t + 1.7, .5)] + [(3 + i*2.9 + .5*np.sin(i), 0, -2 - i*3.1 + np.sin(i*2)) for i in range(17)]; P = [P[0]] + [(x, y(x, z) + .12, z) for x, _, z in P[1:]]
I += [rod(a, b, .11, (.86, .5, .2)) for a, b in zip(P, P[1:])] + [sh('column', x, y(x, z) - .3, z, (.1, 1.3, .1), (.5, .5, .52)) for x, _, z in P[4::4]]
for i in range(30): a, q = r.uniform(0, 6.3), r.uniform(26, 150); x, z = polar(a, q); I.append(obj(H + ('cloud-big' if i % 3 else 'cloud-small'), x, 36 + 7*np.sin(i*1.7), z, float(r.uniform(8, 19)), i*40, glow=.1))
scene('guide-not-returned', g, look((.8, .84, .92), (.26, .42, .74), (50, 300), (.5, .52, .6), (.64, .56, .46), 30, 110), I, L, spawn=(.8, 5.6, 4), seconds=130, max_edge=0, walk=dict(movespeed=3.6, maxslope=1.4), scatter=[dict(models=ROCKS, count=300, scale=[4, 16], slope=1.6)],
      path=[[5, t + 3, 9, 0, t + 1.8, 0], [7, t + 4, -3, 0, t + 1.8, 0], [-3, t + 5, -9, 6, t - 2, 10], [-11, t + 9, 0, 0, t + 1, 0], [-20, t + 18, 24, 4, t - 6, -10], [6, t + 12, 30, 2, t - 1, -4]])

# 30 --- she dances for the empty seats
I, L = room(22, 30, 10, 'blank', 'blank', 5, (.3, .09, .1), 5), []; red = (.5, .08, .1)
I += [slab(0, 0, -10, 21, 1.2, 9.6, 'planks', 2.4, (.8, .62, .5)), sh('box', 0, 7.4, -5.4, (22, 2.6, .5), red), slab(0, 1.2, -14.6, 21, 8.8, .2, 'blank', 5, (.1, .1, .16))]
for s in (-1, 1): I += [sh('column', s*(7.6 + k*.75), 1.2, -5.6 - .3*(k % 2), (.95, 6.4, .8), red) for k in range(5)]; I += [sh('box', s*10.6, 2.6, 3 + k*4.6, (1.2, 1.2, 3.4), (.55, .4, .2)) for k in range(3)]
for row in range(6):
    for k in range(-4, 5):
        if k == 0: continue
        x, z = k*1.75, .4 + row*2.1; I += [sh('box', x, .1, z, (1.3, .42, .9), (.44, .07, .09)), sh('box', x, .1, z + .55, (1.3, 1.25, .2), (.38, .06, .08))]
for i in range(9): I.append(sh('sphere', -4 + i, 1.2, -5.5, (.3, .24, .3), warm, glow=1.4))
I += [sh('column', 0, 1.2, -9.6, (3.4, .12, 3.4), (.3, .24, .22)), pic('column', 0, 1.3, -9.6, (2.8, .03, 2.8), 'blank', color=(1., .92, .74), glow=.4), sh('box', 3.4, .5, 8.9, (.24, .02, .34), (.9, .87, .78), 20)]
mv = carried(I, m('terpsichore', 0, 1.34, -9.6, 3.7, 0, 'max', tint=[1.08, 1.02, .94], glow=.42), speed=7, light=(1., .9, .72), reach=9)
L += [lamp(0, 6, -8, (1., .92, .76), 11, strength=1.5), lamp(0, 2, -6.4, (1., .66, .4), 7, .3), lamp(-8, 4, 6, (.7, .3, .25), 9), lamp(8, 4, 6, (.7, .3, .25), 9)]
scene('dance-without-music', dict(floor(15, one), texture='carpet', color=[.8, .3, .3], bounds=[-11, -15, 11, 15], tile=2), look((.03, .015, .02), (0, 0, 0), (12, 52), (.27, .23, .25), (.03, .03, .04), flicker=.5), I, L, mv, spawn=(0, 11, 0), seconds=80, max_edge=2,
      path=[[0, 2.4, 13.4, 0, 3.4, -9], [0, 2.4, 4, 0, 3.4, -9.6], [3, 2.8, -3.4, 0, 3.4, -9.6], [4.4, 3, -8, 0, 3.4, -9.6], [-3.6, 3, -7.4, 0, 3.2, -9.6], [-5, 3.6, -1, 0, 2.4, 8]])

# 31 --- the heron beside black water
I, L = [], []
def still(t, dim=.45):
    I.append(t); q = dict(t, turn=[180, 180 - t['turn'][1] if t['model'].startswith('museum') else t['turn'][1], 0]); s = t['scale'] if t['model'].startswith('museum') else 0; q['pos'] = [t['pos'][0], round(-t['pos'][1] - s, 2), t['pos'][2]]
    if t['model'].startswith('shape'): q['color'] = [v*dim for v in t.get('color', one)]
    if t['model'].startswith('museum'): q['tint'] = [v*dim for v in t.get('tint', one)]; q['detail'] = 'high'
    q['glow'] = t.get('glow', 0)*.6; I.append(q)
for i in range(9): z = 16 - i*2.4; I += [slab(0, .3, z, 2.6, .16, 2.3, 'planks', 1.6, (.8, .66, .54))] + [sh('box', s*1.2, -1.4, z, (.18, 2.4, .18), (.24, .18, .15)) for s in (-1, 1)]
I += [slab(0, .3, -7.4, 8, .16, 6.4, 'planks', 1.8, (.8, .66, .54)), sh('column', 0, .46, -8, (2.4, .24, 2.4), (.4, .34, .32))]
still(m('courtesan', 0, .7, -8, 3.4, 0, 'max', tint=[1.05, 1., .95]))
r = rng(31); k = 0
for i in range(90):
    x, z = r.uniform(-26, 26), r.uniform(-40, 14)
    if abs(x) < 5.5 or k > 26: continue
    k += 1; q = float(r.uniform(.45, .8)); still(sh('box', x, .06, z, (q, q*1.15, q), (1., .74, .42), i*30, glow=1.)); I.append(sh('box', x, 0, z, (q*1.4, .06, q*1.4), (.2, .14, .1), i*30))
    if k % 2: L.append(lamp(float(x), 1.2, float(z), (1., .66, .34), 6, True))
for s in (-1, 1): still(sh('box', s*3.6, .46, -4.8, (.12, 3, .12), (.2, .15, .13))); still(sh('box', s*3.6, 2.4, -4.6, (.6, .8, .6), (1., .5, .3), glow=1.)); L.append(lamp(s*3.3, 2.4, -4.4, (1., .6, .36), 9, True))
for i in range(12): a = -1.4 + i*.255; still(sh('dendrite', 46*np.sin(a), -.1, -46*np.cos(a), (13, 13, 13), (.1, .1, .15), i*60))
still(pic('sphere', 26, 26, -96, (15, 15, 15), 'moon', color=(1., .95, .86), glow=.8), .5)
scene('heron', dict(floor(90, (0, 0, 0)), kind='none'), look((.05, .06, .1), (.01, .012, .035), (14, 140), (.27, .27, .36), (.12, .14, .2), 30, 160, stars=.8, flicker=.3), I, L, spawn=(0, 9, 0, .5), bounds=[-30, -44, 30, 18], seconds=100, max_edge=4,
      path=[[0, 2.3, 16, 0, 2, -8], [0, 2.1, 4, 0, 2.4, -8], [1.7, 2, -3.4, 0, 2.6, -8], [7, 4.4, 0, 0, 2, -8], [12, 5, -20, 0, 1, -6], [-10, 4, -16, 0, 1.6, -6], [-9, 2, 4, 0, 1.6, -9]])

# 32 --- the last train
I, L = [], []; Z = 40
for s in (-1, 1):
    I += [sh('box', s*1.9, .1, 0, (.12, .95, Z), (.62, .66, .64)), sh('box', s*1.9, 2.2, 0, (.12, .6, Z), (.7, .72, .68))] + [sh('box', s*1.9, 1.05, z, (.12, 1.15, .5 if k % 2 else 1.6), (.64, .67, .64)) for k, z in enumerate(np.arange(-19, 20, 2.7))]
    for j in range(4): I += [sh('box', s*1.5, .1, -13.5 + j*9, (.72, .45, 6.4), (.2, .3, .5)), sh('box', s*1.78, .55, -13.5 + j*9, (.16, .7, 6.4), (.2, .3, .5))]; I += [sh('box', s*.95, .1, -10 + j*9 + q, (.05, 2.4, .05), (.86, .72, .2)) for q in (-3, 2)]
    I.append(sh('box', s*.95, 2.3, 0, (.05, .05, Z), (.7, .7, .7)))
I += [slab(0, -.1, 0, 3.9, .2, Z, 'carpet', 1.6), sh('box', 0, 2.75, 0, (3.9, .12, Z), (.72, .73, .68)), sh('box', 0, 0, 19.9, (3.9, 2.9, .2), (.55, .58, .56)), sh('box', 0, 0, -19.9, (3.9, 2.9, .2), (.55, .58, .56)), sh('box', 0, 1.1, -19.75, (1, 1.1, .05), (.08, .1, .14))]
for z in np.arange(-17, 18, 5): on = int(z) not in (3, -7); I.append(sh('box', 0, 2.68, float(z), (.34, .08, 3), (1., .98, .86) if on else (.4, .4, .38), glow=1.*on)); L += [lamp(0, 2.3, float(z), (.95, .95, .78), 7.5, int(z) == 8)]*on
I += [m('immortal', 0, .1, -8, 2.7, 62, 'max', tint=[1.25, 1.2, 1.1], glow=.16)]; L.append(lamp(.4, 1.9, -5.9, (1., .85, .6), 5))
for s in (-1, 1):                                                                                                       # a station with its lights off, on both sides
    I += [slab(s*9.4, -.4, 0, 9, .5, 74, 'concrete', 3, (.42, .44, .46)), slab(s*14, 0, 0, .3, 5.4, 74, 'subway-tile', 2.4, (.42, .46, .46)), pic('box', s*13.8, 2, -8, (.1, .9, 5), 'departures', glow=.3)] + [slab(s*7.4, 0, z, .7, 5, .7, 'subway-tile', 1.4, (.36, .4, .4)) for z in range(-32, 33, 8)] + [obj(C + 'bench', s*11, .1, z, 5, 90) for z in (-14, 6)]
I.append(sh('box', 0, 5.2, 0, (29, .3, 74), (.12, .12, .13)))
mv = carried(I, sh('box', 90, 1.5, 0, (.8, .5, 3), (1., .8, .5), glow=1.6), 'orbit', 24, 85.4, light=(1., .78, .45), reach=15)
scene('immortal-commute', dict(floor(38, (.06, .06, .07), 'plain', 4), kind='none'), look((.03, .035, .045), (0, 0, 0), (9, 60), (.27, .28, .29), (.03, .03, .04), flicker=.9), I, L, mv, spawn=(0, 6, 0, .15), bounds=[-1.8, -19.6, 1.8, 19.6], seconds=80, max_edge=2,
      path=there([.3, 1.8, 17, 0, 1.4, -4], [-.4, 1.7, 7, 0, 1.2, -8], [.1, 1.9, -1.6, 0, 1.2, -8], [0, 2.1, -3.8, 0, 1, -9]))

# 33 --- serpents over the river
g, y = land(170, 'dunes', 9, 58, 3, (.4, .33, .3), 4.5, water=.4, water_color=[.36, .3, .4], colors=dict(shore=[.44, .37, .32]), paths=[dict(points=[[0, 170], [6, 90], [-8, 20], [8, -60], [0, -170]], width=26)])
h0 = height_function(dict(g, paths=[])); g['pads'] = [[float(np.interp(z, [-170, -60, 20, 90, 170], [0, 8, -8, 6, 0])), z, 17, -2.4] for z in range(-160, 161, 20)] + [[36, 66, 11, 3]]; g['paths'] = [dict(points=[[38, 160], [36, 66], [32, 0], [46, -70], [38, -160]], width=5)]
h_ = height_function(g); y = lambda x, z: float(h_(np.float64(x), np.float64(z))); I, L = [], []
for i in range(7):
    z = 44 - i*30; x = float(np.interp(z, [-170, -60, 20, 90], [0, 8, -8, 6])); q = 40 + 5*np.sin(i*2); I.append(m('serpent', x + 4*(-1)**i, -4, z, q, 90*(-1)**i + 12*np.sin(i*3), 'max' if i < 2 else 'high' if i < 4 else 'low', tint=[1.7, 1.3, 1.15])); L.append(lamp(x, 8, z + 5, (1., .55, .4) if i % 2 else (.8, .6, 1.), 17))
for i in range(14): z = 78 - i*12; x = float(np.interp(z, [-160, -70, 0, 66, 160], [38, 46, 32, 36, 38])) - 5; I += [sh('column', x, y(x, z) - .2, z, (.2, 2.6, .2), (.24, .18, .17)), sh('sphere', x, y(x, z) + 2.3, z, (.5, .6, .5), (1., .7, .4), glow=1.4)]; L += [lamp(x, y(x, z) + 2.4, z, (1., .66, .36), 8, True)]*(i % 2)
scene('serpent-river', g, look((.62, .4, .42), (.17, .16, .34), (36, 260), (.4, .36, .46), (.6, .36, .28), 9, -75, stars=.4), I, L, spawn=(33, 72, 24), seconds=140, max_edge=0, walk=dict(movespeed=4.4, maxslope=1.3), scatter=[dict(models=REEDS, count=420, scale=[5, 11], height=[-.8, 1.2], slope=1, solid=False)],
      path=[[30, y(30, 86) + 5, 86, 0, 16, 20], [20, 8, 58, -4, 20, 10], [-22, y(-22, 30) + 11, 30, 0, 20, -20], [-14, 14, -14, 4, 18, -60], [22, 12, -58, 0, 16, -10], [38, y(38, -10) + 16, -10, 0, 18, 10]])

# 34 --- the cauldron, and the door in its leg
I, L = [m('ding', 0, 0, -4, 46, 0, 'max', tint=[1.35, 1.3, 1.15])], []
for i in range(14):
    x, z = polar(i*2*np.pi/14 + .1, 8.6); z -= 4; I += [sh('column', x, 0, z, (1.5, .45, 1.5), (.24, .22, .22)), sh('cluster', x, .35, z, (.95, 1.2, .95), (1., .5, .16), i*70, glow=1.3)]; L += [lamp(x, 1.8, z, (1., .56, .24), 9, True)]*(i % 2)
for i in range(22): a = i*2*np.pi/22; x, z = polar(a, 44); I.append(slab(x, 0, z - 4, 13.4, 60, 1, 'brick', 5, (.4, .38, .4), turn=float(np.degrees(a))))
for a in (.83, 1.72 + np.pi, 2.73):                                                                                         # each leg has a door; one stands open
    x, z = polar(a, 14.2 - 2.7); z -= 4; t = float(np.degrees(a)) + 180; hot = a < 1; I += [sh('box', x, 0, z, (2.2, 3.6, .5), (.2, .17, .15), t), sh('box', x - .2*np.sin(a), 0, z - .2*np.cos(a), (1.5, 3, .4), (1., .82, .55) if hot else (.3, .24, .18), t, glow=1.2*hot)]
    if hot: L.append(lamp(x - 1.6*float(np.sin(a)), 2, z - 1.6*float(np.cos(a)), (1., .8, .5), 9))
I += [sh('column', 0, 0, -4, (6, .4, 6), (.32, .3, .3)), sh('steps', 0, 0, -.2, (3, .4, 1.6), (.36, .34, .34))]
mv = carried(I, sh('sphere', 0, 5, -4, (1.7, 1.7, 1.7), (1., .74, .42), glow=1.2), bob=1, speed=6, light=(1., .62, .3), reach=26); L += [lamp(0, 34, 18, (.5, .6, .8), 34), lamp(-22, 14, 10, (.45, .5, .75), 26)]
scene('cauldron', dict(floor(44, (.27, .25, .25), tile=4), bounds=[-44, -48, 44, 40]), look((.05, .04, .045), (.02, .02, .03), (20, 110), (.42, .38, .4), (.06, .06, .08), flicker=1), I, L, mv, spawn=(-3, 26, -6), bounds=[-40, -44, 40, 36], seconds=110, max_edge=4,
      path=[[-3, 2.4, 3, 2, 12, -8], [-22, 5, 12, 0, 13, -4], [-20, 17, 26, 0, 20, -4], [10, 30, 31, 0, 24, -4], [31, 12, 12, 0, 14, -4], [-2, 5, 26, 0, 13, -4], [-2, 2, 7, -2, 9, -8]])

# 35 --- pieces no one has placed
I, L = room(9, 10, 3.4, 'wallpaper', 'concrete', 2, (.44, .5, .52), 3), []; r = rng(35)
I += [slab(0, .88, -1.8, 5, .1, 1.9, 'planks', 1.8, (.9, .74, .6))] + [sh('box', x, 0, z, (.14, .88, .14), (.3, .22, .17)) for x in (-2.3, 2.3) for z in (-2.6, -1)]
I += [m('torso-woman', -.35, .98, -2.1, 1.35, -8, 'max', tint=[1., .97, .92]), m('myrina-figure', 1.35, .98, -2.1, .62, -20, 'max', tint=[1.15, 1.05, .98]), sh('box', 1.35, .98, -2.1, (.3, .02, .3), (.2, .2, .2)), sh('box', .42, .985, -1.25, (.02, .015, .34), (.8, .82, .84), 38), sh('box', .46, .985, -1.25, (.02, .015, .34), (.8, .82, .84), 32)]
I += [sh('column', -1.9, .98, -2.4, (.36, .05, .36), (.18, .2, .22)), rod((-1.9, 1, -2.4), (-1.6, 1.75, -2.2), .05, (.2, .22, .24)), rod((-1.6, 1.75, -2.2), (-1.05, 2.05, -1.9), .05, (.2, .22, .24)), sh('dome', -1, 1.88, -1.86, (.42, .26, .42), (.18, .3, .26)), sh('sphere', -1, 1.8, -1.86, (.18, .16, .18), (1., .95, .8), glow=1.8)]
def tray(x, y, z, n, w=1., d=.7): 
    c = [(.82, .74, .62), (.72, .5, .38), (.84, .82, .78)][int(r.integers(0, 3))]; out = [sh('box', x, y, z, (w, .04, d), (.26, .28, .3))]
    return out + [sh('box' if r.random() < .6 else 'ramp', x + float(r.uniform(-w*.42, w*.42)), y + .04, z + float(r.uniform(-d*.38, d*.38)), (float(r.uniform(.05, .17)), float(r.uniform(.03, .09)), float(r.uniform(.05, .14))), c, float(r.uniform(0, 180))) for _ in range(n)]
I += tray(-1.3, .98, -1.2, 12) + tray(1.35, .98, -1.2, 14, .9, .6)
for k, z in enumerate((-3, -.6, 1.8)):
    for h in (.5, 1.1, 1.7, 2.3): I += [sh('box', -4.05, h - .05, z, (.8, .05, 2.2), (.32, .32, .33))] + (tray(-4.05, h, z - .5, 7, .7, .9) + tray(-4.05, h, z + .55, 6, .7, .9))
I += [obj(F + 'chair-stool-wood', -.2, 0, -.2, 1.05), sh('box', 0, 1.3, -4.95, (2.4, 1.5, .1), (.08, .11, .2), glow=.35), sh('box', 0, 1.3, -4.9, (.07, 1.5, .1), (.4, .38, .36)), obj(F + 'cabinet-medium', 3.6, 0, 1.4, 1, -90), pic('box', 4.45, 1.7, -1, (.06, 1, .8), 'typed-page', glow=.05), pic('box', 4.45, 1.6, .2, (.06, 1.2, 1), 'graph-paper'), sh('box', 3.9, 0, -3.8, (1, 2.4, .8), (.86, .85, .83))]
scene('fragments', dict(floor(5, (.42, .4, .38), 'checks', 1, color2=(.36, .35, .34)), bounds=[-4.5, -5, 4.5, 5]), look((.03, .035, .045), (0, 0, 0), (5, 26), (.2, .21, .25), (.03, .03, .05), flicker=.2), I, [lamp(-.95, 1.7, -1.5, (1., .92, .74), 4.6, strength=1.1), lamp(0, 2, -4.2, (.35, .45, .8), 5), lamp(2.4, 2.4, 1.6, (.8, .7, .6), 5, strength=.5)], spawn=(.6, 3.4, 0), seconds=70, max_edge=1,
      path=[[1.8, 1.8, 3.6, 0, 1.3, -2], [.8, 1.6, .6, 0, 1.5, -2], [-1, 1.7, .4, 0, 1.4, -2], [-1.6, 1.5, .2, -.6, 1.2, -1.6], [-2.4, 1.8, 2, -4, 1.4, -2], [.4, 2.4, 3, .4, 1, -1.6]])

# 36 --- a quiet neighbourhood
I, L = [], []; r = rng(36)
for i in range(8):
    x = (i//2 - 1.5)*34 + (8 if i % 2 else -8)
    for j in range(9):
        z = 58 - j*14; t = 90 if i % 2 == 0 else -90; hero = i in (4, 5) and j < 4; I.append(m('cinerary-box', x, .1, z, 8, t, 'high' if hero else 'low', tint=[[.94, .9, .86], [.8, .84, .88], [.9, .84, .78]][(i*j) % 3])); f = -1 if i % 2 else 1
        lit = r.random() < .62; I += [sh('box', x + f*4.1, 2.3, z, (.3, .4, .3), (1., .76, .44) if lit else (.3, .3, .3), glow=1.5*lit), sh('box', x + f*5.4, .02, z, (2.4, .06, 1.4), (.36, .36, .38)), sh('box', x + f*6.6, 0, z + 4, (.1, 1, .1), (.6, .6, .58)), sh('box', x + f*6.6, 1, z + 4, (.24, .3, .5), (.6, .2, .16) if j % 3 else (.7, .7, .68))]
        if lit and (hero or r.random() < .3): L.append(lamp(x + f*5, 2.4, z, warm, 8.5))
for i in range(4): x = (i - 1.5)*34; I.append(sh('box', x, .01, 2, (6.4, .05, 136), (.14, .14, .16))); I += [obj(C + 'car-sedan' if k % 2 else C + 'car-hatchback', x + 2.2, .3, 40 - k*46 + i*9, 4.4, 180) for k in range(2)]
I += [sh('box', 0, .012, z, (136, .05, 6), (.14, .14, .16)) for z in (66, -68)]
for i, (x, z) in enumerate(((13.6, 51), (20.4, 23), (13.6, -5), (20.4, -33), (-20.4, 37), (-13.6, 9))): street(I, L, x, 0, z, 0 if x in (20.4, -13.6) else 180, flicker=i == 2, on=i != 1)
I += [m('urn', 18, 0, -88, 34, 0, 'high', tint=[.8, .8, .9]), m('urn', -46, 0, -82, 24, 40, 'low', tint=[.8, .8, .9])]
scene('cinerary-suburb', dict(floor(84, (.17, .22, .16), 'plain', 4), bounds=[-74, -96, 74, 72]), look((.1, .1, .17), (.02, .025, .07), (20, 150), (.3, .31, .4), (.16, .18, .26), 30, 200, stars=.6, flicker=.4, bits=5), I, L, spawn=(16, 46, 0), seconds=130, max_edge=5, walk=dict(movespeed=3.2),
      path=[[17, 2.2, 62, 17, 2.6, 30], [16, 2, 34, 24, 2.6, 20], [18, 2.2, 8, 10, 2.4, -4], [17, 4, -22, 18, 8, -80], [17, 14, -52, 17, 1, 0], [0, 22, -10, 20, 0, 24], [5, 16, 44, 17, 1, 10]])

# 37 --- farewell street, after closing
I, L = [], []; r = rng(37); tones = [(.7, .66, .62), (.62, .5, .46), (.56, .58, .62), (.72, .64, .5)]
I += [sh('box', s*5.4, 0, -14, (3, .16, 96), (.36, .35, .36)) for s in (-1, 1)] + [sh('box', 0, .012, 24 - i*7, (.2, .03, 3), (.66, .64, .56)) for i in range(12)]
for s in (-1, 1):
    for i in range(9):
        z = 26 - i*9; h = 7 + 1.4*((i*3 + (s > 0)) % 4); c = tones[(i*2 + (s > 0)) % 4]; x = s*10.4; I += [slab(x, 3.6, z, 7, h - 3.6, 8.96, 'brick', 3, c), slab(x + s*2, 0, z, 3, 3.6, 8.96, 'brick', 3, c)] + [slab(s*7.7, 0, z + q, 1.6, 3.6, .7, 'brick', 1.6, c) for q in (-4.1, 4.1)]
        I += [sh('box', s*6.8, 3.1, z, (.3, .7, 7.6), [(.2, .3, .28), (.36, .16, .16), (.18, .2, .32)][(i + (s > 0)) % 3]), slab(s*7.8, .1, z, 1.8, .6, 7.6, 'planks', 2, (.5, .42, .36))]
        for q in (-2.4, 2.4): I.append(sh('box', s*6.86, 5, z + q, (.12, 1.7, 1.2), (1., .8, .5) if r.random() < .16 else (.1, .11, .15), glow=.6 if r.random() < .16 else .03))
        shown = (i + (s > 0)) % 2 == 0
        if shown: I += [sh('box', s*8.76, .7, z, (.1, 2.5, 7.4), (.95, .84, .66), glow=.32), m('grave-stele', s*7.75, .7, z, 2.35, -90*s, 'high' if i < 4 else 'low', tint=[.92, .88, .82])]; L.append(lamp(s*6.9, 2.4, z, (1., .86, .62), 8, (i, s) == (2, 1)))
        else: I.append(sh('box', s*8.7, .7, z, (.1, 2.5, 7.4), (.1, .1, .12)))
for i, z in enumerate((20, 2, -16, -34, -52)): street(I, L, 4.4 if i % 2 else -4.4, .16, z, 0 if i % 2 else 180, on=i != 3, flicker=i == 1)
I += [obj(C + 'bench', -5.6, .16, 6, 5, 90), obj(C + 'trash-b', 5.8, .16, 9, 6), obj(C + 'trafficlight-a', 4.2, .16, -56, 4.6, 180), slab(0, 0, -61, 34, 9, 1, 'brick', 3, (.4, .38, .4))]
scene('farewell-street', dict(floor(62, (.13, .13, .15), 'plain', 4), bounds=[-14, -62, 14, 34]), look((.07, .07, .11), (.015, .015, .04), (14, 90), (.26, .26, .33), (.07, .08, .12), stars=.3, flicker=.5), I, L, spawn=(-1, 25, 0), bounds=[-7.5, -58, 7.5, 32], seconds=110, max_edge=3,
      path=there([1, 2, 30, -4, 2, 14], [-2, 1.9, 17, 7, 1.9, 8], [2, 1.9, 4, -7, 1.9, -1], [-2, 1.9, -12, 7, 1.9, -19], [1, 2.6, -28, -3, 2, -40]))

# 38 --- marooned
g, y = land(150, 'island', 5.5, 52, 23, (.38, .4, .27), 4, water=0, water_color=[.2, .29, .36], colors=dict(shore=[.62, .56, .43], steep=[.37, .34, .32], path=[.5, .44, .33]), steep=.8, pads=[[0, 0, 13, 5], [0, 62, 9, 1.4], [-30, -70, 40, -2]], paths=[dict(points=[[0, 62], [10, 40], [4, 18], [0, 0]], width=4)]); b = y(0, 0)
I, L = [m('philoctetes', 3.4, b, -4, 4.4, -14, 'max', tint=[.88, .82, .74]), pic('dome', -5.6, b - .4, -4.6, (10.4, 6.4, 10.4), 'concrete', (4, 2, 1), (.52, .47, .42), turn=[0, 24, 0])], [lamp(.2, b + 1.4, 2.6, (1., .6, .3), 14, True, 1.5), lamp(-5, b + 2.4, -4, (1., .5, .24), 7, .3)]
I += [sh('cluster', .2, b, 2.6, (1, 1.2, 1), (1., .52, .18), glow=1.4)] + [obj(H + 'tree-single-a-cut', .2 + 1.6*np.sin(a), b, 2.6 + 1.6*np.cos(a), 2.4, a*60) for a in (.6, 2.6, 4.8)] + [obj(D + 'bed-floor', -5.8, b, -5.6, .8, 24), rod((2, b, 1), (2.9, b + 2.4, -.4), .08, (.4, .28, .18)), sh('ring', 2.6, b, 3.4, (.9, .9, .3), (.36, .24, .16), [70, 0, 0])]
def ship(x, z, turn, q, c, dark=1.):
    """A sailing ship, far off."""
    a = np.radians(turn); at = lambda d, h, w=0: (x + q*(d*np.sin(a) + w*np.cos(a)), q*h, z + q*(d*np.cos(a) - w*np.sin(a))); out = [sh('box', *at(0, -.5), (2.4*q, 2.6*q, 11*q), c, turn), sh('box', *at(6, .4), (1.6*q, 1.7*q, 2.6*q), c, turn), sh('box', *at(-4.6, 2), (2.5*q, 1.4*q, 2.4*q), c, turn)]
    for d, h in ((3, 9), (-.6, 11), (-4, 8)): out += [sh('box', *at(d, 1.6), (.22*q, h*q, .22*q), c, turn)] + [sh('box', *at(d, 1.6 + h*f), (h*.55*q*(1.2 - f*.5), h*.26*q, .2*q), [v*dark for v in (.8, .76, .68)], turn) for f in (.24, .56)]
    return out
I += ship(-30, -168, 78, 3, (.16, .14, .15)); I += [obj(D + 'crates-stacked', 6, y(6, 66), 66, .8, 20), obj(D + 'barrel-large', -4, y(-4, 64) + .7, 64, .8, [90, 30, 0])] + [rod((8 + i*.9, y(8 + i, 70) - .3, 70 + i), (9.6 + i*.9, y(8 + i, 70) + 2.6 - .3*i, 71 + i), .22, (.34, .26, .2)) for i in range(5)]
scene('marooned', g, look((.6, .52, .5), (.24, .28, .44), (40, 300), (.42, .4, .46), (.52, .4, .32), 11, 150), I, L, spawn=(3.6, 17, 6), seconds=130, max_edge=3, walk=dict(movespeed=3.6, maxslope=1.2), scatter=[dict(models=TREES, count=150, scale=[4, 7], height=[2.6, 12], slope=.8, spacing=5, area=[60, 50, 75]), dict(models=ROCKS, count=420, scale=[5, 22], height=[-1.5, 30], slope=2)],
      path=[[5, y(5, 22) + 2.8, 22, 0, b + 2, -2], [3, b + 2, 8, 2.4, b + 2, -4], [6, b + 2.4, 1.6, -3, b + 1.6, -3], [12, y(12, -8) + 7, -10, -2, b, 0], [2, y(2, -24) + 13, -24, -30, 6, -168], [-24, y(-24, 0) + 9, 0, 2, b, -2], [-12, y(-12, 26) + 6, 26, 0, b + 1, 0]])

# 39 --- where ships are taken apart
g, y = land(190, 'marsh', 1.6, 50, 5, (.44, .37, .3), 5, water=.2, water_color=[.36, .37, .38], colors=dict(shore=[.36, .31, .27]), pads=[[0, -34, 88, .8], [0, 70, 40, 2.4], [0, -180, 50, -3]])
I, L = [m('ship-model', -8, -1.8, -40, 150, [-77, 8, 0], 'max', tint=[.86, .76, .68]), m('ship-engine', 34, y(34, 40) - 1, 40, 19, [0, 30, 0], 'high'), m('ship-engine', 8, 1.4, 52, 15, [84, 66, 0], 'high', tint=[1.1, .9, .8]), m('anchor', -26, 1.6, 40, 11, [-18, 34, 0], 'max')], []; r = rng(39)
for i in range(11): z = 24 - i*8.5; q = 26 - abs(i - 5)*1.6; I.append(sh('ring', -72, -q*.42, z, (q, q, 5), (.34, .24, .2)) if i % 4 != 3 else sh('box', -72, .4, z, (q*.5, .8, 1.4), (.34, .24, .2), 14))
for x, z in ((62, -10), (-46, -84)): I += [sh('box', x, 0, z, (1.8, 34, 1.8), (.5, .36, .16)), sh('box', x - 9, 33, z, (40, 1.6, 1.6), (.5, .36, .16)), sh('box', x - 24, 13, z, (.16, 20, .16), (.14, .13, .13)), sh('box', x - 24, 10.6, z, (5, 2.6, 7), (.4, .26, .2), 30), sh('box', x + 9, 29.4, z, (4, 4, 4), (.3, .3, .3))]
for i in range(34):
    x, z = r.uniform(-60, 58), r.uniform(26, 88)
    if abs(x - 2) < 6: continue
    w = float(r.uniform(1, 5)); I.append(pic('box', x, y(x, z) - .5, z, (w, float(r.uniform(.4, 3)), w*.7), 'concrete', (2, 1, 1), [(.62, .36, .24), (.44, .34, .3), (.3, .38, .42)][i % 3], [float(r.normal()*14), float(r.uniform(0, 180)), float(r.normal()*14)]))
for i in range(9): x, z = 11 - i*.4, 78 - i*7; I += [sh('ring', x, y(x, z) - .1, z, (2.6, 2.6, 1.8), (.27, .2, .17), [90 if i % 2 else 0, 30, 0])]
for x, z in ((14, 34), (-10, 28), (-34, 60), (40, 66)): I.append(sh('cluster', x, y(x, z), z, (1.3, 1.5, 1.3), (1., .55, .2), glow=1.3)); L.append(lamp(x, y(x, z) + 2, z, (1., .56, .26), 16, True))
scene('shipbreakers', g, look((.72, .6, .48), (.42, .4, .42), (36, 270), (.42, .37, .36), (.5, .38, .27), 14, 60, dither=1.2), I, L, spawn=(2, 74, 4), seconds=140, max_edge=6, walk=dict(movespeed=4.6, maxslope=1.6),
      path=[[4, 6, 92, 0, 7, 0], [-8, 7, 62, 6, 8, 40], [-5, 14, 30, -6, 3, -30], [30, 26, -6, -14, 2, -46], [-10, 44, -64, -4, 0, 0], [-52, 27, -20, 0, 2, -20], [-44, 13, 48, -20, 6, 36], [-20, 9, 80, 6, 8, 40]])

# 40 --- the engine room, the wrong way up, and the wheel it was steering by
I, L = [], []; r = rng(40); rust = (.42, .27, .2); grey_ = (.3, .31, .32)
for i in range(12): z = 26 - i*5; I.append(sh('ring', 0, -4.6, z, (25, 25, 5), rust))                                             # the ribs; the floor is what used to be the port side
for i in range(11):
    z = 23.5 - i*5
    for a in range(-4, 5):
        if (i*5 + a*3) % 11 == 0: continue                                                                                 # plates gone
        t = a*20; I.append(sh('box', 10.6*np.sin(np.radians(t)), 7.6 + 10.6*np.cos(np.radians(t)), z, (3.9, .25, 4.9), [(.3, .22, .19), (.25, .22, .22)][(i + a) % 2], [0, 0, -t]))
for i, (x, z, k) in enumerate(((-5, 14, 1.), (5.4, 6, 1.), (-5.2, -3, .9), (5, -12, 1.))): I.append(m('ship-engine', x, .1, z, 7.4*k, [90, 90 if x < 0 else -90, 0], 'max' if i == 1 else 'high', tint=[1.05, .95, .9])); I.append(sh('box', x*.62, 1.3, z, (.2, 1.5, 1.5), (1., .5, .18), glow=1.1)); L.append(lamp(x*.4, 2, z, (1., .54, .24), 9.5, True))
for s in (-1, 1):                                                                                                         # what were floors are walls now, and the doors lie on their sides
    for i in range(4): z = 21 - i*12; I += [pic('box', s*2.9, 3.6, z, (.2, 6.4, 7), 'graph-paper', (1, 5, 5), (1.2, 1., .8)), sh('box', s*2.7, 5.2, z, (.14, 1.2, 2.6), (.16, .15, .16)), rod((s*2.6, 3.2, z - 3.4), (s*2.6, 9.4, z + 3), .1, (.62, .5, .2))]
for i in range(5): x, h = (-7, -8.2, 7.6, 8.4, 0)[i], (4, 7, 5, 8, 14.6)[i]; I.append(sh('box', x, h, -1, (.45, .45, 52), [(.5, .2, .16), (.4, .42, .4), (.5, .42, .2)][i % 3]))
I += [rod((r.uniform(-4, 4), 16, z), (r.uniform(-3, 3), 9, z + 2), .08, (.16, .15, .15)) for z in range(-26, 24, 6)] + [sh('box', 0, 0, -30.4, (1.2, .25, 4), grey_)]
I += [m('ship-wheel', 0, -.4, -76, 44, 0, 'max'), sh('box', 0, .02, -52, (5, .06, 42), (.34, .33, .31))]
for i in range(9): x = float(r.choice([-1, 1])*r.uniform(12, 40)); z = float(r.uniform(-90, -44)); q = float(r.uniform(6, 10)); I.append(sh('dendrite', x, -.1, z, (q, q, q), (.2, .19, .2), i*50))
I += [slab(x, 0, z, 16, h, 10, 'night-windows', 9, (.5, .54, .6)) for x, z, h in ((-46, -104, 32), (44, -110, 38), (-22, -132, 27), (24, -138, 34))] + [obj(C + 'car-taxi', 9, .3, -60, 4.4, 50), obj(C + 'bench', -7, 0, -54, 5, 60)]
scene('engine-room', dict(floor(150, (.3, .29, .27), 'plain', 5), bounds=[-60, -150, 60, 32]), look((.56, .58, .6), (.4, .45, .52), (24, 190), (.32, .31, .32), (.5, .44, .38), 40, 20, flicker=.9), I, L, spawn=(0, 22, 0), bounds=[-46, -100, 46, 27], seconds=120, max_edge=4,
      path=there([0, 2.4, 25, 0, 3, 0], [.6, 2.2, 10, 3, 2, 3], [-.4, 2.4, -8, 0, 5, -40], [0, 3, -26, 0, 20, -76], [-12, 5, -46, 0, 21, -76], [-26, 9, -62, 0, 20, -76]))

# 41 --- the figurehead without her ship
g, y = land(170, 'flat', 1, 60, 2, (.42, .46, .32), 4.5, water=9, water_color=[.86, .88, .92], colors=dict(steep=[.36, .34, .35], path=[.52, .48, .4]), steep=.6, pads=[[0, 46, 34, 26], [0, 14, 14, 24], [0, 110, 60, 27]], paths=[dict(points=[[10, 130], [8, 80], [0, 46], [0, 16]], width=4)])
b = y(0, 4); I, L = [m('figurehead', 0, b - .3, 4, 13, 58, 'max')], []; r = rng(41)
for i in range(30): a, q = r.uniform(-1.9, 1.9), r.uniform(48, 140); x, z = float(q*np.sin(a)), float(4 - q*np.cos(a)); I.append(obj(H + ('cloud-big' if i % 3 else 'cloud-small'), x, 9 + 3*r.random(), z, float(r.uniform(9, 20)), i*33, glow=.12))
for i in range(9): x = -9 + i*2.2; I.append(sh('box', x, y(x, 12) - .1, 13 + 2*np.sin(i), (.16, 1.2, .16), (.34, .28, .24)))
I += [rod((-9 + i*2.2, y(0, 12) + .8, 13 + 2*np.sin(i)), (-6.8 + i*2.2, y(0, 12) + .8, 13 + 2*np.sin(i + 1)), .06, (.62, .56, .46)) for i in range(8) if i != 4]
I += [obj(C + 'bench', 5, y(5, 22), 22, 5.4, 190), obj(H + 'building-home-a-red', -17, y(-17, 48) - .1, 48, 8, 60), sh('box', -13.2, y(-17, 48) + 1.2, 45.6, (.8, .9, .8), (1., .8, .5), 60, glow=.9)]; L += [lamp(-11, y(-17, 48) + 2, 45, warm, 10), lamp(3, b + 4, 11, (1., .9, .8), 13)]
scene('figurehead', g, look((.82, .83, .88), (.42, .5, .68), (34, 240), (.5, .5, .56), (.56, .48, .42), 22, 60), I, L, spawn=(5, 27, 10), seconds=120, max_edge=4, walk=dict(movespeed=3.4, maxslope=1.5), scatter=[dict(models=REEDS, count=300, scale=[2, 5], height=[22, 40], slope=.6, solid=False), dict(models=ROCKS, count=90, scale=[3, 12], height=[20, 40], slope=2)],
      path=[[9, y(9, 30) + 3, 30, 0, b + 6, 4], [6, b + 3, 16, 0, b + 7, 4], [17, b + 5, 0, 0, b + 7, 5], [10, b + 7, -17, 0, b + 7, 5], [-12, b + 8, -15, 0, b + 7, 5], [-21, b + 10, 12, 0, b + 5, 4], [-7, y(-7, 34) + 6, 36, 0, b + 5, 4]])

# 42 --- someone is still breathing down there
I, L = room(22, 32, 8, 'pool-tile', 'caustics', 2.2, (.62, .72, .74), 5), []; top = 2.6; tone = (.66, .8, .82)
I += [slab(s*8, 0, 0, 6, top, 32, 'pool-tile', 1.6, tone) for s in (-1, 1)] + [slab(0, 0, s*13.5, 10, top, 5, 'pool-tile', 1.6, tone) for s in (-1, 1)] + [slab(3.6, 0, 10.6 - i*.5, 2.8, top - (i + 1)*.29, .5, 'pool-tile', 1.6, tone) for i in range(8)]
I += [sh('box', x, .01, 0, (.3, .03, 20), (.08, .16, .24)) for x in (-2.4, 2.4)] + [m('diving-helmet', 0, 0, -4.4, 2.1, 0, 'max', tint=[1.15, 1.1, 1.05])]; r = rng(42)
for i in range(34): h = 2.1 + 5.6*(i/34)**1.1; q = .1 + .3*r.random()*(.5 + i/34); I.append(sh('sphere', .5*np.sin(i*1.7)*(h/5), h, -4.6 + .5*np.cos(i*2.3)*(h/5), (q, q, q), (.75, .95, 1.), glow=.7))
I += [sh('box', s*10.95, 5.4, 11 - i*7.4, (.12, 1.8, 4.4), (.4, .56, .66), glow=.4) for s in (-1, 1) for i in range(4)] + [sh('box', 0, top, -11.4, (1.2, .5, 1.2), (.62, .66, .66)), sh('box', 0, top + .5, -10.4, (.7, .1, 3.4), (.2, .4, .46)), obj(F + 'chair-b', 7, top, 6, 1, -70), rod((.9, .1, -5), (4.9, .1, -8), .12, (.7, .5, .2)), rod((4.9, .1, -8), (5.2, 2.7, -8.2), .12, (.7, .5, .2)), rod((5.2, 2.66, -8.2), (10.4, 2.66, -9), .12, (.7, .5, .2)), sh('box', 10, top, -9.4, (1, 1.2, 1.4), (.5, .22, .16)), sh('ring', 10, top + 1.2, -9.4, (.8, .8, .4), (.7, .56, .24))]
mv = carried(I, sh('sphere', .1, 3.4, -4.4, (.7, .7, .7), (.8, 1., 1.), glow=.9), bob=1.1, speed=14, light=(.55, .95, 1.), reach=10); L += [lamp(0, 1.6, -2.8, (.6, .95, 1.), 7, True), lamp(-7, 6, 8, (.5, .66, .75), 12), lamp(7, 6, -8, (.5, .66, .75), 12), lamp(0, 6.6, 0, (.4, .8, .9), 11, True)]
scene('the-diver', dict(floor(16, one), texture='pool-tile', color=[.66, .8, .82], bounds=[-11, -16, 11, 16], tile=1.6), look((.05, .11, .13), (0, .02, .03), (9, 48), (.26, .33, .35), (.04, .06, .07), flicker=1.2), I, L, mv, spawn=(-1, 9, 0), seconds=80, max_edge=2.4,
      path=[[-7, 4.4, 13.6, 0, 1.4, -4], [-1.6, 1.8, 7, 0, 1.4, -4.4], [1.6, 1.4, -.6, 0, 1.3, -4.4], [-3, 3.6, -3.2, 0, 1.8, -4.4], [-7, 4.6, -4, 0, 2.6, -4.4], [-6.6, 5, 7, 0, 2, -4]])

# 43 --- rooms, each smaller than the last
I, L = [m('ammonite', 0, -5, -44, 78, 0, 'max', tint=[1.05, 1., .95])], []; k = 0
for i in range(26):
    a = i*.47; q = 17*np.exp(-i*.082); x, z = float(q*np.sin(a)), float(q*np.cos(a)) - 1; w = q*.62; t = float(np.degrees(a)) + 90; I.append(sh('arch', x, 0, z, (w, w*1.05, w*.7), [(.74, .7, .72), (.6, .62, .7)][i % 2], t))
    if i % 3 == 1: I.append(sh('sphere', x, w*.8, z, (w*.09, w*.09, w*.09), (1., .85, .6), glow=1.5)); L.append(lamp(x, w*.7, z, (1., .84, .62), max(w*1.3, 3.5), strength=.9))
I += [m('ammonite', 0, 0, -1, 1.1, 0, 'max', glow=.2)]; L.append(lamp(0, 1.4, .4, (.8, .9, 1.), 4)); r = rng(43)
for i in range(12): a = 1.9 + i*.3; x, z = polar(a, 27 + 3*np.sin(i*3)); I.append(m('ammonite', x, -.6, z, float(r.uniform(3, 9)), [float(r.uniform(-30, 10)), i*47, 0], 'low')) if z > -22 else None
I = [q for q in I if q]
scene('ammonite-staircase', dict(floor(62, (.72, .66, .6), 'plain', 3), hills=0), look((.68, .66, .74), (.26, .32, .54), (34, 170), (.46, .44, .52), (.42, .36, .32), 26, 30), I, L, spawn=(-8, 19.6, -76), seconds=120, max_edge=2.6,
      path=[[-14, 5, 26, 0, 10, -30], [-2, 9, 24, 2, 3, 6], [22, 9, 14, 0, 5, -10], [20, 18, -12, 0, 2, -2], [0, 25, -13, 0, 0, 0], [-21, 14, -8, 0, 3, -4], [-24, 8, 14, 0, 10, -36]])

# 44 --- the tide 450 million years ago, and a lander's lights
g, y = land(110, 'dunes', 4, 34, 9, (.32, .42, .44), 4, texture='caustics', pads=[[0, 0, 12]], colors=dict(steep=[.2, .24, .27]), steep=.6)
I, L = [], []; r = rng(44)
for i in range(30):
    a, q = r.uniform(0, 6.3), 5 + 55*r.random()**.8; x, z = polar(a, q); w = float(1.2 + 7*r.random()**3.4)
    if abs(x - 2) < 3 + w/2 and 0 < z < 18: continue
    I.append(m('trilobite', x, y(x, z) - .12*w, z, w, i*67, 'high' if q < 18 else 'low', tint=[1.3, 1.35, 1.35]))
for i in range(9): a = i*.7 + .3; x, z = polar(a, 15 + (i*5) % 17); w = 6 + (i*3) % 5; I.append(m('crinoid', x, y(x, z) - 1, z, w, [-12, i*70, -76], 'high' if i < 4 else 'low', tint=[1.1, 1.15, 1.2]))
for i in range(28): a, q = r.uniform(0, 6.3), r.uniform(11, 60); x, z = polar(a, q); w = float(r.uniform(4, 10)); I.append(sh('dendrite', x, y(x, z) - .2, z, (w*.55, w, w*.55), [(.5, .26, .3), (.55, .45, .28), (.3, .36, .5)][i % 3], i*61, glow=.06))
for i in range(60): x, z = r.uniform(-34, 34, 2); q = float(r.uniform(.05, .14)); I.append(sh('sphere', x, y(x, z) + float(r.uniform(2.4, 14)), z, (q, q, q), (.8, 1., .95), glow=.6))
mv = carried(I, obj('kaykit/space-base-bits-lander-a', 0, y(0, 0) + 4.4, 0, 3.4, glow=.4), 'orbit', 7, 17, .7, (.85, 1., .95), 32); L += [lamp(0, y(0, 0) + 3, 0, (.35, .7, .75), 18, True), lamp(-22, 8, -20, (.25, .45, .6), 22, True), lamp(24, 8, 14, (.25, .45, .6), 22, True)]
scene('trilobite-tide', g, look((.02, .075, .1), (.01, .06, .1), (9, 84), (.32, .43, .48), (.08, .15, .17), 80, 0, flicker=1.2, wobble=1.4), I, L, mv, spawn=(2, 12, 0), path=ring(26, 11, 1.4, y), seconds=120, max_edge=3, walk=dict(gravity=2.4, jumpheight=4, movespeed=2.6, maxslope=1.5))

# 45 --- the line, and the doors after it
I, L = [slab(0, 5, -12, 8, .3, 92, 'ceiling-tile', 2.4, (.86, .84, .78)), slab(0, 0, 33.8, 8, 5, .4, 'blank', 5, (.5, .54, .5))], []; wall = (.52, .56, .5)
things = [('trilobite', 2.2, 60, -.0), ('ammonite', 2.6, 0, 0), ('crinoid', 2.9, 0, 0), ('trex-skull', 3.4, 0, 0), ('dodo', 2.2, 0, 0), ('whale-skull', 4.2, 20, 0)]
for i in range(13):
    for s in (-1, 1):
        z = 27 - i*6.4; n = i*2 + (s > 0); x = s*4; open_ = n < 12 and n % 2 == 0; I += [slab(x, 0, z + q, .4, 5, 2.2, 'blank', 5, wall) for q in (-2.1, 2.1)] + [slab(x, 3.4, z, .4, 1.6, 2.1, 'blank', 5, wall), sh('box', s*3.76, .0, z + 3.2, (.3, 5, .2), (.36, .3, .22)), sh('box', s*3.78, 1.5, z + 1.5, (.05, .34, .6), (.76, .66, .36) if n < 12 else (.6, .6, .58), glow=.1)]
        if open_:
            name, q, t, h = things[n//2]; I += [slab(s*9.2, 0, z, .3, 5, 6.2, 'blank', 5, (.3, .36, .4)), slab(s*6.6, 0, z + 3.1, 5.2, 5, .2, 'blank', 5, (.34, .4, .43)), slab(s*6.6, 0, z - 3.1, 5.2, 5, .2, 'blank', 5, (.34, .4, .43)), slab(s*6.6, 4.9, z, 5.4, .1, 6.2, 'blank', 5, (.3, .34, .36)), sh('column', s*6.7, 0, z, (3, .7, 3), (.24, .24, .26)), m(name, s*6.7, .7, z, q, -90*s + t, 'high', tint=[1.25, 1.25, 1.2])]; L.append(lamp(s*5.8, 3.6, z, (1., .88, .66), 7.5, name == 'dodo'))
        else: I += [sh('box', s*3.92, 0, z, (.2, 3.4, 2), (.3, .22, .17) if n < 12 else (.34, .35, .36)), sh('sphere', s*3.76, 1.45, z - .7, (.14, .14, .14), (.8, .66, .3)), sh('box', s*3.8, 0, z, (.1, .06, 1.8), (1., .9, .7) if n == 19 else (.1, .1, .1), glow=1.3*(n == 19))]
    on = i < 7 or i == 9; I.append(sh('box', 0, 4.92, 27 - i*6.4, (1.6, .08, .5), one if on else (.3, .3, .3), glow=.9*on)); L += [lamp(0, 4, 27 - i*6.4, (.86, .94, .84), 7.5, i in (6, 9), strength=.8)]*(on and i % 2 == 0 or i == 9)
I.append(slab(0, 0, -57.6, 8, 5, .4, 'blank', 5, (.1, .1, .11)))
scene('extinction-line', dict(floor(46, (.36, .33, .28), 'checks', 1.6, color2=(.5, .47, .4)), bounds=[-9.4, -58, 9.4, 34]), look((.03, .035, .035), (0, 0, 0), (14, 74), (.26, .28, .27), (.03, .03, .04), flicker=.8), I, L, spawn=(0, 31, 0), seconds=120, max_edge=2.4,
      path=there([0, 2.2, 32, 0, 2, 14], [1.4, 2, 25, -6, 2, 24], [1.4, 2, 12, -6, 2, 11], [1.4, 2, 1.4, -6.4, 2, -4], [0, 2.1, -16, 0, 2, -30], [0, 2.2, -36, 0, 2, -52]))

# 46 --- sixty machines and one window
I, L = room(30, 44, 6.4, 'brick', 'planks', 2.8, (.74, .68, .66), 3), []; eye = (0., 4., -21.4); r = rng(46)
I += [sh('box', 0, 2.2, -21.86, (4.4, 3.4, .2), (1., .95, .82), glow=1.3)] + [sh('box', x, 2.2, -21.7, (.12, 3.4, .1), (.3, .26, .24)) for x in (-1.1, 0, 1.1)] + [sh('box', 0, 3.8, -21.7, (4.4, .12, .1), (.3, .26, .24))]
for i in range(6):
    for j in range(10):
        x = (-11.6, -7.4, -3.2, 3.2, 7.4, 11.6)[i]; z = 15 - j*3.3; I += [slab(x, .82, z, 2.6, .1, 1.2, 'planks', 2.6, (.7, .56, .44)), sh('box', x - 1.1, 0, z, (.12, .82, .9), (.18, .19, .2)), sh('box', x + 1.1, 0, z, (.12, .82, .9), (.18, .19, .2)), m('sewing-machine', x, .92, z, 1.05, 0, 'low', tint=[[.72, .76, .8], [.95, .72, .62]][(i + j) % 5 == 0]), obj(F + 'chair-stool-wood', x, 0, z + 1.3, .8)]
        c = [(.8, .2, .2), (.85, .8, .7), (.3, .5, .7)][(i + j) % 3]; up = (x - .36, 5.2 - .02*j, z - .8); I += [rod((x - .36, 1.7, z), up, .022, c, glow=.3), rod(up, eye, .022, c, glow=.3)]
for x, z in ((-9.5, 8), (-9.5, -8), (9.5, 8), (9.5, -8), (0, 12), (0, -4)): on = (x, z) != (9.5, 8); I += [sh('box', x, 5.4, z, (.04, 1, .04), (.1, .1, .1)), sh('dome', x, 5.1, z, (1.2, .5, 1.2), (.2, .3, .28)), sh('sphere', x, 4.9, z, (.28, .28, .28), warm if on else (.3, .3, .3), glow=1.6*on)]; L += [lamp(x, 4.4, z, (1., .82, .56), 12, x == 0)]*on
I += [m('spinning-wheel', 0, 0, -15.6, 3, 0, 'max', tint=[1.6, 1.4, 1.25])]; L.append(lamp(0, 3.4, -18, (1., .94, .8), 14))
scene('sewing-circle', dict(floor(22, one), texture='planks', color=[.62, .52, .45], bounds=[-15, -22, 15, 22], tile=2.6), look((.12, .1, .09), (0, 0, 0), (16, 80), (.42, .4, .4), (.04, .04, .05), flicker=.5), I, L, spawn=(0, 19, 0), seconds=95, max_edge=3,
      path=[[0, 2.6, 20, 0, 2.4, -12], [-.8, 2.3, 6, 3, 1.6, 0], [.6, 2.2, -8, 0, 2.2, -16], [-2, 2.4, -13, 1, 1.6, -4], [5.3, 3, -6, -4, 1.4, 6], [5.3, 3.4, 13, 0, 2.4, -12]])

# 47 --- a letter in a field
g, y = land(80, 'hills', 4, 40, 15, (.44, .4, .22), 3, colors=dict(path=[.4, .34, .2]), pads=[[0, -4, 6]], paths=[dict(points=[[10, 74], [4, 30], [0, 8], [0, -1]], width=2.4)]); b = y(0, -4)
I = [slab(0, b + .82, -4, 2.6, .1, 1.3, 'planks', 1.4, (.9, .7, .54))] + [sh('box', x, b, z, (.12, .82, .12), (.34, .22, .15)) for x in (-1.2, 1.2) for z in (-4.5, -3.5)]
I += [m('typewriter', -.1, b + .92, -4, .95, 180, 'max', tint=[1.05, 1., 1.]), pic('box', -.1, b + 1.12, -3.86, (.46, .46, .02), 'typed-page', turn=[14, 0, 0], glow=.15), obj(F + 'chair-a-wood', .1, b, -5.2, .95, 0), obj(F + 'lamp-table', .95, b + .92, -4.1, .6), sh('box', -.95, b + .92, -3.9, (.3, .1, .4), (.94, .91, .82), 8)]; r = rng(47)
for i in range(16): a, q = r.uniform(-.8, 1.4), 2.6 + i*1.3; x, z = float(q*np.sin(a)), float(-4 + q*np.cos(a)*.8); I.append(pic('box', x, y(x, z) + .5 + 1.6*r.random() + i*.12, z, (.36, .46, .02), 'typed-page', turn=[float(r.uniform(-60, 60)), float(r.uniform(0, 180)), float(r.uniform(-40, 40))], glow=.12))
I += [sh('dendrite', 21, y(21, -26) - .3, -26, (13, 13, 13), (.17, .15, .17), 40)]
scene('unfinished-letter', g, look((.6, .46, .42), (.2, .22, .4), (12, 90), (.38, .34, .4), (.54, .38, .28), 8, -70, stars=.35), I, [lamp(.8, b + 2, -3.8, (1., .76, .42), 9, True)], spawn=(1.4, 6, 10), seconds=85, max_edge=1.5, walk=dict(movespeed=2.2),
      path=[[-5, y(-5, 9) + 2.6, 9, 0, b + 1.2, -4], [2.4, b + 2, 0, 0, b + 1, -4], [-1.2, b + 1.8, -1.6, 0, b + 1, -4], [-3.6, b + 2, -5.4, 0, b + 1, -4], [-1, b + 2.4, -8, 1, b + 1, 4], [6, b + 4, -3, 0, b + 1, -4]],
      scatter=[dict(models=['shape/grass'], count=3400, scale=[1.2, 2.1], slope=2, solid=False, color=[.66, .58, .3]), dict(models=['shape/grass'], count=1700, scale=[1.3, 2.4], slope=2, solid=False, color=[.46, .48, .25], seed=4)])

# 48 --- the nursery, larger every time
I, L = [], []; paper = [(.8, .78, .92), (.72, .74, .86), (.62, .64, .78), (.5, .52, .68), (.38, .4, .56)]; z = 5.
for i in range(5):                                                                                                        # five rooms in a row, each half as big again
    k = 1.5**i; w, h, d = 7*k, 3.4*k, 7*k; c = paper[i]; zc = z - d/2
    I += [slab(s*(w/2 + .15*k), 0, zc, .3*k, h, d, 'wallpaper', 1.7*k, c) for s in (-1, 1)] + [slab(0, h, zc, w + .6*k, .2*k, d, 'concrete', 3*k, [v*.8 for v in c]), pic('box', 0, .004*(5 - i), zc, (w, .02, d), 'planks', (4, 1, 4), [v*.75 for v in c])]
    dw, dh = 1.6*k, 2.5*k
    if i < 4: I += [slab(s*(w/2 + dw/2)/2, 0, z - d, (w - dw)/2, h, .3*k, 'wallpaper', 1.7*k, c) for s in (-1, 1)] + [slab(0, dh, z - d, dw, h - dh, .3*k, 'wallpaper', 1.7*k, c)] + [sh('box', s*dw/2, 0, z - d, (.16*k, dh, .4*k), (.8, .78, .74)) for s in (-1, 1)]
    else: I.append(slab(0, 0, z - d, w, h, .3*k, 'wallpaper', 1.7*k, c))
    L.append(lamp(-w*.2, h*.72, zc, [(1., .84, .6), (.85, .85, .8), (.6, .72, 1.), (.5, .64, 1.), (.7, .8, 1.)][i], w*.95, i == 1, .9)); rooms = (zc, w, h, d)
    if i == 0: I += [m('cradle', -1.9, 0, zc - .6, 1.5, 0, 'high'), m('toy-horse', 2.1, 0, zc - 1.2, 1.4, -30, 'high'), obj(F + 'rug-oval-b', 0, .03, zc + .4, .9), obj(F + 'pictureframe-small-a', -3.4, 1.9, zc + 1, 1.4, 90)]
    if i == 1: I += [m('toy-horse', -3.6, 0, zc, 2.8, 40, 'high'), obj(F + 'pillow-a', 2.4, .1, zc + 1, 1.4, 30)]
    if i == 2: I += [m('cradle', 5.2, 0, zc - 2, 4, 20, 'high')]
    if i == 3: I += [m('toy-horse', -7, 0, zc - 3, 9, 30, 'high')]
    if i == 4: I += [m('cradle', -9.6, 0, zc - 4, 12.5, 25, 'high'), m('clock', 8.4, 0, zc - 9, 15, -20, 'max', tint=[1.2, 1.15, 1.]), pic('sphere', -4, h*.62, z - d + 2, (6, 6, 6), 'moon', glow=.5)]
    z -= d
I += [slab(0, 0, 5.15, 7.6, 3.4, .3, 'wallpaper', 1.7, paper[0])]
scene('nursery-clock', dict(floor(20, (0, 0, 0)), kind='none'), look((.05, .05, .09), (0, 0, 0), (16, 150), (.42, .4, .48), (.04, .04, .06), flicker=.4), I, L, spawn=(0, 3.4, 0, .1), bounds=[-17.4, z + .6, 17.4, 4.8], seconds=100, max_edge=2.6,
      path=there([1.2, 1.8, 4.2, -.4, 1.2, -1], [0, 1.7, -.4, 0, 1.6, -9], [.6, 2, -10, 0, 2.4, -22], [0, 3, -22, 0, 4, -44], [0, 5, -46, 1, 7, -70], [2, 7, -56, 2, 8, -80]))

# 49 --- nothing here has been read
I, L = [m('rosetta', 0, -1.5, -30, 46, 90, 'max', tint=[1.7, 1.75, 1.9])], []; r = rng(49)
for i in range(58):
    a, q = i*2.399, 15 + 17*r.random(); x, z = float(q*np.sin(a)), float(-30 + q*np.cos(a)); w = float(r.uniform(.9, 3.4)); h = float(r.uniform(3, 34)); I.append(pic('box', x, h, z, (w, w, .12), 'glyphs', color=[(1., .95, .8), (.7, .9, 1.)][i % 4 == 0], turn=[float(r.normal()*9), float(np.degrees(a)) + 180*(i % 2) + float(r.normal()*14), float(r.normal()*12)], glow=.75))
for i in range(9): x, z = polar(.4 + i*.72, 9 + i*3.4); I.append(pic('box', x, -.5, z - 8, (1.6 + i*.2, 3.4 + (i*5) % 4, .5), 'glyphs', (1, 2, 1), (.6, .6, .62), [float(r.normal()*7), i*50, float(r.normal()*9)])) if abs(x) > 3 else None
I = [q for q in I if q]
mv = carried(I, pic('box', 0, 10, -30, (4, 4, .16), 'glyphs', color=(1., .95, .8), glow=1.1), 'orbit', 9, 24, 2.4, (.9, .95, 1.), 24); L += [lamp(0, 6, -12, (.7, .8, 1.), 19), lamp(-15, 9, -26, (1., .86, .6), 14, True), lamp(15, 14, -28, (1., .86, .6), 14, True)]
I += [obj(C + 'bench', 2.4, 0, 2, 5.4, 180), obj(F + 'lamp-standing', 4.4, 0, 2.2, 1)]; L.append(lamp(4.2, 2.4, 2, warm, 7))
scene('untranslated', dict(floor(90, one), texture='graph-paper', color=[.75, .8, .85], tile=6), look((.36, .39, .44), (.14, .16, .24), (12, 100), (.36, .38, .44), (.22, .22, .24), 50, 40, dither=1.3), I, L, mv, spawn=(0, 11, 0), seconds=120, max_edge=5, path=ring(38, 7, 15, None, (0, -30), start=-100, sweep=200))

# 50 --- facing inland
g, y = land(150, 'hills', 5, 60, 27, (.4, .41, .36), 4, water=0, water_color=[.42, .46, .5], colors=dict(shore=[.3, .3, .31], path=[.36, .36, .36]), pads=[[0, -112, 62, -4], [0, 44, 26, 3.4], [0, 0, 15, 2.4]], paths=[]); b = 2.4
I, L = [slab(0, b - .3, 0, 9, .9, 7, 'concrete', 3, (.6, .58, .56)), m('hoa', 0, b + .6, 0, 13, 0, 'max', tint=[1.5, 1.45, 1.45])], []
I += [pic('box', 0, b + 3.4, -8.4, (11, 6.4, .5), 'departures', glow=.8), sh('box', -4.6, b - .4, -8.6, (.5, 4, .5), (.2, .2, .22)), sh('box', 4.6, b - .4, -8.6, (.5, 4, .5), (.2, .2, .22))]
for row in range(3):
    for k in range(-4, 5):
        if k == 0: continue
        x, z = k*1.5, 20 + row*3.4; h = y(x, z); I += [sh('box', x, h + .5, z, (1.2, .12, 1), (.16, .17, .2)), sh('box', x, h + .6, z + .5, (1.2, 1, .12), (.16, .17, .2)), sh('box', x, h - .2, z, (.12, .7, .12), (.6, .6, .62))]
for i, (x, z) in enumerate(((-13, 12), (14, 6), (-20, -6), (19, 24))): I.append(obj(D + 'trunk-large-a' if i % 2 else D + 'trunk-medium-b', x*.45, y(x*.45, z), z, .8, i*50))
for i in range(5): x = -26 + i*13; street(I, L, x, y(x, 34), 34, 90, (.8, .88, 1.), on=i != 3, flicker=i == 1)
L += [lamp(0, b + 6, 8, (.75, .82, .95), 15), lamp(0, b + 5, -5, (1., .72, .3), 11)]
scene('facing-inland', g, look((.56, .58, .62), (.36, .4, .48), (24, 190), (.42, .44, .48), (.3, .29, .3), 40, 20, dither=1.2), I, L, spawn=(0, 18, 0), seconds=120, max_edge=4, walk=dict(movespeed=3.2), scatter=[dict(models=ROCKS, count=420, scale=[4, 18], height=[-1.4, 3], slope=2)],
      path=[[3, 6, 33, 0, 9, 0], [0, 5, 14.5, 0, 9.4, 0], [-12, 6, 6, 0, 9, 0], [-17, 9, -10, 0, 8, -2], [0, 12, -23, 0, 7, 0], [18, 8, -8, 0, 8, 0], [13, 6, 13, 0, 8, 0]])

# 51 --- a good dog
I, L = [], []; stone = (.92, .9, .88); far_ = -118
for s in (-1, 1): I += [slab(s*4.6, 0, -48, .5, 6.4, 144, 'marble', 4.5, stone), sh('box', s*4.3, 0, -48, (.2, .5, 144), (.36, .34, .36)), sh('box', s*4.25, 5.6, -48, (.3, .4, 144), (.8, .78, .74))]
I += [slab(0, 6.4, -48, 9.6, .4, 144, 'marble', 5, (.7, .69, .7)), slab(0, 0, 24.2, 9.6, 6.4, .4, 'marble', 4.5, stone), slab(0, 0, far_ - 2.2, 9.6, 6.4, .4, 'marble', 4.5, (.7, .7, .74))]
for i in range(18):
    z = 20 - i*8; I += [pic('column', s*3.7, 0, z, (.8, 6.4, .8), 'marble', (2, 2, 1), stone) for s in (-1, 1)] + [sh('box', s*3.7, 0, z, (1.1, .3, 1.1), (.6, .58, .58)) for s in (-1, 1)] + [slab(0, 6, z, 8, .5, .7, 'marble', 3, stone)]
    on = i % 3 == 0 or i == 17; I.append(sh('sphere', 0, 5.2, z - 4, (.5, .5, .5), (1., .92, .76) if on else (.42, .42, .44), glow=1.4*on)); I.append(sh('box', 0, 5.6, z - 4, (.04, .8, .04), (.3, .3, .3))); L += [lamp(0, 4.4, z - 4, (1., .9, .72), 12, i == 9)]*on
I += [sh('box', 0, 0, far_ + 2.6, (3, .3, 3), (.5, .48, .5)), m('jennings', 0, .3, far_ + 2.6, 2.6, 0, 'max', tint=[1.05, 1., .95]), sh('column', 1.9, 0, far_ + 5.6, (.6, .2, .6), (.3, .4, .55)), sh('box', -1.7, 0, far_ + 5.4, (.2, .06, 1.1), (.55, .2, .16), 30)]; L.append(lamp(.8, 3.4, far_ + 6, (1., .88, .66), 9))
scene('good-dog', dict(floor(74, (.82, .8, .78), 'checks', 1.6, color2=(.34, .33, .36)), bounds=[-4.4, far_ - 2, 4.4, 24]), look((.1, .1, .125), (0, 0, 0), (18, 175), (.32, .32, .35), (.04, .04, .05), flicker=.5), I, L, spawn=(0, 20, 0), seconds=130, max_edge=3, walk=dict(movespeed=3, sprintmult=3),
      path=there([0, 1.9, 21, 0, 1.7, -20], [.8, 1.9, -20, 0, 1.6, -60], [-.8, 1.8, -66, 0, 1.5, far_], [.7, 1.6, -100, 0, 1.4, far_ + 2], [1.7, 1.5, far_ + 8, 0, 1.6, far_ + 2.6]))

# 52 --- the river of kings, stars above and below
I, L = [], []
def deep(name, x, z, q, t, d='max', c=(1., 1., 1.)):
    """A colossus standing on still water, with its reflection."""
    top = q*(.98 if name == 'amenemhat' else 1.); I.append(m(name, x, 0, z, q, t, d, tint=list(c))); I.append(m(name, x, -top, z, q, [180, 180 - t, 0], 'high', tint=[v*.4 for v in c]))
c = (1.5, 1.4, 1.4)
for i, (n, x, z, q, t, d) in enumerate((('amenemhat', -19, -26, 24, 118, 'max'), ('amenhotep', 24, -44, 40, -34, 'max'), ('horus', -30, -72, 32, 122, 'high'), ('amenemhat', 32, -100, 40, 62, 'max'), ('amenhotep', -36, -128, 60, 26, 'max'), ('horus', 22, -152, 42, 70, 'high'), ('amenemhat', 24, 6, 13, 60, 'max'))): deep(n, x, z, q, t, d, c); L.append(lamp(x*.55, 7, z + 13, [(1., .74, .46), (.6, .7, 1.)][i % 2], 26, i % 3 == 0))
for i in range(22):                                                                                                      # reed boats' lamps, going down with the current
    x, z = 4*np.sin(i*.8), 24 - i*8.; q = .6; I += [sh('box', x, .0, z, (1.1, .16, 2.4), (.24, .17, .12), 20*np.sin(i)), sh('sphere', x, .16, z, (q, q, q), (1., .8, .46), glow=1.5), sh('sphere', x, -.9, z, (q, q, q), (.6, .45, .26), glow=.8)] if abs(x) > 1.4 else []
r = rng(52)
for i in range(130): a, q = r.uniform(-2., 2.), r.uniform(60, 190); x, z = float(q*np.sin(a)), float(20 - q*np.cos(a)); w = float(r.uniform(.3, .8)); I.append(sh('crystal', x, -float(r.uniform(14, 90)), z, (w, w, w), (.95, .96, 1.), glow=1.2))
still(pic('sphere', 70, 44, -180, (22, 22, 22), 'moon', color=(1., .96, .88), glow=.8), .5)
scene('river-of-kings', dict(floor(90, (0, 0, 0)), kind='none'), look((.035, .04, .09), (.008, .01, .035), (44, 360), (.33, .33, .44), (.26, .26, .36), 30, 140, stars=1), I, L, spawn=(0, 26, 0, .05), bounds=[-60, -170, 60, 36], seconds=140, max_edge=0, walk=dict(movespeed=4.2, sprintmult=3),
      path=[[2, 3, 32, -4, 8, -30], [2, 3, -4, 14, 14, -44], [4, 4, -40, -20, 12, -72], [0, 6, -76, 16, 12, -100], [2, 16, -96, -20, 26, -128], [6, 28, -50, 0, 6, -20], [6, 14, 6, 0, 8, -50]])

# 53 --- the last game
I, L = [], []; q = 6.
for i in range(8):
    for j in range(8): I.append(slab((i - 3.5)*q, 0, (j - 3.5)*q - 4, q, .12, q, 'marble', q, (1., .97, .9) if (i + j) % 2 else (.3, .3, .34)))
at = lambda i, j: ((i - 3.5)*q, (j - 3.5)*q - 4)
def pawn(i, j, c, fallen=False):
    x, z = at(i, j); 
    if fallen: return [sh('tube', x, .12, z, (2.6, .9, .9), c, 40), sh('sphere', x + 1.3, .12, z - 1.1, (1.5, 1.5, 1.5), c), sh('column', x - 1.2, .12, z + 1, (.3, 1.7, 1.7), c, 40)]
    return [sh('column', x, .12, z, (2.1, .5, 2.1), c), sh('column', x, .6, z, (1.1, 2, 1.1), c), sh('sphere', x, 2.4, z, (1.5, 1.5, 1.5), c)]
ivory, dark_ = (.82, .74, .6), (.3, .17, .14); (a, b_), (c_, d_) = at(4, 2), at(1, 6)
I += [m('lewis-queen', a, .12, b_, 6.6, -90, 'max', tint=[1.15, 1.08, 1.]), m('lewis-king', c_, .12, d_, 7, 160, 'max', tint=[.6, .42, .38]), m('lewis-king', at(6, 0)[0], .12, at(6, 0)[1], 7, [90, 40, 0], 'high', tint=[1.05, .98, .9])]
for i, j, k, f in ((3, 4, ivory, 0), (6, 3, ivory, 1), (0, 3, dark_, 0), (2, 5, dark_, 1), (5, 5, ivory, 0), (7, 6, dark_, 0)): I += pawn(i, j, k, f)
for i in range(4):
    for k in range(5):
        t = i*90; u, v = (k - 2)*13., 37.; an = np.radians(t); x, z = u*np.cos(an) + v*np.sin(an), -u*np.sin(an) + v*np.cos(an) - 4
        if i == 0 and k == 2: continue
        I.append(obj(C + 'building-%s-withoutbase' % 'abcdefgh'[(i*3 + k) % 8], x, 0, z, 6.2, t + 180))
for x, z, t in ((-26, 22, 180), (26, 22, 0), (-26, -30, 180), (26, -30, 0)): street(I, L, x, 0, z, t, (1., .82, .56), flicker=x*z > 0, reach=16)
I += [obj(F + 'chair-c', 3, 0, 24, 1.1, 0), obj(F + 'table-small', 1.4, 0, 24, 1), sh('box', 1.4, 1, 24, (.5, .3, .2), (.4, .26, .18)), pic('box', 1.4, 1.04, 24.11, (.18, .18, .02), 'clock', glow=.4), obj(C + 'bench', -8, 0, 24.4, 5, 180)]; L += [lamp(a + 2, 6, b_ + 5, (.95, .92, 1.), 14), lamp(c_ + 3, 6, d_ - 4, (1., .7, .5), 13)]
scene('last-game', dict(floor(46, (.34, .33, .35), 'slabs', 3), bounds=[-44, -48, 44, 42]), look((.36, .35, .44), (.12, .13, .26), (28, 140), (.38, .37, .46), (.36, .3, .28), 14, 60, stars=.3), I, L, spawn=(5.6, 27, 14), seconds=115, max_edge=4,
      path=[[4, 2.6, 27, 2, 4, -10], [8, 3, 4, 3, 4, -13], [10, 5, -14, 2, 4, -12], [0, 11, -22, -4, 2, 4], [-20, 9, -6, 0, 3, -6], [-16, 4, 20, -11, 4, 11]])
