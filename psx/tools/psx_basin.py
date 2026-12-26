"""Works out what psx.fluid.js needs to fill a hollow in the ground of a scene with moving fluid: psx_<name>_fluid.json."""
import json
import numpy as np

SPACING = .12                                                   # what fluid.compute calls one particle's width; everything is scaled to that
FILLS = 'layers columns mixed core diagonal slabs sectors stripes checker'.split()

def wet(xs, zs, Y, at, level):
    """The tiles that fluid poured in at `at` would cover, and whether it reaches the edge of the map."""
    i, k = int(np.abs(xs - at[0]).argmin()), int(np.abs(zs - at[1]).argmin()); seen = np.zeros(Y.shape, bool)
    if Y[k, i] >= level: return seen, False
    todo = [(k, i)]; seen[k, i] = True; over = False
    while todo:
        k, i = todo.pop(); over |= k in (0, len(zs) - 1) or i in (0, len(xs) - 1)
        for a, b in ((k - 1, i), (k + 1, i), (k, i - 1), (k, i + 1)):
            if 0 <= a < len(zs) and 0 <= b < len(xs) and not seen[a, b] and Y[a, b] < level: seen[a, b] = True; todo.append((a, b))
    return seen, over

def solids(items, middle, S):
    """Objects marked "wet" push the fluid aside: boxes, columns and spheres as they are, others as a rounded shape of their size."""
    out = []
    for t in items:
        if not t.get('wet'): continue
        w, h, d = np.broadcast_to(np.asarray(t.get('scale', 1), float), 3)/S; kind = t['model'].split('/')[-1]; x, y, z = (np.asarray(t['pos'], float) - middle)/S; a = np.radians((t.get('turn') or [0, 0, 0])[1])/2
        if kind in ('box', 'steps', 'arch'): shape = [1, w/2, h/2, d/2]
        elif kind == 'column': shape = [2, w/2, h/2, 0]
        else: shape = [7, w/2, h/2, d/2]
        out.append([shape[0], x, y + h/2, z, 0, np.sin(a), 0, np.cos(a), *shape[1:], 0, 0, 0, 0, x, y, z, 0, 0, 0, 0, 0])
    return out

def covers(t, X, Z, grow=0.):
    """Which points lie over a box or column, looking down."""
    w, h, d = np.broadcast_to(np.asarray(t.get('scale', 1), float), 3); a = np.radians((t.get('turn') or [0, 0, 0])[1]); x, z = X - t['pos'][0], Z - t['pos'][2]
    u, v = x*np.cos(a) - z*np.sin(a), x*np.sin(a) + z*np.cos(a)
    return np.hypot(u, v) < w/2 + grow if t['model'] == 'shape/column' else (np.abs(u) < w/2 + grow) & (np.abs(v) < d/2 + grow)

def room(scene, xs, zs, Y, at, level, step=.3):
    """A flooded room: finer ground that stands above the fluid wherever walls keep it out, and the walls and furniture it touches."""
    items = [i for i, t in enumerate(scene['items']) if t['model'] in ('shape/box', 'shape/column') and not (t.get('turn') or [0, 0, 0])[0] % 360 and not (t.get('turn') or [0, 0, 0])[2] % 360]
    X, Z = np.arange(xs[0], xs[-1] + 1e-6, step), np.arange(zs[0], zs[-1] + 1e-6, step); t = xs[1] - xs[0]
    i, k = np.minimum(((X - xs[0])/t).astype(int), len(xs) - 2), np.minimum(((Z - zs[0])/t).astype(int), len(zs) - 2); u, v = ((X - xs[i])/t)[None], ((Z - zs[k])/t)[:, None]; g = lambda a, b: Y[np.ix_(k + a, i + b)]
    G = (g(0, 0)*(1 - u) + g(0, 1)*u)*(1 - v) + (g(1, 0)*(1 - u) + g(1, 1)*u)*v; U, V = np.meshgrid(X, Z); shut = np.zeros(G.shape, bool); full = G.copy(); size = lambda q: np.broadcast_to(np.asarray(q.get('scale', 1), float), 3)
    for n in items:
        q = scene['items'][n]; foot, top = q['pos'][1], q['pos'][1] + size(q)[1]
        if foot > level: continue
        m = covers(q, U, V); shut |= m & (top > level); full = np.where(m, np.maximum(full, np.minimum(top, level)), full)
    seen, over = wet(X, Z, np.where(shut, level + 1, G), at, level)
    if not seen.any(): raise ValueError('The room has no floor below the fluid level at %g, %g.' % tuple(at))
    near = seen.copy()                                                                                  # the ground keeps its height just inside the walls, and stands above the fluid past that
    for _ in range(2): q = near.copy(); q[1:] |= near[:-1]; q[:-1] |= near[1:]; q[:, 1:] |= near[:, :-1]; q[:, :-1] |= near[:, 1:]; near = q
    H = np.where(seen | shut & near, G, level + 1.); lo, hi = np.array([U[seen].min(), V[seen].min()]) - 1.5, np.array([U[seen].max(), V[seen].max()]) + 1.5; walls = []
    for n in items:
        q = scene['items'][n]
        if q['pos'][1] > level + 1 or q['pos'][1] + size(q)[1] < G[seen].min() + .05 or not (covers(q, U, V, step*1.6) & seen).any(): continue
        s = size(q).copy(); p = np.array(q['pos'], float)
        if not (q.get('turn') or [0, 0, 0])[1] % 360 and q['model'] == 'shape/box':                     # long walls: only the part beside the fluid
            for a, b in ((0, 0), (2, 1)): e = max(p[a] - s[a]/2, lo[b]), min(p[a] + s[a]/2, hi[b]); p[a], s[a] = (e[0] + e[1])/2, e[1] - e[0]
        top = min(p[1] + s[1], level + 4); p[1] = max(p[1], G[seen].min() - 1); s[1] = top - p[1]
        walls.append(dict(q, pos=p.tolist(), scale=s.tolist(), wet=True))
    return X, Z, H, seen, over, float((level - full)[seen].sum()*step**2), walls, items

