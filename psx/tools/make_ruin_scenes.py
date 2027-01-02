#!/usr/bin/env python3
"""Write the scenes of psx_ruin.maxpat: python tools/make_ruin_scenes.py
They are ordinary scene files (docs/scene-file.md) with one more entry, "ruin": the things you can pull, strike and grind.
docs/ruin.md describes it. tools/build_ruin.py builds them for Max."""
import numpy as np
from scene_kit import *
import scene_kit

def note(n, material, x, y, z, w=.5, h=2.4, turn=0, floor=0., **more):
    """A note object: MIDI pitch, material, foot of its middle, width, height, and which way it faces."""
    return dict(note=n, material=material, pos=[round(float(x), 3), round(float(y), 3), round(float(z), 3)], width=round(float(w), 3), height=round(float(h), 3), turn=round(float(turn), 1), floor=floor, **more)
def ruin(name, title, hint, notes, ground, look_, items, lights, p, action='pull', surface='concrete', chunks='same', exit=None, **more):
    assert len(notes) <= 16 and len({n['note'] for n in notes}) == len(notes), name
    scene(name, ground, look_, items, lights, **more); f = os.path.join(HERE, '..', 'editor', 'templates', name + '.json')
    s = json.load(open(f)); s['ruin'] = dict(title=title, hint=hint, action=action, surface=surface, chunks=chunks, p=p, notes=notes)
    if exit: s['ruin']['exit'] = exit
    with open(f, 'w') as h: json.dump(s, h, indent=1)
rng = np.random.default_rng(5)
def rubble(I, x0, x1, z0, z1, n, colors, big=.7):
    for i in range(n):
        s = big*rng.uniform(.25, 1)**2 + .08
        I.append(sh('box', rng.uniform(x0, x1), -.05, rng.uniform(z0, z1), (s*rng.uniform(.8, 1.7), s*rng.uniform(.4, .9), s), colors[i % len(colors)], [float(rng.uniform(-14, 14)), float(rng.uniform(0, 180)), float(rng.uniform(-14, 14))]))
SCALE = [0, 2, 3, 5, 7, 8, 10, 12, 14, 15, 17, 19, 20, 22, 24, 26]
steel = (.3, .33, .36); pale = (.62, .63, .6)

# 1 --- a house has come down and left its side wall standing: every room still has its paint
I, L = [], []
paint = [(.86, .5, .48), (.44, .68, .58), (.84, .64, .26), (.36, .55, .72), (.8, .7, .58), (.7, .36, .3)]
for r in range(3):
    for c in range(6):
        x, y = -12.5 + 5*c, r*3.1; I.append(sh('box', x, y, -7.2, (4.8, 2.9, .3), paint[(c*2 + r*3) % 6]))
        if (c + r) % 3 == 0: I.append(sh('box', x - .6, y, -6.98, (1.5, 1.3, .2), (.2, .17, .16))); I.append(sh('box', x - .6, y + 1.3, -6.9, (2., .14, .4), (.85, .83, .78)))       # a fireplace nobody can reach
        if (c + r) % 3 == 1: I += [sh('box', x - 1.9 + .55*k, y + .36*k, -6.9, (.55, .1, .34), (.85, .8, .74)) for k in range(7)]                    # the ghost of a stair
    I.append(sh('box', 0, r*3.1 + 2.9, -6.9, (30, .2, .9), pale))
