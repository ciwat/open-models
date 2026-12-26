# Fluid

![The eight fluid scenes](fluid.png)

Eight scenes have a hollow in the ground with moving fluid in it. `fluid.compute` ([fluid-compute-](https://github.com/ciwat/fluid-compute-), Windows) moves the particles over the real shape of the ground and builds one surface round them, both on the GPU. Only the finished triangles come back, and they are drawn with `psx.material` like everything else. Without the external the fluid lies still and everything else works.

You need a `fluid.compute.mxe64` that knows `terrain`, `pool` and `mesh`, where Max finds externals.

```
python tools/build_scene.py editor/templates/still-tarn.json
```

| Scene | What it tries out |
|---|---|
| `still-tarn` | a level surface with a ragged shore, at rest |
| `quicksilver` | weak gravity, and a pull that follows the moving lamp |
| `four-humours` | four fluids stirred into each other |
| `caldera` | thick fluid that gives off light, drawn off and poured back in |
| `drowned-cloister` | solid things standing in the fluid, and a tide between them |
| `walking-tide` | a winding bed; the water leans from one end to the other |
| `undertow` | a whirlpool that comes and goes, in the steepest hollow |
| `culture-dish` | four fluids that keep apart, nearly weightless |

`python tools/make_basin_scenes.py` writes them again. They are not behind a gate of the overworld: pick them from the menu.

## In the patch

The FLUID section is at the lower right. `fluid 0` stops it, `backend cpu` works it out on the processor, `refill` starts again, `pace` slows it down, and `bench` times 200 steps while the patch stands still. The line below says how many particles and triangles there are and how long a step takes. Wade in and the fluid makes way.

## In a scene file

Press a hollow into ground that has a landform (`flat` will do), and pour something in:

```json
"ground": {"shape": "flat", "bounds": [-30, -30, 30, 30], "tile": 1, "color": [0.4, 0.4, 0.4],
           "hollows": [{"at": [0, 0], "radius": 9, "depth": 2.4, "ragged": 0.3, "lip": 0.5}]},
"fluid": {"at": [0, 0], "level": -0.4, "particles": 8000, "fluids": [{"color": [0.2, 0.3, 0.45]}]}
```

| Hollow | Meaning |
|---|---|
| `at` or `points` | a round hollow, or a bed along a line of points |
| `radius`, `depth` | to the edge, and at the middle |
| `ragged` | 0 = a clean edge, 0.7 = very uneven |
| `lip` | height of a raised rim |
| `level` | flattens the land to this height first |

| Fluid | Meaning |
|---|---|
| `at`, `level` | where it is poured in, and how high it stands. It fills everything below that level that it can reach |
| `particles` | more is finer and slower, 200 to 60,000 |
| `fluids` | one to four: `color`, `density` (1), `viscosity` (60), `flow` (1; below 1 it thins when stirred), `glow` (0), `gravity` (1; below 0 it is a vapour, which has no surface) |
| `fill` | how several fluids lie at the start: `layers`, `columns`, `mixed`, `core`, `diagonal`, `slabs`, `sectors`, `stripes`, `checker` |
| `separation` | 0 to 2: how strongly unlike fluids keep apart |
| `pull` | share of ordinary gravity |
| `tide` | `lean` in degrees, `seconds` for there and back, `angle` (0 = along z, 90 = along x) |
| `well` | `pos` (from the middle of the fluid's surface) or `"on": "mover"`, `strength`, `radius`, `swirl`, `breathe` (seconds) |
| `pour` | `from` a place, `to` a velocity, `radius`. The stream is taken from the pool |
| `stir` | an unseen rod: `radius`, `reach` (share of the hollow), `seconds` for one round |
| `params` | any `param` of fluid.compute |

An object with `"wet": true` pushes the fluid aside: boxes and columns by their shape, everything else as an egg of its size.

`build_scene.py` warns when the fluid would run off the map, when slopes are steeper than about 50 degrees, and when the fluid is less than three particles deep. All lengths are scaled so that the particles fill the hollow exactly, and gravity with them, so a large pool moves as slowly as it should.

## Limits

- One pool in each scene. Ground without overhangs.
- The surface is not see-through, and you do not float or drift yet: you wade, up to the chest.
- The texture stays in place while the fluid moves under it. Movement shows in the waves and where fluids meet.