def plan(scene, xs, zs, h):
    """Returns the file as a dict, and warnings."""
    if scene['fluid'].get('room'): return flooded(scene, xs, zs, h)
    f = scene['fluid']; at = [float(v) for v in f['at']]; level = float(f['level']); warn = []; t = xs[1] - xs[0]
    X, Z = np.meshgrid(xs, zs); Y = h(X, Z); seen, over = wet(xs, zs, Y, at, level)
    if not seen.any(): raise ValueError('There is no hollow below the fluid level at %g, %g.' % tuple(at))
    if over: warn.append('the fluid runs over the edge of the map: lower its level')
    k, i = np.where(seen); pad = 3
    i0, i1, k0, k1 = max(i.min() - pad, 0), min(i.max() + pad, len(xs) - 1), max(k.min() - pad, 0), min(k.max() + pad, len(zs) - 1)
    deep = np.where(seen, level - Y, 0); fine = 6; g = (np.arange(fine) + .5)/fine - .5                      # the volume, with the shore cut finely
    U, V = np.meshgrid(g*t, g*t); near = np.zeros_like(seen); near[1:-1, 1:-1] = seen[1:-1, 1:-1] | seen[:-2, 1:-1] | seen[2:, 1:-1] | seen[1:-1, :-2] | seen[1:-1, 2:]
    q, p = np.where(near); volume = float(np.maximum(level - h(xs[p][:, None] + U.ravel(), zs[q][:, None] + V.ravel()), 0).sum()*(t/fine)**2)
    n = int(f.get('particles', 8000)); S = (volume/n)**(1/3)/SPACING                                           # scene units in one unit of the solver
    middle = np.array([(xs[i0] + xs[i1])/2, level, (zs[k0] + zs[k1])/2]); part = Y[k0:k1 + 1, i0:i1 + 1]
    gz, gx = np.gradient(part, t); wetpart = seen[k0:k1 + 1, i0:i1 + 1]; slope = float(np.hypot(gx, gz)[wetpart].max())
    if slope > 1.2: warn.append('the hollow has slopes of %d degrees: fluid is less calm on slopes above 45' % np.degrees(np.arctan(slope)))
    if t/S < SPACING: warn.append('the ground has finer tiles than the fluid can feel')
    if deep.max()/S < 3*SPACING: warn.append('the fluid is less than three particles deep: use more particles')
    X0, Z0 = xs[i.min()] - t, zs[k.min()] - t; wide, long = xs[i.max()] + t - X0, zs[k.max()] + t - Z0; up = float(f.get('splash', 1.6))
    cell = max(.2, max(wide, long)/S/80); nx, nz = (int(np.ceil(v/S/cell)) + 2 for v in (wide, long)); low = float(Y[seen].min()); ny = int(np.ceil((level - low + up)/S/cell)) + 3
    bound = float(np.abs(np.r_[xs[[i0, i1]] - middle[0], zs[[k0, k1]] - middle[2], level - low, 6*up]).max()/S) + 1
    r = lambda v, k=4: [round(float(a), k) for a in np.ravel(v)]
    out = dict(version=1, middle=r(middle), scale=round(S, 5), particles=n, volume=round(volume, 1), depth=round(level - low, 2), bound=round(bound, 3),
               terrain=dict(x0=r((xs[i0] - middle[0])/S)[0], z0=r((zs[k0] - middle[2])/S)[0], step=round(float(t/S), 6), nx=int(i1 - i0 + 1), nz=int(k1 - k0 + 1), heights=r((part - level)/S)),
               pool=r((np.array(at) - middle[[0, 2]])/S), mesh=dict(x0=r((X0 - middle[0])/S - cell/2)[0], y0=r((low - level)/S - 1.5*cell)[0], z0=r((Z0 - middle[2])/S - cell/2)[0], cell=round(cell, 5), nx=nx, ny=ny, nz=nz),
               solids=[r(v) for v in solids(scene['items'], middle, S)])
    return told(out, f), warn

