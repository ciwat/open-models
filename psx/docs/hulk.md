# Colossus

![A creature of concrete, rebar, glass and crystal](hulk.png)

*Drawn by the shaders in `max/` outside Max, from a simulated run of the patch.*

A creature eleven metres tall walks through a city and breaks it. Its body is sixteen note objects of [Ruin](ruin.md): every part creaks, cracks, sheds debris and grows back by the same rules, and what it can still do depends on which of them hold. The city is sixteen more.

Open `max/psx_hulk.maxpat` in Max 9, click the toggle, then click the render window. Everything it needs is in Git. Start with the sound low.

## Two sides

You begin on foot. **Z** changes sides at any time.

| Key | Hunting it | Being it |
|---|---|---|
| WASD, drag, Shift | Walk, look, run | Walk and turn, look round it, run |
| Space | Jump: over its shock waves | |
| E | Pull, with a line that reaches 17 m. Hold it | Slam |
| R | Strike | Glass volley |
| G | Saw, close up | Grab a car. Again to throw it where you look |
| Q | | Crystals |
| Tab | | Look from its shoulders |
| T | Start again | Start again |

**You win as a hunter** when its three crystals and then its chest are broken, before the city is gone. **You win as the creature** when all sixteen things in the city are down. Then hunters come for you: four at first, more as the city falls.

## Its body

| Material | Parts | What goes with it |
|---|---|---|
| Concrete | Feet, pelvis, chest, fists | Standing, and the **slam**: a wave along the ground that cracks buildings and throws cars. Each one wears its fists |
| Rebar | Thighs, arms | Walking, and **grab and throw**: it pulls in a car, or a lump of road if there is none |
| Glass | Two shoulders, back plate | The **volley**, which uses up the glass it throws |
| Crystal | Two on its back, crown | The **warp**, and all healing |

- **Legs.** Two good legs: full speed, less as they crack. One: it limps, leaning on a fist. None, or no pelvis: it crawls on its arms. No arms either: it lies where it is. An arm that goes takes its fist with it, a thigh its foot.
- **Healing.** While a crystal lives, broken parts are drawn back from where they fell, more slowly with each crystal lost. A cracked crystal mends. A broken one never does.
- **Shields.** Each shoulder of glass covers the crystal behind it, from hunters and from everything else. The crown is open, but only from the front.
- **Blows add up.** What was hit a moment ago gives way sooner.
- **The warp** lasts longer with more crystals. Within 19 m, cars swell and orbit, debris hangs, hunters fall slowly and walk as if through water, and the city cracks.

Concrete and rebar give way to a long pull. Glass and crystal are quicker to strike.

## Changing it

`max/psx.hulk.js` starts with `params`, and each can be sent to it as `set <name> <value>`: `speed`, `turn`, `heal`, `crystalheal`, `reach`, `reload`, `hunters`, `temper`. Other messages: `side_to hunter|hulk`, `again`, `power slam|volley|grab|warp`, and `smash <part>` to break one part (`thighL shinL thighR shinR pelvis chest armL fistL armR fistR glassL glassR glassB crysL crysR crown`).

MIDI notes still play the objects, body included.

The body's sizes, the buildings and the map are in `tools/make_hulk_scene.py`. After a change:

```
cd psx
python tools/make_hulk_scene.py
python tools/build_ruin.py hulk-city
```

## How it works

Each frame `psx.hulk.js` runs first. It moves the creature, plants its feet, finds its knees and elbows, and sends Ruin a place and a rotation for each part (`pose n x y z qx qy qz qw`). Damage goes the same way, as load: `shock n amount`. Ruin reports back the health of every object, and that is all the creature knows of itself.

`poly~` has 32 voices here instead of 16. An object costs almost nothing until it sounds; in a simulated fight 7 sounded at once on average, 12 at most.

`psx.hulk.js` also draws the cars, shards, shock waves, hunters and the display, as boxes for Ruin's shader.
