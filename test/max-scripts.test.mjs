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
const SETTINGS = ['autowatch', 'inlets', 'outlets'];          // meant to be set by scripts

for (const name of fs.readdirSync(DIR).filter((f) => f.endsWith('.js'))) test(`${name} loads beside Max's own names`, () => {
  const context = vm.createContext({});
  vm.runInContext(TAKEN.split(' ').map((n) => `var ${n} = "Max's own ${n}";`).join('\n') + '\nvar File = function () {}, JitterMatrix = function () { this.setcell1d = function () {}; this.copyarraytomatrix = function () {}; }, post = function () {}, outlet = function () {}, setinletassist = function () {}, setoutletassist = function () {}, arrayfromargs = function (a) { return Array.from(a); };', context);
  vm.runInContext(fs.readFileSync(new URL(name, DIR), 'utf8'), context);
  for (const n of TAKEN.split(' ')) if (!SETTINGS.includes(n) && typeof context[n] === 'string') assert.equal(context[n], `Max's own ${n}`, `${name} replaces ${n}`);
  for (const n of ['max', 'box', 'patcher']) assert.equal(context[n], `Max's own ${n}`, `${name} replaces ${n}`);
});
