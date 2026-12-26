#!/usr/bin/env python3
"""Make the sounds in sounds/ from arithmetic alone, no recordings: python tools/make_sounds.py [name ...]

Mono, 22,050 Hz, and squeezed through the PlayStation's own 4-bit sample format (see psx_adpcm) so they sit with the picture.
Names ending in -loop repeat without a seam. sounds/generated.txt lists them, so the credits can say they are AI-generated.
Your own recordings go in the same folder and are left alone."""
import os, sys
import numpy as np
from scipy.io import wavfile
from psx_adpcm import RATE, squeeze

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'sounds'); S = {}
def sound(f): S[f.__name__.replace('_', '-')] = f; return f
T = lambda s: np.arange(int(s*RATE))/RATE
def put(x, at, y): k = int(at*RATE); m = min(len(y), len(x) - k); x[k:k + m] += y[:m]
def shaped(rng, n, curve):
    """Noise with a given spectrum. It repeats every n samples without a seam."""
    f = np.fft.rfftfreq(n, 1/RATE); z = curve(np.maximum(f, 1e-3))*np.exp(2j*np.pi*rng.random(len(f))); z[0] = 0
    x = np.fft.irfft(z, n); return x/np.abs(x).max()
hump = lambda c, w: lambda f: np.exp(-.5*(np.log2(f/c)/w)**2)                     # a band round c, w octaves wide
def modes(t, base, table, strike=.002):
    """Struck metal, glass or wood: (ratio, level, seconds to fade by 60 dB)."""
    return sum(a*np.sin(2*np.pi*base*r*t + i)*np.exp(-6.9*t/d) for i, (r, a, d) in enumerate(table) if base*r < RATE*.48)*np.minimum(1, t/strike)
def fade(x, a=.002, b=.02):
    n, m = max(1, int(a*RATE)), max(1, int(b*RATE)); x = x.copy(); x[:n] *= np.linspace(0, 1, n); x[-m:] *= np.linspace(1, 0, m); return x
def low(x, c, order=2):
    f = np.fft.rfftfreq(len(x), 1/RATE); return np.fft.irfft(np.fft.rfft(x)/np.sqrt(1 + (f/c)**(2*order)), len(x))
def cycles(n, f): return max(1, round(f*n/RATE))*RATE/n                             # nearest pitch that fits the loop exactly
def bump(rng, n, at, width):                                                      # a swell that wraps round the loop
    d = (np.arange(n)/n - at + .5) % 1 - .5; return np.exp(-.5*(d/width)**2)

# ---- beds and drones ----
@sound
def air_loop(r): n = 9*RATE; return .5*shaped(r, n, lambda f: 1/(1 + (f/130)**1.3)*(f > 25)) + .06*shaped(r, n, hump(2600, .8))
@sound
def water_loop(r):
    n = 8*RATE; x = .5*shaped(r, n, hump(420, 1.1))*(.6 + .4*bump(r, n, .3, .12) + .3*bump(r, n, .8, .09))
    for _ in range(46):                                                           # bubbles: short rising chirps
        k, t = r.integers(n), T(.06 + .07*r.random()); f = r.uniform(380, 1300); b = np.sin(2*np.pi*(f*t + f*2.2*t*t))*np.exp(-t*46)*np.minimum(1, t/.004)
        x[(k + np.arange(len(t))) % n] += b*r.uniform(.05, .22)
    return x
@sound
def fire_loop(r):
    n = 7*RATE; x = .4*shaped(r, n, lambda f: 1/(1 + (f/190)**1.6)*(f > 40))*(.8 + .2*shaped(r, n, lambda f: 1*(f < 5)))
    for _ in range(110):
        k, m = r.integers(n), int(r.uniform(.002, .012)*RATE); c = r.normal(size=m)*np.exp(-np.arange(m)/m*5)*r.pareto(2.2)*.1; x[(k + np.arange(m)) % n] += np.clip(c, -.45, .45)
    return x
def pad(r, seconds, notes, bright, sway=.35, spread=.004):
    n = int(seconds*RATE); t = np.arange(n)/RATE; x = 0
    for f, a in notes:
        for h in range(1, 9):
            if f*h > 5000: break
            for side in (-1, 1): x = x + a*bright**(h - 1)/h**.4*np.sin(2*np.pi*cycles(n, f*h*(1 + side*spread*r.random()))*t + 6.3*r.random())*(1 - sway + sway*np.sin(2*np.pi*r.integers(1, 4)*t/seconds + 6.3*r.random()))
    return x
