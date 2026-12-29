// The shape of the picture: wide (16 to 9) or tall (9 to 16), for [v8 psx.screen.js]. It sizes the window and the small picture that is
// blown up to fill it, and tells the scripts, which widen the lens, turn the wobble grid and lay out their cards to suit. What you choose is
// kept in my_screen.json beside the patch, so the patch itself need not be saved.
// in:  bang = as it was last time | portrait [1|0], landscape, turn (or the key \) | windowsize <w> <h> = that size, and the shape that goes with it
//      dim 320 180 | dim 640 360 = the fineness of the picture, given for a wide one | keydown <code>
//      cards [1|0] (or the key U) = whether the cards for drawing, singing and friendship come up
// out: 0 jit.world: size  1 jit.gl.node: dim  2 psx.walk.js, psx.doodle.js, psx.works.js: framed <w> <h>, cards 0|1  3 psx.scenes.js: the same, last
autowatch = 1;
inlets = 1;
outlets = 4;

const CHOICE = "my_screen.json", USUAL = { wide: [1280, 720], tall: [540, 960] };
let tall = 0, sizes = { wide: USUAL.wide.slice(), tall: USUAL.tall.slice() }, fine = [320, 180], pressed = 0, carded = 1, tapped = 0;

function folder() { try { return String(this.patcher.filepath || "").replace(/[^\/\\]*$/, ""); } catch (e) { return ""; } }
const sound8 = (s) => Array.isArray(s) && s.length === 2 && s.every((v) => Number.isFinite(v) && v >= 120 && v <= 8192);
function recalled() {
    const f = new File(folder() + CHOICE, "read", "TEXT");
    if (!f.isopen) return;
    const text = f.readstring(4096); f.close();
    try {
        const d = JSON.parse(text);
        tall = d.portrait ? 1 : 0;
        carded = d.cards === undefined || d.cards ? 1 : 0;
        for (const k of ["wide", "tall"]) if (sound8(d[k])) sizes[k] = d[k];
    } catch (e) { post("psx.screen: " + CHOICE + " can't be read, so the picture is wide\n"); }
}
function kept() {
    const f = new File(folder() + CHOICE, "write", "TEXT");
    if (!f.isopen) { post("psx.screen: could not write " + CHOICE + "\n"); return; }
    f.eof = 0; f.writestring(JSON.stringify({ portrait: tall, cards: carded, wide: sizes.wide, tall: sizes.tall })); f.close();
}
function show(resize) {
    const w = tall ? fine[1] : fine[0], h = tall ? fine[0] : fine[1];
    if (resize) outlet(0, "size", ...sizes[tall ? "tall" : "wide"]);
    outlet(1, "dim", w, h);
    outlet(2, "framed", w, h); outlet(3, "framed", w, h);
}
function cards(v) { carded = v === undefined ? 1 - carded : v ? 1 : 0; outlet(2, "cards", carded); kept(); }
function bang() { recalled(); if (!carded) outlet(2, "cards", 0); if (tall || sizes.wide[0] !== USUAL.wide[0] || sizes.wide[1] !== USUAL.wide[1]) show(true); }      // wide is how everything starts
function portrait(v) { const to = v === undefined || v ? 1 : 0; tall = to; show(true); kept(); }
function landscape() { portrait(0); }
function turn() { portrait(1 - tall); }
function windowsize(w, h) { if (!sound8([w, h])) { post("psx.screen: windowsize needs a width and a height, such as 1080 1920\n"); return; } sizes[h > w ? "tall" : "wide"] = [w, h]; portrait(h > w ? 1 : 0); }
function dim(w, h) { if (w > 0 && h > 0) { fine = [w, h]; show(false); } }
function keydown(code) {                  // a held key repeats, and the picture must not flicker between shapes
    const now = Date.now();
    if (code === 117 || code === 85) { const once = now - tapped > 700; tapped = now; if (once) cards(); return; }
    if (code !== 92) return;
    const again = now - pressed < 700; pressed = now;
    if (!again) turn();
}
function anything() {}
