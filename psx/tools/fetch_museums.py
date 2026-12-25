#!/usr/bin/env python3
"""Find and download museum scans from Sketchfab for the scenes in data/museum_scenes.json.

  python tools/fetch_museums.py plan                    write the scene list to docs/museum-scenes.md
  python tools/fetch_museums.py find [scene ...]        look everything up (no account needed) and write museum-picks.html to look through
  python tools/fetch_museums.py get  [scene ...]        download the picks into models/, with credits (asks for your Sketchfab API token)

Your token is on sketchfab.com under Settings, Password & API. Type it when asked, or set SKETCHFAB_TOKEN; it is never saved.
Only CC0, CC-BY and CC-BY-SA are used. Add --nc for models that may not be used commercially, such as the British Museum's.
Models whose licence forbids changes are always refused, because the converter changes them.
To choose a different result, copy its id from museum-picks.html into "pick" in museum-picks.json."""
import argparse, getpass, html, io, json, os, re, shutil, sys, tempfile, time, urllib.error, urllib.parse, urllib.request, zipfile

ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')); MODELS = os.path.join(ROOT, 'models')
DATA = os.path.join(ROOT, 'data', 'museum_scenes.json'); PICKS = os.path.join(ROOT, 'museum-picks.json'); PAGE = os.path.join(ROOT, 'museum-picks.html')
API = os.environ.get('SKETCHFAB_API', 'https://api.sketchfab.com').rstrip('/') + '/v3'; UID = re.compile(r'[0-9a-f]{32}'); BIG = 1_500_000_000
AGENT = {'User-Agent': 'psxkit museum fetcher (github.com/ciwat/psxkit)'}

class Problem(Exception): pass

def call(url, token=None, tries=5):
    """A JSON answer from the API, waiting when asked to slow down. The token only ever goes to the API itself."""
    for n in range(tries):
        try:
            with urllib.request.urlopen(urllib.request.Request(url, headers={**AGENT, **({'Authorization': 'Token ' + token} if token else {})}), timeout=60) as r: out = json.load(r)
            time.sleep(.35); return out
        except urllib.error.HTTPError as e:
            if e.code in (429, 500, 502, 503) and n < tries - 1:
                wait = e.headers.get('Retry-After') or ''; time.sleep(min(int(wait) if wait.isdigit() else 5*2**n, 120)); continue
            raise Problem({400: 'this model cannot be downloaded', 401: 'Sketchfab did not accept the token', 403: 'your account may not download this model', 404: 'no longer on Sketchfab', 429: 'Sketchfab asks to slow down: try again later'}.get(e.code, 'Sketchfab answered %d' % e.code))
        except (urllib.error.URLError, TimeoutError, ValueError) as e:
            if n == tries - 1: raise Problem('could not reach Sketchfab (%s)' % e)
            time.sleep(2**n)

def licence(m):
    """One of cc0, by, by-sa, by-nc, by-nc-sa, nd, or None when it is not clear."""
    l = m.get('license') or {}; t = ' '.join(str(v) for v in (l.values() if isinstance(l, dict) else [l])).lower().replace('-', '').replace(' ', '')
    if 'cc0' in t or 'publicdomain' in t: return 'cc0'
    if 'noderiv' in t or 'bynd' in t or 'ncnd' in t: return 'nd'
    if 'attribution' not in t and 'licenses/by' not in t: return None
    return 'by' + ('-nc' if 'noncommercial' in t or 'bync' in t else '') + ('-sa' if 'sharealike' in t or 'bysa' in t or 'ncsa' in t else '')
def allowed(kind, nc): return kind in ('cc0', 'by', 'by-sa') or nc and kind in ('by-nc', 'by-nc-sa')

def row(m):
    im = sorted((m.get('thumbnails') or {}).get('images') or [], key=lambda i: abs((i.get('width') or 0) - 400)); u = m.get('user') or {}
    return dict(uid=m['uid'], name=' '.join(str(m.get('name') or '').split())[:150], account=str(u.get('username') or ''), museum=str(u.get('displayName') or u.get('username') or ''), license=licence(m), triangles=m.get('faceCount') or 0, thumb=im[0].get('url', '') if im else '', page='https://sketchfab.com/3d-models/' + m['uid'])

