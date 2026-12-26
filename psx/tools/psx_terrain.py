"""Landforms, ground colouring, water and scattered models for large scenes."""
import numpy as np
from psx_shapes import checks, tile

SHAPES = {'flat': 'Flat', 'hills': 'Rolling hills', 'mountains': 'Mountains', 'valley': 'Mountain valley', 'canyon': 'Canyon and mesas',
          'craters': 'Craters', 'island': 'Island', 'dunes': 'Dunes', 'marsh': 'Marsh', 'stitched': 'Stitched maps'}

def smooth(t):
    t = np.clip(t, 0, 1); return t*t*(3 - 2*t)

def noise(x, z, seed):
    """Value noise in -1..1, the same on every machine."""
    xi, zi = np.floor(x).astype(np.int64), np.floor(z).astype(np.int64); fx, fz = smooth(x - xi), smooth(z - zi)
    def h(i, j):
        v = (i*374761393 + j*668265263 + seed*1442695041) & 0xffffffff; v = ((v ^ (v >> 13))*1274126177) & 0xffffffff
        return ((v ^ (v >> 16)) & 0xffff)/32767.5 - 1
    a, b, c, d = h(xi, zi), h(xi + 1, zi), h(xi, zi + 1), h(xi + 1, zi + 1)
    return (a + (b - a)*fx) + ((c + (d - c)*fx) - (a + (b - a)*fx))*fz

def fbm(x, z, seed, octaves=4):
    return sum(noise(x*2**i + 19.7*i, z*2**i - 7.3*i, seed + i)*.5**i for i in range(octaves))/(2 - .5**(octaves - 1))

def along(x, z, path):
    """Distance to a polyline, and how far along it (segment number + fraction) the nearest point is."""
    best = np.full(np.shape(x), np.inf); at = np.zeros(np.shape(x))
    for i, ((ax, az), (bx, bz)) in enumerate(zip(path[:-1], path[1:])):
        dx, dz = bx - ax, bz - az; t = np.clip(((x - ax)*dx + (z - az)*dz)/max(dx*dx + dz*dz, 1e-9), 0, 1); d = np.hypot(x - ax - t*dx, z - az - t*dz)
        m = d < best; best = np.where(m, d, best); at = np.where(m, i + t, at)
    return best, at

def stitches(g):
    """The maps of a stitched ground: each region's own height function, centre, lift and settings."""
    return [(height_function(r['ground']), float(r['at'][0]), float(r['at'][1]), float(r.get('lift', 0)), r) for r in g.get('regions') or []]

def shares(g, x, z):
    """How much each region counts at x, z: all of it inside, blended over `seam` units where two meet."""
    s = max(float(g.get('seam', 40)), 1.); W = []; x, z = x + 26*noise(x/55, z/55, 71) + 9*noise(x/19, z/19, 72), z + 26*noise(x/55, z/55, 73) + 9*noise(x/19, z/19, 74)      # no straight joins
    lo = [min(r['at'][i] - r['half'][i] for r in g['regions']) + s for i in (0, 1)]; hi = [max(r['at'][i] + r['half'][i] for r in g['regions']) - s for i in (0, 1)]; x, z = np.clip(x, lo[0], hi[0]), np.clip(z, lo[1], hi[1])
    for r in g['regions']:
        hx, hz = r['half']; W.append(smooth((hx + s/2 - np.abs(x - r['at'][0]))/s)*smooth((hz + s/2 - np.abs(z - r['at'][1]))/s) + 1e-9)
    W = np.stack(W); return W/W.sum(0)

