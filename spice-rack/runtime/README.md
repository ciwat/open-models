# Spice rack runtime: non-Newtonian cauldron with the herb rack

A Max 9 / Jitter patch: a non-Newtonian fluid (chocolate, caramel, milk, nougat, ganache) as the surface of a cauldron, with a stirring spoon, up to four emitters, and a rack of 96 things you can pinch, shake or pour into it. Everything runs inside Max; no Python or Node is needed.

## Run

1. Unzip, keep the folder together (the patch finds `herbs.js`, `herbs.json`, `models/` and the `.jxs` next to itself).
2. Open `nn_cauldron_herbs.maxpat` in Max 9 with a GPU. The jit.world window opens by itself; the lab starts after about a second.
3. In the strip along the bottom, **prev / next** change the shelf page (12 items per page, 8 pages), the slot buttons pick an item, and **pinch / shake / pour** add it to the cauldron. The item menu jumps to any item.

The last page, **Bones & art (sample pack)**, holds 12 CC0 models: a deer skull, bison femur, vertebra, sabre tooth, tusk, bison teeth, two porcelain vases, a dancer figurine, an incense burner, a ritual vessel and a picture frame. They are OBJ files in `models/`, loaded with `jit.gl.model`.

## Camera

The **camera** menu in the camera strip picks the rig:

- **sliders**: the preset, turntable and number-box camera (the strip below).
- **walk / fly / orbit**: the `camrig.js` camera from the `camrig` repo (https://github.com/ciwat/camrig), so the controls are the ones that repo documents. Click the render window first.

| Input | Action |
|---|---|
| Drag | look (orbit in orbit mode); shift-drag pans, alt-drag dollies in orbit mode |
| W A S D or arrows | move |
| Shift | sprint while held, brake on release |
| Q / E | down / up in fly and orbit modes |
| Wheel | walking speed, or zoom |
| Tab | next mode |
| F | home (a 3/4 view of the pot) |
| - / = | slower / faster |

The **move**, **look** and **eye** boxes set walking speed, look sensitivity (degrees per pixel) and walking eye height above the floor.

How it fits this scene: `camrig.js` works Y up and this scene is Z up, so `camrig_zup.js` turns its position and rotation 90 degrees about x. It also gives camrig the floor height and the cauldron's size, so walking has a floor, an edge, and a solid cauldron you can't pass through, and it sends the camera's azimuth to the rack ring, which keeps facing you. The scene is about the size of a person's room, with the cauldron about a unit tall. Everything else stays in `camrig.js`; the unmodified file from the repo is what is shipped, so you can replace it with a newer copy.

## Herbs and the liquid surface

Each herb now rests on its footprint (its centre plus four points on its rim, read from the surface height with smooth interpolation), not on one point, so it follows the surface without stair-stepping. It leans with the slope under it, it can't be swallowed when the surface rises, and it presses a dent into the surface: a dimple with a raised rim, drawn into both the 2.5D mesh and the lit view (the **dent** box sets how deep; 0 turns it off). The dent goes through the pressure plane, so it needs **slosh** above 0. The herb sits in its own dent, and other herbs don't feel it, so there is no feedback loop. Surface height is read back as a 4x4 average per cell, not a single sample.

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
| `camrig.js` | the walk / fly / orbit camera from the camrig repo (a `v8` script, Max 9) |
| `camrig_zup.js` | turns camrig's Y-up camera into this scene's Z-up one, and tells it where the floor and cauldron are |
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