@sound
def drone_low_loop(r): n = 14*RATE; return pad(r, 14, ((55, 1), (82.5, .45), (110, .25), (27.5, .5)), .42) + .35*shaped(r, n, hump(70, .5))
@sound
def drone_glass_loop(r): return pad(r, 13, ((440, .6), (659.3, .5), (987.8, .35), (1108.7, .22), (1661.2, .14)), .12, .85, .003)
@sound
def drone_choir_loop(r):                                                          # voiced buzz through the resonances of an open mouth
    n = 12*RATE; t = np.arange(n)/RATE; x = 0
    for f, a in ((110, 1), (164.8, .7), (220, .6), (246.9, .35)):
        for v in range(3):
            g = f*(1 + r.uniform(-.006, .006))
            for h in range(1, 22):
                y = g*h; form = np.exp(-((y - 480)/160)**2) + .55*np.exp(-((y - 900)/200)**2) + .16*np.exp(-((y - 2500)/400)**2) + .02
                if y < 4200: x = x + a*form*np.sin(2*np.pi*cycles(n, y)*t + 6.3*r.random())/h**.25
    return x*(.75 + .25*np.sin(2*np.pi*t/12)) + 5*shaped(r, n, hump(2300, .5))
@sound
def wisp_loop(r):
    n = 9*RATE; t = np.arange(n)/RATE; w = 2*np.pi*t/9
    f = 520 + 60*np.sin(w*2 + 1) + 35*np.sin(w*5) + 14*np.sin(w*41); f *= round(f.mean()*9)/9/f.mean(); p = 2*np.pi*np.cumsum(f)/RATE
    return (np.sin(p) + .3*np.sin(2*p + .5) + .12*np.sin(3*p))*(.6 + .4*np.sin(w*3)) + .3*shaped(r, n, hump(1500, .4))
@sound
def tavern_loop(r):                                                               # talk through a wall: syllables without words
    n = 11*RATE; x = np.zeros(n)
    for v in range(6):
        base = r.uniform(95, 210); k = r.integers(n)
        for _ in range(26):
            m = int(r.uniform(.09, .26)*RATE); t = np.arange(m)/RATE; g = base*(1 + r.uniform(-.12, .16)); u = np.sin(np.pi*np.arange(m)/m)**.8; F = r.uniform(300, 720)
            s = sum(np.exp(-((g*h - F)/170)**2)*np.sin(2*np.pi*g*h*t*(1 - .08*t) + h) for h in range(1, 8))*u; x[(k + np.arange(m)) % n] += s*r.uniform(.2, .5)
            k += int(m*r.uniform(.9, 1.7)) + (r.random() < .16)*int(r.uniform(.5, 1.5)*RATE)
    for _ in range(5): k = r.integers(n); t = T(.5); x[(k + np.arange(len(t))) % n] += .22*modes(t, r.uniform(1500, 2400), ((1, 1, .3), (2.7, .5, .2)))
    return low(np.tile(x, 3), 900)[n:2*n]
@sound
def engine_loop(r):
    n = 2*RATE; t = np.arange(n)/RATE; f = cycles(n, 42); x = sum(np.sin(2*np.pi*f*h*t + r.random()*6)/h**.8*(1.5 if h in (2, 4, 6) else .7) for h in range(1, 30))
    return np.tanh(x*.5) + .25*shaped(r, n, hump(600, 1.2))
@sound
def siren_loop(r):
    n = int(1.9*RATE); t = np.arange(n)/RATE; f = np.where(t < .95, 622.3, 466.2); f = low(np.tile(f, 3), 30, 1)[n:2*n]; f *= round(f.mean()*1.9)/1.9/f.mean(); p = 2*np.pi*np.cumsum(f)/RATE
    return np.tanh(1.6*(np.sin(p) + .5*np.sin(2*p) + .4*np.sin(3*p)))
@sound
def sail_loop(r):                                                                 # one turn of a windmill, four cloths and a complaint
    n = 6*RATE; x = np.zeros(n)
    for q in range(4): x += .5*shaped(r, n, hump(330, .9))*bump(r, n, .12 + q/4, .035)
    k = int(.53*n); c = creak(r, 1.1, 210); x[(k + np.arange(len(c))) % n] += .3*c
    return x

# ---- single sounds ----
def drip(r, f, s=.5):
    t = T(s); x = np.sin(2*np.pi*(f*t + 900*t*np.minimum(t, .03)))*np.exp(-t*38)*np.minimum(1, t/.0015); tick = r.normal(size=len(t))*np.exp(-t*900)*.2
    e = int(.055*RATE); y = x + tick; y[e:] += .35*(np.sin(2*np.pi*f*1.31*t)*np.exp(-t*50))[:-e]; return y