def look(want, nc):
    """Candidates for one model, best first, and a note when there is something to say."""
    if 'uid' in want:
        m = call('%s/models/%s' % (API, want['uid'])); r = row(m)
        if r['account'].lower() != want['account'].lower(): return [], 'belongs to another account now'
        if not m.get('isDownloadable', True): return [], 'the museum has turned downloads off'
        return ([r], '') if allowed(r['license'], nc) else ([], 'licence is %s%s' % (r['license'] or 'unclear', '; add --nc to use it' if r['license'] and 'nc' in r['license'] else ''))
    found, refused, words = [], 0, want['find'].lower().split()
    for acc in want['accounts']:
        got, no = search(want['find'], nc, acc, 8 - len(found)); found += got; refused += no
    found.sort(key=lambda r: -sum(w in r['name'].lower() for w in words))                          # stable: museums stay in the order given
    if found: return found[:8], ''
    why = 'nothing in the named museums' + (' (%d had other licences%s)' % (refused, '' if nc else '; try --nc') if refused else '')
    return search(want['find'], nc, None, 8)[0], why

def search(text, nc, account, limit):
    """Downloadable results with a usable licence, from one account or from anyone, and how many had other licences."""
    found, refused = [], 0
    if limit <= 0: return found, refused
    q = dict(type='models', q=text, downloadable='true', **({'user': account} if account else {}))
    for m in (call('%s/search?%s' % (API, urllib.parse.urlencode(q))) or {}).get('results') or []:
        if account and str((m.get('user') or {}).get('username') or '').lower() != account.lower() or not UID.fullmatch(str(m.get('uid'))) or m.get('isDownloadable') is False: continue
        if licence(m) is None: m = {**m, **call('%s/models/%s' % (API, m['uid']))}                   # the search does not always give the licence in full
        r = row(m)
        if allowed(r['license'], nc): found.append(r)
        else: refused += 1
        if len(found) >= limit: break
    return found, refused

def wanted(data, names):
    known = {s['name']: s for s in data['scenes']}; bad = [n for n in names if n not in known]
    if bad: raise Problem('No scene called %s. See docs/museum-scenes.md.' % ', '.join(bad))
    keys = {}
    for s in ([known[n] for n in names] or data['scenes']):
        for k in s['models']: keys.setdefault(k, []).append(s['name'])
    return keys

def load_picks():
    if not os.path.exists(PICKS): return {}
    with open(PICKS, encoding='utf-8') as f: return json.load(f)
def write(path, text):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path + '.part', 'w', encoding='utf-8') as f: f.write(text)
    os.replace(path + '.part', path)

