"""Who made what in a scene: links every triangle to the record of the thing it belongs to.

psx_<name>_works.json, read by max/psx.works.js:
  works   one record per different thing: kind (0 museum, 1 open-models, 2 your own files, 3 AI-generated), title, credit lines, url
  things  one row per object in the scene, numbered from 1: work, centre x y z, half size x y z
  split   the last number of each kind, then the last one that is not ground. Objects are numbered in that order
  moving  numbers of the things that are part of the moving object: their centres are relative to it
The numbers are also in the geometry (see Bake.finish), which is how the shader knows what to outline."""
import json, os, re, urllib.parse
import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__)); TEXTURES = os.path.join(HERE, '..', 'textures')
MUSEUMS = ('museum', 'smithsonian')
MUSEUM, LIBRARY, OWN, AI = range(4)
NAMES = dict(plain='Plain shape', mobius='Moebius strip', attractor='Lorenz attractor', sponge='Menger sponge', helix='Double helix', cluster='Crystal cluster', spiral='Spiral stair', grass='Grass tuft')
BY_CODE = 'AI-generated: made by code that Claude wrote'

def read(path):
    try:
        with open(path, encoding='utf-8') as f: return f.read()
    except OSError: return ''

def picture_credit(name):
    """For a file in textures/: None when this project's code drew it, otherwise what <name>.txt says:
    Title by Creator, LICENCE, https://..."""
    if name in read(os.path.join(TEXTURES, 'generated.txt')).split(): return None
    note = ' '.join(read(os.path.join(TEXTURES, name + '.txt')).split())
    m = re.match(r'(.+) by (.+?), ([^,]+)(?:, (https?://\S+))?$', note)
    return dict(title=m[1], creator=m[2], license=m[3], url=m[4] or '') if m else dict(title=name.replace('-', ' ').capitalize(), creator=note, license='', url='')

def site(url): return re.sub(r'^www\.', '', urllib.parse.urlsplit(url or '').netloc)
def tidy(lines): return [l for l in lines if l]

def record(key, texture, rows, tris, artists):
    if key == 'ground' or key.startswith('shape/'):
        name = 'Ground' if key == 'ground' else NAMES.get(key[6:], key[6:].capitalize())
        if texture:
            c = picture_credit(texture)
            if c: return dict(kind=OWN, title=c['title'], url=c['url'], credit=tidy(['By ' + c['creator'] if c['creator'] else 'Creator not recorded: add textures/%s.txt' % texture, ', '.join(tidy([c['license'], site(c['url'])])),
                              'Small copy of the original picture', 'The %s it is on is AI-generated' % name.lower()]))
            name += ' with a picture: ' + texture.replace('-', ' ')
        return dict(kind=AI, title=name, url='', credit=[BY_CODE])
    r = rows.get(key) or {}; kind = MUSEUM if key.split('/')[0] in MUSEUMS else OWN if key.startswith('mine/') else LIBRARY; maker = r.get('artist') or artists.get(key); by = r.get('creator') or ''
    before = (r.get('triangles') or {}).get('before') or 0; url = r.get('sourceUrl') or ''; title = r.get('title') or key.split('/')[-1]
    return dict(kind=kind, title=title[0].upper() + title[1:], url=url, credit=tidy([
        ('By ' + maker if maker[0].isupper() else maker[0].upper() + maker[1:]) if maker else '', ('3D model: ' if maker or kind == MUSEUM else 'By ') + by if by else 'Creator not recorded', ', '.join(tidy([re.sub(r'^CC(-|(?=0))(.*)-(\d\.\d)$', lambda m: 'CC' + (' ' if m[1] else '') + m[2] + ' ' + m[3], r.get('license') or ''), site(url)])),
        'Low-poly copy: {:,} of {:,} triangles'.format(tris, before) if before > tris*1.05 else '']))

def write(base, scene, b, m, rows):
    """Writes the credits file. Returns the new number of each of page.things, for Bake.finish."""
    things = b.page.things; n = len(things) + 1; lo = np.full((n, 3), np.inf); hi = np.full((n, 3), -np.inf); tris = np.zeros(n, int); moving = np.zeros(n, bool)
    for bake in (b, m):
        own = bake.owners(); P = np.concatenate([p[..., :3] for p in bake.parts])
        np.minimum.at(lo, own, P.min(1)); np.maximum.at(hi, own, P.max(1)); np.add.at(tris, own, 1)
        if bake is m: moving[own] = True
    artists = json.loads(read(os.path.join(HERE, '..', 'data', 'artists.json')) or '{}'); works = []; known = {}; which = np.zeros(n, int)
    used = [i for i in range(1, n) if tris[i]]
    for i in used:
        t = things[i - 1]; k = (t['key'], t.get('texture'))
        if k not in known: known[k] = len(works); works.append(record(*k, rows, int(tris[i]), artists))
        which[i] = known[k]
    rank = lambda i: (works[which[i]]['kind'], things[i - 1]['key'] == 'ground', i)
    order = sorted(used, key=rank); number = np.zeros(n, int); number[order] = np.arange(1, len(order) + 1); kinds = np.array([works[which[i]]['kind'] for i in order], int)
    split = [int((kinds <= k).sum()) for k in range(3)] + [sum(1 for i in order if not (things[i - 1]['key'] == 'ground' and works[which[i]]['kind'] == AI))]
    c, h = (lo[order] + hi[order])/2, (hi[order] - lo[order])/2
    data = dict(name=scene['name'], split=split, works=works, moving=[int(number[i]) for i in order if moving[i]],
                things=[[int(which[i])] + [round(float(v), 2) for v in [*c[j], *h[j]]] for j, i in enumerate(order)])
    with open(base + '_works.json', 'w') as f: json.dump(data, f, separators=(',', ':'))
    return number
