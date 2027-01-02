"""Turns gen/ruin_*.gen into the gen~ devices of psx_ruin.maxpat. Used by build_ruin.py.

A .gen file is GenExpr with three shorthands:
  @include name     the text of gen/name.gen, here
  @rnd(x);          x = a random number from 0 to 1, from the device's own "seed": the same run every time
  state x = 1;      a value kept from sample to sample: read from a History once at the top, written back once at the end
Every other variable is set to 0 at the top, because GenExpr keeps what is first named inside { } to itself.
"""
import json, os, re
HERE = os.path.dirname(os.path.abspath(__file__)); GEN = os.path.join(HERE, '..', 'gen')
# names GenExpr keeps for itself, among the likely ones
TAKEN = set('e pi twopi halfpi invpi degtorad radtodeg ln2 ln10 phi sqrt2 samplerate vectorsize mix scale clip wrap fold step round floor ceil fract sign abs min max noise cycle phasor saw tri train '
            'rate slide interp elapsed change delta dcblock sah latch counter accum peek poke lookup nearest sample wave splat switch gate selector delay history data param buffer in out require return while for if else break continue'.split())

def expand(name, seen=()):
    with open(os.path.join(GEN, name + '.gen'), encoding='utf-8') as f: text = f.read()
    def one(m):
        if m[2] in seen: raise ValueError('%s includes itself' % m[2])
        return ''.join(m[1] + l if l.strip() else l for l in expand(m[2], (*seen, name)).splitlines(True))
    text = re.sub(r'(?<=[;}{])[ \t]*@include (\w+)\b[ \t]*(?=[^\s])', r'\n@include \1\n', text); text = re.sub(r'(?<=[;}{])[ \t]*@include (\w+)', r'\n@include \1', text)
    return re.sub(r'^([ \t]*)@include (\w+)[ \t]*\n', one, text, flags=re.M)

def code(name):
    text = expand(name); text = re.sub(r'@rnd\((\w+)\);', r'seed = (seed * 16807) % 2147483647; \1 = seed / 2147483647;', text)
    states = re.findall(r'\bstate (\w+) = ([-\d.]+);', text); body = re.sub(r'\bstate \w+ = [-\d.]+;[ \t]*', '', text)
    declared = re.compile(r'^[ \t]*((?:(?:Param|Data|Buffer)\s+\w+\([^)]*\);[ \t]*)+)(//[^\n]*)?\n', re.M)
    head = [m[0].strip() for m in declared.finditer(body)]; body = declared.sub('', body)
    notes = re.match(r'(?:\s*//[^\n]*\n)+', body); notes = notes[0] if notes else ''; body = body[len(notes):]
    bare = re.sub(r'//[^\n]*', '', body); names = {n for n, _ in states}
    used = set(re.findall(r'(?<![\w.])([A-Za-z_]\w*)\s*=(?!=)', bare)) - names - {'out1', 'out2', 'out3', 'out4'}
    objects = set(re.findall(r'(?:Param|Data|Buffer)\s+(\w+)\(', '\n'.join(head)))
    bad = (used | names | objects) & TAKEN | (used | names) & objects
    if bad: raise ValueError('%s: %s cannot be used as a name' % (name, ', '.join(sorted(bad))))
    wrap = lambda a, n: '\n'.join(' '.join(a[i:i + n]) for i in range(0, len(a), n))
    return '\n'.join([notes.strip(), *head, wrap(['History h_%s(%s);' % s for s in states], 6), '', wrap(['%s = h_%s;' % (n, n) for n, _ in states], 8),
                      wrap(['%s = 0;' % n for n in sorted(used)], 14), re.sub(r'\n{3,}', '\n\n', body).strip(), '', wrap(['h_%s = %s;' % (n, n) for n, _ in states], 8), ''])

def device(name, ins, outs):
    """A .gendsp: one codebox between its inlets and outlets."""
    boxes = [dict(id='code', maxclass='codebox', fontface=0, fontname='<Monospaced>', fontsize=12.0, numinlets=max(ins, 1), numoutlets=outs, outlettype=['']*outs, patching_rect=[20, 50, 980, 720], code=code(name))]
    boxes += [dict(id='in%d' % i, maxclass='newobj', numinlets=0, numoutlets=1, outlettype=[''], patching_rect=[20 + 110*i, 14, 40, 22], text='in %d' % (i + 1)) for i in range(max(ins, 1))]
    boxes += [dict(id='out%d' % i, maxclass='newobj', numinlets=1, numoutlets=0, patching_rect=[20 + 110*i, 790, 45, 22], text='out %d' % (i + 1)) for i in range(outs)]
    lines = [dict(patchline=dict(source=['in%d' % i, 0], destination=['code', i])) for i in range(ins)] + [dict(patchline=dict(source=['code', i], destination=['out%d' % i, 0])) for i in range(outs)]
    return dict(patcher=dict(fileversion=1, appversion=dict(major=9, minor=0, revision=0, architecture='x64', modernui=1), classnamespace='dsp.gen', rect=[80, 80, 1040, 860], boxes=[dict(box=b) for b in boxes], lines=lines))

DEVICES = dict(ruin_voice=('psx_ruinvoicedsp', 0, 4), ruin_fall=('psx_ruinfalldsp', 0, 4), ruin_street=('psx_ruinstreetdsp', 4, 2))
def write(out):
    for name, (file, ins, outs) in DEVICES.items():
        with open(os.path.join(out, file + '.gendsp'), 'w') as f: json.dump(device(name, ins, outs), f, indent=1)
if __name__ == '__main__': write(os.path.join(HERE, '..', 'max'))
