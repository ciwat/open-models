#!/usr/bin/env python3
"""Write the overworld, six of the large maps sewn into one with gates to all the other scenes: python tools/make_overworld.py
Then build it and everything it leads to with: python tools/build_overworld.py"""
import copy, json, os
import numpy as np
from psx_terrain import height_function
from scene_kit import C, F, D, HERE, obj, sh, lamp, pic, warm

TEMPLATES = os.path.join(HERE, '..', 'editor', 'templates'); HALF = 165
load = lambda n: json.load(open(os.path.join(TEMPLATES, n + '.json'), encoding='utf-8'))
# map, where its middle goes, how far it is raised (so that every shore is at 0), how much of its scatter is kept
MAPS = [('winter-village', -330, -165, 3, .26), ('alpine-pass', 0, -165, 4, .27), ('crater-base', 330, -165, 9, .5),
        ('sunken-ruins', -330, 165, .4, .26), ('lighthouse-isle', 0, 165, 0, .4), ('red-canyon', 330, 165, 3, .4)]

# --- where each gate leads. A trip takes a few of these in a shuffled order; names that are not built are passed over
POOLS = {
 'winter':  ('The cold', ['the-last-mourner', 'procession', 'old-marcus', 'wooden-bicycle', 'one-bell', 'rosa', 'nursery-clock', 'dead-channel', 'mirror-lake', 'neural-winter', 'treasure-vault', 'crystal-room']),
 'alpine':  ('The heights', ['snow-line', 'guide-not-returned', 'ten-thousand-bells', 'earth-witness', 'monsoon-stele', 'figurehead', 'colossus', 'floating-stairs', 'eclipse-stair', 'golden-angle', 'gyroid-bath', 'listening-ground']),
 'crater':  ('The dark sky', ['chapel-on-the-moon', 'untranslated', 'apollo-site', 'asteroid-hop', 'nebula-dome', 'slow-orrery', 'mars', 'hangar', 'capsid-cathedral', 'signal-archive', 'cloud-chamber']),
 'ruins':   ('The marsh', ['armour-in-the-reeds', 'heron', 'cauldron', 'river-of-kings', 'serpent-river', 'bone-orchard', 'fossils', 'protein-forest', 'radiolaria', 'cell-culture', 'dungeon', 'quarantine-garden', 'antibody-migration']),
 'isle':    ('The water', ['drowned-gallery', 'chapel-in-the-reservoir', 'the-diver', 'god-of-the-sea-wall', 'marooned', 'facing-inland', 'trilobite-tide', 'reef', 'coral-sea', 'whale-dig', 'attractor-shore', 'road-ending', 'tide-theatre', 'empty-pool']),
 'canyon':  ('The heat', ['coin-weather', 'shipbreakers', 'sundial-desert', 'ammonite-staircase', 'unfinished-letter', 'engine-room', 'cinerary-suburb', 'monolith-field', 'pipe-reactor', 'the-sleeper', 'statues']),
 'night':   ('Out late', ['rider-no-rider', 'compassion-underpass', 'farewell-street', 'last-game', 'sorrow-at-the-junction', 'throw', 'last-bus', 'parking-level', 'city', 'night-molecules']),
 'waiting': ('Waiting', ['emperors-waiting-room', 'immortal-commute', 'last-platform', 'waiting-room', 'office-4am', 'good-dog', 'wrong-apartment', 'without-arms', 'unmailed']),
 'store':   ('Kept things', ['cast-store', 'saints-in-storage', 'fragments', 'extinction-line', 'specimen-library', 'memory-palace', 'sewing-circle']),
 'body':    ('Inside', ['the-fold', 'synapse', 'airway', 'ward-at-night', 'anatomy', 'sponge-chapel']),
 'stage':   ('After the show', ['dance-without-music', 'bacchus-after', 'ten-labours-later']),
 'large':   ('The maps themselves', ['alpine-pass', 'lighthouse-isle', 'red-canyon', 'winter-village', 'crater-base', 'sunken-ruins']),
 'basins':  ('The basins', ['still-tarn', 'quicksilver', 'four-humours', 'caldera', 'drowned-cloister', 'walking-tide', 'undertow', 'culture-dish']),
}
BASIN = (14, -74, 19)                                            # a dried-out hollow behind the castle: where, and how wide. The gate to the fluid scenes stands on its floor