def told(out, f):
    for key in ('fluids', 'fill', 'pull', 'tide', 'well', 'pour', 'stir', 'separation', 'params', 'about'):
        if key in f: out[key] = f[key]
    return out

def flooded(scene, xs, zs, h):
    f = scene['fluid']; at = [float(v) for v in f['at']]; level = float(f['level']); warn = []
    X, Z, H, seen, over, volume, walls, taken = room(scene, xs, zs, h(*np.meshgrid(xs, zs)), at, level); step = X[1] - X[0]; low = float(H[seen].min())
    if over: warn.append('the fluid runs out of the room: a wall is missing or too low')
    k, i = np.where(seen); i0, i1, k0, k1 = max(i.min() - 5, 0), min(i.max() + 5, len(X) - 1), max(k.min() - 5, 0), min(k.max() + 5, len(Z) - 1)
    n = int(f.get('particles', 8000)); S = (volume/n)**(1/3)/SPACING; middle = np.array([(X[i0] + X[i1])/2, level, (Z[k0] + Z[k1])/2])
    if (level - low)/S < 2.6*SPACING: warn.append('the fluid is less than three particles deep: use more particles, or a higher level')
    free = [t for j, t in enumerate(scene['items']) if j not in taken]; things = solids(walls + free, middle, S)
    if len(things) > 250: raise ValueError('The fluid touches %d objects: 250 is the most.' % len(things))
    X0, Z0, up = X[i.min()] - .5*step, Z[k.min()] - .5*step, float(f.get('splash', 1.6)); wide, long = X[i.max()] + .5*step - X0, Z[k.max()] + .5*step - Z0; cell = max(.2, max(wide, long)/S/80)
    nx, nz = (int(np.ceil(v/S/cell)) + 4 for v in (wide, long)); ny = int(np.ceil((level - low + up)/S/cell)) + 3; r = lambda v, k=4: [round(float(a), k) for a in np.ravel(v)]
    bound = float(max(X[i1] - X[i0], Z[k1] - Z[k0], 2*(level - low), 12*up)/2/S) + 1
    return told(dict(version=1, middle=r(middle), scale=round(S, 5), particles=n, volume=round(volume, 1), depth=round(level - low, 2), bound=round(bound, 3),
                terrain=dict(x0=r((X[i0] - middle[0])/S)[0], z0=r((Z[k0] - middle[2])/S)[0], step=round(float(step/S), 6), nx=int(i1 - i0 + 1), nz=int(k1 - k0 + 1), heights=r((H[k0:k1 + 1, i0:i1 + 1] - level)/S)),
                pool=r((np.array(at) - middle[[0, 2]])/S), mesh=dict(x0=r((X0 - middle[0])/S - 1.5*cell)[0], y0=r((low - level)/S - 1.5*cell)[0], z0=r((Z0 - middle[2])/S - 1.5*cell)[0], cell=round(cell, 5), nx=nx, ny=ny, nz=nz),
                solids=[r(v) for v in things]), f), warn

def wrong(f):
    """What is wrong with a scene's "fluid" part, or None."""
    num = lambda v: isinstance(v, (int, float)) and not isinstance(v, bool) and np.isfinite(v) and abs(v) < 1e5
    vec = lambda v, n: isinstance(v, (list, tuple)) and len(v) == n and all(map(num, v)); L = f.get('fluids') if isinstance(f, dict) else None
    if not isinstance(f, dict) or not vec(f.get('at'), 2) or not num(f.get('level')): return 'The fluid needs "at": [x, z] and a "level".'
    if not num(f.get('particles', 1)) or not 200 <= f.get('particles', 8000) <= 60000: return 'The fluid needs 200 to 60,000 particles.'
    if not isinstance(L, list) or not 1 <= len(L) <= 4 or not all(isinstance(q, dict) and vec(q.get('color'), 3) and all(num(q.get(k, 1)) for k in ('density', 'viscosity', 'flow', 'gravity', 'glow')) for q in L): return 'A scene has one to four fluids, each with a color.'
    if f.get('fill', 'layers') not in FILLS: return 'The fluid\'s fill is one of: ' + ', '.join(FILLS)

def write(base, plan_):
    with open(base + '_fluid.json', 'w') as f: json.dump(plan_, f, separators=(',', ':'))