I += [sh('box', 0, 3.35, -2.6, (21, .34, .3), steel), sh('box', 0, 3.2, -2.6, (21, .1, .6), steel), sh('box', 0, 3.69, -2.6, (21, .1, .6), steel)] + [sh('box', x, 0, -2.6, (.34, 3.2, .34), steel) for x in (-10.3, 10.3)]
rubble(I, -13, 13, -6.4, -3.8, 46, [pale, (.66, .34, .25), (.5, .5, .48)]); rubble(I, -14, 14, 2, 9, 20, [pale, (.66, .34, .25)], .4)
I += [obj(C + 'building-%s' % b, x, 0, z, 5, t) for b, x, z, t in (('a', -21, -4, 90), ('c', 21, -6, -90), ('e', -19, 9, 90), ('g', 20, 7, -90))] + [obj(C + 'dumpster', -9.5, 0, 5.5, 3, 30), obj(C + 'streetlight', 9, 0, 6.5, 3.4, -40)]
L += [lamp(-7, 3, 1, warm, 9), lamp(0, 3.2, 1.5, (1., .8, .6), 9), lamp(7, 3, 1, (.7, .8, 1.), 9), lamp(8.6, 4.4, 6, (1., .8, .5), 9)]
mats = ['slab', 'slab', 'timber', 'timber', 'cable', 'rebar', 'cable', 'rebar', 'sheet', 'sheet', 'glass', 'glass', 'cable']
wide = dict(slab=1.15, timber=.7, cable=.42, rebar=.42, sheet=1.05, glass=1.05)
N1 = [note(36 + SCALE[i], m, -9 + 1.5*i, .35 if m != 'rebar' else 0, -2.6, wide[m], 2.85 if m != 'rebar' else 3.2) for i, m in enumerate(mats)]
ruin('ruin-party-wall', 'Party wall', 'hold E until something gives', N1, floor(24, (.5, .49, .46), 'slabs', 2), look((.62, .5, .5), (.24, .26, .42), (14, 60), (.42, .4, .46), (.5, .38, .3), 28, 60), I, L,
     dict(load=.5, brittle=.45, repair=.55, tuning=.5, unreal=.2, coupling=.3, debris=.6, size=.55), exit=[0, 9.5, 180], spawn=(0, 4.2, 0), bounds=[-13, -6, 13, 11])

# 2 --- a footbridge over nothing, hung from sixteen cables
I, L = [], []
I += [sh('box', 0, -.3, -3*k + 18, (4.4, .3, 2.9), (.42, .36, .32) if k % 2 else (.46, .4, .35)) for k in range(13)]
sag = lambda z: 1.9 + 4.6*(z/15)**2
for s in (-1, 1):
    z = np.linspace(-15, 15, 13)
    for a, b in zip(z[:-1], z[1:]):
        m = (a + b)/2; d = np.hypot(b - a, sag(b) - sag(a)); I.append(sh('box', s*2.3, sag(m) - .07, m, (.16, .16, d*1.03), steel, [float(-np.degrees(np.arctan2(sag(b) - sag(a), b - a))), 0, 0]))
    for z0 in (-16, 16): I += [sh('box', s*2.5, -14, z0, (.9, 22.4, .9), (.46, .3, .28)), sh('sphere', s*2.5, 8.4, z0, (.9, .9, .9), (1., .5, .35), glow=1.1)]; L.append(lamp(s*2.2, 8, z0, (1., .45, .3), 9))
for z0 in (-16, 16): I += [sh('box', 0, 6.9, z0, (5.9, .6, .7), (.46, .3, .28)), sh('box', 0, 4.9, z0, (5.9, .4, .5), (.46, .3, .28))]
I += [sh('box', 24*np.sin(a), -16 + 3*np.sin(3*a), 24*np.cos(a), (5, 15, 5), (.3, .32, .4), float(np.degrees(a))) for a in np.linspace(0, 6.28, 15)[:-1]]
L += [lamp(0, 3, z, (.7, .85, 1.), 9) for z in (-9, 0, 9)]
zz = [-12.25, -8.75, -5.25, -1.75, 1.75, 5.25, 8.75, 12.25]
N2 = [note(36 + SCALE[i], 'cable', -2.3, .02, zz[i], .34, sag(zz[i]) - .05, 90) for i in range(8)] + [note(53 + [0, 2, 4, 7, 9, 12, 14, 16][i], 'cable', 2.3, .02, zz[i], .34, sag(zz[i]) - .05, -90) for i in range(8)]
ruin('ruin-bridge', 'Suspension bridge', 'let go early and a cable rings', N2, dict(floor(40, (0, 0, 0)), kind='none'), look((.34, .46, .6), (.12, .17, .34), (12, 74), (.4, .46, .58), (.5, .46, .42), 40, 120, stars=.3), I, L,
     dict(load=.35, brittle=.3, tuning=.92, unreal=.25, coupling=.25, debris=.25, street=.6, tremor=.1, crumble=.3), surface='puddle', exit=[0, -16.4, 0], spawn=(0, 14.5, 0), bounds=[-2.3, -18.5, 2.3, 18.5])

