#!/usr/bin/env python3
"""Write the eight fluid test scenes, each a hollow in the ground with moving fluid: python tools/make_basin_scenes.py
Each tries one thing out; see docs/fluid.md. They need the fluid.compute external; without it the fluid lies still."""
import numpy as np
from scene_kit import *

def land(half, color, hollows, tile=1., **more): return dict(dict(shape='flat', kind='plain', color=list(color), bounds=[-half, -half, half, half], tile=tile, height=1, feature=30, seed=1, hollows=hollows), **more)
def fluid(color, density=1., viscosity=60., flow=1., glow=0., gravity=1.): return dict(color=list(color), density=density, viscosity=viscosity, flow=flow, glow=glow, gravity=gravity)
def basin(name, ground, look_, items, liquid, lights=(), **more):
    import json, os
    scene(name, ground, look_, items, lights, **more); p = os.path.join(HERE, '..', 'editor', 'templates', name + '.json')
    with open(p) as f: s = json.load(f)
    s['fluid'] = liquid
    with open(p, 'w') as f: json.dump(s, f, indent=1)

# 1 --- a small lake that nothing disturbs until you do. Tests: a level surface with a ragged shore
rng = np.random.default_rng(3); I = []
for a in np.arange(9)*.7 + .3: r = 12 + 3*rng.random(); I.append(sh('crystal', r*np.sin(a), -.2, r*np.cos(a), (1.4, float(rng.uniform(2, 5)), 1.4), (.3, .32, .4), float(a*50)))
I += [sh('box', 0, .32, 6.6, (1.3, .14, 5), (.42, .34, .28)), sh('box', -.55, -1.8, 4.4, (.14, 2.4, .14), (.36, .28, .24), wet=True), sh('box', .55, -1.8, 4.4, (.14, 2.4, .14), (.36, .28, .24), wet=True), sh('box', 0, .46, 4.6, (.5, .1, .5), (.9, .8, .5), glow=.6)]
basin('still-tarn', land(34, (.36, .34, .36), [dict(at=[0, 0], radius=9.5, depth=2.4, ragged=.7, seed=4)], shape='dunes', height=2.2, feature=26, seed=5, colors=dict(steep=[.28, .27, .32]), pads=[[0, 0, 12, .3]]),
      look((.33, .3, .42), (.1, .1, .24), (12, 60), (.36, .33, .44), (.42, .3, .26), 14, 200, stars=.5), I,
      dict(at=[0, 0], level=-.35, particles=7000, fluids=[fluid((.2, .3, .42))], about='one fluid at rest'), [lamp(0, 1.2, 4.6, (1., .74, .4), 7, True)], spawn=(1.6, 14, 0), orbit=(14, 5, 0), seconds=110)

# 2 --- quicksilver in a crater, on a small moon. Tests: weak gravity, a heavy bright fluid, a body lapping round it
I = [obj(N + 'moon-tycho', -19, -.6, -17, 13, 30), obj(N + 'viking-lander', 11, .4, 6.5, 3.2, 200)] + [sh('crystal', x, -.2, z, (.9, h, .9), (.6, .6, .64), x*40) for x, z, h in ((-12, 7, 2.2), (-13, 5.6, 1.4), (13, -8, 1.8))]
mv = carried(I, sh('sphere', 0, 1.1, 0, (.9, .9, .9), (1., .82, .5), glow=1.2), 'orbit', 24, 4.2, .25, (1., .75, .4), 11)
basin('quicksilver', land(38, (.42, .41, .42), [dict(at=[0, 0], radius=8.4, depth=2.6, ragged=.12, lip=.9), dict(at=[17, 15], radius=5, depth=1, lip=.5), dict(at=[-15, 17], radius=7, depth=1.4, lip=.6, seed=9)], shape='craters', height=1.6, feature=22, seed=8, pads=[[0, 0, 11, 0]]),
      look((.02, .02, .035), (0, 0, .01), (26, 90), (.16, .17, .22), (.85, .82, .75), 24, 70, stars=1), I,
      dict(at=[0, 0], level=-.5, particles=8000, pull=.17, fluids=[fluid((.74, .77, .82), viscosity=30)], well=dict(on='mover', strength=1.7, radius=3.), about='weak gravity; the lamp pulls the metal up after it'), mover=mv, spawn=(3, 14, 0), orbit=(15, 6, 0), seconds=100, walk=dict(gravity=2.4, jumpheight=2.6))

# 3 --- four humours in a round pit, stirred by a rod nobody holds. Tests: several fluids mixing, colours from the page
#       All weigh the same: black bile was heavier once, and within a minute it lay on the bottom with the others over it
I = []
for k in range(12):
    a = k*np.pi/6; I += [sh('column', 11.4*np.sin(a), 0, 11.4*np.cos(a), (.9, 4.6, .9), (.46, .4, .38)), sh('box', 11.4*np.sin(a), 4.6, 11.4*np.cos(a), (1.3, .4, 1.3), (.5, .44, .4), float(np.degrees(a)))]