def make():
    regions, shift = [], {}
    for name, x, z, up, keep in MAPS:
        s = load(name); regions.append(dict(name=name, at=[x, z], half=[HALF, HALF], lift=up, ground=s['ground'])); shift[name] = (s, x, z, up, keep)
    side = lambda x, z, *p: [[x + a, z + b] for a, b in p]
    canyon = lambda z: float(60*np.sin(z/200*3.1 + 7)); valley = lambda z: float(44*np.sin(z/200*2.6 + 4))
    g = dict(kind='plain', shape='stitched', bounds=[-495, -330, 495, 330], tile=3.6, seam=44, height=10, feature=60, seed=1, hills=0, water=0, water_color=[.08, .34, .46], color=[.34, .48, .22], colors=dict(path=[.55, .45, .33]), regions=regions,
             hollows=[dict(at=[BASIN[0], BASIN[1]], radius=BASIN[2], depth=6.2, ragged=.22, lip=.7, seed=4, bed=[[1.0, [.5, .46, .36]], [.8, [.7, .67, .58]], [.66, [.42, .38, .32]], [.4, [.3, .29, .28]]])],
             pads=[[0, -8, 44, 8], [BASIN[0], BASIN[1], 24, 8], [-400, -132, 11, 9], [valley(-118), -283, 11, 14], [372, -232, 11, 10], [-330, 192, 10, 1.6], [0, 122, 10], [330 + canyon(92), 257, 12, 4], [0, 62, 10, 1.4]],
             paths=[dict(points=p, width=6, floor=.7) for p in (
                 [[0, -40], [valley(130), -35 - 26], [valley(80), -85], [valley(20), -145], [valley(-40), -205], [valley(-118), -283]],
                 [[-34, -20], [-105, -52], [-168, -112], [-232, -168], [-318, -157], [-400, -132]], [[34, -20], [105, -58], [196, -112], [276, -128], [330, -150], [372, -232]],
                 [[-30, 14], [-104, 58], [-178, 118], [-240, 214], [-300, 262], [-330, 236], [-330, 192]], [[0, 26], [0, 62], [0, 92], [0, 122]], [[7, -44], [10, -58], [BASIN[0], BASIN[1]]],
                 [[34, 10], [110, 22], [196, 14], [330 + canyon(-150), 15], [330 + canyon(-95), 70], [330 + canyon(-40), 125], [330 + canyon(30), 195], [330 + canyon(92), 257]])])
    h = height_function(g); y = lambda x, z: float(h(np.float64(x), np.float64(z)))
    I, L, scatter, areas = [], [], [], []; roads = [np.array(p['points'], float) for p in g['paths']]
    def beside_road(x, z, gap):
        for r in roads:
            for a, b in zip(r[:-1], r[1:]):
                t = np.clip(((x - a[0])*(b[0] - a[0]) + (z - a[1])*(b[1] - a[1]))/max(((b - a)**2).sum(), 1e-9), 0, 1)
                if np.hypot(*(a + (b - a)*t - [x, z])) < gap: return True
        return False
    for name, (s, cx, cz, up, keep) in shift.items():
        old = height_function(s['ground'])
        def move(p):
            """From a place in its own map to the same place in this one, resting on the ground as before."""
            x, z = p[0] + cx, p[2] + cz; return [round(x, 2), round(y(x, z) + p[1] - float(old(np.float64(p[0]), np.float64(p[2]))), 2), round(z, 2)]
        for t in s['items']:
            if max(abs(t['pos'][0]), abs(t['pos'][2])) > HALF - 8: continue
            t = dict(copy.deepcopy(t), pos=move(t['pos']))
            if not t['model'].startswith(('kaykit/', 'shape/')): t['detail'] = 'low'
            I.append(t)
        for l in s['lights']:
            if max(abs(l['pos'][0]), abs(l['pos'][2])) < HALF: L.append(dict(l, pos=move(l['pos'])))
        for r in s['scatter']:
            r = dict(copy.deepcopy(r), count=int(r['count']*keep*(2*HALF/400)**2), box=[cx - HALF, cz - HALF, cx + HALF, cz + HALF])
            if r.get('height'): r['height'] = [v + up for v in r['height']]
            scatter.append(r)
        k = s['look']; areas.append(dict(at=[cx, cz], look={n: k[n] for n in ('fog_color', 'zenith', 'ambient', 'sun_color', 'stars')}))
    # --- the castle, and the paintings round it
    b = y(0, -8); gates = []; r = 27.
    I += [obj('kaykit/medieval-hexagon-pack-building-castle-red', 0, b, -8, 9.5), sh('column', 0, b - .05, -8, (34, .3, 34), (.5, .47, .44))]
    pictures = [('night', 'night-windows', 28), ('waiting', 'clock', -28), ('store', 'pigeonholes', 80), ('body', 'cells', -80), ('stage', 'stained-glass', 132), ('large', 'earth', -132)]
    for name, picture, a in pictures:
        q = np.radians(a); sx, cz_ = np.sin(q), np.cos(q); x, z = r*sx, -8 + r*cz_; at = lambda out, lift: (float(x + out*sx), b + lift, float(z + out*cz_))
        I += [sh('box', *at(0, 0), (6.4, .5, 2.6), (.46, .42, .4), a), sh('box', *at(0, .5), (5.6, 5.4, .5), (.72, .52, .2), a), pic('box', *at(.24, 1), (4.6, 4.4, .2), picture, turn=a, glow=.9)]
        L.append(lamp(*at(3, 3), (1., .84, .6), 9)); gates.append(dict(name=name, title=POOLS[name][0], pos=[round(v, 2) for v in at(1.9, .0)], turn=a, radius=2.2, color=[1., .84, .6], scenes=POOLS[name][1]))
    # --- a gate in each land, with a light standing over it that shows from far away
    lands = [('winter', -400, -132, 100, (.6, .78, 1.)), ('alpine', valley(-118), -283, 0, (.55, 1., .6)), ('crater', 372, -232, 20, (.8, .6, 1.)), ('ruins', -330, 192, 0, (.4, 1., .75)), ('isle', 0, 122, 180, (.35, .85, 1.)), ('canyon', 330 + canyon(92), 257, 195, (1., .5, .25)), ('basins', BASIN[0], BASIN[1], -14, (.86, .92, 1.))]
    for name, x, z, a, tint in lands:
        g0 = y(x, z); q = np.radians(a); sx, cz_ = float(np.sin(q)), float(np.cos(q)); I += [sh('column', x, g0 - .4, z, (9, .6, 9), (.42, .4, .4)), sh('ring', x, g0 - .5, z, (8.4, 8.4, 5), (.52, .49, .5), a), pic('column', x, g0 + 3.7, z, (6.6, .12, 6.6), 'interference', turn=[90, a, 0], glow=.9),
            sh('box', x, g0 + 7.6, z, (.5, 90, .5), tint, 45, texture='blank', glow=1.3)]
        L.append(lamp(float(x + 3*sx), g0 + 3, float(z + 3*cz_), tint, 15)); gates.append(dict(name=name, title=POOLS[name][0], pos=[round(float(x), 2), round(g0 + .2, 2), round(float(z), 2)], turn=a, radius=2.6, color=list(tint), scenes=POOLS[name][1]))
    # --- round the dry floor, a stone for each fluid scene with a bead of what is in it
    for i, n in enumerate(POOLS['basins'][1]):
        q = np.radians(-14 + 22.5 + 45*i); x, z = float(BASIN[0] + 11.5*np.sin(q)), float(BASIN[1] + 11.5*np.cos(q)); e = y(x, z); f = load(n)['fluid']['fluids'][0]
        I += [sh('column', x, e - .5, z, (1.3, 1.7, 1.3), (.5, .48, .46)), sh('sphere', x, e + 1.15, z, (.7, .7, .7), f['color'], glow=.9)]
    for road in roads:                                          # lamps along the roads
        for p, q in zip(road[:-1], road[1:]):
            n = int(np.hypot(*(q - p))//34)
            for i in range(n):
                x, z = p + (q - p)*(i + .7)/max(n, 1); d = (q - p)/np.hypot(*(q - p)); x, z = float(x - d[1]*4.6), float(z + d[0]*4.6)
                if np.hypot(x, z + 8) < 40 or y(x, z) < .3: continue
                e = y(x, z); I += [sh('column', x, e - .3, z, (.22, 3, .22), (.26, .2, .17)), sh('sphere', x, e + 2.6, z, (.55, .65, .55), (1., .82, .5), glow=1.4)]
    I = [t for t in I if t['model'].startswith('shape/') or not beside_road(t['pos'][0], t['pos'][2], 4)]                    # nothing left standing in a road
    I.append(sh('crystal', 0, b + 21, -8, (4, 4, 4), (1., .86, .35), glow=1.1)); mover = dict(item=len(I) - 1, motion='spin', speed=50, radius=0, bob=.7, light=dict(color=[1., .85, .5], radius=26))
    ring = []
    for i in range(18):
        a = i*np.pi/9; x, z = 330*np.sin(a), 150*np.cos(a); hi = max(y(x + p, z + q) for p in (-30, 0, 30) for q in (-30, 0, 30)); ring.append([round(float(v), 1) for v in (x, max(hi, 8) + 22, z, x*.35, 12, z*.2)])
    k = load('alpine-pass')['look']
    scene = dict(version=1, name='overworld', max_edge=0, ground=g, items=I, lights=L, scatter=scatter, mover=mover, portals=gates,
                 look=dict(k, fog_color=[.66, .74, .86], fog_range=[90, 460], areas=areas), camera=dict(path=ring, seconds=200, orbit=dict(center=[0, 10, 0], radius=60, height=30)),
                 walk=dict(spawn=[0, 33, 0], params=dict(eyeheight=1.65, movespeed=6., sprintmult=4., jumpheight=2.2, gravity=14., maxslope=1.25)))
    with open(os.path.join(TEMPLATES, 'overworld.json'), 'w', encoding='utf-8') as f: json.dump(scene, f, indent=1)
    print('overworld', len(I), 'objects', sum(r['count'] for r in scatter), 'scattered', len(gates), 'gates')

if __name__ == '__main__': make()
