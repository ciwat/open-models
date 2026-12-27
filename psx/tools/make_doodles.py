"""The premade doodles, as the lines you would draw: python tools/make_doodles.py

Each one is written to max/doodle_<name>.json, the same file `save <name>` makes. The paper is about 5 wide and 4 tall,
and what walks faces right."""
import json, math, pathlib, random

MAX = pathlib.Path(__file__).resolve().parent.parent / 'max'
RED, ORANGE, YELLOW, PINK, GREEN, TEAL, BLUE, VIOLET, WHITE, GRAY, BLACK, BROWN, SAND, SKY = range(14)


def el(cx, cy, rx, ry=None, n=36):
    ry = rx if ry is None else ry
    return [(cx + rx * math.cos(i / n * math.tau), cy + ry * math.sin(i / n * math.tau)) for i in range(n)]


def wavy(cx, cy, r, bump, k, n=60):                      # a flower, a gear, a lumpy cloud
    return [(cx + (r + bump * math.cos(k * t)) * math.cos(t), cy + (r + bump * math.cos(k * t)) * math.sin(t))
            for t in (i / n * math.tau for i in range(n))]


def poly(*p, step=.12):                                   # straight sides
    out = []
    for a, b in zip(p, p[1:] + p[:1]):
        n = max(1, round(math.dist(a, b) / step))
        out += [(a[0] + (b[0] - a[0]) * k / n, a[1] + (b[1] - a[1]) * k / n) for k in range(n)]
    return out


def box(x0, y0, x1, y1):
    return poly((x0, y0), (x1, y0), (x1, y1), (x0, y1))


def sm(*p, n=48):                                         # a smooth ring through these points
    out, m = [], len(p)
    for k in range(n):
        x = k / n * m
        i, f = int(x), x - int(x)
        a, b, c, d = (p[(i + q) % m] for q in (-1, 0, 1, 2))
        out.append(tuple(.5 * (2 * b[z] + (c[z] - a[z]) * f + (2 * a[z] - 5 * b[z] + 4 * c[z] - d[z]) * f * f
                               + (3 * b[z] - a[z] - 3 * c[z] + d[z]) * f ** 3) for z in (0, 1)))
    return out


def limb(pts, widths, n=44):                              # a middle line, and how thick it is along it
    left, right = [], []
    for i, (x, y) in enumerate(pts):
        a, b = pts[max(i - 1, 0)], pts[min(i + 1, len(pts) - 1)]
        d = math.dist(a, b)
        nx, ny, w = -(b[1] - a[1]) / d, (b[0] - a[0]) / d, widths[i] / 2
        left.append((x + nx * w, y + ny * w))
        right.append((x - nx * w, y - ny * w))
    return sm(*left, *right[::-1], n=n)


def P(kind, ink, line, closed=True, **more):
    line = list(line) + (list(line[:1]) if closed else [])
    return dict(kind=kind, ink=ink, line=[round(c * 100 + random.uniform(-.6, .6)) for q in line for c in q], **more)


def part(anatomy):
    return lambda kind, ink, line, closed=True, **more: P(anatomy + '.' + kind, ink, line, closed, **more)


C, V, M, B, F, I = map(part, ['creature', 'vegetation', 'machine', 'building', 'fractal', 'instrument'])


def leg(x, top, ground, w=.34, ink=BROWN, knee=.12, anatomy=C, kind='leg', **more):
    h = top - ground
    return anatomy(kind, ink, limb([(x, top), (x + knee, top - h * .38), (x - knee * .5, top - h * .74), (x + knee * .4, ground)],
                                   [w, w * .66, w * .5, w * .62]), **more)


def eye(x, y, r=.11, ink=BLACK):
    return C('eye', ink, el(x, y, r, n=16))