def height_function(g):
    """g is the ground of a scene. Returns h(x, z) for numpy arrays."""
    shape = g.get('shape'); A = float(g.get('height', 10)); F = max(float(g.get('feature', 60)), 4.); seed = int(g.get('seed', 1))
    x0, z0, x1, z1 = g['bounds']; cx, cz = (x0 + x1)/2, (z0 + z1)/2; R = min(x1 - x0, z1 - z0)/2
    sewn = stitches(g) if shape == 'stitched' else []
    def raw(x, z):
        u, v = x/F, z/F
        if sewn: return sum(w*(f(x - cx_, z - cz_) + up) for w, (f, cx_, cz_, up, _) in zip(shares(g, x, z), sewn))
        if shape == 'hills': return A*(.5 + .5*fbm(u, v, seed))
        if shape == 'mountains':
            r = 1 - np.abs(fbm(u, v, seed, 5)); return A*np.clip(r, 0, 1)**3*(.7 + .5*noise(u*.5, v*.5, seed + 9)) + A*.06*fbm(u*5, v*5, seed + 3, 3)
        if shape == 'valley':
            mid = cx + R*.22*np.sin((z - cz)/R*2.6 + seed); side = smooth((np.abs(x - mid) - R*.1)/(R*.55))
            r = 1 - np.abs(fbm(u, v, seed, 5)); return A*side*(.25 + .75*r*r) + A*.04*fbm(u*3, v*3, seed + 4, 3) + .08*A*(cz - z)/R
        if shape == 'canyon':
            mid = cx + R*.3*np.sin((z - cz)/R*3.1 + seed) + R*.08*noise(u*2, v*2, seed + 2); side = smooth((np.abs(x - mid) - R*.09 - R*.05*noise(u*3, v*3, seed))/(R*.07))
            n = .5 + .5*fbm(u, v, seed, 4); steps = np.floor(n*4) + smooth((n*4 % 1 - .7)/.3); return A*side*np.clip(.55 + .45*(steps/3 - .3), 0, 1) + A*.03*fbm(u*4, v*4, seed + 5, 3)
        if shape == 'craters':
            h = A*.15*fbm(u, v, seed); rng = np.random.default_rng(seed)
            for i in range(int((x1 - x0)*(z1 - z0)/2400)):
                px, pz = rng.uniform(x0, x1), rng.uniform(z0, z1); r = 4 + (F*.6)*rng.random()**3; d = np.hypot(x - px, z - pz)/r; k = A*.5*np.sqrt(r/(F*.6))
                h = h + np.where(d < 1, k*(d*d - 1)*.8 + k*.35*d**4, k*.35*np.exp(-((d - 1)*3.5)**2))
            return h
        if shape == 'island':
            d = np.hypot(x - cx, z - cz)/R + .22*fbm(u*1.6, v*1.6, seed + 1); land = smooth((.9 - d)/.55)
            return -5 + 6.5*land + A*land**2*np.clip(.6 + .7*fbm(u, v, seed, 5), 0, 2)*smooth((.75 - d)/.6)
        if shape == 'dunes':
            w = v + .6*fbm(u*.7, v*.7, seed) + .25*u; s = np.abs(np.sin(w*np.pi)); return A*(1 - s)**1.6*(.55 + .45*noise(u, v, seed + 2)) + A*.12*fbm(u*.5, v*.5, seed + 7)
        if shape == 'marsh': return A*fbm(u, v, seed, 4) + .25*fbm(u*6, v*6, seed + 8, 3)
        return np.zeros(np.shape(x))
    pads = [(float(p[0]), float(p[1]), float(p[2]), float(p[3]) if len(p) > 3 else float(raw(np.float64(p[0]), np.float64(p[1])))) for p in g.get('pads') or []]
    def padded(x, z):
        x = np.asarray(x, float); z = np.asarray(z, float); y = raw(x, z)
        for px, pz, r, py in pads:
            k = smooth((r*1.8 - np.hypot(x - px, z - pz))/(r*.8)); y = y + (py - y)*k
        for o in g.get('hollows') or []: y = pressed(o, x, z, y)
        return y
    paths = []
    for p in g.get('paths') or []:
        pts = np.asarray(p['points'], float); n = [max(int(np.hypot(*(b - a))/8), 1) for a, b in zip(pts[:-1], pts[1:])]
        dense = np.concatenate([a + (b - a)*(np.arange(k)/k)[:, None] for a, b, k in zip(pts[:-1], pts[1:], n)] + [pts[-1:]])
        y = padded(dense[:, 0], dense[:, 1])
        for _ in range(6): y = np.r_[y[0], (y[:-2] + 2*y[1:-1] + y[2:])/4, y[-1]]
        if p.get('floor') is not None: y = np.maximum(y, float(p['floor']))                # a causeway
        paths.append((dense.tolist(), y, float(p.get('width', 4))))
    def h(x, z):
        x = np.asarray(x, float); z = np.asarray(z, float); y = padded(x, z)
        for pts, py, w in paths:
            d, at = along(x, z, pts); k = smooth((w*2.2 - d)/(w*1.7)); y = y + (np.interp(at, np.arange(len(py)), py) - y)*k
        return y
    h.paths = list(paths); h.pads = list(pads); h.own = paths
    for f, a, b, up, r in sewn:                                # things keep off the regions' own roads and yards too
        h.paths += [([[p + a, q + b] for p, q in pts], y + up, w) for pts, y, w in f.paths]; h.pads += [(p + a, q + b, s, y + up) for p, q, s, y in f.pads]
    return h

