#!/usr/bin/env python3
"""Everything max/psx_ruin.maxpat needs: python tools/build_ruin.py [scene ...] [--library path/to/open-models]

Writes the patch, its gen~ devices (from gen/ruin_*.gen) and the eight ruin scenes. With names, only those scenes; "patch" = no scenes.
The built files are in Git, so this is only for after a change. See docs/ruin.md."""
import json, os, re, sys
HERE = os.path.dirname(os.path.abspath(__file__)); MAX = os.path.join(HERE, '..', 'max'); sys.path.insert(0, HERE)
import ruin_gen

APP = dict(major=9, minor=0, revision=0, architecture='x64', modernui=1)
class Patch:
    def __init__(self, rect): self.boxes, self.lines, self.rect = [], [], rect
    def add(self, id, text='', x=0, y=0, w=None, kind='newobj', ins=1, outs=1, types=None, **more):
        b = dict(id=id, maxclass=kind, numinlets=ins, numoutlets=outs, patching_rect=[x, y, w or max(36, len(text)*6.3 + 16), more.pop('h', 22)])
        if outs: b['outlettype'] = types or ['']*outs
        if text: b['text'] = text
        self.boxes.append(dict(box=dict(b, **more))); return id
    def say(self, id, text, x, y, w=None, **more): return self.add(id, text, x, y, w or len(text)*6 + 20, 'comment', 1, 0, **more)
    def button(self, id, text, x, y, to): self.add(id, text, x, y, None, 'message', 2, 1); self.wire(id, 0, to)
    def wire(self, a, o, b, i=0): self.lines.append(dict(patchline=dict(source=[a, o], destination=[b, i])))
    def save(self, name):
        ids = [b['box']['id'] for b in self.boxes]; assert len(ids) == len(set(ids)); size = {b['box']['id']: (b['box']['numinlets'], b['box']['numoutlets']) for b in self.boxes}
        for l in self.lines:
            (a, o), (b, i) = l['patchline']['source'], l['patchline']['destination']; assert o < size[a][1] and i < size[b][0], (a, o, b, i)
        with open(os.path.join(MAX, name), 'w') as f: json.dump(dict(patcher=dict(fileversion=1, appversion=APP, classnamespace='box', rect=self.rect, boxes=self.boxes, lines=self.lines)), f, indent=1)

def voice():
    p = Patch([100, 100, 680, 220]); p.say('c', 'One of the 16 note objects of psx.ruin.js: poly~ psx_ruinvoice 16. The sound is all in psx_ruinvoicedsp.gendsp.', 20, 14)
    p.add('i', 'in 1', 20, 50, ins=0); p.add('g', 'gen~ psx_ruinvoicedsp', 20, 90, 400, outs=4, types=['signal']*4); p.wire('i', 0, 'g')
    for k in range(4): p.add('o%d' % k, 'out~ %d' % (k + 1), 20 + 120*k, 140, outs=0); p.wire('g', k, 'o%d' % k)
    p.save('psx_ruinvoice.maxpat')

CONTROLS = [('STRUCTURE: 0.5 is the real material', ['stiff Stiffness', 'dens Density', 'thick Thickness', 'tens Tension', 'fric Friction', 'irr Irregular', 'loose Looseness', 'nl Stretch']),
            ('BEHAVIOUR', ['load Load', 'brittle Brittleness', 'repair Repair', 'tuning Key tracking', 'scale Scale', 'unreal Unreality', 'coupling Coupling', 'tremor Tremor']),
            ('DEBRIS AND PLACE', ['debris Amount', 'size Largest chunk', 'height Fall height', 'gravity Gravity', 'crumble Crumble', 'bounce Bounce', 'street Street', 'volume Volume'])]