# 3 --- a greenhouse at night, lit from inside
I, L = [], []; frame = (.86, .9, .86)
for z in np.arange(-8, 8.1, 2): I += [sh('box', s*4, 0, z, (.14, 3, .14), frame) for s in (-1, 1)] + [sh('box', s*2, 3.55, z, (4.25, .1, .12), frame, [0, 0, -s*17]) for s in (-1, 1)]
I += [sh('box', s*4, y, 0, (.14, .12, 16), frame) for s in (-1, 1) for y in (.55, 2.95)] + [sh('box', 0, 4.15, 0, (.16, .14, 16), frame), sh('box', -4, 0, 0, (.3, .55, 16), (.56, .34, .28)), sh('box', 4, 0, 0, (.3, .55, 16), (.56, .34, .28))]
I += [sh('box', x, 0, 8, (.14, 3.4, .14), frame) for x in (-1, 1)] + [sh('box', x, 0, -8, (3, .55, .3), (.56, .34, .28)) for x in (-2.5, 2.5)] + [sh('box', 0, 3, -8, (8, .12, .14), frame)]
for z in (-5.5, -1.8, 1.8, 5.5):
    for s in (-1, 1):
        I.append(sh('box', s*2.35, 0, z, (1.1, .5, 2.5), (.42, .3, .22)))
        I += [sh('grass', s*2.35 + rng.uniform(-.3, .3), .48, z + d, (1., rng.uniform(.9, 1.7), 1.), ((.3, .62, .34), (.45, .7, .3), (.24, .5, .4))[int(rng.integers(3))], float(rng.uniform(0, 180))) for d in (-.9, -.3, .3, .9)]
I += [obj(C + 'bush', x, 0, z, 3.4, 20*k) for k, (x, z) in enumerate(((-9, -3), (-10, 4), (9, -5), (10, 2), (-7, -12), (6, -13)))]
L += [lamp(0, 3, z, (1., .86, .6), 8) for z in (-5.5, 0, 5.5)] + [lamp(0, 2.4, -10.5, teal, 8)]
side = [-7, -5, -3, -1, 1, 3, 5, 7]
N3 = [note(48 + SCALE[i], 'glass', -4, .6, side[i], 1.82, 2.3, 90) for i in range(6)] + [note(60 + SCALE[i], 'glass', 4, .6, side[i], 1.82, 2.3, -90) for i in range(1, 7)] + [note(84, 'glass', -2.5, .6, -8, 2.8, 2.35, 0), note(86, 'glass', 2.5, .6, -8, 2.8, 2.35, 0)]
ruin('ruin-greenhouse', 'Greenhouse', 'one pane takes the next with it', N3, floor(20, (.3, .36, .28), 'slabs', 2), look((.06, .1, .13), (.01, .02, .06), (9, 40), (.34, .4, .44), (.1, .12, .2), 50, 200, stars=1), I, L,
     dict(load=.85, brittle=.9, repair=.7, tuning=.55, coupling=.62, debris=.9, street=.45, size=.6, crumble=.75), action='strike', exit=[0, -11.4, 0], spawn=(0, 6.5, 0), bounds=[-9, -13, 9, 9.5])

# 4 --- washing day in a courtyard
I, L = [], []
for z in (-6, -2.5, 1): I += [sh('box', x, 0, z, (.16, 2.75, .16), (.5, .4, .3)) for x in (-5.4, 5.4)] + [sh('box', 0, 2.62, z, (10.8, .05, .05), (.8, .78, .7))] + [sh('box', x, 2.5, z, (1.1, .1, .1), (.5, .4, .3), 90) for x in (-5.4, 5.4)]
I += [slab(s*9.2, 0, -2, .5, 7.5, 22, 'brick', 2., (1., .86, .74)) for s in (-1, 1)] + [sh('box', 0, 0, -12, (18.6, 7.5, .5), (.84, .62, .5))]
for s in (-1, 1):
    for z in (-9, -5, -1, 3):
        for y in (1.1, 4.3): I += [sh('box', s*8.94, y, z, (.14, 1.7, 1.2), (.24, .36, .42)), sh('box', s*8.9, y, z - .85, (.1, 1.75, .5), (.3, .5, .46)), sh('box', s*8.9, y, z + .85, (.1, 1.75, .5), (.3, .5, .46)), sh('box', s*8.85, y - .12, z, (.3, .1, 1.5), (.9, .86, .8))]