I += [sh('ring', 0, 6.4, 0, (12, 12, 3), (.55, .45, .3), [90, 0, 0], glow=.15)]
basin('four-humours', land(26, (.3, .26, .27), [dict(at=[0, 0], radius=8.6, depth=2.3, ragged=.05)], kind='slabs'), look((.07, .045, .06), (.02, .01, .03), (9, 38), (.3, .26, .3), (.2, .16, .14), 60, flicker=.5), I,
      dict(at=[0, 0], level=-.3, particles=9000, fill='sectors', separation=.3, fluids=[fluid((.62, .08, .1), 1., 90), fluid((.92, .74, .2), 1., 70), fluid((.1, .09, .14), 1., 140), fluid((.8, .84, .82), 1., 60)], stir=dict(radius=.42, reach=.52, seconds=9), about='blood, yellow bile, black bile and phlegm'),
      [lamp(8*np.sin(a), 2.6, 8*np.cos(a), (1., .66, .36), 10, True) for a in np.arange(6)*np.pi/3 + .3], spawn=(2.9, 14.2, 0), orbit=(9.8, 5, -.6), seconds=90)

# 4 --- a caldera that keeps filling itself. Tests: thick fluid that gives off light, falling in
I = [sh('steps', 0, -.1, 12.4, (3, 1.2, 3), (.22, .17, .17), 180)]
for k in range(7): a = k*.9 + 2.2; I.append(sh('cluster', 10.6*np.sin(a), 0, 10.6*np.cos(a), (3, 3.5 + k % 3, 3), (.2, .15, .17), k*47))
I += [sh('box', 0, 0, -11.2, (4.4, 3.6, 3.6), (.2, .15, .15)), sh('box', 0, 2.5, -8.9, (1.8, .5, 2.4), (.24, .18, .17))]
basin('caldera', land(32, (.2, .15, .15), [dict(at=[0, 0], radius=9, depth=2.5, ragged=.3, lip=.7)], shape='hills', height=3, feature=24, seed=12, pads=[[0, 0, 12, 0]], colors=dict(steep=[.15, .11, .13])),
      look((.3, .09, .05), (.05, .02, .04), (8, 48), (.2, .13, .15), (.2, .08, .05), 30, flicker=.3), I,
      dict(at=[0, 0], level=-.4, particles=8000, fluids=[fluid((1., .42, .1), 1., 150, .75, .75)], pour={'from': [0, 2.3, -7.2], 'to': [0, -1.2, 1.8], 'radius': .7}, about='one thick fluid that shines, drawn from the pool and poured back'),
      [dict(pos=[0, .4, 0], color=[1., .4, .12], radius=15, strength=.9, flicker=.3, core=0), lamp(0, 2.2, -7, (1., .5, .2), 9, True)], spawn=(1.5, 15, 0), orbit=(9.2, 6, -.5), seconds=90)

# 5 --- a cloister that has gone under. Tests: solid things standing in the fluid, and a tide between them
I = []
for x in (-4.5, 0, 4.5):
    for z in (-6, -2, 2, 6): I += [sh('column', x, -2.2, z, (.8, 5.6, .8), (.62, .64, .6), wet=True), sh('box', x, 3.4, z, (1.1, .3, 1.1), (.6, .62, .58))]
    I.append(sh('box', x, 3.7, 0, (.7, .5, 13.4), (.56, .58, .55)))
I += [sh('sphere', 0, -1.4, 4, (1.5, 1.5, 1.5), (.8, .78, .7), wet=True), sh('box', 0, 4.6, -20, (3, 5, .4), (.9, .95, 1.), glow=.9)]
basin('drowned-cloister', land(30, (.36, .4, .38), [dict(points=[[0, -6], [0, 6]], radius=8.2, depth=2.2, ragged=.12)], kind='slabs', tile=1.),
      look((.2, .28, .3), (.07, .12, .16), (8, 42), (.3, .37, .38), (.3, .34, .3), 50, 20), I,
      dict(at=[2.2, 0], level=-.4, particles=10000, fluids=[fluid((.2, .42, .4), viscosity=40)], tide=dict(lean=5, seconds=7.5, angle=0), about='columns the water has to go round'), [lamp(0, 5.5, -17, (.7, .85, 1.), 16)], spawn=(2.2, 17, 0), path=[[6, 2.5, 12, 0, .5, 0], [9, 3, 0, 0, .4, -2], [4, 2.6, -11, 0, .4, 0], [-6, 2.4, -10, 0, .5, 0], [-9, 3, 1, 0, .4, 2], [-4, 2.2, 13, 0, .6, 0]], seconds=100)

