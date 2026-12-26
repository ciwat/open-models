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

# ---- weather, water and places ----
@sound
def rain_loop(r):
    n = 8*RATE; x = .3*shaped(r, n, hump(3200, 1.2)) + .15*shaped(r, n, hump(500, 1))
    for _ in range(420): k = r.integers(n); t = T(.012); x[(k + np.arange(len(t))) % n] += r.uniform(.03, .3)*np.sin(2*np.pi*r.uniform(900, 3400)*t)*np.exp(-t*420)
    return x
@sound
def sea_loop(r):
    n = 15*RATE; swell = sum(a*(bump(r, n, p, .07) + .8*bump(r, n, p + .1, .12)) for p, a in ((.12, 1), (.45, .75), (.78, .9)))
    return .16*shaped(r, n, hump(240, 1.2)) + shaped(r, n, hump(700, 1.3))*swell + .5*shaped(r, n, hump(2600, .8))*swell**2
@sound
def cricket_loop(r):
    n = 6*RATE; t = np.arange(n)/RATE; x = 0
    for f, rate, at in ((4300, 2, 0), (4650, 3, .3), (3950, 1.5, .6)): x = x + np.sin(2*np.pi*cycles(n, f)*t)*np.clip(np.sin(2*np.pi*31*t), 0, 1)*((t*rate + at) % 1 < .34)
    return x + .05*shaped(r, n, hump(3000, 1))
@sound
def motorway_loop(r):
    n = 12*RATE; x = .3*shaped(r, n, hump(150, 1))
    for _ in range(5): x = x + shaped(r, n, hump(r.uniform(260, 620), .8))*bump(r, n, r.random(), r.uniform(.04, .09))*r.uniform(.3, .8)
    return x
@sound
def static_loop(r):
    n = 7*RATE; t = np.arange(n)/RATE; x = .5*shaped(r, n, hump(2600, 1.1))*(.7 + .3*np.sin(2*np.pi*3*t/7)); w = np.sin(2*np.pi*(cycles(n, 1240)*t + 3*np.sin(2*np.pi*2*t/7)))
    return x + .12*w*bump(r, n, .3, .08) + .2*np.sin(2*np.pi*cycles(n, 60)*t)
@sound
def thunder(r): t = T(6); return fade(low(r.normal(size=len(t)), 130, 1)*(np.exp(-t*.9) + .7*np.exp(-((t - 1.6)/.5)**2) + .4*np.exp(-((t - 3.1)/.7)**2))*np.minimum(1, t/.05), .02, 1)
@sound
def splash(r): t = T(1.2); x = shaped(r, len(t), hump(1100, 1.2))*np.exp(-t*7)*np.minimum(1, t/.01); put(x, .12, .5*drip(r, 520)); put(x, .31, .3*drip(r, 760)); return fade(x, .001, .2)
def bubble(r, f):
    x = np.zeros(int(1.1*RATE))
    for _ in range(9): t = T(.09); g = f*r.uniform(.7, 1.5); put(x, r.uniform(0, .95), r.uniform(.3, 1)*np.sin(2*np.pi*(g*t + g*3*t*t))*np.exp(-t*40)*np.minimum(1, t/.005))
    return x
S['bubble-1'] = lambda r: bubble(r, 420); S['bubble-2'] = lambda r: bubble(r, 640)
@sound
def train_far(r):
    t = T(9); e = np.sin(np.pi*t/9)**2; x = low(shaped(r, len(t), hump(120, 1)), 500)*e; horn = sum(np.sin(2*np.pi*f*t + f) + .4*np.sin(4*np.pi*f*t) for f in (311, 370, 466))*np.exp(-((t - 3.2)/.75)**4)*.1
    for k in range(26): put(x, 1 + k*.27 + (k % 2)*.09, .25*e[int((1 + k*.27)*RATE)]*low(r.normal(size=700), 500)*np.exp(-np.arange(700)/160))
    return fade(low(x + horn, 1500), .3, .8)