I += [sh('column', 6.9, 0, -9.6, (1.5, .9, 1.5), (.7, .66, .6)), sh('column', 6.9, .85, -9.6, (1.15, .06, 1.15), (.3, .5, .6))] + [obj(F + 'chair-a', -7.2, 0, 3.4, 1, 130), sh('dome', -6.6, 0, -9.4, (1., .8, 1.), (.72, .42, .3)), sh('grass', -6.6, .7, -9.4, (.9, 1.3, .9), (.4, .62, .3))]
L += [lamp(-3, 4, -1, (.42, .38, .32), 10), lamp(4, 4, -5, (.42, .37, .3), 10), lamp(0, 3, 4, (.4, .37, .33), 9)]
N4 = [note(48 + SCALE[i], 'sheet', -3.75 + 2.5*(i % 4), .55, (-6, -2.5, 1)[i//4], 2.05 if i % 3 else 1.5, 2.06, 0) for i in range(12)]
ruin('ruin-linen', 'Ripping linen', 'hold E and back away slowly', N4, floor(12, (.74, .68, .6), 'checks', 1.5, color2=(.6, .54, .48)), look((.98, .84, .7), (.42, .6, .86), (18, 70), (.46, .44, .5), (.46, .4, .3), 52, 30), I, L,
     dict(load=.6, brittle=.12, repair=.75, tuning=.15, scale=.45, coupling=.1, debris=.05, street=.2, crumble=.3), surface='boards', exit=[0, -10.6, 0], spawn=(0, 5.5, 0), bounds=[-8.6, -11.4, 8.6, 8])

# 5 --- a street being taken apart
I, L = [], []
for k, z in enumerate((-20, -12, -4, 4, 12)):
    I += [obj(C + 'road-straight', 0, -.27, z, 4)]              # the tarmac is .28 above the foot of the model
    I += [obj(C + 'building-%s' % 'abcdefgh'[(k*2 + s) % 8], (-1)**s*9.5, 0, z, 4.6, 90 if s == 0 else -90) for s in (0, 1)]
I += [obj(C + 'car-taxi', 2.3, .17, -9, 2.6, 22), obj(C + 'car-sedan', -2.5, .17, -15, 2.6, 200), obj(C + 'dumpster', 4.6, 0, 3.4, 2.6, 95), obj(C + 'streetlight', -5, 0, 1, 3, 90), obj(C + 'streetlight', 5, 0, -13, 3, -90), obj(C + 'trafficlight-a', 5, 0, 8, 3, 180), obj(C + 'watertower', -11, 9, -22, 4)]
rubble(I, -5, 5, -18, 4, 52, [pale, (.5, .5, .48), (.62, .32, .24)], .8)
I += [sh('box', -4.3, 2.75, -6, (.3, .3, 9.4), steel), sh('box', 4.3, 2.75, -6, (.3, .3, 9.4), steel)] + [sh('box', s*4.3, 0, z, (.3, 2.75, .3), steel) for s in (-1, 1) for z in (-10.6, -1.4)]
L += [lamp(-4.4, 4.2, 1, (1., .72, .4), 11), lamp(4.4, 4.2, -13, (1., .72, .4), 11), lamp(0, 2.2, -6, (1., .3, .15), 8, True), lamp(0, 3.4, -18, (.4, .6, 1.), 10)]
N5 = [note(36 + SCALE[i], 'slab' if i % 3 != 1 else 'rebar', -4.3, 0, -9.6 + 1.45*i, 1.15 if i % 3 != 1 else .45, 2.75, 90) for i in range(6)] + [note(46 + SCALE[i], 'slab' if i % 3 != 2 else 'rebar', 4.3, 0, -9.6 + 1.45*i, 1.15 if i % 3 != 2 else .45, 2.75, -90) for i in range(6)] + \
     [note(34, 'slab', -1.5, 0, -17.4, 1.5, 3.3, 8), note(70, 'rebar', .4, 0, -17.6, .5, 3.6, 0), note(41, 'slab', 2., 0, -17.3, 1.4, 2.9, -12)]
seen = set(); N5 = [dict(n, note=next(k for k in range(n['note'], 97) if not (k in seen or seen.add(k)))) if n['note'] in seen else (seen.add(n['note']) or n) for n in N5]
ruin('ruin-city-block', 'City block', 'hold a low one and wait', N5, floor(24, (.36, .36, .4), 'slabs', 2), look((.3, .2, .24), (.04, .04, .12), (9, 46), (.34, .32, .42), (.22, .2, .3), 35, 210, stars=.5), I, L,
     dict(load=.62, brittle=.55, repair=.4, tuning=.1, scale=.66, unreal=.15, coupling=.8, debris=1, street=.7, tremor=.35, size=.85, crumble=.65), surface='car', exit=[0, -20.5, 0], spawn=(0, 6, 0), bounds=[-6.4, -22, 6.4, 9])

# 6 --- pipes of loose stones
I, L = [], []; stone = (.68, .46, .34)
for a in np.linspace(-2.2, 2.2, 23):
    r = 15 + rng.uniform(0, 3); I.append(sh('box', r*np.sin(a), -1, -3 - r*np.cos(a), (rng.uniform(3.5, 6), rng.uniform(7, 16), rng.uniform(3, 5)), tuple(np.array(stone)*rng.uniform(.8, 1.1)), float(np.degrees(-a))))
I += [sh('column', 0, 0, -3, (19, .3, 19), (.74, .54, .4)), sh('column', 0, .3, -3, (13.4, .25, 13.4), (.8, .6, .46))]
for i in range(13): a = -1.35 + 2.7*i/12; I.append(sh('column', 7.6*np.sin(a), .3, -3 - 7.6*np.cos(a), (1.35, .42, 1.35), (.56, .38, .3)))
rubble(I, -12, 12, -14, 10, 40, [stone, (.6, .42, .32)], .6)
L += [lamp(-4, 2, -7, (1., .5, .25), 9, True), lamp(4, 2, -7, (1., .5, .25), 9, True), lamp(0, 3, -1, (1., .8, .6), 9)]
N6 = [note(36 + SCALE[i], 'rebar', 7.6*np.sin(a), .72, -3 - 7.6*np.cos(a), .8, 4.9 - .25*i, -np.degrees(a), floor=.3, form='grain') for i in range(13) for a in [-1.35 + 2.7*i/12]]
ruin('ruin-gravel-organ', 'Gravel organ', 'hold G on a tall one', N6, floor(26, (.78, .56, .4), 'plain', 3), look((.95, .6, .42), (.34, .24, .46), (16, 76), (.44, .36, .42), (.66, .46, .3), 22, 75), I, L,
     dict(load=.1, tens=.35, irr=.5, nl=.6, unreal=.3, debris=.5, tuning=.8), action='grind', surface='rubble', chunks='concrete', exit=[0, 7.5, 180], spawn=(0, 3, 0), bounds=[-11, -11, 11, 10])

# 7 --- the hold of a wooden ship that is not quite afloat
I, L = [], []; wood = (.44, .28, .17); dark = (.3, .19, .12)
for k in range(9):
    z = 8 - 2*k; w = 4.5 - .1*max(0, abs(k - 4) - 1)**2
    for s in (-1, 1): I += [sh('box', s*(w + .55), -.3, z, (.34, 2.2, .34), dark, [0, 0, -s*10]), sh('box', s*(w + .75), 1.8, z, (.34, 2.3, .34), dark, [0, 0, s*8])]
    I.append(sh('box', 0, 3.75, z, (2*w + 1.2, .3, .34), dark))
I += [sh('box', s*5.9, .7*j - .3, 0, (.14, .66, 18.4), tuple(np.array(wood)*(.86 + .05*(j % 4)))) for s in (-1, 1) for j in range(7)] + [sh('box', x, 4.05, 0, (1.1, .12, 18.4), tuple(np.array(wood)*(.8 + .05*(abs(int(x)) % 4)))) for x in np.arange(-5.5, 5.6, 1.12)]
I += [sh('box', 0, 0, z, (12, 4.1, .3), wood) for z in (-9.3, 9.3)] + [sh('column', 0, 0, z, (.7, 4, .7), dark) for z in (-4, 4)]
I += [obj(D + m, x, 0, z, 1, t) for m, x, z, t in (('barrel-large', -3.9, -7.9, 0), ('crates-stacked', 3.7, -7.6, 20), ('barrel-small-stack', 3.9, 7.7, 190), ('barrel-large-decorated', -4., 7.8, 40), ('crates-stacked', -1.6, 8., 95))]
L += [lamp(0, 3.1, z, warm, 8, True) for z in (-6, 0, 6)]; I += [sh('sphere', 0, 3.05, z, (.28, .34, .28), (1., .7, .35), glow=1.5) for z in (-6, 0, 6)] + [sh('box', 0, 3.38, z, (.04, .4, .04), dark) for z in (-6, 0, 6)]
zz = np.arange(-6.5, 6.6, 1.86)
N7 = [note(33 + SCALE[i], 'timber', -4.75, .02, z, 1.02, 3.7, 90) for i, z in enumerate(zz)] + [note(44 + SCALE[i], 'timber', 4.75, .02, z, 1.02, 3.7, -90) for i, z in enumerate(zz)]
out = []
for n in N7:
    k = n['note']
    while k in [m['note'] for m in out]: k += 1
    out.append(dict(n, note=k))
ruin('ruin-ship', 'Wooden ship', 'grind a plank, and listen to the hull', out, floor(6, (.4, .27, .17), 'slabs', 1), look((.05, .035, .03), (.01, .01, .02), (7, 30), (.3, .24, .22), (.06, .06, .1), 60, 0, flicker=.5), I, L,
     dict(load=.3, brittle=.25, repair=.5, tuning=.25, scale=.68, unreal=.45, coupling=.2, street=.5, tremor=.5, size=.65, crumble=.4, bounce=.55), action='grind', surface='boards', exit=[0, -8.2, 0], spawn=(1.7, 6.4, 8), bounds=[-5.2, -8.9, 5.2, 8.9])

# 8 --- nets in the dark, round a steel floor
I, L = [], []
I += [sh('column', 0, -.4, 0, (17, .4, 17), (.3, .33, .38))] + [sh('box', x, .0, 0, (.1, .03, 14), (.44, .48, .54)) for x in (-4, 0, 4)] + [sh('ring', 0, 5.4, 0, (18, 18, 18), (.34, .36, .44), [90, 0, 0])]
for i in range(12):
    a = i*np.pi/6 + np.pi/12; I += [sh('box', 7.1*np.sin(a), 0, 7.1*np.cos(a), (.16, 5.4, .16), steel, float(np.degrees(a))), sh('sphere', 7.1*np.sin(a), 5.3, 7.1*np.cos(a), (.34, .34, .34), violet if i % 2 else teal, glow=1.4)]
    if i % 2: L.append(lamp(6*np.sin(a), 4, 6*np.cos(a), violet if i % 4 == 1 else teal, 9))
I += [sh('box', 30*np.sin(a), rng.uniform(-14, 4), 30*np.cos(a), (1.2, rng.uniform(8, 24), 1.2), (.16, .17, .26), float(np.degrees(a))) for a in np.linspace(0, 6.2, 22)]
N8 = [note(36 + SCALE[i], ('cable', 'rebar')[i % 2], 7*np.sin(a), .3, 7*np.cos(a), 3.2, 3.7, np.degrees(a) + 180, form='web') for i in range(11) for a in [np.pi/6*(i + 1)]]
ruin('ruin-net', 'Barbed net', 'strike, then grind the same place', N8, dict(floor(12, (0, 0, 0)), kind='none'), look((.05, .04, .12), (.01, .01, .05), (9, 46), (.34, .34, .46), (.2, .2, .34), 60, 40, stars=1), I, L,
     dict(load=.25, loose=.7, irr=.6, nl=.7, tens=.4, coupling=.3, unreal=.2), action='grind', surface='steel', chunks='steel', exit=[0, 7.4, 180], spawn=(0, 3.4, 0), bounds=[-7.6, -7.6, 7.6, 8])