# 6 --- a tide with no sea: a winding bed whose water walks from one end to the other. Tests: a basin that is not round
bed = [[-14, -9], [-7, -11], [-1, -5], [1, 3], [8, 8], [15, 5]]; I = []
for x, z, t in ((-9, -5, 20), (5, 1, 80), (11, 12, 140), (-14, -15, 60)): I += [sh('box', x, -.1, z, (.18, 3.4, .18), (.3, .26, .24), t), sh('box', x, 2.4, z, (1.5, .16, .1), (.34, .3, .26), t)]
I += [sh('ramp', 3.5, -.5, -9, (3.4, 1.5, 7), (.4, .34, .3), 34), sh('box', -4.4, 0, 6, (.9, 2.1, .9), (.72, .24, .2)), sh('box', -4.4, 1.2, 5.52, (.6, .6, .06), (1., .92, .7), glow=.8)]
basin('walking-tide', land(34, (.52, .48, .42), [dict(points=bed, radius=5.4, depth=1.9, ragged=.2, seed=2)], shape='marsh', height=.8, feature=28, seed=3, pads=[[0, 0, 15, .2]], colors=dict(steep=[.4, .37, .34])),
      look((.62, .6, .56), (.4, .44, .48), (12, 58), (.42, .42, .42), (.3, .27, .22), 30, 100), I,
      dict(at=[1, 3], level=-.45, particles=9000, fluids=[fluid((.4, .46, .45), viscosity=35)], tide=dict(lean=4, seconds=44, angle=62), about='gravity leans slowly to and fro along the bed'), [lamp(-4.4, 1.6, 5, (1., .85, .55), 7)], spawn=(-3, 12, 0), orbit=(19, 7, 0), seconds=120)

# 7 --- something underneath is drinking. Tests: a whirlpool in the deepest hollow, slopes near the limit
I = [sh('gyroid', 0, 5.2, 0, (3.4, 3.4, 3.4), (.5, .8, .9), glow=.5)]
for k in range(16): a = k*np.pi/8; I.append(sh('box', 10.4*np.sin(a), 0, 10.4*np.cos(a), (.3, .5 + 1.6*(k % 2), .3), (.7, .74, .8), float(np.degrees(a)), glow=.12*(k % 2)))
mv = dict(item=0, motion='spin', speed=-40, radius=0, bob=.3, light=dict(color=[.4, .8, 1.], radius=15))
basin('undertow', land(28, (.2, .23, .3), [dict(at=[0, 0], radius=8.8, depth=3.6, ragged=.04, lip=.35)]), look((.04, .06, .1), (.01, .02, .05), (10, 44), (.24, .28, .36), (.16, .2, .26), 60, stars=.8), I,
      dict(at=[0, 0], level=-.75, particles=10000, fill='stripes', fluids=[fluid((.1, .24, .42), viscosity=25), fluid((.3, .56, .66), viscosity=25)], well=dict(pos=[0, -3.4, 0], strength=.12, radius=12, swirl=.95, breathe=30), splash=2, about='a turning at the bottom, that comes and goes'), mover=mv, spawn=(0, 13.5, 0), orbit=(12, 6, -.5), seconds=80)

# 8 --- a dish, and four things growing in it. Tests: fluids that keep apart, hardly any gravity, thick and slow
I = [pic('sphere', x, -.5*s, z, (s, s, s), 'cells', (2, 1, 1), c, x*31, glow=.12) for x, z, s, c in ((-13, 4, 4, (1, .85, .9)), (12, -8, 6, (.85, .95, 1)), (4, 14.5, 2.6, (.95, 1, .85)), (-9, -13, 5, (1, .92, .85)))]
I += [sh('helix', -16, -.4, -14, (14, 14, 14), (.8, .6, .7), 40, glow=.1)]
for k in range(24): a = k*np.pi/12; I.append(sh('sphere', 10*np.sin(a), -.15, 10*np.cos(a), (.7, .5, .7), (.86, .8, .86), glow=.2))
basin('culture-dish', land(30, (.66, .56, .6), [dict(at=[0, 0], radius=9.4, depth=1.9, ragged=0)], shape='marsh', height=1., feature=16, seed=6, pads=[[0, 0, 12, 0]]), look((.5, .36, .44), (.24, .16, .28), (12, 54), (.44, .38, .44), (.32, .28, .3), 55, wobble=1.3), I,
      dict(at=[0, 0], level=-.35, particles=9000, pull=.2, fill='stripes', separation=1.2, fluids=[fluid((.9, .45, .55), 1., 120, glow=.06), fluid((.55, .8, .5), 1., 160, glow=.06), fluid((.45, .55, .9), 1., 120, glow=.06), fluid((.95, .85, .55), 1., 200, glow=.06)], stir=dict(radius=.5, reach=.32, seconds=26), about='like keeps to like'),
      [lamp(0, 5, 0, (1., .9, .95), 16)], spawn=(0, 15.5, 0), orbit=(14, 8, 0), seconds=120, walk=dict(gravity=6, jumpheight=2.4))