def pressed(o, x, z, y):
    """A hollow pushed into the ground: round about `at`, or a bed that follows `points`. Ragged edge, soft floor, and a lip that keeps fluid in.
    With `from` and `to` it is a ramp: level, then falling by `depth` from one to the other, then level again."""
    if o.get('from'):
        (ax, az), (bx, bz) = o['from'], o['to']; k = ((x - ax)*(bx - ax) + (z - az)*(bz - az))/((bx - ax)**2 + (bz - az)**2); return y - float(o['depth'])*np.clip(k, 0, 1)
    d = within(o, x, z); k = smooth(1 - d)
    if o.get('level') is not None: b = smooth((1.9 - d)/.6); y = y*(1 - b) + float(o['level'])*b            # flatten what is under it first
    return y - float(o['depth'])*k + float(o.get('lip', 0))*np.exp(-((d - 1.12)*4.5)**2)

def within(o, x, z):
    """How far out from the middle of a hollow: 0 there, 1 at its ragged edge."""
    r = float(o['radius']); d = (along(x, z, o['points'])[0] if o.get('points') else np.hypot(x - o['at'][0], z - o['at'][1]))/r
    return d*(1 + float(o.get('ragged', .2))*noise(x/r*1.8 + 3.1, z/r*1.8, int(o.get('seed', 5))))

def beds(g, C):
    """The colours of a dry hollow, outermost first: `bed` lists [share of the radius, colour], like the rings a pond leaves."""
    for i, o in enumerate(g.get('hollows') or []):
        for j, (share, color) in enumerate(o.get('bed') or [] if not o.get('from') else []):
            yield 'bed%d-%d' % (i, j), color, within(o, C[:, 0], C[:, 2]) < share

def pattern(kind, color, color2, seed):
    if kind == 'checks': return checks(color, color2)
    return tile(color, seed=seed, slabs=32 if kind == 'slabs' else None, amount=.16)