def find(data, names, nc):
    picks = load_picks(); keys = wanted(data, names); missing = []
    for n, k in enumerate(keys, 1):
        old = picks.get(k, {})
        try: c, note = look(data['models'][k], nc)
        except Problem as e:
            if 'reach' in str(e) or 'slow down' in str(e): raise
            c, note = [], str(e)
        keep = old.get('pick') if any(r['uid'] == old.get('pick') for r in c) or old.get('pick') and old.get('pick') not in {r['uid'] for r in old.get('choices', [])} else None      # your own choice stays
        wide = bool(c and note)                                                                  # from other uploaders: never picked for you
        picks[k] = dict(pick=keep or (c[0]['uid'] if c and not wide else None), choices=c, note=note)
        say = c[0]['name'] + ', ' + c[0]['museum'] if c and not wide else 'CHOOSE: %s; %d from other uploaders' % (note, len(c)) if wide else 'MISSING: ' + note
        print('%3d/%d  %-18s %s' % (n, len(keys), k, say), flush=True)
        if not picks[k]['pick']: missing.append(k)
        write(PICKS, json.dumps(picks, indent=1, ensure_ascii=False))
    e = html.escape; cards = []; every = {k: v for k, v in wanted(data, []).items() if k in picks}          # the page always shows everything found so far
    for k in every:
        p = picks[k]; cards.append('<h2>%s <small>%s</small></h2><div>%s</div>' % (e(k), e(', '.join(every[k])), ''.join('<figure class="%s"><a href="%s"><img loading="lazy" src="%s" alt=""></a><figcaption><b>%s</b><br>%s<br>%s, %s triangles<br><code>%s</code></figcaption></figure>' % (
            'on' if r['uid'] == p['pick'] else '', e(r['page']), e(r['thumb']) if r['thumb'].startswith('https://') else '', e(r['name']), e(r['museum']), e(r['license'] or '?'), format(r['triangles'], ','), r['uid']) for r in p['choices']) or '<p>%s</p>' % e(p['note'])))
        if p['choices'] and p['note']: cards[-1] = cards[-1].replace('</h2>', '</h2><p>%s. These are from other uploaders, so check who made each one. Nothing is picked until you choose.</p>' % e(p['note']), 1)
    write(PAGE, '<!doctype html><meta charset="utf-8"><title>Museum picks</title><style>body{font:14px system-ui;margin:24px;background:#16171b;color:#ddd}h2{margin:26px 0 8px;font-size:17px}small{font-weight:400;color:#999}div{display:flex;flex-wrap:wrap;gap:12px}figure{margin:0;width:220px;padding:6px;border:2px solid #333;border-radius:6px}figure.on{border-color:#7ab8a0}img{width:100%;height:150px;object-fit:cover;background:#222}figcaption{font-size:12px;line-height:1.4}code{font-size:10px;user-select:all}a{color:inherit}</style><h1>Museum picks</h1><p>The outlined one of each row will be downloaded. To change it, put another id in "pick" in museum-picks.json, or null to skip it. Models from Sketchfab.</p>' + ''.join(cards))
    print('\n%d of %d picked. Look through museum-picks.html, then run: python tools/fetch_museums.py get' % (len(keys) - len(missing), len(keys)))

def save(url, path, size=0):
    if not url.startswith('https://') and not API.startswith('http://127.0.0.1'): raise Problem('got an address that is not https')
    done = 0
    with urllib.request.urlopen(urllib.request.Request(url, headers=AGENT), timeout=180) as r, open(path, 'wb') as f:
        while d := r.read(1 << 20):
            done += len(d); f.write(d)
            if done > BIG: raise Problem('larger than 1.5 GB')
    if size and done != size: raise Problem('did not arrive whole; try again')

def from_zip(path, out):
    """Sketchfab's glTF archive to one GLB."""
    import trimesh
    with tempfile.TemporaryDirectory() as t, zipfile.ZipFile(path) as z:
        if sum(i.file_size for i in z.infolist()) > 3*BIG: raise Problem('the archive is too large unpacked')
        z.extractall(t); g = [os.path.join(d, f) for d, _, fs in os.walk(t) for f in fs if f.lower().endswith(('.gltf', '.glb'))]           # extractall keeps names inside the folder
        if not g: raise Problem('no glTF in the archive')
        if g[0].lower().endswith('.glb'): shutil.copyfile(g[0], out)
        else:
            with open(out, 'wb') as f: f.write(trimesh.load(g[0]).export(file_type='glb'))