for i, f in enumerate((760, 1040, 1390)): S['drip-%d' % (i + 1)] = lambda r, f=f: drip(r, f)
BELL = ((.5, .5, 1.), (1, .8, .72), (1.19, .55, .55), (1.5, .3, .5), (2, .65, .42), (2.51, .28, .27), (2.66, .2, .25), (3.01, .25, .2), (4.1, .2, .13), (5.4, .13, .08), (6.8, .08, .05))
def bell(r, base, s, hum=1.):
    t = T(s); tab = [(k*q, a*(hum if k <= .5 else 1), d*s*.95) for k, a, d in BELL for q in (1, 1.0021)]
    return modes(t, base, tab, .004) + .12*low(r.normal(size=len(t)), 1800)*np.exp(-t*60)
@sound
def bell_great(r): return fade(bell(r, 98, 11, 1.8), .001, 1.5)
@sound
def bell_church(r): return fade(bell(r, 233, 6), .001, .8)
@sound
def bell_small(r): t = T(3.2); return fade(modes(t, 1180, ((1, 1, 3), (1.006, .6, 2.6), (2.71, .5, 1.4), (5.1, .3, .6), (8.2, .15, .3))), .001, .4)
@sound
def bowl(r): t = T(9); return fade(modes(t, 174.6, ((1, 1, 9), (1.004, .8, 8.6), (2.83, .5, 5), (2.836, .4, 5), (5.4, .2, 2.4), (8.7, .1, 1.1)), .05), .02, 1.5)
@sound
def music_box(r): t = T(1.9); return fade(modes(t, 1046.5, ((1, 1, 1.7), (2.003, .22, .9), (6.27, .3, .22), (11.1, .1, .07))) + .05*r.normal(size=len(t))*np.exp(-t*400), .001, .2)
@sound
def chime(r):                                                                     # an announcement is coming. There is no announcement
    x = np.zeros(int(4.2*RATE))
    for at, f in ((0, 659.3), (.62, 523.3)): t = T(4.2 - at); x[-len(t):] += modes(t, f, ((1, 1, 2.8), (2, .3, 1.6), (3.01, .14, .9), (4.2, .05, .4)), .006)
    return fade(np.tanh(low(x, 3000)*1.3), .001, .4)
@sound
def tick(r): t = T(.09); return modes(t, 1900, ((1, 1, .03), (1.7, .7, .02), (.31, .5, .06))) + .3*r.normal(size=len(t))*np.exp(-t*900)
@sound
def tock(r): t = T(.11); return modes(t, 1430, ((1, 1, .035), (1.6, .6, .02), (.33, .6, .07))) + .3*r.normal(size=len(t))*np.exp(-t*900)
@sound
def neon(r):                                                                      # a tube trying to start
    t = T(1.1); x = np.zeros(len(t))
    for at in (0, .07, .31, .36, .4, .83): put(x, at, modes(T(.3), 2900, ((1, .6, .08), (1.43, .4, .05), (.62, .3, .09)))); u = T(.05); put(x, at, .35*np.sign(np.sin(2*np.pi*100*u))*(1 - u/.05))
    return low(x, 6000)
@sound
def knock(r):
    x = np.zeros(int(1.5*RATE))
    for at, a in ((0, .8), (.34, 1), (.71, .7)): t = T(.7); put(x, at, a*(modes(t, 96, ((1, 1, .16), (1.9, .6, .1), (3.3, .3, .05))) + .4*low(r.normal(size=len(t)), 700)*np.exp(-t*70)))
    return x
@sound
def door_far(r): t = T(2.6); return fade(low(modes(t, 58, ((1, 1, .7), (1.62, .6, .5), (2.4, .4, .3))) + 2.5*r.normal(size=len(t))*np.exp(-t*22), 420), .001, .5)
def creak(r, s, f):
    t = T(s); w = f*(1 + .35*np.sin(np.pi*t/s) + .06*low(r.normal(size=len(t)), 9)*30); p = np.cumsum(w)/RATE; x = np.zeros(len(t)); hits = np.nonzero(np.diff(np.floor(p/3)) > 0)[0]
    g = modes(T(.05), 640, ((1, 1, .03), (1.8, .7, .02), (3.1, .4, .012)), .0005)
    for k in hits: m = min(len(g), len(x) - k); x[k:k + m] += g[:m]*r.uniform(.4, 1)
    return x*np.sin(np.pi*t/s)**.7
