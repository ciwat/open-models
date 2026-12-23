// Shape error, color difference and thumbnails, in plain JS (no GPU needed).
import sharp from 'sharp';
import { instances } from './reduce.mjs';

const lin2srgb = (c) => (c <= 0.0031308 ? c * 12.92 : 1.055 * c ** (1 / 2.4) - 0.055);

/** World-space triangle soup with per-corner UV/color and per-face material. */
export async function soup(doc) {
  const tris = [], images = new Map();
  for (const { prim, m } of instances(doc)) {
    if (prim.getMode() !== 4) continue;
    const P = prim.getAttribute('POSITION'), I = prim.getIndices(), C = prim.getAttribute('COLOR_0');
    const mat = prim.getMaterial();
    const info = mat?.getBaseColorTextureInfo(), tex = mat?.getBaseColorTexture();
    const UV = prim.getAttribute(`TEXCOORD_${info?.getTexCoord() || 0}`);
    const xf = info?.getExtension('KHR_texture_transform');
    let img = null;
    if (tex?.getImage() && UV) {
      if (!images.has(tex)) {
        // Two steps: resizing with alpha present would blacken transparent texels.
        const full = await sharp(tex.getImage()).removeAlpha().toColourspace('srgb').raw().toBuffer({ resolveWithObject: true }).catch(() => null);
        images.set(tex, full && await sharp(full.data, { raw: full.info }).resize(512, 512, { fit: 'inside', withoutEnlargement: true })
          .raw().toBuffer({ resolveWithObject: true }));
      }
      img = images.get(tex);
    }
    const factor = mat?.getBaseColorFactor() || [0.8, 0.8, 0.8, 1];
    const n = I ? I.getCount() : P.getCount();
    for (let t = 0; t < n; t += 3) {
      const v = [], uv = [], col = [0, 0, 0];
      for (let k = 0; k < 3; k++) {
        const i = I ? I.getScalar(t + k) : t + k;
        const p = P.getElement(i, []);
        for (let a = 0; a < 3; a++) v.push(m[a] * p[0] + m[4 + a] * p[1] + m[8 + a] * p[2] + m[12 + a]);
        const c = C ? C.getElement(i, [1, 1, 1, 1]) : [1, 1, 1];
        for (let a = 0; a < 3; a++) col[a] += c[a] / 3;
        if (img) {
          let [s, q] = UV.getElement(i, []);
          if (xf) { const [sx, sy] = xf.getScale(), [ox, oy] = xf.getOffset(); s = s * sx + ox; q = q * sy + oy; }
          uv.push(s, q);
        }
      }
      tris.push({ v, uv, img, rgb: [0, 1, 2].map((a) => col[a] * factor[a]) });
    }
  }
  return tris;
}

export function bounds(tris) {
  const lo = [Infinity, Infinity, Infinity], hi = [-Infinity, -Infinity, -Infinity];
  for (const { v } of tris) for (let i = 0; i < 9; i++) { lo[i % 3] = Math.min(lo[i % 3], v[i]); hi[i % 3] = Math.max(hi[i % 3], v[i]); }
  return { center: lo.map((l, i) => (l + hi[i]) / 2), size: Math.hypot(...hi.map((h, i) => h - lo[i])) || 1 };
}

/** Orthographic flat-shaded render with base color texture. Returns RGB bytes. */
export function render(tris, { center, size }, S = 384) {
  const out = new Uint8Array(S * S * 3).fill(245), depth = new Float32Array(S * S).fill(-Infinity);
  const [ca, sa, cb, sb] = [Math.cos(0.7), Math.sin(0.7), Math.cos(0.45), Math.sin(0.45)];
  const k = (S * 0.94) / size;
  const P = [0, 0, 0, 0, 0, 0, 0, 0, 0];
  for (const { v, uv, img, rgb } of tris) {
    for (let j = 0; j < 9; j += 3) {
      const x = v[j] - center[0], y = v[j + 1] - center[1], z = v[j + 2] - center[2];
      const x1 = ca * x + sa * z, z1 = -sa * x + ca * z;
      P[j] = S / 2 + x1 * k; P[j + 1] = S / 2 - (cb * y - sb * z1) * k; P[j + 2] = sb * y + cb * z1;
    }
    const [ax, ay, az, bx, by, bz, cx, cy, cz] = P;
    const area = (bx - ax) * (cy - ay) - (by - ay) * (cx - ax);
    if (!area) continue;
    const ex = (bx - ax) / k, ey = -(by - ay) / k, ez = bz - az, fx = (cx - ax) / k, fy = -(cy - ay) / k, fz = cz - az;
    const nx = ey * fz - ez * fy, ny = ez * fx - ex * fz, nz = ex * fy - ey * fx;
    const len = Math.hypot(nx, ny, nz) || 1;
    const light = 0.45 + 0.55 * Math.abs((0.4 * nx + 0.5 * ny + 0.77 * nz) / len);
    for (let y = Math.max(0, Math.floor(Math.min(ay, by, cy))); y <= Math.min(S - 1, Math.ceil(Math.max(ay, by, cy))); y++) {
      for (let x = Math.max(0, Math.floor(Math.min(ax, bx, cx))); x <= Math.min(S - 1, Math.ceil(Math.max(ax, bx, cx))); x++) {
        const px = x + 0.5, py = y + 0.5;
        const w0 = ((bx - px) * (cy - py) - (by - py) * (cx - px)) / area;
        const w1 = ((cx - px) * (ay - py) - (cy - py) * (ax - px)) / area;
        const w2 = 1 - w0 - w1;
        if (w0 < -1e-4 || w1 < -1e-4 || w2 < -1e-4) continue;
        const z = w0 * az + w1 * bz + w2 * cz, i = y * S + x;
        if (z <= depth[i]) continue;
        depth[i] = z;
        let tr = 1, tg = 1, tb = 1;
        if (img) {
          const { width: W, height: H } = img.info;
          let u = w0 * uv[0] + w1 * uv[2] + w2 * uv[4], t = w0 * uv[1] + w1 * uv[3] + w2 * uv[5];
          u -= Math.floor(u); t -= Math.floor(t);
          const o = (Math.min(H - 1, (t * H) | 0) * W + Math.min(W - 1, (u * W) | 0)) * 3;
          tr = img.data[o] / 255; tg = img.data[o + 1] / 255; tb = img.data[o + 2] / 255;
        }
        out[i * 3] = 255 * tr * lin2srgb(rgb[0]) * light;
        out[i * 3 + 1] = 255 * tg * lin2srgb(rgb[1]) * light;
        out[i * 3 + 2] = 255 * tb * lin2srgb(rgb[2]) * light;
      }
    }
  }
  return { rgb: out, depth, S };
}

