"""Turns gen/ruin_*.gen into the gen~ devices of psx_ruin.maxpat. Used by build_ruin.py.

A .gen file is GenExpr with three shorthands:
  @include name     the text of gen/name.gen, here
  @rnd(x);          x = a random number from 0 to 1, from the device's own "seed": the same run every time
  state x = 1;      a value kept from sample to sample: read from a History once at the top, written back once at the end
Every other variable is set to 0 at the top, because GenExpr keeps what is first named inside { } to itself.
And every peek() gets a line of its own, "got1 = peek(...);", before the line that uses it: gen~ refuses one inside a condition or
another call ("variable tmp_peek_1234 is not defined"). Write them where they read best; flatten() moves them.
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

def closing(s, i):
    """Where the bracket at s[i] ends."""
    pair = {'(': ')', '{': '}'}; a, b, n = s[i], pair[s[i]], 0
    while i < len(s):
        if s.startswith('//', i): i = s.index('\n', i)
        elif s[i] == a: n += 1
        elif s[i] == b:
            n -= 1
            if not n: return i
        i += 1
    raise ValueError('a bracket is never closed')
def lift(s):
    """Take the peeks out of an expression, innermost first. Returns the lines to put before it, and what is left."""
    out = []
    while True:
        k = s.rfind('peek(')                               # the last one has no other inside it, or after it
        if k < 0: return ''.join(out), s
        j = closing(s, k + 4); out.append('got%d = %s; ' % (len(out) + 1, s[k:j + 1])); s = s[:k] + 'got%d' % len(out) + s[j + 1:]
def flatten(s):
    out = []; i = 0; gap = re.compile(r'(?:\s|//[^\n]*)*')
    def space():
        nonlocal i
        m = gap.match(s, i); i = m.end(); return m[0]
    def body():
        nonlocal i
        t = space()
        if s[i] != '{': raise ValueError('needs { }: ' + s[i:i + 60])
        j = closing(s, i); inside = flatten(s[i + 1:j]); i = j + 1; return t + '{' + inside + '}'
    def choice():                                          # if, and everything that hangs on it
        nonlocal i
        i += 2; t = space(); j = closing(s, i); before, test = lift(s[i:j + 1]); i = j + 1; text = 'if' + t + test + body(); back = i; t = space()
        if re.match(r'else\b', s[i:]):
            i += 4; u = space()
            if re.match(r'if\b', s[i:]):
                b, rest = choice(); text += t + ('else { ' + b + rest + ' }' if b else 'else' + u + rest)
            else: text += t + 'else' + u + body()
        else: i = back
        return before, text
    while True:
        out.append(space())
        if i >= len(s): return ''.join(out)
        if re.match(r'if\b', s[i:]): out += choice()
        elif re.match(r'for\b', s[i:]):
            j = closing(s, s.index('(', i)); head = s[i:j + 1]; i = j + 1
            if 'peek(' in head: raise ValueError('peek in the head of a loop: ' + head)
            out.append(head); out.append(body())
        else:
            j = s.index(';', i); line = s[i:j + 1]; i = j + 1
            plain = re.fullmatch(r'\w+ = peek\(.*\);', line, re.S) and line.count('peek(') == 1 and closing(line, line.index('(')) == len(line) - 2
            out += [line] if plain else lift(line)

def code(name):
    text = expand(name); text = re.sub(r'@rnd\((\w+)\);', r'seed = (seed * 16807) % 2147483647; \1 = seed / 2147483647;', text)
    states = re.findall(r'\bstate (\w+) = ([-\d.]+);', text); body = re.sub(r'\bstate \w+ = [-\d.]+;[ \t]*', '', text)
    declared = re.compile(r'^[ \t]*((?:(?:Param|Data|Buffer)\s+\w+\([^)]*\);[ \t]*)+)(//[^\n]*)?\n', re.M)
    head = [m[0].strip() for m in declared.finditer(body)]; body = declared.sub('', body)
    notes = re.match(r'(?:\s*//[^\n]*\n)+', body); notes = notes[0] if notes else ''; body = flatten(body[len(notes):])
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

DEVICES = dict(ruin_voice=('psx_ruinvoicedsp', 0, 4), ruin_fall=('psx_ruinfalldsp', 0, 4), ruin_street=('psx_ruinstreetdsp', 4, 2), ruin_hulk=('psx_hulkdsp', 0, 4))
def write(out):
    for name, (file, ins, outs) in DEVICES.items():
        with open(os.path.join(out, file + '.gendsp'), 'w') as f: json.dump(device(name, ins, outs), f, indent=1)
if __name__ == '__main__': write(os.path.join(HERE, '..', 'max'))
