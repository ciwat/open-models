#!/usr/bin/env python3
"""Build the overworld and every scene its gates lead to, ready for max/psx_overworld.maxpat.

  python tools/build_overworld.py                   everything that is not built yet
  python tools/build_overworld.py --only 20         the overworld and the 20 quickest scenes, to try it out
  python tools/build_overworld.py heron cauldron    the overworld and just these; 'overworld' alone for only that
  --rebuild builds again what is already there. Scenes you have built or changed yourself are left alone without it."""
import argparse, json, os, shutil, subprocess, sys, time
from concurrent.futures import ThreadPoolExecutor

HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(HERE); TEMPLATES = os.path.join(ROOT, 'editor', 'templates')

def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument('scenes', nargs='*'); p.add_argument('--only', type=int); p.add_argument('--rebuild', action='store_true'); p.add_argument('--library'); p.add_argument('--out', default=os.path.join(ROOT, 'max'))
    p.add_argument('--jobs', type=int, default=max(1, min(4, (os.cpu_count() or 2) - 1)))
    a = p.parse_args(); out = os.path.abspath(a.out)
    with open(os.path.join(TEMPLATES, 'overworld.json'), encoding='utf-8') as f: gates = json.load(f)['portals']
    names = sorted({n for g in gates for n in g['scenes'] if os.path.isfile(os.path.join(TEMPLATES, n + '.json')) and n != 'dungeon'})
    a.scenes = [n for n in a.scenes if n != 'overworld'] or (['-'] if a.scenes else [])
    unknown = [n for n in a.scenes if n not in names and n != '-']
    if unknown: sys.exit('No gate leads to %s.' % ', '.join(unknown))
    weight = lambda n: os.path.getsize(os.path.join(TEMPLATES, n + '.json')) + (3e6 if json.load(open(os.path.join(TEMPLATES, n + '.json'), encoding='utf-8')).get('scatter') else 0)
    if a.scenes: names = [n for n in a.scenes if n != '-']
    elif a.only: names = sorted(names, key=weight)[:a.only]
    done = lambda n: all(os.path.isfile(os.path.join(out, 'psx_%s%s' % (n, e))) for e in ('.jxf', '.png', '_walk.json', '_scene.json', '_works.json'))
    todo = [n for n in ['overworld'] + names if a.rebuild or not done(n)]; print('%d to build, %d already there' % (len(todo), len(names) + 1 - len(todo)), flush=True)
    if os.path.isdir(out) and shutil.disk_usage(out).free < 3e9: print('Under 3 GB is free on this disk: everything together needs about 2 GB.')
    t0 = time.time(); bad = []; count = 0
    def one(n):
        r = subprocess.run([sys.executable, os.path.join(HERE, 'build_scene.py'), os.path.join(TEMPLATES, n + '.json'), '--out', out] + (['--library', a.library] if a.library else []), capture_output=True, text=True); return n, r
    with ThreadPoolExecutor(a.jobs) as pool:
        for n, r in pool.map(one, todo):
            count += 1; line = (r.stdout.strip().splitlines() or [''])[-1]
            try: j = json.loads(line); print('%3d/%d  %-24s %7s triangles  %5.1f s' % (count, len(todo), n, format(j['triangles'], ','), j['seconds']), flush=True)
            except ValueError: bad.append(n); print('%3d/%d  %-24s FAILED: %s' % (count, len(todo), n, (line or r.stderr.strip())[-300:]), flush=True)
    sys.path.insert(0, HERE); from build_scene import write_list; write_list(out)                                          # once more, now that nothing else is writing it
    import build_sound
    for n in build_sound.names():                                                                                        # sound takes no time, so it is always fresh
        if n in build_sound.DEMOS or os.path.isfile(os.path.join(out, 'psx_%s.jxf' % n)):
            try: build_sound.build(n, out)
            except build_sound.SoundError as e: bad.append(n); print('No sound for %s: %s' % (n, e))
    size = sum(os.path.getsize(os.path.join(out, f)) for f in os.listdir(out) if f.startswith('psx_'))
    print('\nDone in %d min. The scene files take %.1f GB. Open max/psx_overworld.maxpat in Max.' % (round((time.time() - t0)/60), size/1e9)); return 1 if bad else 0

if __name__ == '__main__': sys.exit(main())
