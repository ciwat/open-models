"""The PlayStation's sample format, there and back: blocks of 28 samples, 4 bits each, with one of five predictors.
What comes out is ordinary 16-bit sound with the grain that leaves behind."""
import numpy as np

RATE = 22050
FILTERS = np.array(((0, 0), (60, 0), (115, -52), (98, -55), (122, -60)))/64

def squeeze(x, loop=False):
    """x: -1..1. Returns int16, the same length."""
    n = len(x); y = np.clip(np.round(np.asarray(x, float)*32767), -32768, 32767); pad = -n % 28
    B = np.concatenate([y, y[:pad] if loop else np.zeros(pad)]).reshape(-1, 28)
    flat = B.ravel(); h1 = np.concatenate([[0], flat[:-1]]).reshape(B.shape); h2 = np.concatenate([[0, 0], flat[:-2]]).reshape(B.shape)
    need = np.stack([np.abs(B - a*h1 - b*h2).max(1) for a, b in FILTERS]); pick = need.argmin(0)      # the predictor that leaves least to store
    steps = np.maximum(1, 2.**np.ceil(np.log2(np.maximum(need.min(0), 1)/7.0))); out = []; p1 = p2 = 0.
    for row, f, q in zip(B.tolist(), pick.tolist(), steps.tolist()):
        a, b = FILTERS[f]; a, b = float(a), float(b)
        for v in row:
            g = a*p1 + b*p2; s = round((v - g)/q); s = -8 if s < -8 else 7 if s > 7 else s
            w = g + s*q; w = -32768. if w < -32768 else 32767. if w > 32767 else w; p2, p1 = p1, w; out.append(w)
    return np.array(out[:n]).round().astype('<i2')
