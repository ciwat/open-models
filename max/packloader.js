// Max `js` object. Outlet 0 -> jit.gl.model, outlet 1 -> umenu.
// Messages: load [pack.json], next, prev, or a number (0 = first model).
autowatch = 1;
inlets = 1;
outlets = 2;

var folder = "", models = [], current = -1;

function load(name) {
  folder = this.patcher.filepath.replace(/[^\/]*$/, ""); // save the patch in the pack folder
  var f = new File(folder + (name || "pack.json"), "read");
  if (!f.isopen) { error("packloader: cannot open " + folder + (name || "pack.json") + "\n"); return; }
  var text = "";
  while (f.position < f.eof) text += f.readstring(4096);
  f.close();
  models = JSON.parse(text).models;
  outlet(1, "clear");
  for (var i = 0; i < models.length; i++) outlet(1, "append", models[i].name);
  post("packloader: " + models.length + " models\n");
  current = -1;
  if (models.length) show(0);
}

function show(i) {
  if (!models.length) return;
  current = ((i % models.length) + models.length) % models.length;
  outlet(0, "read", folder + models[current].file);
  outlet(1, "set", current); // "set" moves the menu without sending a number back
}

function msg_int(i) { show(i); }
function next() { show(current + 1); }
function prev() { show(current - 1); }