# ---- the living ----
@sound
def heart(r): x = np.zeros(int(.7*RATE)); t = T(.22); put(x, 0, np.sin(2*np.pi*(62*t - 40*t*t))*np.exp(-t*24)*np.minimum(1, t/.006)); put(x, .27, .7*np.sin(2*np.pi*(78*t - 50*t*t))*np.exp(-t*30)*np.minimum(1, t/.006)); return x
@sound
def breath_loop(r):
    n = 8*RATE; return shaped(r, n, hump(900, .6))*bump(r, n, .22, .085) + 1.1*shaped(r, n, hump(480, .6))*bump(r, n, .58, .11) + .04*shaped(r, n, hump(200, 1))
def caw(r, f, m):
    x = np.zeros(int(1.5*RATE))
    for k in range(m): t = T(.27); g = f*(1 + .12*np.sin(np.pi*t/.27)); p = 2*np.pi*np.cumsum(g)/RATE; y = sum(np.sin(h*p)*np.exp(-((h*f - 1500)/700)**2) for h in range(1, 9))*(1 + .6*np.sign(np.sin(2*np.pi*72*t))); put(x, .42*k, low(y, 3500)*np.sin(np.pi*t/.27)**.6)
    return x
S['crow-1'] = lambda r: caw(r, 520, 3); S['crow-2'] = lambda r: caw(r, 470, 2)
def cry(r, f, m):
    x = np.zeros(int(1.9*RATE))
    for k in range(m): t = T(.42); g = f*(1.25 - .5*(t/.42)**.7 + .25*np.exp(-t*30)); p = 2*np.pi*np.cumsum(g)/RATE; put(x, .47*k, (np.sin(p) + .5*np.sin(2*p) + .25*np.sin(3*p))*np.sin(np.pi*(t/.42)**.6)**.8*(1 - .16*k))
    return x
S['gull-1'] = lambda r: cry(r, 1250, 3); S['gull-2'] = lambda r: cry(r, 1420, 2)
@sound
def owl(r):
    x = np.zeros(int(2.4*RATE))
    for at, d in ((0, .35), (.75, .16), (1.0, .16), (1.3, .7)): t = T(d); put(x, at, np.sin(2*np.pi*(392*t - 26*t*t/d) + .3*np.sin(2*np.pi*13*t))*np.sin(np.pi*t/d)**.6)
    return x
@sound
def frog(r):
    x = np.zeros(int(.9*RATE))
    for k in range(9): t = T(.045); put(x, .06*k, (np.sin(2*np.pi*610*t) + .6*np.sin(2*np.pi*1240*t))*np.exp(-t*80)*(1 - .05*k))
    return x
@sound
def whale(r):
    t = T(6.5); f = 170 + 120*np.sin(np.pi*(t/6.5)**.6)**2 + 40*np.sin(2*np.pi*.55*t) + 5*np.sin(2*np.pi*5.5*t); p = 2*np.pi*np.cumsum(f)/RATE; return fade((np.sin(p) + .35*np.sin(2*p) + .12*np.sin(3*p))*np.sin(np.pi*t/6.5)**1.3, .2, .8)

# ---- instruments, machines, objects ----
@sound
def felt(r): t = T(4.2); return fade(low(modes(t, 261.6, ((1, 1, 3.6), (2.002, .42, 2.4), (3.008, .22, 1.6), (4.02, .1, 1), (5.05, .05, .6)), .006) + .25*low(r.normal(size=len(t)), 500)*np.exp(-t*55), 2200), .002, .6)
@sound
def pluck(r): t = T(3.4); return fade(sum(np.sin(2*np.pi*110*h*t*(1 + .0002*h*h))*np.exp(-t*(1 + .75*h))/h**.9*np.sin(h*.6) for h in range(1, 22)), .001, .4)
@sound
def organ_loop(r): return pad(r, 10, ((130.8, .9), (261.6, .6), (392.4, .3), (523.3, .28), (784.9, .1)), .28, .08, .0015)
@sound
def beep(r): t = T(.16); return fade(np.sin(2*np.pi*988*t) + .15*np.sin(4*np.pi*988*t), .004, .012)
@sound
def quindar(r): x = np.zeros(int(1.5*RATE)); t = T(.25); put(x, 0, fade(np.sin(2*np.pi*2525*t), .003, .01)); n = T(.9); put(x, .27, .16*shaped(r, len(n), hump(1700, .5))*(np.sin(2*np.pi*3.1*n) > -.4)); u = T(.25); put(x, 1.2, fade(np.sin(2*np.pi*2475*u), .003, .01)); return x
@sound
def morse(r):                                                                     # C Q D: the old call for help
    x = np.zeros(int(3.4*RATE)); at = 0; u = .075
    for c in '-.-. --.- -..':
        d = {'-': 3*u, '.': u}.get(c, 0)
        if d: put(x, at, fade(np.sin(2*np.pi*640*T(d)), .004, .006)); at += d + u
        else: at += 2*u
    return x + .012*r.normal(size=len(x))