def get(data, names, nc):
    keys = wanted(data, names); picks = load_picks(); todo = [k for k in keys if picks.get(k, {}).get('pick') and not os.path.exists(os.path.join(MODELS, k + '.glb'))]
    if not picks: raise Problem('Run "find" first.')
    if not todo: print('Nothing to download: everything picked is already in models/.'); return 0
    token = os.environ.get('SKETCHFAB_TOKEN') or getpass.getpass('Sketchfab API token (not shown, not saved): '); token = token.strip(); failed = 0
    if not re.fullmatch(r'[A-Za-z0-9]{16,128}', token): raise Problem('That does not look like an API token.')
    os.makedirs(MODELS, exist_ok=True)
    for n, k in enumerate(todo, 1):
        uid = picks[k]['pick']; path = os.path.join(MODELS, k + '.glb')
        try:
            if not UID.fullmatch(str(uid)): raise Problem('the pick is not a model id')
            r = row(call('%s/models/%s' % (API, uid)))                                             # licences can change: check again just before
            if not allowed(r['license'], nc): raise Problem('licence is %s%s' % (r['license'] or 'unclear', '; add --nc to use it' if r['license'] and 'nc' in r['license'] else ''))
            d = call('%s/models/%s/download' % (API, uid), token); kind = 'glb' if (d.get('glb') or {}).get('url') else 'gltf'
            if not (d.get(kind) or {}).get('url'): raise Problem('no GLB or glTF offered')
            try:
                save(d[kind]['url'], path + '.part', d[kind].get('size') or 0)
                if kind == 'gltf': from_zip(path + '.part', path + '.new'); os.replace(path + '.new', path)
                else: os.replace(path + '.part', path)
            finally:
                for x in ('.part', '.new'):
                    if os.path.exists(path + x): os.remove(path + x)
            write(path[:-4] + '.txt', '%s by %s on Sketchfab, %s, %s\n' % (r['name'], r['museum'], 'CC0' if r['license'] == 'cc0' else 'CC ' + r['license'].upper(), r['page']))
            print('%3d/%d  %-18s %7.1f MB  %s' % (n, len(todo), k, os.path.getsize(path)/1e6, r['license']), flush=True)
        except (Problem, OSError, zipfile.BadZipFile, ValueError) as e:
            failed += 1; print('%3d/%d  %-18s FAILED: %s' % (n, len(todo), k, e), flush=True)
            if 'token' in str(e) or 'slow down' in str(e): break
    print('\n%d in models/. They are under "My models" in the editor.' % sum(os.path.exists(os.path.join(MODELS, k + '.glb')) for k in keys)); return failed

def plan(data):
    out = ['# Fifty-odd museum scenes', '', 'Made by `python tools/fetch_museums.py plan` from `data/museum_scenes.json`. Add, change or remove scenes there.', '', 'Every scene is a template in the editor, under **Start from a copy**; `python tools/make_museum_scenes.py` writes them. In open-models the scans are already in the library, so nothing needs fetching.', '', 'Models in **bold** are an exact, checked model page. The others are searched for in the named museums, and you choose from what turns up.', '']
    def tag(k): m = data['models'][k]; return '**[%s](https://sketchfab.com/3d-models/%s)**, %s' % (m['title'], m['uid'], data['accounts'][m['account']]) if 'uid' in m else '%s (%s)' % (m['title'], ' or '.join(data['accounts'][a] for a in m['accounts']))
    for size in ('small', 'medium', 'large'):
        out += ['## ' + size.capitalize(), '']
        for s in data['scenes']:
            if s['size'] == size: out += ['### `%s`' % s['name'], '', '*%s*' % s['mood'], '', s['brief'], ''] + ['- ' + tag(k) for k in s['models']] + ['']
    write(os.path.join(ROOT, 'docs', 'museum-scenes.md'), '\n'.join(out)); print(len(data['scenes']), 'scenes in docs/museum-scenes.md')

if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter); p.add_argument('command', choices=('plan', 'find', 'get')); p.add_argument('scenes', nargs='*'); p.add_argument('--nc', action='store_true', help='also use models that may not be used commercially')
    a = p.parse_args()
    with open(DATA, encoding='utf-8') as f: data = json.load(f)
    try:
        if a.command == 'plan': plan(data)
        elif a.command == 'find': find(data, a.scenes, a.nc)
        else: sys.exit(1 if get(data, a.scenes, a.nc) else 0)
    except Problem as e: sys.exit(str(e))
    except KeyboardInterrupt: sys.exit('\nStopped. Run it again to carry on.')
