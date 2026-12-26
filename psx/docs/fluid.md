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

Two older rooms are flooded as well: `empty-pool` has water left at its deep end, and in `tide-theatre` it moves round the operating table.

`python tools/make_basin_scenes.py` writes them again. In the overworld they are behind the gate in the dry basin, a short road behind the castle; the two rooms are behind The water. Or pick any of them from the menu.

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
| `bed` | colours for a dry one, widest first: `[[1.0, [0.5, 0.46, 0.36]], [0.4, [0.3, 0.29, 0.28]]]` paints it out to the edge, then the middle 40% |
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

### Flooded rooms

With `"room": true` the walls count too. Boxes and columns that stand in the fluid's way keep it in, and furniture made of them pushes it aside. Anything else that should do so needs `"wet": true`. Pick a `level` below the top of whatever has to hold it, and pour `at` a free piece of floor.

The ground still needs a landform (`flat`). To give a floor a deep end, press in a ramp: `{"from": [0, 3], "to": [0, -8], "depth": 1.6}` falls from one point to the other and stays there. A negative depth rises.

## The cauldron

What is in the cauldron changes the pool as well as the scene: thick brews thicken it, violet goo makes it light, nougat slows it down, ember makes it glow, and all of them colour it. Tip the pot out (**V**) and it goes back.

## Sound

Every pool makes its own sound: lapping at the shore nearest to you, a splash as you step in, water round your legs as you wade, a stream where one falls, a low turning in a whirlpool, and bubbles when it is thick or hot. Thick fluid sounds lower. Your footsteps fade under it.

Each of these fades with your distance from where it is made: full up to `near`, silent from `far`, in metres.

| Sound | Made at | `near` | `far` |
|---|---|---|---|
| `lap` | the nearest shore | 1.5 | 20 |
| `ripple` | the nearest shore, the higher part | 1 | 14 |
| `wade`, `splash` | the surface where you stand | 3 | 12, 16 |
| `swirl` | the middle of the whirlpool | 3 | 24 |
| `pour` | the stream | 1.5 | 20 |
| `bubble` | the nearest shore | 2 | 18 |

`"fluid": 0.5` at the top of a scene's sound file makes all of them half as loud, 0 turns them off. Or set any of them:

```json
"fluid": {"level": 0.8, "lap": {"near": 1, "far": 35, "level": 1.5}, "pour": {"far": 40}}
```

`room`, `muffle`, `doppler` and `walls` work here too. In the patch, `set fluid-lap far 35` changes one while you listen, `unset fluid-lap` puts all of them back, and `report` lists every sound with how far away it is. The same measures can be used in formulas:

| Word | Meaning |
|---|---|
| `fluidsway` | how much the pool is moving, 0 to 1 |
| `fluidwet`, `fluidwade`, `fluidsplash` | how deep you stand, how fast you go through it, and stepping in |
| `fluidswirl`, `fluidpour` | a whirlpool, a stream |
| `fluidthick`, `fluidheat` | what it is like |
| `fluidx`, `fluidy`, `fluidz` | the shore nearest to you, for a `pos` |

The movement is worked out from what drives the pool, your own steps and the fastest particle, not by listening to the particles.

## Limits

- One pool in each scene. Ground without overhangs.
- The surface is not see-through, and you do not float or drift yet: you wade, up to the chest.
- The texture stays in place while the fluid moves under it. Movement shows in the waves and where fluids meet.