@sound
def geiger(r):
    x = np.zeros(int(1.6*RATE))
    for at in np.cumsum(r.exponential(.09, 17)): t = T(.006); put(x, min(at, 1.55), r.uniform(.5, 1)*np.sin(2*np.pi*2700*t)*np.exp(-t*900))
    return x
@sound
def sewing_loop(r):
    n = 3*RATE; x = np.zeros(n)
    for k in range(27): t = T(.06); q = int((k + .05*(k % 2))*n/27); y = modes(t, 420, ((1, 1, .03), (2.6, .7, .02), (5.7, .4, .012))) + .4*r.normal(size=len(t))*np.exp(-t*260); x[(q + np.arange(len(t))) % n] += y*(1 if k % 2 else .6)
    return x + .06*shaped(r, n, hump(240, .8))
def key(r, f): t = T(.16); return modes(t, f, ((1, 1, .035), (1.83, .7, .025), (3.4, .4, .012), (.2, .7, .07))) + .5*r.normal(size=len(t))*np.exp(-t*320)
for i, f in enumerate((1150, 1290, 1010)): S['type-%d' % (i + 1)] = lambda r, f=f: key(r, f)
@sound
def type_bell(r): t = T(1.5); return fade(modes(t, 2350, ((1, 1, 1.4), (2.76, .4, .6), (5.4, .2, .25))), .001, .3)
@sound
def wheel_loop(r):
    n = 4*RATE; x = .3*shaped(r, n, hump(300, .8))*(.7 + .3*bump(r, n, .5, .2))
    for k in range(4): t = T(.12); q = int(k*n/4); x[(q + np.arange(len(t))) % n] += .5*modes(t, 230, ((1, 1, .08), (2.4, .5, .05)))
    c = creak(r, .5, 330); q = int(.62*n); x[(q + np.arange(len(c))) % n] += .25*c; return x
def groan(r, s, f):
    t = T(s); g = f*(1 + .3*np.sin(np.pi*t/s) + .5*low(r.normal(size=len(t)), 2.5)*20); p = 2*np.pi*np.cumsum(g)/RATE; e = np.sin(np.pi*t/s)**.8*(.6 + .4*np.sin(2*np.pi*low(r.normal(size=len(t)), 3)*40))
    return fade(np.tanh(sum(a*np.sin(k*p + k) for k, a in ((1, 1), (2.31, .7), (3.87, .5), (6.2, .25))))*e, .1, .4)
