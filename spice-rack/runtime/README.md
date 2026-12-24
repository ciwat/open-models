# Spice rack runtime: non-Newtonian cauldron with the herb rack

A Max 9 / Jitter patch: a non-Newtonian fluid (chocolate, caramel, milk, nougat, ganache) as the surface of a cauldron, with a stirring spoon, up to four emitters, and a rack of 96 things you can pinch, shake or pour into it. Everything runs inside Max; no Python or Node is needed.

## Run

1. Unzip, keep the folder together (the patch finds `herbs.js`, `herbs.json`, `models/` and the `.jxs` next to itself).
2. Open `nn_cauldron_herbs.maxpat` in Max 9 with a GPU. The jit.world window opens by itself; the lab starts after about a second.
3. In the strip along the bottom, **prev / next** change the shelf page (12 items per page, 8 pages), the slot buttons pick an item, and **pinch / shake / pour** add it to the cauldron. The item menu jumps to any item.

The last page, **Bones & art (sample pack)**, holds 12 CC0 models: a deer skull, bison femur, vertebra, sabre tooth, tusk, bison teeth, two porcelain vases, a dancer figurine, an incense burner, a ritual vessel and a picture frame. They are OBJ files in `models/`, loaded with `jit.gl.model`.

## Camera: keys and mouse

Click the render window (or the patch) first, then:

| Keys | Action |
|---|---|
| W / S | move the look-at point forward / back (relative to where you are facing) |
| A / D | strafe left / right |
| Q / E | down / up |
| R / F | zoom in / out |
| J / L | orbit left / right |
| I / K | tilt up / down |
| H | home (resets the camera) |
| SHIFT | 3x speed while held |
| ESC | releases a stuck key |

Mouse in the render window: drag to orbit, shift-drag to pan. The **keys** toggle, **key spd** and **mouse** sensitivity are at the right end of the camera strip. Movement is relative to the current azimuth and scales with the distance, and it goes through the same **ease ms** smoothing as the sliders, so the number boxes always show where the camera is. `camkeys.js` does the work.

### Walk mode (first person)

Set the **camera** menu in the camera strip to **walk** for a feet-on-the-floor view. **Hold the left mouse button and drag** in the render window to look around (drag right turns right, drag up looks up); J/L and I/K also turn and look. W/A/S/D walk with a little inertia and head bob, SHIFT runs, Q/E crouch or stand taller (the **eye** box sets the eye height above the floor, 1.5 by default, which puts you a little above the cauldron rim), and H returns you to the start spot. You cannot walk through the cauldron or off the floor. The rack ring still faces you, since it follows where you stand. Switch back to **orbit** and the orbit camera picks up where you left it; **keys off** turns the keyboard off (the sliders still work).

Max cannot capture the pointer from a patch, so the look is drag-to-look rather than a hidden, endless cursor.

## Melting

Set **melt 0/1** to 1 and anything that touches the liquid shrinks, sinks a little and dissolves into it, feeding the substance under it, until it is gone (**melt sec** is the time, **melt amt** how much substance it releases). **melt into** picks the substance slot 0 to 3, or -1 to let each item choose (`meltsub` in `herbs.json`, otherwise by its id). An item can opt out with `"melt": false`. It starts off.

## The rack ring

The shelf is a ring around the cauldron, and the 12 slots of the page sit on the arc nearest the camera. **rack arc** sets how wide that arc is (degrees), and **follow cam** (1) keeps it facing the camera as you orbit; set it to 0 to pin the rack to the default camera side. The ring grows or shrinks with the pot radius.

## Files

| File | What it is |
|---|---|
| `nn_cauldron_herbs.maxpat` | the patch |
| `cauldron_surface.jxs` | 2.5D liquid-surface shader (used by default) |
| `cauldron_surface_herbs.jxs` | optional variant that also lifts the surface under herbs (needs the patch regenerated with `--mesh-shader herbs`) |
| `camkeys.js` | keyboard and mouse camera control |
| `herbs.js` | the rack: reads `herbs.json`, builds the shelf, moves the herbs, drives the fluid effects |
| `herbs.json` | the catalog: 96 items. Edit it, or add items; the `_doc` field lists every option |
| `models/` | OBJ + MTL + texture for each model item |
| `presets.json` | fluid presets |
| `CREDITS.md` | where the twelve models came from |

## Add your own model

Put `name.obj` (+ `.mtl` and texture) in `models/`, scaled to a bounding sphere of radius 1 and Z-up, and add to `herbs.json`:

```json
{ "id": "my-thing", "label": "My thing", "cat": "Mine", "model": "models/name.obj", "size": 0.05, "buoyancy": -0.2, "count": {"pinch": 1, "shake": 3, "pour": 1} }
```

Click **reload** in the rack strip. Items beyond 12 per category start a new page.

## Known limits

- Not yet confirmed in Max by the author: `jit.gl.asyncread`, gen `for` loops, creating GL objects from `js`, and reading `.obj` from the `models/` subfolder. If models do not appear, put the `.obj`, `.mtl` and `.jpg` files next to the patch and set `"model": "name.obj"`.
- Each model item is a separate `jit.gl.model`; about 160 live objects are allowed, so keep model `count` values low.
- Pack models are about 3,000 triangles, so fine detail is lost (the dancer and the ritual vessel most).