@sound
def creak_1(r): return creak(r, 1.3, 190)
@sound
def creak_2(r): return creak(r, .8, 260)
def anvil(r, f): t = T(1.6); return fade(modes(t, f, ((1, 1, 1.1), (1.53, .7, .9), (2.74, .6, .5), (4.3, .35, .3), (.21, .5, .06))) + .4*r.normal(size=len(t))*np.exp(-t*500), .0005, .3)
S['anvil-1'] = lambda r: anvil(r, 1650); S['anvil-2'] = lambda r: anvil(r, 1790)
@sound
def mammoth(r):
    s = 3.6; t = T(s); f = 52 + 26*np.sin(np.pi*np.minimum(1, t/2.6))**2 - 8*(t/s)**2; p = 2*np.pi*np.cumsum(f*(1 + .012*np.sin(2*np.pi*23*t)))/RATE
    x = sum(np.sin(h*p + h)*(np.exp(-((h*f - 210)/120)**2) + .35*np.exp(-((h*f - 640)/220)**2) + .05) for h in range(1, 22)); return fade(np.tanh(x)*np.sin(np.pi*t/s)**.6 + .1*low(r.normal(size=len(t)), 700)*np.sin(np.pi*t/s), .1, .5)
@sound
def sigh(r): t = T(3.4); e = np.sin(np.pi*(t/3.4)**.7)**2; return fade(e*(shaped(r, len(t), hump(620, .5)) + .4*shaped(r, len(t), hump(1500, .35))), .05, .3)
@sound
def shimmer(r):                                                                   # something passes: a struck glass, backwards
    t = T(4); return fade((modes(t, 698.5, ((1, 1, 4), (1.505, .7, 3.4), (2.25, .5, 3), (3.38, .3, 2.2), (4.5, .2, 1.5)))*np.minimum(1, t/.01))[::-1]*np.exp(-np.maximum(t - 3.9, 0)*60), .3, .05)
@sound
def dog_far(r):
    x = np.zeros(int(1.6*RATE))
    for at in (0, .38, 1.02): t = T(.17); f = 430 + 240*np.sin(np.pi*t/.17); p = 2*np.pi*np.cumsum(f)/RATE; k = int(at*RATE); x[k:k + len(t)] += np.tanh(1.5*(np.sin(p) + .6*np.sin(2*p) + .4*np.sin(3*p)))*np.sin(np.pi*t/.17)
    return low(x, 1100)

# ---- footsteps: heel, then toe ----
def step(r, kind):
    t = T(.34); n = r.normal(size=len(t)); x = np.zeros(len(t))
    for at, a in ((0, 1), (r.uniform(.055, .085), .55)):
        k = int(at*RATE); u = t[:len(t) - k]; w = n[:len(u)]*a
        x[k:] += {'stone': lambda: low(w, 2600)*np.exp(-u*85) + .5*a*modes(u, r.uniform(150, 185), ((1, 1, .05), (3.1, .4, .02))),
                  'wood': lambda: .4*low(w, 1500)*np.exp(-u*80) + a*modes(u, r.uniform(118, 140), ((1, 1, .13), (2.3, .6, .08), (4.1, .3, .04))),
                  'carpet': lambda: 1.4*low(w, 420)*np.exp(-u*45),
                  'snow': lambda: 0*u, 'grass': lambda: 0*u, 'road': lambda: 1.1*low(w, 1700)*np.exp(-u*95) + .25*low(w, 5000)*np.exp(-u*200)}[kind]()
    if kind in ('snow', 'grass'):
        e = np.sin(np.pi*np.minimum(t/.3, 1))**1.5; g = np.repeat(r.random(len(t)//90 + 1)**(3 if kind == 'snow' else 1.5), 90)[:len(t)]
        x = e*g*(shaped(r, len(t), hump(1500 if kind == 'snow' else 3000, .8)) + (.6*shaped(r, len(t), hump(300, .8)) if kind == 'snow' else 0))
    return fade(x, .0008, .05)
STEPS = ('stone', 'wood', 'carpet', 'snow', 'grass', 'road')
for k in STEPS:
    for i in range(4): S['step-%s-%d' % (k, i + 1)] = lambda r, k=k: step(r, k)

def main():
    os.makedirs(OUT, exist_ok=True); size = 0
    for name in sys.argv[1:] or S:
        if name not in S: sys.exit('No recipe for "%s". There are: %s' % (name, ' '.join(S)))
        x = np.asarray(S[name](np.random.default_rng([ord(c) for c in name])), float); x -= x.mean() if name.endswith('-loop') else 0; x = x/np.abs(x).max()*.89
        y = squeeze(x, name.endswith('-loop')); wavfile.write(os.path.join(OUT, name + '.wav'), RATE, y); size += y.nbytes
    with open(os.path.join(OUT, 'generated.txt'), 'w') as f: f.write('\n'.join(sorted(S)) + '\n')
    print('%d sounds, %.1f MB' % (len(sys.argv[1:] or S), size/1e6))
if __name__ == '__main__': main()