def add_terrain(b, g, rgb, picture=None):
    """Ground mesh coloured by height and steepness, with optional paths and water."""
    x0, z0, x1, z1 = g['bounds']; t = max(float(g.get('tile', 3)), .5); h = height_function(g)
    line = lambda a, e: a + t*np.arange(int(np.ceil((e - a)/t - 1e-6)) + 1)
    xs, zs = line(x0, x1), line(z0, z1)
    if len(xs)*len(zs) > 70000: raise ValueError('The ground has too many tiles: make the tiles bigger.')
    X, Z = np.meshgrid(xs, zs); Y = h(X, Z); V = np.stack([X, Y, Z], -1)
    e = t*.5; n = np.stack([h(X - e, Z) - h(X + e, Z), 2*e + 0*X, h(X, Z - e) - h(X, Z + e)], -1); n /= np.linalg.norm(n, axis=-1, keepdims=True)
    corner = [(0, 0), (1, 0), (1, 1), (0, 1)]                  # (row, column) offsets of a quad
    Q = lambda A: np.stack([A[i:len(zs) - 1 + i, j:len(xs) - 1 + j].reshape(-1, *A.shape[2:]) for i, j in corner], 1)
    P, N = Q(V), Q(n); C = P.mean(1); rise = (P[..., 1].max(1) - P[..., 1].min(1))/t; water = g.get('water')
    if g.get('shape') == 'stitched': which, imgs = sewn_layers(g, h, C, rise, rgb); wet = [(r['ground'].get('water_color') or g.get('water_color'), m) for r, m in zip(g['regions'], owners(g, C))]
    else: which, imgs = ground_layers(g, h, C, rise, rgb, picture); wet = [(g.get('water_color'), np.ones(len(P), bool))]
    first = len(b.parts)
    def quads(key, img, P, N, turn):
        x, y, s = b.page.add(key, img, img.size[0]); uv = np.array([(.5, .5), (.5, s - .5), (s - .5, s - .5), (s - .5, .5)])
        U = (uv[(np.arange(4)[None] + turn[:, None]) % 4] + [x, y])/b.page.size
        for q in ([0, 1, 2], [0, 2, 3]): b.soup(P[:, q], U[:, q], N[:, q])
    turn = (np.abs(noise(C[:, 0]*7.3, C[:, 2]*7.3, 21))*97).astype(int) % 4
    for i, (key, img) in enumerate(imgs):
        m = which == i
        if key[0] == 'picture': quads(key, img, P[m], N[m], 0*turn[m]); continue                    # kept straight, so it joins up
        if m.any(): quads(key, img, P[m], N[m], turn[m])
    if water is not None:
        for i, (tone, mine) in enumerate(wet):
            m = mine & (P[..., 1].min(1) < water)
            if not m.any(): continue
            W = P[m].copy(); W[..., 1] = water; up = np.zeros_like(W); up[..., 1] = 1
            quads('water' if len(wet) == 1 else 'water%d' % i, tile(rgb(tone or (.12, .3, .42)), seed=17, amount=.1), W, up, turn[m])
    b.groundparts += range(first, len(b.parts)); b.ground = (xs, zs, h)
    return h

def owners(g, C):
    """Which quads belong to which region, with a ragged edge."""
    k = shares(g, C[:, 0] + 9*noise(C[:, 0]/17, C[:, 2]/17, 31), C[:, 2] + 9*noise(C[:, 0]/17, C[:, 2]/17, 47)).argmax(0); return [k == i for i in range(len(g['regions']))]

def sewn_layers(g, h, C, rise, rgb):
    which = np.zeros(len(C), int); imgs = []
    for (f, a, b, up, r), mine in zip(stitches(g), owners(g, C)):
        w, im = ground_layers(dict(r['ground'], water=(g.get('water') if r['ground'].get('water') is not None else None), high=float(r['ground'].get('high', 12)) + up), f, C - [a, 0, b], rise, rgb, None, tall=C[:, 1])
        which[mine] = w[mine] + len(imgs); imgs += [((k, r['name']), i) for k, i in im]
    for name, color, m in beds(g, C): which[m] = len(imgs); imgs.append(('ground-' + name, pattern('plain', rgb(color), rgb(color), 13)))
    for pts, _, w in h.own: which[along(C[:, 0], C[:, 2], pts)[0] < w*.5 + 1.2*noise(C[:, 0]/3, C[:, 2]/3, 11)] = len(imgs)
    imgs.append(('ground-road', pattern('plain', rgb((g.get('colors') or {}).get('path') or (.5, .4, .3)), rgb((.5, .4, .3)), 9)))
    return which, imgs

