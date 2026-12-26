#!/usr/bin/env python3
"""Give scenes their sound: python tools/build_sound.py [scene ...]     (all of sounds/scenes without a name)

Takes sounds/scenes/<scene>.json and the samples it names from sounds/, and writes max/psx_<scene>_sound.json and
max/psx_<scene>_sounds.wav. The scene's geometry is not touched, so this takes seconds. In Max, click "reload". See docs/sound.md."""
import argparse, glob, json, os, re, shutil, subprocess, sys, tempfile
from math import gcd
import numpy as np
from scipy.io import wavfile
from scipy.signal import resample_poly
from psx_adpcm import RATE, squeeze

HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(HERE); SOUNDS = os.path.join(ROOT, 'sounds'); SCENES = os.path.join(SOUNDS, 'scenes')
POOL = 'lap ripple wade splash swirl pour bubble'.split(); POOLFIELDS = 'level near far room muffle doppler walls'.split()       # the sounds psx.sound.js makes for moving fluid
MADE = ('tone', 'wind', 'buzz'); GUARD = 4; TYPES = ('.wav', '.aif', '.aiff', '.flac', '.mp3', '.ogg')
FIELDS = set('name sound pos on item places offset repeat around height near far walls reach wide gain pitch freq color muffle room doppler every first lasts chance notes order vary when again once ease breathe after delay alone about'.split())
WORDS = set('t now x y z mx my mz mdist mspeed speed still moved air steps quiet visits walking hour dist facing r plays since fluidx fluidy fluidz fluidwet fluidwade fluidsway fluidswirl fluidpour fluidthick fluidheat fluidsplash'.split())
CALLS = set('sin cos abs sqrt exp floor min max pow clamp smooth noise pulse random'.split())
DEMOS = 'dungeon city mars hangar fossils reef statues anatomy colossus'.split()
class SoundError(ValueError): pass

def generated():
    with open(os.path.join(SOUNDS, 'generated.txt')) as f: return set(f.read().split())