/** Mean per-channel difference (0-255) where both renders hit the model, on a coarse grid. */
export function colorDiff(a, b) {
  const step = 8, S = a.S;
  let sum = 0, n = 0;
  for (let y = 0; y < S; y += step) for (let x = 0; x < S; x += step) {
    const A = [0, 0, 0], B = [0, 0, 0];
    let hits = 0;
    for (let j = 0; j < step; j++) for (let i = 0; i < step; i++) {
      const p = (y + j) * S + x + i;
      if (a.depth[p] === -Infinity || b.depth[p] === -Infinity) continue;
      hits++;
      for (let c = 0; c < 3; c++) { A[c] += a.rgb[p * 3 + c]; B[c] += b.rgb[p * 3 + c]; }
    }
    if (hits < 16) continue;
    sum += (Math.abs(A[0] - B[0]) + Math.abs(A[1] - B[1]) + Math.abs(A[2] - B[2])) / (3 * hits);
    n++;
  }
  return n ? sum / n : 0;
}

function sample(tris, count, seed) {
  let s = seed;
  const rnd = () => ((s = (s * 48271) % 2147483647) / 2147483647);
  const cum = new Float64Array(tris.length);
  let total = 0;
  tris.forEach(({ v }, i) => {
    const e = [v[3] - v[0], v[4] - v[1], v[5] - v[2]], f = [v[6] - v[0], v[7] - v[1], v[8] - v[2]];
    total += Math.hypot(e[1] * f[2] - e[2] * f[1], e[2] * f[0] - e[0] * f[2], e[0] * f[1] - e[1] * f[0]);
    cum[i] = total;
  });
  const pts = [];
  for (let n = 0; n < count; n++) {
    const r = rnd() * total;
    let lo = 0, hi = tris.length - 1;
    while (lo < hi) { const mid = (lo + hi) >> 1; if (cum[mid] < r) lo = mid + 1; else hi = mid; }
    const { v } = tris[lo];
    let a = rnd(), b = rnd();
    if (a + b > 1) { a = 1 - a; b = 1 - b; }
    pts.push([0, 1, 2].map((i) => v[i] + a * (v[3 + i] - v[i]) + b * (v[6 + i] - v[i])));
  }
  return pts;
}

/** 99th percentile two-way surface distance, % of model diagonal (capped at 10). */
export function shapeError(a, b, { size }) {
  if (!a.length || !b.length) return 100;
  const A = sample(a, 15000, 1), B = sample(b, 15000, 2);
  const cell = size / 60, R = 6;
  const nearest = (from, to) => {
    const grid = new Map(), key = (x, y, z) => `${x},${y},${z}`;
    const at = (p) => p.map((c) => Math.floor(c / cell));
    for (const p of to) { const k = key(...at(p)); (grid.get(k) || grid.set(k, []).get(k)).push(p); }
    return from.map((p) => {
      const [x, y, z] = at(p);
      let best = (R * cell) ** 2;
      for (let r = 0; r <= R && !(r > 1 && best <= ((r - 1) * cell) ** 2); r++)
        for (let i = -r; i <= r; i++) for (let j = -r; j <= r; j++) for (let l = -r; l <= r; l++) {
          if (Math.max(Math.abs(i), Math.abs(j), Math.abs(l)) !== r) continue;
          for (const q of grid.get(key(x + i, y + j, z + l)) || []) {
            const d = (p[0] - q[0]) ** 2 + (p[1] - q[1]) ** 2 + (p[2] - q[2]) ** 2;
            if (d < best) best = d;
          }
        }
      return Math.sqrt(best);
    });
  };
  const d = [...nearest(A, B), ...nearest(B, A)].sort((x, y) => x - y);
  return (d[Math.floor(d.length * 0.99)] / size) * 100;
}

export const png = (r) => sharp(Buffer.from(r.rgb), { raw: { width: r.S, height: r.S, channels: 3 } });