def make():
    random.seed(11)
    d = {}
    # ---------- creatures ----------
    d['pup'] = (1.0, [C('body', SAND, sm((-.9, -.5), (0, -.65), (.8, -.45), (.85, .15), (0, .3), (-.85, .15))),
        C('head', SAND, el(1.05, .55, .62, .55)), C('ear', BROWN, sm((.75, .95), (.6, 1.45), (.95, 1.55), (1.1, 1.05))), eye(1.3, .7, .13),
        leg(.55, -.3, -1.35, .42, SAND, .08), leg(-.6, -.3, -1.35, .42, SAND, .08),
        C('tail', BROWN, limb([(-.75, 0), (-1.2, .25), (-1.4, .75)], [.28, .2, .1]))])
    d['stag'] = (2.6, [C('body', BROWN, sm((-1.1, 0), (-.7, -.4), (.5, -.35), (.95, .1), (.6, .45), (-.6, .4))),
        C('neck', BROWN, limb([(.6, .2), (.95, .7), (1.05, 1.15)], [.45, .3, .26])),
        C('head', BROWN, sm((.85, 1.1), (1.15, .92), (1.7, .95), (1.65, 1.18), (1.2, 1.4), (.9, 1.35))), eye(1.3, 1.2, .08),
        C('horn', SAND, limb([(1.1, 1.3), (.95, 1.65), (.55, 1.95)], [.15, .1, .05]), pair=1),
        C('horn', SAND, limb([(.97, 1.62), (1.15, 1.85), (1.2, 2.05)], [.1, .07, .04]), pair=1),
        leg(.65, 0, -1.8, .28), leg(-.8, 0, -1.8, .32, knee=-.14), C('tail', WHITE, limb([(-1.0, .15), (-1.3, .3), (-1.4, .55)], [.22, .16, .07]))])
    d['ox'] = (2.4, [C('body', BROWN, sm((-1.3, .2), (-1.0, -.55), (.4, -.6), (1.0, -.1), (.9, .65), (.1, 1.0), (-1.0, .75))),
        C('head', BROWN, sm((.8, .35), (1.3, .05), (1.85, .1), (1.9, .45), (1.45, .8), (.95, .75))), eye(1.45, .55, .08),
        C('horn', WHITE, limb([(1.25, .75), (1.55, 1.1), (1.95, 1.2)], [.22, .14, .05]), pair=1),
        leg(.55, -.2, -1.5, .5, BLACK, .08), leg(-.8, -.2, -1.5, .55, BLACK, -.08),
        C('tail', BLACK, limb([(-1.2, .4), (-1.55, .1), (-1.6, -.55)], [.14, .1, .16])),
        C('carapace', RED, sm((-.8, .65), (-.1, .8), (.45, .65), (.3, 1.15), (-.55, 1.15)))])
    d['hare'] = (.8, [C('body', WHITE, sm((-.9, -.4), (-.2, -.75), (.5, -.45), (.55, .15), (-.2, .45), (-.85, .2))),
        C('head', WHITE, el(.75, .5, .48, .42)), eye(.95, .6, .1, RED),
        C('ear', WHITE, limb([(.55, .8), (.35, 1.4), (.25, 1.95)], [.24, .28, .1]), pair=1),
        leg(.4, -.35, -1.25, .24, WHITE), leg(-.55, -.2, -1.25, .5, WHITE, -.3), C('tail', PINK, el(-1.0, .05, .24, .22, 20))])
    d['heron'] = (3.2, [C('body', SKY, sm((-1.0, -.1), (-.3, -.35), (.45, -.05), (.4, .35), (-.3, .45))),
        C('neck', WHITE, limb([(.25, .15), (.8, .5), (.55, 1.05), (.8, 1.5)], [.3, .18, .16, .18])),
        C('head', WHITE, el(.95, 1.55, .26, .2, 24)), C('horn', ORANGE, limb([(1.1, 1.55), (1.5, 1.45), (1.95, 1.3)], [.16, .1, .04])), eye(1.02, 1.62, .07),
        leg(-.15, -.1, -1.95, .13, ORANGE, -.3), C('wing', BLUE, sm((.2, .3), (-.3, .75), (-1.1, .65), (-1.5, .1), (-.6, .05))),
        C('tail', BLUE, limb([(-.85, .05), (-1.3, -.15), (-1.65, -.45)], [.28, .2, .05]))])
    d['drake'] = (6.0, [C('body', GREEN, sm((-.9, -.35), (.1, -.55), (.85, -.15), (.75, .35), (-.1, .45), (-.85, .2))),
        C('neck', GREEN, limb([(.6, .15), (1.1, .5), (1.2, 1.05)], [.42, .26, .22])),
        C('head', GREEN, sm((1.0, 1.05), (1.3, .85), (1.95, .95), (1.85, 1.15), (1.35, 1.4), (1.05, 1.3))), eye(1.38, 1.18, .08, YELLOW),
        C('jaw', RED, sm((1.3, .92), (1.65, .65), (1.9, .78), (1.65, .92))),
        C('horn', SAND, limb([(1.15, 1.3), (.85, 1.55), (.5, 1.6)], [.18, .11, .04]), pair=1),
        C('wing', TEAL, sm((.25, .3), (.5, 1.25), (.1, 1.95), (-.35, 1.45), (-.9, 1.7), (-1.0, 1.0), (-1.5, .85), (-.6, .25))),
        leg(.4, -.2, -1.35, .36, GREEN), leg(-.6, -.2, -1.35, .42, GREEN, -.15),
        C('tail', GREEN, limb([(-.7, 0), (-1.4, -.2), (-2.0, .1), (-2.45, .65)], [.42, .28, .17, .06]))])
    d['moth'] = (1.3, [C('body', SAND, sm((-.7, -.1), (0, -.3), (.55, 0), (.1, .25), (-.6, .15))), C('head', BROWN, el(.75, .1, .3)), eye(.9, .2),
        C('horn', BLACK, limb([(.85, .35), (1.15, .8), (1.5, .95)], [.09, .06, .08]), pair=1),
        C('wing', VIOLET, sm((.25, .15), (.6, 1.2), (.15, 1.85), (-.55, 1.5), (-.4, .6), (-.1, .15))),
        C('wing', PINK, sm((-.35, .05), (-.8, .8), (-1.55, .9), (-1.5, .25), (-.85, -.05)))])
    d['crab'] = (1.4, [C('carapace', RED, sm((-1.1, -.3), (0, -.5), (1.1, -.3), (.9, .35), (0, .6), (-.9, .35))),
        C('eye', BLACK, el(.45, .75, .17, n=16)),
        C('arm', ORANGE, limb([(.8, .05), (1.45, .25), (1.7, .7)], [.26, .2, .22])),
        C('jaw', RED, sm((1.5, .65), (1.45, 1.15), (1.75, 1.35), (1.85, 1.0), (2.1, 1.2), (2.1, .8), (1.8, .55)), pair=1),
        leg(.7, -.25, -1.0, .2, ORANGE, .35), leg(0, -.3, -1.0, .2, ORANGE, .2), leg(-.7, -.25, -1.0, .2, ORANGE, -.35)])
    d['beetle'] = (.6, [C('body', BLACK, sm((-.9, -.25), (0, -.4), (.8, -.2), (.6, .2), (-.7, .2))),
        C('carapace', TEAL, sm((-1.15, -.05), (-.3, -.15), (.55, -.05), (.4, .65), (-.3, .95), (-.95, .6))),
        C('head', BLACK, el(.95, -.05, .36, .32)), eye(1.1, .08, .09, RED),
        C('horn', SAND, limb([(1.15, .1), (1.6, .5), (1.55, 1.0)], [.22, .14, .05])),
        leg(.55, -.25, -.95, .17, BLACK, .3), leg(-.05, -.3, -.95, .17, BLACK, .05), leg(-.65, -.25, -.95, .17, BLACK, -.3)])
    d['serpent'] = (7.0, [C('body', TEAL, sm((-.5, -.25), (.2, -.35), (.8, -.1), (.7, .35), (0, .4), (-.55, .2))),
        C('neck', TEAL, limb([(.55, .1), (1.15, .5), (.95, 1.05), (1.35, 1.45)], [.48, .36, .32, .3])),
        C('head', GREEN, sm((1.15, 1.45), (1.45, 1.2), (2.1, 1.3), (2.0, 1.55), (1.45, 1.75), (1.2, 1.65))), eye(1.55, 1.55, .09, YELLOW),
        C('jaw', PINK, sm((1.45, 1.28), (1.8, 1.0), (2.05, 1.1), (1.8, 1.27))),
        C('tail', TEAL, limb([(-.35, 0), (-.95, -.35), (-1.55, .05), (-2.05, -.25), (-2.45, .15)], [.5, .38, .27, .17, .06])),
        C('fin', ORANGE, sm((-.4, .3), (-.1, .9), (.4, .8), (.45, .3))), C('fin', ORANGE, sm((.35, -.2), (.1, -.8), (-.35, -.7), (-.15, -.25)), pair=1)])
    d['carp'] = (1.5, [C('body', ORANGE, sm((-1.1, 0), (-.4, -.55), (.6, -.5), (1.35, -.05), (.7, .5), (-.3, .55))), eye(.85, .12, .13),
        C('fin', WHITE, sm((-.3, .4), (-.45, 1.05), (.2, 1.0), (.5, .45))), C('fin', RED, sm((.2, -.35), (-.15, -.95), (-.55, -.75), (-.15, -.35)), pair=1),
        C('tail', ORANGE, limb([(-.95, 0), (-1.4, 0), (-1.7, .02)], [.36, .2, .2])),
        C('fin', RED, sm((-1.55, 0), (-2.2, .65), (-2.0, 0), (-2.2, -.65)))])
    d['ray'] = (4.0, [C('body', BLUE, sm((-.8, 0), (0, -.3), (1.1, -.1), (.9, .25), (0, .35))), eye(.75, .25, .1, WHITE),
        C('fin', SKY, sm((.6, .1), (-.2, 1.6), (-.7, 1.5), (-.75, .1)), pair=1),
        C('tail', BLUE, limb([(-.6, 0), (-1.4, -.05), (-2.0, .1), (-2.45, .35)], [.26, .14, .09, .04]))])
    d['octopus'] = (2.2, [C('head', VIOLET, sm((-.75, .1), (0, -.15), (.75, .1), (.85, .95), (0, 1.55), (-.85, .95))),
        C('eye', YELLOW, el(.35, .45, .17, n=18))] +
        [C('tentacle', VIOLET if i else PINK, limb([(x, .1), (x * 1.35, -.6), (x * 1.9 + .15, -1.15), (x * 2.3 - .05, -1.6)], [.3, .22, .14, .05]))
         for i, x in enumerate([.5, .1, -.35])])
    # ---------- plants and fungi ----------
    d['cactus'] = (3.0, [V('cactus', GREEN, limb([(0, -1.6), (.02, -.4), (0, .7), (0, 1.35)], [.6, .66, .62, .34])),
        V('cactus', GREEN, limb([(.2, -.45), (.85, -.3), (.95, .25), (.95, .75)], [.34, .36, .34, .24])),
        V('cactus', GREEN, limb([(-.2, -.05), (-.8, .1), (-.9, .55), (-.88, 1.0)], [.3, .32, .3, .2])),
        V('flower', PINK, wavy(0, 1.55, .25, .1, 6))])
    d['toadstool'] = (1.2, [V('trunk', WHITE, limb([(0, -1.3), (.03, -.5), (0, .35)], [.7, .46, .4])),
        V('cap', RED, sm((-1.4, .25), (0, .1), (1.4, .25), (1.0, 1.05), (0, 1.45), (-1.0, 1.05))),
        V('fruit', WHITE, el(-.55, .9, .17, n=16)), V('fruit', WHITE, el(.5, .75, .14, n=16)),
        leg(-.2, -1.1, -1.75, .26, SAND, .05), leg(.25, -1.1, -1.75, .26, SAND, -.05)])
    d['willow'] = (9.0, [V('trunk', BROWN, limb([(0, -1.8), (.12, -.9), (-.1, 0), (.05, .8)], [.5, .34, .28, .2])),
        V('crown', GREEN, wavy(0, 1.15, .85, .09, 7))] +
        [V('vine', GREEN, limb([(x * .7, 1.0), (x, .55), (x * 1.08, -.1), (x * 1.05, -.75)], [.14, .12, .1, .05])) for x in (-1.25, -.75, .8, 1.3)])
    d['pine'] = (12.0, [V('trunk', BROWN, box(-.18, -1.9, .18, .3))] +
        [V('crown', GREEN if i % 2 else TEAL, poly((-w, y), (w, y), (0, y + h))) for i, (w, y, h) in enumerate([(1.3, -1.0, 1.15), (1.05, -.3, 1.05), (.75, .4, .95)])] +
        [V('fruit', BROWN, el(.75, -1.05, .11, .17, 14))])
    d['lilypad'] = (.6, [V('leaf', GREEN, sm((-1.5, -1.0), (-.6, -1.35), (.6, -1.3), (1.5, -.95), (.4, -.75), (-.6, -.75))),
        V('trunk', GREEN, limb([(0, -1.1), (.08, -.4), (0, .3)], [.12, .1, .12])),
        V('flower', PINK, wavy(0, .55, .6, .24, 7)), V('flower', YELLOW, wavy(0, .55, .22, .06, 9, 40))])
    d['bramble'] = (1.6, [V('vine', BROWN, limb([(0, -1.5), (-.5, -.6), (-1.1, -.2), (-1.55, -.55)], [.24, .18, .13, .07])),
        V('vine', BROWN, limb([(0, -1.5), (.45, -.3), (1.05, .15), (1.6, -.2)], [.24, .18, .13, .07])),
        V('vine', BROWN, limb([(0, -1.5), (-.1, -.2), (.25, .6), (0, 1.25)], [.24, .17, .12, .06])),
        V('thorns', RED, limb([(.2, .45), (.55, .7), (.8, .95)], [.12, .09, .02], 24), order=3),
        V('fruit', VIOLET, el(-1.1, -.45, .18, n=16)), V('fruit', VIOLET, el(1.05, -.1, .18, n=16)), V('fruit', VIOLET, el(0, 1.35, .17, n=16))])
    # ---------- machines ----------
    d['rover'] = (1.8, [M('hull', WHITE, box(-1.1, -.5, 1.0, .15)), M('wheel', BLACK, el(-.75, -.75, .38, n=28)), M('wheel', BLACK, el(.7, -.75, .38, n=28)),
        M('boom', GRAY, poly((.2, .1), (.45, .1), (.55, 1.1), (.3, 1.1))), M('lamp', SKY, el(.45, 1.25, .25, n=18)),
        M('antenna', BLACK, [(-.8, .1), (-.9, .55), (-1.1, .95), (-1.15, 1.35)], False),
        M('hatch', ORANGE, box(-.75, .13, -.15, .3))])
    d['copter'] = (3.5, [M('hull', YELLOW, sm((-.7, -.5), (.3, -.65), (1.15, -.25), (.95, .35), (.1, .55), (-.7, .25))),
        B('window', SKY, sm((.45, -.15), (.95, -.15), (.8, .25), (.45, .3)), pair=1),
        M('boom', YELLOW, poly((-.6, -.05), (-1.9, .15), (-1.9, .35), (-.6, .3))), M('propeller', GRAY, box(-2.1, -.25, -1.95, .75)),
        M('piston', BLACK, box(0, .5, .2, .95)), M('rotor', BLACK, poly((-1.6, .95), (1.8, .95), (1.8, 1.12), (-1.6, 1.12))),
        M('lamp', WHITE, el(1.05, -.35, .13, n=16))])
    d['submarine'] = (8.0, [M('hull', YELLOW, sm((-1.4, 0), (-.8, -.6), (.7, -.6), (1.5, 0), (.7, .55), (-.8, .55))),
        M('hull', ORANGE, box(-.35, .45, .4, 1.0)), M('antenna', GRAY, [(0, .95), (0, 1.35), (.05, 1.6), (.4, 1.65)], False),
        B('window', SKY, el(.3, 0, .2, n=18), pair=1), B('window', SKY, el(-.45, 0, .2, n=18), pair=1),
        M('propeller', GRAY, box(-1.75, -.55, -1.55, .55)), M('lamp', WHITE, el(1.45, -.1, .15, n=16))])
    d['digger'] = (4.5, [M('hull', ORANGE, poly((-1.3, -.55), (.6, -.55), (.6, .05), (-.1, .1), (-.3, .8), (-1.3, .8))),
        B('window', SKY, box(-1.05, .25, -.55, .65), pair=1),
        M('wheel', BLACK, el(-.95, -.75, .4, n=28)), M('wheel', BLACK, el(.3, -.75, .4, n=28)),
        M('boom', YELLOW, poly((.2, 0), (.45, -.05), (1.25, 1.2), (1.95, .45), (1.75, .3), (1.25, .8), (.55, -.05))),
        M('saw', GRAY, wavy(1.9, .25, .34, .08, 9))])
    d['skiff'] = (5.0, [M('hull', BROWN, poly((-1.5, -.3), (1.6, -.3), (1.05, -.95), (-1.1, -.95))),
        M('boom', SAND, box(-.08, -.35, .08, 1.7)), B('flag', RED, poly((.05, 1.75), (.8, 1.62), (.05, 1.45))),
        C('fin', WHITE, poly((.12, -.1), (1.35, -.05), (.12, 1.35))), M('thruster', TEAL, sm((-1.35, -.75), (-1.35, -.4), (-1.9, -.3), (-1.9, -.8))),
        M('lamp', YELLOW, el(1.45, -.12, .14, n=16))])
    d['tin_robot'] = (1.9, [M('hull', GRAY, box(-.6, -.45, .6, .65)), M('hull', SKY, box(-.45, .75, .45, 1.45)), B('window', YELLOW, el(.22, 1.12, .13, n=16), pair=1),
        M('antenna', RED, [(0, 1.45), (.02, 1.65), (0, 1.85), (.12, 2.0)], False), M('lamp', RED, el(0, .15, .16, n=16)),
        C('arm', GRAY, limb([(.55, .45), (1.05, .15), (1.1, -.45)], [.26, .2, .2])), C('hand', BLACK, limb([(1.1, -.4), (1.2, -.65), (1.1, -.85)], [.26, .2, .1]), pair=1),
        leg(-.05, -.35, -1.7, .36, BLACK, .05)])
    # ---------- buildings, some of which get up ----------
    d['cottage'] = (6.0, [B('wall', SAND, box(-1.0, -1.4, 1.0, 0)), B('roof', BROWN, poly((-1.3, -.05), (1.3, -.05), (0, 1.15))),
        B('chimney', RED, box(.5, .45, .8, 1.15)), B('door', TEAL, box(-.2, -1.38, .25, -.65)),
        B('window', YELLOW, box(-.75, -.75, -.4, -.4)), B('window', YELLOW, box(.5, -.75, .85, -.4))])
    d['lighthouse'] = (18.0, [B('tower', WHITE, poly((-.6, -1.8), (.6, -1.8), (.36, .9), (-.36, .9))),
        B('porch', RED, box(-.6, .85, .6, 1.05)), B('lantern', YELLOW, el(0, 1.35, .3, n=24)), B('roof', RED, poly((-.45, 1.6), (.45, 1.6), (0, 2.05))),
        B('door', BROWN, box(-.17, -1.78, .17, -1.25)), B('window', SKY, el(0, -.5, .14, n=16)), B('window', SKY, el(0, .3, .12, n=16))])
    d['pagoda'] = (15.0, [B('wall', SAND, box(-.8, -1.8, .8, -1.0)), B('roof', RED, poly((-1.45, -1.0), (1.45, -1.0), (.75, -.65), (-.75, -.65))),
        B('wall', SAND, box(-.6, -.68, .6, .05)), B('roof', RED, poly((-1.15, .05), (1.15, .05), (.55, .4), (-.55, .4))),
        B('wall', SAND, box(-.4, .37, .4, 1.0)), B('roof', RED, poly((-.85, 1.0), (.85, 1.0), (0, 1.55))),
        B('door', BROWN, box(-.2, -1.78, .2, -1.2)), B('lantern', YELLOW, el(1.3, -1.25, .13, n=14)), B('lantern', YELLOW, el(-1.3, -1.25, .13, n=14))])
    d['walking_barn'] = (10.0, [B('wall', RED, box(-1.4, -.45, 1.1, .55)), B('roof', GRAY, poly((-1.55, .5), (1.25, .5), (.75, 1.1), (-.15, 1.35), (-1.05, 1.1))),
        B('door', WHITE, box(-.5, -.42, .1, .3)), B('window', YELLOW, el(.65, .1, .17, n=16)),
        leg(-1.0, -.3, -1.75, .36, BROWN, .2, B, 'stilt'), leg(-.15, -.3, -1.75, .36, BROWN, .2, B, 'stilt'), leg(.75, -.3, -1.75, .36, BROWN, .2, B, 'stilt'),
        C('head', PINK, el(1.55, .15, .4, .35)), eye(1.75, .25, .08)])
    d['belfry'] = (14.0, [B('tower', GRAY, box(-.75, -1.8, -.45, .8)), B('tower', GRAY, box(.45, -1.8, .75, .8)),
        B('porch', BROWN, box(-.95, .75, .95, .98)), B('roof', TEAL, poly((-1.05, .95), (1.05, .95), (0, 1.85))),
        I('bell', YELLOW, sm((-.42, -.15), (0, -.1), (.42, -.15), (.24, .4), (0, .75), (-.24, .4))),
        B('door', BROWN, box(-.25, -1.78, .25, -1.1))])
    d['yurt'] = (4.0, [B('wall', WHITE, box(-1.3, -1.3, 1.3, -.2)), B('dome', SAND, sm((-1.4, -.25), (0, -.35), (1.4, -.25), (.95, .5), (0, .85), (-.95, .5))),
        B('chimney', GRAY, box(-.14, .7, .14, 1.2)), B('door', RED, box(-.3, -1.28, .3, -.45)),
        B('flag', BLUE, poly((0, 1.15), (.02, 1.6), (.8, 1.45), (.75, 1.18)))])
    # ---------- arithmetic that stands up ----------
    d['sierpinski_kite'] = (5.0, [F('pascal', ORANGE, poly((-1.2, -.3), (1.2, -.3), (0, 1.7)), order=3, modulo=3),
        C('tail', RED, limb([(0, -.25), (-.25, -.75), (.2, -1.2), (-.1, -1.7)], [.18, .14, .1, .05])),
        C('wing', YELLOW, sm((.35, .3), (1.0, .8), (1.8, .7), (1.5, .25), (.7, .1)))])
    d['dust_gate'] = (9.0, [F('dust', SKY, box(-1.5, -.2, 1.5, 1.6), order=4),
        B('tower', VIOLET, box(-1.85, -1.8, -1.5, 1.6)), B('tower', VIOLET, box(1.5, -1.8, 1.85, 1.6)),
        B('lantern', YELLOW, el(-1.68, 1.82, .2, n=18)), B('lantern', YELLOW, el(1.68, 1.82, .2, n=18))])
    d['quilt_walker'] = (4.0, [F('carpet', VIOLET, box(-1.0, -.5, 1.0, 1.5), order=2), eye(.25, 1.75, .17, WHITE),
        leg(-.55, -.4, -1.7, .26, PINK), leg(.55, -.4, -1.7, .26, PINK)])
    d['urchin'] = (1.0, [F('phyllotaxis', VIOLET, el(0, .1, .8, n=30), order=3), eye(.35, .5, .13, WHITE),
        leg(-.4, -.4, -1.25, .2, BLACK, .25), leg(.4, -.4, -1.25, .2, BLACK, -.25)])
    d['antler_tree'] = (7.0, [V('trunk', BLACK, limb([(0, -1.8), (.03, -1.1), (0, -.4)], [.46, .34, .3])),
        F('bough', SAND, sm((-.1, -.55), (.1, -.55), (.1, .2), (.75, .75), (.62, .88), (0, .42), (-.62, .88), (-.75, .75), (-.1, .2), n=64), order=3),
        V('fruit', SKY, el(0, .75, .16, n=16))])
    d['hailstone'] = (3.0, [F('collatz', SKY, limb([(0, -1.6), (-.05, -1.2), (0, -.8)], [.4, .34, .27], 30), order=5),
        V('root', BLUE, limb([(0, -1.5), (-.4, -1.75), (-.8, -1.85)], [.24, .16, .06])), V('root', BLUE, limb([(0, -1.5), (.4, -1.75), (.8, -1.85)], [.24, .16, .06]))])
    # ---------- things that sound ----------
    d['drum'] = (1.1, [I('soundbox', RED, box(-1.0, -.5, 1.0, .6)), I('skin', SAND, box(-1.05, .55, 1.05, .75), pair=0), I('skin', SAND, box(-1.05, -.65, 1.05, -.45), pair=0),
        leg(-.55, -.6, -1.5, .24, BROWN, .08), leg(.55, -.6, -1.5, .24, BROWN, -.08),
        C('arm', BROWN, limb([(.9, .2), (1.45, .45), (1.5, 1.1)], [.2, .14, .14])), V('fruit', WHITE, el(1.5, 1.2, .2, n=16))])
    d['panpipes'] = (.8, [I('pipe', SAND, box(x, 1.0 - h, x + .28, 1.0)) for x, h in zip([-1.2, -.85, -.5, -.15, .2, .55, .9], [2.6, 2.3, 2.05, 1.8, 1.6, 1.4, 1.2])] +
        [I('fingerboard', RED, box(-1.3, .45, 1.3, .7))])
    d['harp'] = (2.0, [I('fingerboard', YELLOW, limb([(-1.0, -1.6), (-1.05, 0), (-.95, 1.6)], [.26, .24, .24])),
        I('fingerboard', YELLOW, limb([(-1.0, 1.55), (0, 1.15), (1.15, 1.35)], [.26, .2, .24])),
        I('soundbox', BROWN, limb([(1.15, 1.35), (.2, -.2), (-.95, -1.55)], [.24, .44, .3]))] +
        [I('string', WHITE, [(x, -1.3 + (x + .75) * 1.15 + k * (2.3 - (x + .75) * 1.1) / 8) for k in range(9)], False) for x in (-.7, -.35, 0, .35, .7)])
    d['chime_stand'] = (2.4, [I('fingerboard', BROWN, box(-1.5, .9, 1.5, 1.15)), B('tower', BROWN, box(-1.55, -1.7, -1.3, .95)), B('tower', BROWN, box(1.3, -1.7, 1.55, .95))] +
        [I('bell', c, sm((x - w, y), (x, y + .05), (x + w, y), (x + w * .55, y + w * 1.3), (x, .95), (x - w * .55, y + w * 1.3), n=36))
         for c, x, w, y in [(YELLOW, -.75, .34, .05), (ORANGE, 0, .28, .2), (YELLOW, .7, .22, .35)]])
    d['squeezebox'] = (.7, [I('bellows', RED, box(-.7, -.7, .7, .7)), I('soundbox', BLACK, box(-1.2, -.85, -.68, .85), form='block'), I('soundbox', BLACK, box(.68, -.85, 1.2, .85), form='block')] +
        [I('key', WHITE, box(.8, y, 1.1, y + .2)) for y in (-.55, -.15, .25)] +
        [C('leg', BLACK, limb([(x, -.75), (x + .08, -1.1), (x, -1.45)], [.2, .15, .2])) for x in (-.9, .9)])
    d['xylobeast'] = (1.5, [I('fingerboard', BROWN, box(-1.5, -.2, 1.5, .1))] +
        [I('key', c, box(-1.4 + i * .48, .08, -1.05 + i * .48, 1.15 - i * .12)) for i, c in enumerate([RED, ORANGE, YELLOW, GREEN, BLUE, VIOLET])] +
        [leg(-1.1, -.1, -1.2, .24), leg(1.1, -.1, -1.2, .24), C('head', SAND, el(1.9, .05, .38, .34)), eye(2.05, .18, .09)])
    return d


if __name__ == '__main__':
    made = make()
    for name, (size, parts) in made.items():
        (MAX / f'doodle_{name}.json').write_text(json.dumps(dict(doodle=1, name=name, by='AI', size=size, parts=parts), separators=(',', ':')), encoding='utf-8')
    print(len(made), 'doodles:', ' '.join(made))