def main(hulk=False):
    """psx_ruin.maxpat, or psx_hulk.maxpat: the same patch with twice the voices and the creature's script in front of Ruin's."""
    with open(os.path.join(MAX, 'psx.ruin.js'), encoding='utf-8') as f: js = f.read()
    presets = re.findall(r'^    "([^"]+)": \{ a:', js, re.M); series = json.loads(re.search(r'const SERIES = (\[[^\]]*\])', js)[1])
    p = Patch([40, 60, 1420, 980]); T = 'triangles'
    p.say('t0', 'RUIN: things to pull, strike and grind until they come apart. Click the toggle, then click the render window. Headphones, and not too loud.', 20, 12, 900, fontsize=14.)
    p.say('t1', 'WASD walk, drag to look, shift runs, space jumps.  Look at something, then hold  E pull   R strike   G grind.  N next scene, B previous, V drop a load of debris, T mend everything, 1 to 6 change the material, F back to the start, X tear the picture.', 20, 34, 1360)
    # --- the world ---
    p.add('tog', '', 20, 66, 24, 'toggle', outs=1, types=['int'], h=24, parameter_enable=0); p.add('en', 'prepend enable', 54, 67); p.wire('tog', 0, 'en'); p.say('c-on', 'start', 20, 92)
    p.add('w', 'jit.world psx @fps 60 @size 1280 720', 170, 67, 240, outs=3, types=['jit_matrix', 'bang', '']); p.wire('en', 0, 'w')
    p.add('tb', 't b b b b', 250, 100, 110, outs=4, types=['bang']*4)
    p.add('js', 'js psx.scenes.js', 250, 190, 420, outs=13); p.add('wk', 'v8 psx.walk.js', 690, 190, 150, outs=3); p.add('rn', 'v8 psx.ruin.js', 250, 420, 560, outs=15); p.add('wo', 'js psx.works.js', 900, 190, 200, outs=7)
    p.wire('w', 1, 'tb'); p.wire('tb', 3, 'wk'); p.wire('tb', 2, 'js'); p.wire('tb', 1, 'rn'); p.wire('tb', 0, 'wo')
    p.boxes.pop([b['box']['id'] for b in p.boxes].index('tb')); p.lines = [l for l in p.lines if 'tb' not in (l['patchline']['source'][0], l['patchline']['destination'][0])]
    p.add('tb', 't b b b', 250, 100, 90, outs=3, types=['bang']*3); p.wire('w', 1, 'tb'); p.wire('tb', 2, 'wk'); p.wire('tb', 1, 'js'); p.wire('tb', 0, 'rn')
    p.wire('w', 2, 'wk'); p.wire('w', 2, 'wo')
    p.add('lb', 'loadbang', 430, 67); p.add('df', 'deferlow', 500, 67); p.wire('lb', 0, 'df')
    p.add('sw', 'sendwindow idlemouse 1, sendwindow mousewheel 1', 560, 67, 300, 'message', 2, 1); p.wire('df', 0, 'sw'); p.wire('sw', 0, 'w')
    p.add('hk', 'viewsize 1280 720, hook scn pos v_pos, hook scn right v_right, hook scn up v_up, hook scn fwd v_fwd, hook scn tanfov v_tanfov, hook scn lap v_lap', 690, 150, 700, 'message', 2, 1); p.wire('df', 0, 'hk'); p.wire('hk', 0, 'wk')
    p.add('first', 'scene %s, walk 1' % series[0], 250, 150, 210, 'message', 2, 1); p.wire('df', 0, 'first'); p.wire('first', 0, 'js')
    p.add('kd', 'key', 900, 67, outs=4, types=['int']*4, ins=0); p.add('ku', 'keyup', 1010, 67, outs=4, types=['int']*4, ins=0); p.add('md', 'modifiers 20', 1120, 67, outs=5, types=['int']*5)
    p.add('pd', 'prepend keydown', 900, 97); p.add('pu', 'prepend keyup', 1010, 97); p.add('ch', 'change', 1120, 97, outs=3); p.add('ps', 'prepend sprint', 1180, 97)
    for a, b in (('kd', 'pd'), ('ku', 'pu'), ('md', 'ch'), ('ch', 'ps'), ('ps', 'wk')): p.wire(a, 0, b)
    for k in ('wk', 'js', 'rn', 'wo'): p.wire('pd', 0, k); p.wire('pu', 0, k)
    p.add('cam', 'jit.gl.camera psxnode @tripod 0 @locklook 0 @lens_angle 50', 690, 230, 360, outs=3); p.wire('wk', 0, 'cam'); p.wire('js', 2, 'cam')
    p.add('rs', 'route scn', 870, 230, outs=2); p.add('rp', 'route param', 940, 230, outs=2); p.wire('wk', 2, 'rs'); p.wire('rs', 0, 'rp'); p.wire('rp', 0, 'js'); p.wire('js', 8, 'wk')
    p.add('sn', 'route seen', 1060, 150, outs=2); p.add('sp', 'prepend seen', 1140, 150); p.wire('wk', 1, 'sn'); p.wire('sn', 0, 'sp'); p.wire('sp', 0, 'wo')
    # --- the scene ---
    mesh = ' @draw_mode triangles @depth_enable 1 @blend_enable 0 @cull_face 0'
    p.add('mat', 'jit.gl.shader psxnode @name psxmat @file psx.material.jxs', 20, 270, 340, outs=2); p.add('skm', 'jit.gl.shader psxnode @name psxsky @file psx.sky.jxs', 20, 296, 320, outs=2)
    p.add('g1', 'jit.matrix @adapt 1', 380, 270, outs=2); p.add('m1', 'jit.gl.mesh psxnode @shader psxmat @texture psxpage' + mesh, 510, 270, 560, ins=9, outs=2)
    p.add('g2', 'jit.matrix @adapt 1', 380, 296, outs=2); p.add('m2', 'jit.gl.mesh psxnode @shader psxmat @texture psxpage' + mesh, 510, 296, 560, ins=9, outs=2)
    p.add('m3', 'jit.gl.mesh psxnode @shader psxsky' + mesh, 510, 322, 480, ins=9, outs=2); p.add('tx', 'jit.gl.texture psxnode @name psxpage @rectangle 0 @filter nearest', 20, 322, 380, outs=2)
    for o, to in ((0, 'mat'), (1, 'skm'), (3, 'g1'), (4, 'g2'), (5, 'm2'), (6, 'tx'), (7, 'm3')): p.wire('js', o, to)
    p.wire('g1', 0, 'm1'); p.wire('g2', 0, 'm2')
    p.add('node', 'jit.gl.node psx @name psxnode @capture 1 @adapt 0 @dim 320 180', 20, 130, 220, outs=3); p.add('low', 'jit.gl.texture psx @name psxlow @filter nearest', 20, 160, 220, outs=2); p.add('lay', 'jit.gl.layer psx', 20, 190, outs=2); p.wire('node', 0, 'low'); p.wire('low', 0, 'lay')
    # --- the ruin ---
    p.wire('js', 0, 'rn'); p.wire('js', 11, 'rn'); p.wire('js', 11, 'wo'); p.wire('wo', 0, 'mat')
    y = 470
    p.add('rm', 'jit.gl.shader psxnode @name psxruinmat @file psx.ruin.jxs', 20, y, 340, outs=2); p.add('rt', 'jit.gl.texture psxnode @name ruinstatepage @rectangle 0 @filter nearest @type float32', 20, y + 26, 460, outs=2)
    p.add('r1', 'jit.gl.mesh psxnode @shader psxruinmat @texture ruinstatepage' + mesh, 510, y, 600, ins=9, outs=2); p.add('r2', 'jit.gl.mesh psxnode @shader psxruinmat @texture ruinstatepage' + mesh, 510, y + 26, 600, ins=9, outs=2)
    p.add('hs', 'jit.gl.shader psx @name psxruinhud @file psx.label.jxs', 20, y + 52, 320, outs=2); p.add('hm', 'jit.gl.mesh psx @draw_mode triangles @shader psxruinhud @texture psxfont @depth_enable 0 @blend_enable 1 @blend_mode 6 7 @cull_face 0 @layer 19', 510, y + 52, 760, ins=9, outs=2)
    p.add('ft', 'jit.gl.texture psx @name psxfont @rectangle 0 @filter nearest', 20, y + 78, 350, outs=2); p.add('fr', 'read psx_font.png', 380, y + 78, None, 'message', 2, 1); p.wire('df', 0, 'fr'); p.wire('fr', 0, 'ft')
    p.add('gt', 'jit.gl.texture psxnode @name psxgate @rectangle 0 @filter nearest', 20, y + 104, 370, outs=2); p.add('gg', 'jit.matrix @adapt 1', 510, y + 104, outs=2); p.add('gm', 'jit.gl.mesh psxnode @shader psxmat @texture psxgate @enable 0' + mesh, 640, y + 104, 560, ins=9, outs=2)
    p.add('gr', 'read psx_gate.png', 400, y + 104, None, 'message', 2, 1); p.add('gj', 'read psx_gate.jxf, bang', 510, y + 130, None, 'message', 2, 1); p.wire('df', 0, 'gr'); p.wire('df', 0, 'gj'); p.wire('gr', 0, 'gt'); p.wire('gj', 0, 'gg'); p.wire('gg', 0, 'gm')
    for o, to in ((3, 'rm'), (4, 'r1'), (5, 'r2'), (6, 'rt'), (7, 'wk'), (8, 'js'), (9, 'hm'), (12, 'gm'), (13, 'lay')): p.wire('rn', o, to)
    p.add('txt', 'What you are doing is shown here', 250, 448, 560, 'comment', 1, 0); p.wire('rn', 10, 'txt')
    # credits: right-click something for who made it, or hold C
    p.add('wm', 'jit.gl.mesh psx @draw_mode triangles @shader psxlabel @texture psxfont @depth_enable 0 @blend_enable 1 @blend_mode 6 7 @cull_face 0 @layer 20 @enable 0', 510, 348, 760, ins=9, outs=2); p.add('ws', 'jit.gl.shader psx @name psxlabel @file psx.label.jxs', 20, 348, 320, outs=2)
    for o, to in ((1, 'wm'), (2, 'ws'), (3, 'wk'), (5, 'w')): p.wire('wo', o, to)
    # --- the sound ---
    y = 626; p.say('c-snd', 'SOUND: gen~ devices made from gen/ruin_*.gen. One voice of poly~ for each object.', 20, y, 520)
    p.add('po', 'poly~ psx_ruinvoice 16 @parallel 1', 20, y + 26, 300, outs=5, types=['signal']*4 + ['int']); p.add('fa', 'gen~ psx_ruinfalldsp', 340, y + 26, 220, outs=4, types=['signal']*4); p.add('st', 'gen~ psx_ruinstreetdsp', 20, y + 62, 300, ins=4, outs=2, types=['signal']*2); p.add('da', 'dac~ 1 2', 20, y + 98, ins=2, outs=0)
    p.wire('rn', 0, 'po'); p.wire('rn', 1, 'fa'); p.wire('rn', 2, 'st')
    for k in range(4): p.wire('po', k, 'st', k); p.wire('fa', k, 'st', k)
    for k in range(2): p.wire('st', k, 'da', k)
    for k, (n, s) in enumerate((('ruinform', 139000), ('ruinstate', 8200), ('ruindrop', 1600), ('ruinchunks', 800))): p.add('b%d' % k, 'buffer~ %s @samps %d' % (n, s), 580 + 190*(k % 2), y + 26 + 26*(k//2), 182, outs=2, types=['float', 'bang'])
    p.add('au', '', 100, y + 98, 24, 'toggle', outs=1, types=['int'], h=24, parameter_enable=0); p.say('c-au', 'audio', 126, y + 99); p.wire('au', 0, 'da'); p.add('a1', '1', 180, y + 98, None, 'message', 2, 1); p.wire('df', 0, 'a1'); p.wire('a1', 0, 'au')
    p.add('ds', 'dspstate~', 230, y + 98, outs=5, types=['int', 'float', 'int', 'int', 'int']); p.add('dr', 'prepend rate', 320, y + 98); p.wire('ds', 1, 'dr'); p.wire('dr', 0, 'rn'); p.wire('df', 0, 'ds')
    p.add('sc', '', 980, y + 4, 400, 'spectroscope~', ins=2, outs=1, h=120); p.wire('st', 0, 'sc')
    p.add('ro', 'open', 580, y + 98, None, 'message', 2, 1); p.add('rg', '', 626, y + 98, 24, 'toggle', outs=1, types=['int'], h=24, parameter_enable=0); p.add('rf', 'sfrecord~ 2', 660, y + 98, ins=2, types=['signal']); p.say('c-rec', 'record: open a file, then switch on', 750, y + 99)
    p.wire('ro', 0, 'rf'); p.wire('rg', 0, 'rf'); p.wire('st', 0, 'rf', 0); p.wire('st', 1, 'rf', 1)
    # --- playing it ---
    y = 762; p.say('c-sc', 'Scene', 20, y); p.add('um', '', 70, y, 190, 'umenu', outs=3, types=['int', '', ''], items=[v for s in series for v in (s, ',')][:-1], parameter_enable=0); p.add('us', 'prepend scene', 270, y); p.wire('um', 1, 'us'); p.wire('us', 0, 'js')
    p.say('c-pr', 'Preset', 20, y + 28); p.add('up', '', 70, y + 28, 190, 'umenu', outs=3, types=['int', '', ''], items=[v for s in presets for v in (s, ',')][:-1], parameter_enable=0); p.add('ur', 'prepend preset', 270, y + 28); p.wire('up', 1, 'ur'); p.wire('ur', 0, 'rn')
    row = lambda y, label, head, words: [p.say('l-' + head, label, 20, y, 86)] + [p.button('m-%s-%d' % (head, i), '%s %s' % (head, v), 104 + sum(len('%s %s' % (head, q))*6.3 + 22 for q in words[:i]), y, 'rn') for i, v in enumerate(words)]
    row(y + 60, 'Shape', 'form', ['own', 'line', 'ring', 'grid', 'web', 'grain']); row(y + 86, 'Everything is', 'allof', ['cable', 'rebar', 'slab', 'timber', 'glass', 'sheet'])
    row(y + 112, 'Falls on', 'surface', ['asphalt', 'concrete', 'steel', 'boards', 'car', 'skylight', 'puddle', 'rubble']); row(y + 138, 'Chunks are', 'chunks', ['same', 'concrete', 'brick', 'steel', 'timber', 'glass', 'ice', 'rubber']); row(y + 164, 'MIDI notes', 'action', ['pull', 'strike', 'grind'])
    x = 380
    for i, t in enumerate(('collapse', 'rebuild', 'drop', 'invent', 'real', 'hush', 'latch 1', 'latch 0')): p.button('do%d' % i, t, x, y + 14, 'rn'); x += len(t)*6.3 + 24
    p.add('ni', 'notein', 500, y + 164, outs=3, types=['int']*3); p.add('np', 'pack 0 0.', 560, y + 164, ins=2); p.add('nn', 'prepend note', 630, y + 164); p.wire('ni', 0, 'np', 0); p.add('nv', '/ 127.', 500, y + 138, ins=2); p.wire('ni', 1, 'nv'); p.wire('nv', 0, 'np', 1); p.wire('np', 0, 'nn'); p.wire('nn', 0, 'rn')
    p.add('c1', 'ctlin 1', 500, y + 190, outs=2, types=['int']*2); p.add('c2', '/ 127.', 560, y + 190, ins=2); p.add('c3', 'prepend load', 620, y + 190); p.wire('c1', 0, 'c2'); p.wire('c2', 0, 'c3'); p.wire('c3', 0, 'rn'); p.say('c-cc', 'mod wheel = load, pedal = latch', 720, y + 190)
    p.add('c4', 'ctlin 64', 920, y + 190, outs=2, types=['int']*2); p.add('c5', '> 63', 990, y + 190, ins=2, types=['int']); p.add('c6', 'prepend latch', 1040, y + 190); p.wire('c4', 0, 'c5'); p.wire('c5', 0, 'c6'); p.wire('c6', 0, 'rn')
    names = [c.split(' ', 1) for _, g in CONTROLS for c in g]; p.add('rc', 'route ' + ' '.join(n for n, _ in names), 20, y + 226, 1100, outs=len(names) + 1); p.wire('rn', 11, 'rc'); k = 0
    for g, (title, items) in enumerate(CONTROLS):
        gx = 20 + 460*g; p.say('c-g%d' % g, title, gx, y + 258, 300)
        for i, c in enumerate(items):
            n, label = c.split(' ', 1); cx, cy = gx + 112*(i % 4), y + 282 + 78*(i//4); p.say('k-' + n, label, cx, cy, 104)
            p.add('f-' + n, '', cx, cy + 20, 60, 'flonum', outs=2, types=['', 'bang'], format=6, minimum=0., maximum=1., parameter_enable=0); p.add('p-' + n, 'prepend ' + n, cx, cy + 44, 96); p.add('s-' + n, 'prepend set', cx + 62, cy + 20, 44, fontsize=8.)
            p.wire('rc', k, 's-' + n); p.wire('s-' + n, 0, 'f-' + n); p.wire('f-' + n, 0, 'p-' + n); p.wire('p-' + n, 0, 'rn'); k += 1
    if hulk: creature(p)
    p.save('psx_hulk.maxpat' if hulk else 'psx_ruin.maxpat')

def creature(p):
    box = {b['box']['id']: b['box'] for b in p.boxes}
    def drop(*ids): p.boxes = [b for b in p.boxes if b['box']['id'] not in ids]; p.lines = [l for l in p.lines if l['patchline']['source'][0] not in ids and l['patchline']['destination'][0] not in ids]
    def cut(a, b): p.lines = [l for l in p.lines if (l['patchline']['source'][0], l['patchline']['destination'][0]) != (a, b)]
    box['t0']['text'] = 'COLOSSUS: a creature of concrete, rebar, glass and crystal walks through a city. Click the toggle, then click the render window. Headphones, and not too loud.'
    box['t1']['text'] = 'Hunt it: WASD walk, shift run, space jump over its shock waves, hold E pull, R strike, G saw when you are close, B cauldron, 1 to 0 pour, V tip it out.   Z changes sides.   Be it: WASD walk, E slam, R glass volley, G grab and throw, Q crystals, V cry, B a cauldron your size, space kicks it over.   N goes to the next map, T starts again, X tears the picture.'
    box['rn']['text'] = 'v8 psx.ruin.js 64'; box['po']['text'] = 'poly~ psx_ruinvoice 64 @parallel 1'; box['first']['text'] = 'scene hulk-city, walk 1'; box['txt']['text'] = 'What happens is shown here'
    drop('um', 'us', 'c-sc'); cut('pd', 'rn'); cut('pu', 'rn'); cut('tb', 'wk'); cut('tb', 'js'); cut('tb', 'rn'); cut('rn', 'txt')
    drop('tb'); p.add('tb', 't b b b b', 250, 100, 110, outs=4, types=['bang']*4); p.wire('w', 1, 'tb')
    p.add('hu', 'v8 psx.hulk.js', 820, 420, 300, outs=7)
    p.add('hg', 'gen~ psx_hulkdsp', 20, 626 + 62 - 88, 200, outs=4, types=['signal']*4); p.wire('hu', 5, 'hg')        # its stone joints, and its cry
    for k in range(4): p.wire('hg', k, 'st', k)
    for i, (t, m) in enumerate((('cry', 'cry call'), ('roar', 'cry roar'), ('pain', 'cry pain'), ('death', 'cry death'))): p.button('hc%d' % i, m, 380 + 74*i, 762 - 26, 'hu')
    for k, to in enumerate(('rn', 'hu', 'js', 'wk')): p.wire('tb', k, to)
    for a in ('pd', 'pu'): p.wire(a, 0, 'hu')
    p.wire('js', 11, 'hu'); p.wire('rn', 14, 'hu'); p.wire('hu', 0, 'rn'); p.wire('hu', 1, 'wk'); p.wire('hu', 4, 'txt')
    p.add('re', 'route reins pot', 1060, 176, outs=3); p.add('ri', 'prepend steer', 1140, 176); p.wire('wk', 1, 're'); p.wire('re', 0, 'ri'); p.wire('ri', 0, 'hu')
    mesh = ' @draw_mode triangles @depth_enable 1 @blend_enable 0 @cull_face 0'
    p.add('h1', 'jit.gl.mesh psxnode @shader psxruinmat @texture ruinstatepage' + mesh, 820, 448, 560, ins=9, outs=2); p.wire('hu', 2, 'h1')
    p.add('h2', 'jit.gl.mesh psx @draw_mode triangles @shader psxruinhud @texture psxfont @depth_enable 0 @blend_enable 1 @blend_mode 6 7 @cull_face 0 @layer 18', 1120, 474, 290, ins=9, outs=2); p.wire('hu', 3, 'h2')
    # the cauldron of the other psx patches: its script, its pot, and here its say over the creature
    p.add('pot-cj', 'v8 psx.cauldron.js', 820, 500, 300, outs=9); p.add('pot-cp', 'prepend pot', 1060, 202); p.wire('re', 1, 'pot-cp'); p.wire('pot-cp', 0, 'pot-cj'); p.wire('js', 11, 'pot-cj'); p.wire('hu', 6, 'pot-cj')
    p.add('pot-c1', 'jit.gl.mesh psxnode @shader psxpotmat @texture psxpot' + mesh + ' @enable 0', 820, 526, 560, ins=9, outs=2); p.add('pot-c2', 'jit.gl.texture psxnode @name psxpot @rectangle 0 @filter nearest', 820, 552, 380, outs=2)
    p.add('pot-c3', 'jit.gl.shader psxnode @name psxpotmat @file psx.material.jxs', 820, 578, 360, outs=2); p.wire('js', 0, 'pot-c3'); p.add('pot-cd', 'deferlow', 1200, 552)
    p.add('pot-cb', 'route brew', 1130, 500, outs=2); p.add('pot-cw', 'prepend brewed', 1210, 500); p.add('pot-cs', 'route set', 1130, 526 - 52, outs=2); p.add('pot-cq', 'prepend potsays', 1210, 526 - 52)
    for a, o, b in (('pot-cj', 0, 'pot-c1'), ('pot-cj', 1, 'pot-c2'), ('pot-cj', 2, 'pot-cd'), ('pot-cd', 0, 'js'), ('pot-cj', 3, 'pot-cb'), ('pot-cb', 0, 'pot-cw'), ('pot-cw', 0, 'hu'), ('pot-cb', 1, 'wk'), ('pot-cj', 4, 'hu'), ('pot-cj', 5, 'pot-cs'), ('pot-cs', 0, 'pot-cq'), ('pot-cq', 0, 'hu'), ('pot-cj', 6, 'pot-c3'), ('pot-cj', 8, 'hu')): p.wire(a, o, b)
    p.say('c-pot', 'Cauldron', 20, 818)
    for i, (t, m, w) in enumerate((('bring', 'fetch', 60), ('tip', 'tip', 50), ('away', 'away', 60), ('stir', 'stir auto', 70), ('look', 'stir look', 70))): p.button('pot-k%d' % i, m, 90 + 84*i, 818, 'pot-cj')
    for i, t in enumerate(('slime_green', 'violet_goo', 'ember', 'pearl', 'chocolate', 'ganache', 'caramel', 'milk', 'nougat', 'milk_chocolate')): p.button('pot-p%d' % i, 'pour %s 2' % t, 90 + 150*(i % 5), 844 + 24*(i//5), 'pot-cj')
    p.say('c-test', 'Testing', 20, 898)
    for i, m in enumerate(('scene hulk-ground', 'scene hulk-city')): p.button('test-c%d' % i, m, 90 + 130*i, 898, 'js')
    for i, m in enumerate(('visit town', 'visit yard', 'visit works', 'visit park', 'freeze 1', 'freeze 0', 'safe 1', 'safe 0', 'stats')): p.button('test-a%d' % i, m, 360 + 84*i, 898, 'hu')
    for i, m in enumerate(('smash shinL', 'smash armR', 'smash chest', 'smash crown', 'set speed 9', 'set speed 4.4')): p.button('test-b%d' % i, m, 90 + 110*i, 924, 'hu')
    p.say('c-side', 'Side', 20, 762)
    for i, (t, m) in enumerate((('hunt it', 'side_to hunter'), ('be it', 'side_to hulk'), ('again', 'again'))): p.button('hs%d' % i, m, 70 + 92*i, 762, 'hu')

if __name__ == '__main__':
    want = sys.argv[1:]; library = None
    if '--library' in want: i = want.index('--library'); library = want[i + 1]; del want[i:i + 2]
    ruin_gen.write(MAX); voice(); main(); main(True); print('psx_ruin.maxpat, psx_hulk.maxpat and four gen~ devices')
    if want != ['patch']:
        import build_scene
        folder = os.path.join(HERE, '..', 'editor', 'templates'); lib = build_scene.Library(library)
        for f in sorted(os.listdir(folder)):
            if f.startswith(('ruin-', 'hulk-')) and (not want or f[:-5] in want):
                with open(os.path.join(folder, f)) as h: r = build_scene.build(json.load(h), lib, MAX)
                print('%-20s %6d triangles %s' % (r['name'], r['triangles'], '; '.join(r['warnings'])))
