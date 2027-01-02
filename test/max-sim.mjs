// Enough of Max to run a patch of this repository without it: the scripts, the message objects between them, and what the
// Jitter objects were last told. It draws nothing and knows only the objects listed here; everything else swallows what it gets.
export function runPatch(patch, { read, compile, now, disk = new Map() }) {
  const boxes = new Map(), wires = new Map(), log = [], matrices = new Map(), tapes = new Map();
  let serial = 0;
  for (const { box } of patch.patcher.boxes) boxes.set(box.id, { box, state: {}, words: (box.text || '').split(/\s+/) });
  for (const { patchline: l } of patch.patcher.lines) { const k = l.source.join('/'); if (!wires.has(k)) wires.set(k, []); wires.get(k).push(l.destination); }
  // Max sends to the object furthest to the right first
  for (const l of wires.values()) l.sort((a, b) => boxes.get(b[0]).box.patching_rect[0] - boxes.get(a[0]).box.patching_rect[0] || boxes.get(b[0]).box.patching_rect[1] - boxes.get(a[0]).box.patching_rect[1]);
  let depth = 0;
  const out = (id, n, ...m) => { if (++depth > 200) throw Error('messages go round in a circle at ' + id); for (const [to, inlet] of wires.get(id + '/' + n) || []) send(to, inlet, m); depth--; };
  const atom = (w) => w !== '' && !isNaN(w) ? Number(w) : w;
  class File {
    constructor(n, how) { this.n = n; if (how === 'write') disk.set(n, ''); this.t = disk.get(n) ?? read(n, 'text'); this.isopen = typeof this.t === 'string'; this.eof = this.isopen ? this.t.length : 0; this.position = 0; }
    readstring(k) { const s = this.t.slice(this.position, this.position + k); this.position += k; return s; } writestring(s) { disk.set(this.n, disk.get(this.n) + s); } writeline() {} close() {}
  }
  class JitterMatrix {
    constructor(planes, type, ...dim) { if (typeof planes === 'string') { const m = matrices.get(planes); if (m) return m; this.dim = [0]; return; } this.name = 'u' + ++serial; this.dim = dim; this.planecount = planes; matrices.set(this.name, this); }
    copyarraytomatrix(a) { this.data = a; } setcell1d(i, ...v) { this.data = this.data || []; v.forEach((x, k) => { this.data[i * v.length + k] = x; }); } setcell2d() {} getcell() { return [0, 0, 0, 0]; } importmovie() {} setall() {} freepeer() {}
  }
  class Buffer { constructor(n) { this.n = n; tapes.set(n, tapes.get(n) || []); } poke(channel, at, a) { const t = tapes.get(this.n); [].concat(a).forEach((v, i) => { t[at + i] = v; }); } }
  function send(id, inlet, m) {
    if (m[0] === 'list' && m.length === 1) return;       // Max keeps this word for itself: a list of nothing is no message
    const o = boxes.get(id), { box, state, words } = o, head = m[0], kind = box.maxclass;
    if (kind === 'message') { if (inlet || head === 'set') return; for (const part of box.text.split(',')) out(id, 0, ...part.trim().split(/\s+/).map(atom)); return; }
    if (kind === 'toggle' || kind === 'number' || kind === 'flonum') { if (head === 'set') { state.v = m[1]; return; } if (head !== 'bang') state.v = head; out(id, 0, state.v || 0); return; }
    if (kind === 'umenu') { if (head === 'clear') state.items = []; else if (head === 'append') (state.items = state.items || []).push(m[1]); else if (typeof head === 'number') { out(id, 1, state.items[head]); out(id, 0, head); } return; }
    if (words[0] === 'jit.world' && head === 'getsize') { out(id, 2, 'size', ...(state.size8 || state.size || [1280, 720])); return; }
    if (kind === 'comment') { if (head === 'set') state.text = m.slice(1).join(' '); return; }
    if (kind !== 'newobj') return;
    const what = words[0], args = words.slice(1).map(atom);
    if (o.script) { o.script(head, m); return; }
    if (what === 'prepend') out(id, 0, ...args, ...m);
    else if (what === 'route') { const i = args.indexOf(head); if (i >= 0) out(id, i, ...(m.length > 1 ? m.slice(1) : ['bang'])); else out(id, args.length, ...m); }
    else if (what === 't') args.map((a, i) => i).reverse().forEach((i) => out(id, i, args[i] === 'b' ? 'bang' : m));
    else if (what === 'change') { if (state.v !== head) { state.v = head; out(id, 0, ...m); } }
    else if (what === 'gate') { if (inlet === 0) state.open = head; else if (state.open) out(id, state.open - 1, ...m); }
    else if (what === 'delay') state.at = now() + args[0];
    else if (what === 'deferlow') out(id, 0, ...m);
    else if (what === 'jit.matrix') { if (head === 'read') state.file = m[1]; else if (head === 'bang' && state.file) out(id, 0, 'jit_matrix', '@' + state.file); }
    else if (what.startsWith('jit.')) { if (head === 'param') (state.param = state.param || {})[m[1]] = m.slice(2); else state[head] = m.slice(1); }
  }
  for (const [id, o] of boxes) if (/^(js|v8)$/.test(o.words[0])) {
    const run = compile(read(o.words[1], 'text'), { outlet: (n, ...m) => { m = m.flat(); out(id, n, ...m); }, File, JitterMatrix, Buffer, post: (...a) => log.push(a.join(' ').trim()), error: (...a) => log.push('ERROR ' + a.join(' ').trim()), arrayfromargs: (a) => Array.from(a), jsarguments: o.words.slice(1).map(atom) }, o.words[1]);
    o.script = (head, m) => { const f = run.find(typeof head === 'number' ? 'msg_float' : head); if (f) f(...(typeof head === 'number' ? m : m.slice(1))); else { const any = run.find('anything'); if (any) any(...m.slice(1)); } };
    o.run = run;
  }
  const api = {
    boxes, matrices, tapes, disk, log, send: (id, ...m) => send(id, 0, m), out,
    start() { for (const [id, o] of boxes) if (o.words[0] === 'loadbang') out(id, 0, 'bang'); },
    frame() { for (const [id, o] of boxes) if (o.words[0] === 'delay' && o.state.at && now() >= o.state.at) { o.state.at = 0; out(id, 0, 'bang'); } for (const [id, o] of boxes) if (o.words[0] === 'jit.world') out(id, 1, 'bang'); },
    key(c) { for (const [id, o] of boxes) if (o.words[0] === 'key') out(id, 0, c.charCodeAt(0)); }, keyup(c) { for (const [id, o] of boxes) if (o.words[0] === 'keyup') out(id, 0, c.charCodeAt(0)); },
    mouse(x, y, down) { for (const [id, o] of boxes) if (o.words[0] === 'jit.world') out(id, 2, 'mouse', x, y, down, 0, 0, 0, 0, 0, down, 0, 0); },
    get: (id, code) => boxes.get(id).run.find(code),
  };
  return api;
}