def sample(name, made):
    """A mono sample at 22,050 Hz, and whether it goes round."""
    if not re.fullmatch(r'[A-Za-z0-9][A-Za-z0-9 _.-]*', name): raise SoundError('"%s" is not a sound name.' % name)
    path = next((os.path.join(SOUNDS, name + e) for e in TYPES if os.path.isfile(os.path.join(SOUNDS, name + e))), None)
    if not path: raise SoundError('No sound called "%s" in sounds/, and it is not tone, wind or buzz.' % name)
    loop = name.endswith('-loop')
    try: rate, x = wavfile.read(path)
    except ValueError:                                              # anything but a plain WAV goes through ffmpeg
        if not shutil.which('ffmpeg'): raise SoundError('%s needs ffmpeg to be read. A WAV file does not.' % os.path.basename(path))
        with tempfile.TemporaryDirectory() as d:
            t = os.path.join(d, 'x.wav'); subprocess.run(['ffmpeg', '-v', 'error', '-i', path, '-ac', '1', '-ar', str(RATE), t], check=True); rate, x = wavfile.read(t)
    if name in made and rate == RATE and x.dtype == np.int16 and x.ndim == 1: return x, loop
    x = (x.astype(float) - (128 if x.dtype == np.uint8 else 0))/{'u': 128., 'i': 2.**(8*x.dtype.itemsize - 1), 'f': 1.}[x.dtype.kind]
    if x.ndim > 1: x = x.mean(1)
    if rate != RATE: g = gcd(rate, RATE); x = resample_poly(x, RATE//g, rate//g)
    if loop:                                                        # hide the seam: the end melts into the beginning
        n = min(len(x)//4, int(.25*RATE)); u = np.linspace(0, np.pi/2, n); x[:n] = x[:n]*np.sin(u) + x[-n:]*np.cos(u); x = x[:-n]
    return squeeze(x/max(np.abs(x).max(), 1e-6)*.89, loop), loop

def check(e, n, names, cues):
    who = e.get('name') or 'sound %d' % n; bad = set(e) - FIELDS
    if bad: raise SoundError('%s: does not know "%s". Fields: %s' % (who, '", "'.join(sorted(bad)), ' '.join(sorted(FIELDS))))
    if not e.get('name') or not re.fullmatch(r'[a-z0-9-]+', e['name']): raise SoundError('%s: every sound needs a name of small letters, numbers and -.' % who)
    if not e.get('sound'): raise SoundError(who + ': which sound?')
    for f in ('gain', 'pitch', 'freq', 'color', 'muffle', 'room', 'when', 'pos'):
        for v in (e[f] if f == 'pos' and f in e else [e.get(f)]):
            if isinstance(v, str):
                if v.count('(') != v.count(')'): raise SoundError('%s: brackets do not match in %s: %s' % (who, f, v))
                for w, call in re.findall(r'([A-Za-z_]\w*)\s*(\()?', v):
                    if call and w not in CALLS: raise SoundError('%s: no function called %s in %s. There are: %s' % (who, w, f, ' '.join(sorted(CALLS))))
                    if not call and w not in WORDS: cues.add(w)
            elif v is not None and not isinstance(v, (int, float)): raise SoundError('%s: %s is a number or a formula in quotes.' % (who, f))
    if e.get('breathe') and len(e['breathe']) != 4: raise SoundError(who + ': breathe is [in, stay, out, away], in seconds.')
    if e.get('after') and e['after'] not in names: raise SoundError('%s: nothing here is called %s.' % (who, e['after']))

def scene_file(name, out):
    for p in (os.path.join(out, 'psx_%s_scene.json' % name), os.path.join(ROOT, 'editor', 'templates', name + '.json')):
        if os.path.isfile(p):
            with open(p, encoding='utf-8') as f: return json.load(f)
    return None

def build(name, out):
    """Returns a report, or None when the scene has no sound."""
    path = os.path.join(SCENES, name + '.json')
    if not os.path.isfile(path): return None
    with open(path, encoding='utf-8') as f:
        try: s = json.load(f)
        except ValueError as e: raise SoundError('%s is damaged: %s' % (path, e))
    made = generated(); L = s.get('emitters', []); names = [e.get('name') for e in L]; cues = set(); need = []
    if len(set(names)) < len(names): raise SoundError(name + ': two sounds share a name.')
    f = s.get('fluid', 1); num = lambda v: isinstance(v, (int, float)) and not isinstance(v, bool) and v >= 0
    if not num(f):
        if not isinstance(f, dict) or set(f) - set(POOL) - {'level'} or not num(f.get('level', 1)): raise SoundError('%s: "fluid" is a loudness, or settings for level, %s.' % (name, ', '.join(POOL)))
        for k in set(f) - {'level'}:
            o = f[k]
            if not isinstance(o, dict) or set(o) - set(POOLFIELDS) or not all(num(o[q]) for q in ('level', 'near', 'far') if q in o) or ('near' in o and 'far' in o and o['near'] >= o['far']): raise SoundError('%s: the fluid sound "%s" takes %s, with near below far.' % (name, k, ', '.join(POOLFIELDS)))
    for n, e in enumerate(L):
        check(e, n + 1, names, cues); need += [k for k in ([e['sound']] if isinstance(e['sound'], str) else e['sound']) if k not in MADE]
        if 'item' in e:                                             # stand on something in the scene, wherever it is now
            sc = scene_file(name, out); i = e.pop('item')
            if not sc or not 0 <= i < len(sc.get('items', [])): raise SoundError('%s: the scene has no object %s.' % (e['name'], i))
            if (sc.get('mover') or {}).get('item') == i: e['on'] = 'mover'
            else:
                e.setdefault('reach', round(float(np.max(sc['items'][i].get('scale', 1)))*.6 + .5, 1))                     # a thing is not in its own way
                e['pos'] = [round(p + o, 2) for p, o in zip(sc['items'][i]['pos'], e.pop('offset', [0, 0, 0]))]
    if s.get('steps'):
        if isinstance(s['steps'], str): s['steps'] = dict(kind=s['steps'])
        k = 'step-%s-' % s['steps']['kind']; own = sorted(os.path.splitext(f)[0] for f in os.listdir(SOUNDS) if f.startswith(k))
        if not own: raise SoundError('No footsteps called step-%s-1 and so on in sounds/.' % s['steps']['kind'])
        need += own
    parts, where, at = [], {}, 0
    for k in dict.fromkeys(need):
        x, loop = sample(k, made); a, b = (x[-GUARD:], x[:GUARD]) if loop else (np.zeros(GUARD, '<i2'),)*2
        parts += [a, x, b]; where[k] = [at + GUARD, len(x), int(loop)]; at += len(x) + 2*GUARD
    credits = []
    for k in where:
        if k in made: continue
        note = os.path.join(SOUNDS, k + '.txt'); text = ' '.join(open(note, encoding='utf-8', errors='replace').read(300).split()) if os.path.isfile(note) else ''
        credits.append(text or k + ', maker not recorded')
    ai = len({re.sub(r'-\d+$', '', k) for k in where if k in made}) + len({k for e in L for k in ([e['sound']] if isinstance(e['sound'], str) else e['sound']) if k in MADE})
    s.update(name=name, length=at, emitters=L, samples=where, bank='psx_%s_sounds.wav' % name if parts else '', credits=credits, generated=ai); base = os.path.join(out, 'psx_' + name)
    if parts: wavfile.write(base + '_sounds.wav', RATE, np.concatenate(parts).astype('<i2'))
    with open(base + '_sound.json', 'w', encoding='utf-8') as f: json.dump(s, f, indent=1)
    return dict(name=name, sounds=len(L), samples=len(where), megabytes=round(at*2/1e6, 1), cues=sorted(cues), uncredited=[c for c in credits if c.endswith('not recorded')])

def names(): return sorted(os.path.basename(p)[:-5] for p in glob.glob(os.path.join(SCENES, '*.json')))

if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('scenes', nargs='*'); p.add_argument('--out', default=os.path.join(ROOT, 'max')); a = p.parse_args()
    for n in a.scenes or names():
        try: r = build(n, a.out)
        except SoundError as e: sys.exit('%s: %s' % (n, e))
        if not r: sys.exit('No sounds/scenes/%s.json. There are: %s' % (n, ' '.join(names())))
        print('%-22s %2d sounds, %2d samples, %.1f MB%s' % (n, r['sounds'], r['samples'], r['megabytes'], '   listens for: ' + ' '.join(r['cues']) if r['cues'] else ''))
        for c in r['uncredited']: print('   %s: say who made it in sounds/%s.txt' % (c, c.split(',')[0]))
