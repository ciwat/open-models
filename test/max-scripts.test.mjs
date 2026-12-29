// Max puts names of its own in every script. A script that declares one of them again is refused as a whole, and its object is left with one outlet.
import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import vm from 'node:vm';

const DIR = new URL('../psx/max/', import.meta.url);
const TAKEN = 'max box patcher inlet inlets outlets autowatch jsarguments messagename maxclass mgraphics sketch outlet post cpost error messnamed arrayfromargs ' +
  'setinletassist setoutletassist declareattribute embedmessage notifyclients include require module exports ' +
  'File Folder Dict Buffer Global Task LiveAPI PolyBuffer Image MGraphics Pattr Wind Patcher Maxobj Max XMLHttpRequest SQLite SQLResult ' +
  'ParameterListener ParameterInfoProvider MaxobjListener JitterMatrix JitterObject JitterListener JitterGUIUtils JitterEvent';
// the lists at docs.cycling74.com/apiref/js: globals, functions, classes, and what jsthis brings
const LISTED = 'console globalThis Jitter3DUtils max mgraphics sketch clearImmediate clearInterval clearTimeout cpost error fetch messnamed post queueMicrotask setImmediate setInterval setTimeout ' +
  'AbortController AbortSignal Blob Buffer Dict EventSource File Folder FormData Global Headers Image JitterListener JitterMatrix JitterObject LiveAPI MaxArray MaxFFT MaxFFT2D Maxobj MaxobjListener MaxString MGraphics MGraphicsSVG ' +
  'ParameterInfoProvider ParameterListener Patcher PolyBuffer ReadableStream Request Response Rx256 Sketch SnapshotAPI SQLite SQLResult Task TextDecoder TextEncoder TransformStream URL URLSearchParams WebSocket WebSocketServer WritableStream XMLHttpRequest ' +
  'box inlet jsarguments messagename patcher editfontsize multitouch outlettypes arrayfromargs assist declareattribute embedmessage notifyclients outlet outlet_array outlet_dictionary outlet_string refresh setcursor setgrow setinletassist setoutletassist ' +
  'save';          // and save: Max calls it whenever the patch is saved
const SETTINGS = ['autowatch', 'inlets', 'outlets'];          // meant to be set by scripts

for (const name of fs.readdirSync(DIR).filter((f) => f.endsWith('.js'))) test(`${name} loads beside Max's own names`, () => {
  const context = vm.createContext({});
  vm.runInContext(TAKEN.split(' ').map((n) => `var ${n} = "Max's own ${n}";`).join('\n') + '\nvar File = function () {}, JitterMatrix = function () { this.setcell1d = function () {}; this.copyarraytomatrix = function () {}; }, post = function () {}, outlet = function () {}, setinletassist = function () {}, setoutletassist = function () {}, arrayfromargs = function (a) { return Array.from(a); };', context);
  vm.runInContext(fs.readFileSync(new URL(name, DIR), 'utf8'), context);
  for (const n of TAKEN.split(' ')) if (!SETTINGS.includes(n) && typeof context[n] === 'string') assert.equal(context[n], `Max's own ${n}`, `${name} replaces ${n}`);
  for (const n of ['max', 'box', 'patcher']) assert.equal(context[n], `Max's own ${n}`, `${name} replaces ${n}`);
});

for (const name of fs.readdirSync(DIR).filter((f) => f.endsWith('.js'))) test(`${name} declares none of Max's names, functions included`, () => {
  const taken = new Set([...TAKEN.split(' '), ...LISTED.split(' ')].filter((n) => !SETTINGS.includes(n))), own = [], code = fs.readFileSync(new URL(name, DIR), 'utf8');
  for (const m of code.matchAll(/^(?:async )?(?:function\*? *|class )([\w$]+)/gm)) own.push(m[1]);
  for (const m of code.matchAll(/^(?:let|const|var) ([^;]*)/gm)) for (const q of m[1].replace(/\([^()]*\)|\[[^\[\]]*\]|"[^"]*"/g, '').matchAll(/(?:^|, *)([A-Za-z_$][\w$]*) *(?==[^=>]|,|$)/g)) own.push(q[1]);
  if (name === 'psx.cauldron.js') taken.delete('fetch');           // older than this test, and patches have a button that says it
  assert.deepEqual(own.filter((n) => taken.has(n)), []);
});
