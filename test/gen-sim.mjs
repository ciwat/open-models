// Runs the codebox of a .gendsp without Max, one sample at a time: enough of GenExpr for the devices written by psx/tools/ruin_gen.py.
import fs from 'node:fs';
export const LISTED = ['sin', 'cos', 'exp', 'pow', 'sqrt', 'abs', 'floor', 'min', 'max', 'tanh'];
export function gen(file, { samplerate = 48000, buffers = {} } = {}) {
  const patch = JSON.parse(fs.readFileSync(file, 'utf8')).patcher, text = patch.boxes.map((b) => b.box).find((b) => b.maxclass === 'codebox').code.replace(/\/\/[^\n]*/g, '');
  const params = {}, data = {}, history = {};
  const body = text.replace(/\b(Param|Data|Buffer|History)\s+(\w+)\(([^)]*)\);/g, (_, kind, n, a) => {
    if (kind === 'Param') params[n] = Number(a); else if (kind === 'History') history[n] = Number(a);
    else if (kind === 'Data') { const [len, ch = 1] = a.split(',').map(Number); data[n] = { len, ch, v: new Float64Array(len * ch) }; }
    else { const name = a.replace(/["\s]/g, ''); data[n] = buffers[name] || (buffers[name] = { len: 262144, ch: 1, v: new Float32Array(262144) }); }
    return '';
  });
  // gen~ compiles a peek only as the whole right side of an assignment: not in a condition, in a sum or in another call
  for (const m of body.matchAll(/\bpeek\(/g)) {
    let i = m.index + 4, n = 0; do { if (body[i] === '(') n++; else if (body[i] === ')') n--; i++; } while (n);
    if (!/[;{}]\s*\w+ = $/.test(body.slice(0, m.index)) || body[i] !== ';' || body.slice(m.index + 5, i).includes('peek(')) throw Error(`${file}: a peek needs a line of its own: ${body.slice(Math.max(0, m.index - 50), i + 20)}`);
  }
  // what is first named inside { } is unknown outside it: every variable has to be set at the top level first
  const top = new Set(), known = new Set([...Object.keys(params), ...Object.keys(data), ...Object.keys(history), ...LISTED, 'peek', 'poke', 'clip', 'samplerate', 'pi', 'twopi', 'if', 'else', 'for', 'in1', 'in2', 'in3', 'in4', 'out1', 'out2', 'out3', 'out4']);
  let depth = 0;
  for (const m of body.matchAll(/[{}]|\b([A-Za-z_]\w*)\b(\s*[+]?=(?!=))?/g)) {
    if (m[0] === '{') depth++; else if (m[0] === '}') depth--;
    else if (m[2] && depth === 0 && !known.has(m[1])) top.add(m[1]);
    else if (!known.has(m[1]) && !top.has(m[1])) throw Error(`${file}: ${m[1]} is used before it is set`);
  }
  let beyond = 0;
  const peek = (d, i, c = 0) => { i = Math.trunc(i); if (!(i >= 0 && i < d.len)) { beyond++; return 0; } return d.v[i * d.ch + c]; };
  const poke = (d, x, i, c = 0) => { i = Math.trunc(i); if (i >= 0 && i < d.len) d.v[i * d.ch + c] = x; else beyond++; };
  const names = Object.keys(data), ps = Object.keys(params), hs = Object.keys(history);
  const run = new Function('D', 'P', 'H', 'I', 'O', 'peek', 'poke', 'samplerate', 'count', `const {${names}} = D; const {${LISTED}} = Math; const pi = Math.PI, twopi = 2 * Math.PI, clip = (x, a, b) => x < a ? a : x > b ? b : x;
    let {${ps}} = P; let {${hs}} = H; let out1 = 0, out2 = 0, out3 = 0, out4 = 0, ${[...top]};
    for (let s_ = 0; s_ < count; s_++) { const in1 = I[0] ? I[0][s_] : 0, in2 = I[1] ? I[1][s_] : 0, in3 = I[2] ? I[2][s_] : 0, in4 = I[3] ? I[3][s_] : 0;
    ${body}
    O[0][s_] = out1; O[1][s_] = out2; O[2][s_] = out3; O[3][s_] = out4; }
    ${hs.map((h) => `H.${h} = ${h};`).join('')}`);
  return { params, data, history, buffers, code: body, get beyond() { return beyond; },
    set(n, v) { if (!(n in params)) throw Error(`${file} has no param ${n}`); if (!Number.isFinite(v)) throw Error(`${n} is set to ${v}`); params[n] = v; },
    run(count, inputs = []) { const O = [0, 1, 2, 3].map(() => new Float32Array(count)); run(data, params, history, inputs, O, peek, poke, samplerate, count); return O; } };
}