S['groan-1'] = lambda r: groan(r, 4.6, 61); S['groan-2'] = lambda r: groan(r, 3.4, 97)
@sound
def grind(r): t = T(3); g = np.repeat(r.random(len(t)//160 + 1)**2, 160)[:len(t)]; return fade(low(shaped(r, len(t), hump(210, 1))*(.5 + g), 1400)*np.sin(np.pi*t/3)**.5, .1, .4)
def clink(r, f): t = T(.9); return fade(modes(t, f, ((1, 1, .7), (2.32, .6, .4), (4.25, .35, .2), (6.6, .15, .1))) + .1*r.normal(size=len(t))*np.exp(-t*900), .0005, .2)
S['clink-1'] = lambda r: clink(r, 1870); S['clink-2'] = lambda r: clink(r, 2260)
@sound
def coin(r):                                                                      # spins, and settles
    x = np.zeros(int(2.4*RATE)); at = 0; d = .16
    while at < 2 and d > .012: put(x, at, (.35 + .65*d/.16)*modes(T(.35), 3300, ((1, 1, .3), (1.52, .6, .22), (2.41, .4, .12)))); at += d; d *= .86
    return fade(x, .001, .1)
def flap(r, s): t = T(s); return fade(sum(a*shaped(r, len(t), hump(c, 1))*np.exp(-((t - at)/w)**2) for at, w, a, c in ((.1*s, .035, 1, 700), (.34*s, .05, .7, 480), (.62*s, .06, .5, 600))), .01, .05)
S['flap-1'] = lambda r: flap(r, .9); S['flap-2'] = lambda r: flap(r, 1.3)
@sound
def phone_far(r):
    t = T(4); on = ((t % 2) < .85)*1.; return fade(low((np.sin(2*np.pi*1420*t) + .7*np.sin(2*np.pi*1810*t))*(np.sin(2*np.pi*20*t) > 0)*low(on, 40), 1700), .01, .2)
@sound
def steam(r): t = T(2.6); return fade(shaped(r, len(t), hump(3400, .9))*np.minimum(1, t/.08)*np.exp(-t*1.4), .01, .4)
@sound
def ball(r):                                                                      # someone left a ball bouncing, somewhere in the building
    x = np.zeros(int(3*RATE)); at = 0; d = .62; a = 1
    while d > .07 and at < 2.6: put(x, at, a*(modes(T(.25), 105, ((1, 1, .14), (2.2, .5, .08), (4.8, .3, .04))))); at += d; d *= .8; a *= .82
    return x
@sound
def fold(r):                                                                      # a small machine deciding
    x = np.zeros(int(1.3*RATE))
    for k in range(8): put(x, k*.13 + r.uniform(0, .03), .8*fade(np.sin(2*np.pi*r.choice((523, 587, 698, 784, 880, 1047))*T(.07)), .004, .03))
    return x

# ---- footsteps: heel, then toe ----
def step(r, kind):
    t = T(.34); n = r.normal(size=len(t)); x = np.zeros(len(t))
    for at, a in ((0, 1), (r.uniform(.055, .085), .55)):
        k = int(at*RATE); u = t[:len(t) - k]; w = n[:len(u)]*a
        x[k:] += {'stone': lambda: low(w, 2600)*np.exp(-u*85) + .5*a*modes(u, r.uniform(150, 185), ((1, 1, .05), (3.1, .4, .02))),
                  'wood': lambda: .4*low(w, 1500)*np.exp(-u*80) + a*modes(u, r.uniform(118, 140), ((1, 1, .13), (2.3, .6, .08), (4.1, .3, .04))),
                  'carpet': lambda: 1.4*low(w, 420)*np.exp(-u*45),
                  'metal': lambda: .35*low(w, 3000)*np.exp(-u*120) + a*modes(u, r.uniform(310, 350), ((1, 1, .2), (1.61, .7, .15), (2.93, .5, .09), (5.1, .25, .05))),
                  'water': lambda: .8*low(w, 1300)*np.exp(-u*24)*np.minimum(1, u/.02) + .3*a*drip(r, r.uniform(420, 700), .34)[:len(u)],
                  'snow': lambda: 0*u, 'grass': lambda: 0*u, 'sand': lambda: 0*u, 'road': lambda: 1.1*low(w, 1700)*np.exp(-u*95) + .25*low(w, 5000)*np.exp(-u*200)}[kind]()
    if kind == 'sand': x = np.sin(np.pi*np.minimum(t/.26, 1))**1.2*(shaped(r, len(t), hump(1900, .9)) + .5*shaped(r, len(t), hump(260, .7)))
    if kind in ('snow', 'grass'):
        e = np.sin(np.pi*np.minimum(t/.3, 1))**1.5; g = np.repeat(r.random(len(t)//90 + 1)**(3 if kind == 'snow' else 1.5), 90)[:len(t)]
        x = e*g*(shaped(r, len(t), hump(1500 if kind == 'snow' else 3000, .8)) + (.6*shaped(r, len(t), hump(300, .8)) if kind == 'snow' else 0))
    return fade(x, .0008, .05)
STEPS = ('stone', 'wood', 'carpet', 'snow', 'grass', 'road', 'metal', 'water', 'sand')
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