def ground_layers(g, h, C, rise, rgb, picture, tall=None):
    """One pattern for the base, the steep parts, the heights, the shore and the paths, and which quad gets which."""
    water = g.get('water'); C = C if tall is None else np.stack([C[:, 0], tall, C[:, 2]], 1)
    c = g.get('colors') or {}; kind = g.get('kind', 'plain'); base = g['color']
    layers = [('base', base, np.ones(len(C), bool))]
    if c.get('shore') and water is not None: layers.append(('shore', c['shore'], C[:, 1] < water + 1.2))
    if c.get('high'): layers.append(('high', c['high'], C[:, 1] + 4*noise(C[:, 0]/13, C[:, 2]/13, 5) > float(g.get('high', 12))))
    if c.get('steep'): layers.append(('steep', c['steep'], rise > float(g.get('steep', .75))))
    layers += beds(g, C)
    for pts, _, w in h.paths:
        if c.get('path'): layers.append(('path', c['path'], along(C[:, 0], C[:, 2], pts)[0] < w*.5 + 1.2*noise(C[:, 0]/3, C[:, 2]/3, 11)))
    which = np.zeros(len(C), int); imgs = []
    for i, (name, col, mask) in enumerate(layers):
        which[mask] = i
        if picture and name == 'base': imgs.append(picture); continue
        imgs.append(('ground-' + name, pattern(kind if name == 'base' else 'plain', rgb(col), rgb(g.get('color2') or base), 3 + i)))
    return which, imgs

def place_scatter(rule, g, h, seed):
    """Where the copies of one scatter rule go: rows of x, y, z, turn, size."""
    r = np.random.default_rng([int(rule.get('seed', 0)), seed]); want = int(rule.get('count', 100))
    x0, z0, x1, z1 = g['bounds']; area = rule.get('area'); m = 3
    if rule.get('box'): q = rule['box']; x0, z0, x1, z1 = max(x0, q[0]), max(z0, q[1]), min(x1, q[2]), min(z1, q[3])
    if area: x0, z0, x1, z1 = max(x0, area[0] - area[2]), max(z0, area[1] - area[2]), min(x1, area[0] + area[2]), min(z1, area[1] + area[2])
    if x1 - x0 <= 2*m or z1 - z0 <= 2*m: return np.zeros((0, 5))
    n = want*8; x = r.uniform(x0 + m, x1 - m, n); z = r.uniform(z0 + m, z1 - m, n); y = h(x, z)
    slope = np.hypot(h(x + 1, z) - h(x - 1, z), h(x, z + 1) - h(x, z - 1))/2
    lo, hi = rule.get('height') or (-1e9, 1e9); ok = (y >= lo) & (y <= hi) & (slope <= float(rule.get('slope', 1.)))
    if g.get('water') is not None and not rule.get('height'): ok &= y > g['water'] + .2
    if area: ok &= np.hypot(x - area[0], z - area[1]) <= area[2]
    for pts, _, w in getattr(h, 'paths', []): ok &= along(x, z, pts)[0] > w*.5 + 1 + .45*(rule.get('scale') or (1, 1))[1]
    for px, pz, pr, _ in getattr(h, 'pads', []): ok &= np.hypot(x - px, z - pz) > pr
    gap = float(rule.get('spacing', 0)); taken = {}; out = []
    for i in np.flatnonzero(ok):
        if len(out) >= want: break
        if gap > 0:
            k = (int(x[i]//gap), int(z[i]//gap))
            if any((x[i] - a)**2 + (z[i] - c)**2 < gap*gap for di in (-1, 0, 1) for dj in (-1, 0, 1) for a, c in taken.get((k[0] + di, k[1] + dj), ())): continue
            taken.setdefault(k, []).append((x[i], z[i]))
        out.append(i)
    lo, hi = (rule.get('scale') or (1, 1)); size = r.uniform(lo, hi, len(out))
    return np.stack([x[out], y[out] - float(rule.get('sink', .05))*size, z[out], r.uniform(0, 360, len(out)), size], 1)
