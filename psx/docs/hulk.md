# Colossus

![A creature of concrete, rebar, glass and crystal](hulk.png)

*Drawn by the shaders in `max/` outside Max, from a simulated run of the patch.*

A creature eleven metres tall walks through a city and breaks it. Its body is sixteen note objects of [Ruin](ruin.md): every part creaks, cracks, sheds debris and grows back by the same rules, and what it can still do depends on which of them hold. What it wrecks is made of them too: sixteen in the city, forty-two on the testing ground.

Open `max/psx_hulk.maxpat` in Max 9, click the toggle, then click the render window. Everything it needs is in Git. Start with the sound low.

## Two sides

You begin on foot. **Z** changes sides at any time.

| Key | Hunting it | Being it |
|---|---|---|
| WASD, drag, Shift | Walk, look, run | Walk and turn, look round it, run |
| Space | Jump: over its shock waves | Kick the cauldron over |
| E | Pull, with a line that reaches 17 m. Hold it | Slam |
| R | Strike | Glass volley |
| G | Saw, close up | Grab a car. Again to throw it where you look |
| Q | | Crystals |
| Tab | | Look from its shoulders |
| V | Tip out the cauldron | Cry: a call, or a roar when it runs or hunters are close |
| B | Cauldron. B beside it puts it away | Cauldron, your size. B again puts it away |
| 1 to 9, 0 | Pour, for as long as it is held | The same |
| N | The other map | The other map |
| T | Start again | Start again |

**You win as a hunter** when its three crystals and then its chest are broken, before the city is gone. **You win as the creature** when everything in the city is down. Then hunters come for you: four at first, more as the city falls.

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

## Two maps

![The testing ground, its test walls, and the cauldron](hulk-ground.png)

**N**, or the buttons under *Testing*, change the map.

- **The city**, 120 m across, with 16 things to wreck.
- **The testing ground**, 240 m across, with 42 things to wreck and 26 cars. The creature needs about a minute to cross it.

| Place | Where | For trying |
|---|---|---|
| `town` | North | Streets, ten towers, and a landmark of five floors that all comes down with the first |
| `yard` | South-west | Movement and throws: open and flat, a line every 10 m, a post marked every metre up to 12 m, and one wall of each material side by side |
| `works` | South-east | Chimneys, a water tower, a mast, a greenhouse, and a scrapyard of cars to throw |
| `park` | Between them | Room to stand back |

The buttons send these to `psx.hulk.js`: `visit town|yard|works|park` puts you and the creature there, `freeze 1` makes it stand still, `safe 1` keeps you from being hurt, `smash <part>` breaks a part, and `stats` shows the script's time for each frame.

## The cauldron

It is the pot of the other psx patches ([cauldron.md](cauldron.md)): call it, pour, and look into it to stir. Its brew still changes colour, fog, light, gravity and pace. Here it also changes the fight.

| Key | Ingredient | Hunting it | Being it |
|---|---|---|---|
| 1 | slime green | It is slow | The hunters are slow |
| 2 | violet goo | Nothing weighs much: high jumps, cars that fly | The same |
| 3 | ember | Blows do nearly twice as much, to everything | The same |
| 4 | pearl | Its shoulder glass shields nothing | The same, so beware |
| 5 | chocolate | It is slow, and what falls falls hard | The hunters are slow |
| 6 | ganache | It cannot see you from afar | Hunters must come close |
| 7 | caramel | Slow time, for everything but you | Slow time, for the hunters |
| 8 | milk | Fog: it loses you a few steps away | Hunters must come close |
| 9 | nougat | Time all but stops, except for you | Time all but stops, for the hunters |
| 0 | milk chocolate | It hardly mends | You hardly mend |

- **It wants your pot gone.** A strong brew draws it from 80 m away. It kicks the pot over, and a shock wave close by does the same. So the pot is bait, too.
- **Put away, the brew boils off** in half a minute. In the other patches it stays.
- **Badly stirred**, two ingredients in streaks make the creature stagger.

The effects are the `hulk` entries in `max/cauldron.json`: `pace`, `time`, `hits`, `heal` and `sight` multiply, and `bare` above 0.5 opens the shields. The pot itself has no sound here yet.

## Its sound

Every part sounds by Ruin's rules when it is hit or breaks. Two more sounds belong to the creature as a whole. Both are simulated in `gen/ruin_hulk.gen`, with no samples and no oscillators.

**Stone on stone.** Two legs, the waist and the arms are joints where one face drags over another.

- *Friction:* each face is a block on a spring. It sticks until the spring wins, slips, and is caught again. That happens a few times a second in a slow joint, which creaks, and up to about eighty times in a fast one, which drones.
- *Scrape:* while a face slips, its bumps and grains rub over the other's. The faster it slides, the brighter the scrape.
- Both shake one slab five metres wide, and that is most of what you hear. The speeds come from the skeleton itself, so a limp sounds like a limp. A leg that stands carries more weight and grinds harder. Cracked parts run rougher. A joint that is gone is silent.

**The cry.** Breath builds up under three stone lids, throws them open and drops them. The puffs pass through a throat of three pipes, which changes shape as the mouth opens. What comes back from the mouth helps decide when the lids open next. Each crystal holds a lid: as they break the cry gets thinner and rougher, and without them it rasps.

| Cry | When |
|---|---|
| Call | Now and then when it is alone, and before the warp |
| Roar | It turns on you, or the city is gone |
| Pain | It loses a part |
| Grunt | It lifts, throws, slams or fires |
| Death | The chest goes, with no crystal left |

## Changing it

`max/psx.hulk.js` starts with `params`, and each can be sent to it as `set <name> <value>`: `speed`, `turn`, `heal`, `crystalheal`, `reach`, `reload`, `hunters`, `temper`, and for its sound `drone`, `scrape`, `cryvolume`. Other messages: `side_to hunter|hulk`, `again`, `power slam|volley|grab|warp`, `cry call|roar|pain|death|grunt`, and `smash <part>` to break one part (`thighL shinL thighR shinR pelvis chest armL fistL armR fistR glassL glassR glassB crysL crysR crown`).

MIDI notes still play the objects, body included.

The body's sizes, the buildings and the map are in `tools/make_hulk_scene.py`. After a change:

```
cd psx
python tools/make_hulk_scene.py
python tools/build_ruin.py hulk-city hulk-ground
```

## How it works

Each frame `psx.hulk.js` runs first. It moves the creature, plants its feet, finds its knees and elbows, and sends Ruin a place and a rotation for each part (`pose n x y z qx qy qz qw`). Damage goes the same way, as load: `shock n amount`. Ruin reports back the health of every object, and that is all the creature knows of itself.

`poly~` has 64 voices here instead of 16. The city uses 32 of them and the testing ground 58. An object costs almost nothing until it sounds; in a simulated fight 7 sounded at once on average, 12 at most.

`psx.hulk.js` also draws the cars, shards, shock waves, hunters and the display, as boxes for Ruin's shader.
