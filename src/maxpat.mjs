// A small starter patch: pick a model from the menu, drag in the window to rotate it.
export function maxpat() {
  const boxes = [], lines = [];
  const box = (id, text, x, y, extra = {}) => boxes.push({ box: { id, maxclass: 'newobj', text, numinlets: 1, numoutlets: 1, patching_rect: [x, y, Math.max(60, text.length * 7), 22], ...extra } });
  const line = (a, b, outlet = 0) => lines.push({ patchline: { source: [a, outlet], destination: [b, 0] } });
  box('load', 'loadbang', 30, 20);
  box('defer', 'deferlow', 30, 55);
  box('readmsg', 'load', 30, 90, { maxclass: 'message', numinlets: 2 });
  box('prev', 'prev', 90, 90, { maxclass: 'message', numinlets: 2 });
  box('next', 'next', 150, 90, { maxclass: 'message', numinlets: 2 });
  box('js', 'js packloader.js', 30, 150, { numoutlets: 2 });
  box('menu', '', 260, 185, { maxclass: 'umenu', numoutlets: 3, patching_rect: [260, 185, 260, 22] });
  box('world', 'jit.world lpctx @enable 1', 320, 20, { numoutlets: 3 });
  box('handle', 'jit.gl.handle lpctx', 30, 215, { numoutlets: 2 });
  box('model', 'jit.gl.model lpctx @lighting_enable 1', 30, 260, { numoutlets: 2 });
  line('load', 'defer'); line('defer', 'readmsg');
  for (const m of ['readmsg', 'prev', 'next']) line(m, 'js');
  line('js', 'model', 0); line('js', 'menu', 1); line('menu', 'js'); line('handle', 'model');
  return { patcher: { fileversion: 1, rect: [80, 100, 580, 340], boxes, lines } };
}
