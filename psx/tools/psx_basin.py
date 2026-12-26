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

def plan(scene, xs, zs, h):
    """Returns the file as a dict, and warnings."""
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
    for key in ('fluids', 'fill', 'pull', 'tide', 'well', 'pour', 'stir', 'separation', 'params', 'about'): 
        if key in f: out[key] = f[key]
    return out, warn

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
