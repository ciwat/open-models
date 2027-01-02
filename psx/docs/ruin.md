# Ruin

![Eight scenes of things that come apart](ruin.png)

*Drawn by the shaders in `max/` outside Max, from a simulated run of the patch.*

Eight scenes of cables, slabs, panes, planks and cloth that you can pull, strike and grind until they come apart. Each is a note: it creaks, snaps, sheds its debris and mends while you leave it alone. Nothing is a sample, and nothing is a tuned filter.

Open `max/psx_ruin.maxpat` in Max 9, click the toggle, then click the render window. Everything it needs is in Git. Start with the sound low.

| Key | Action |
|---|---|
| WASD, drag, Shift, Space, F | Walk, look, run, jump, back to the start |
| E | Pull: load builds while you hold. Let go early and it rings |
| R | Strike. Run at it for a harder blow |
| G | Grind: a bow that grips and slips |
| N, B, or the glowing gate | Next scene, previous scene |
| V | Drop a load of debris |
| T | Mend everything |
| 1 to 6 | Make what you look at from cable, rebar, slab, timber, glass, sheet |
| X | Tear the picture |
| Right-click, or hold C | Who made what is in the scene |

The camera is `psx.walk.js`, which is [camrig](https://github.com/ciwat/camrig) with jumping and collision. All of camrig's messages and hooks work.

From outside: MIDI notes play the object of that pitch, or the nearest in another octave, with the touch chosen by `action`. The mod wheel is Load and the pedal is `latch`. Every control takes `<name> <0 to 1>`, sent to `v8 psx.ruin.js`.

## Scenes

`ruin-party-wall`, `ruin-bridge`, `ruin-greenhouse`, `ruin-linen`, `ruin-city-block`, `ruin-gravel-organ`, `ruin-ship`, `ruin-net`. They are written by `tools/make_ruin_scenes.py` and are ordinary [scene files](scene-file.md), so the scene editor opens them (**Start from a copy**), with one more entry:

```json
"ruin": {
  "title": "Greenhouse", "hint": "one pane takes the next with it",
  "action": "strike", "surface": "concrete", "chunks": "same", "exit": [0, -11.4, 0],
  "p": {"load": 0.85, "brittle": 0.9, "coupling": 0.62},
  "notes": [{"note": 48, "material": "glass", "pos": [-4, 0.6, -7], "width": 1.82, "height": 2.3, "turn": 90, "floor": 0}]
}
```

- `notes`: up to 16, or as many as `psx.ruin.js` is given as its argument, up to 64. `depth` makes a plate into a block, `scale` and `big` are for sound and picture of very large things. `pos` is the foot of its middle, `turn` the way it faces, `floor` where its debris lands, `form` overrides the shape.
- `exit`: x, z and the turn of the gate to the next scene. The order is `SERIES` in `psx.ruin.js`.
- `p`: any control. What is left out is at its usual setting.

After a change: `python tools/make_ruin_scenes.py`, then `python tools/build_ruin.py` (one scene: `build_ruin.py ruin-net`; only the patch and the sound: `build_ruin.py patch`).

## How it works

**The sound** is three `gen~` devices, generated from `gen/ruin_*.gen`. Edit those, not the `.gendsp` files.

| Device | What it does |
|---|---|
| `psx_ruinvoicedsp`, 16 times in `poly~` | One object: up to 80 masses, links and hinges, stepped once per sample, and a bundle of strands that share the load. When one snaps the rest carry more, which makes the avalanches |
| `psx_ruinfalldsp` | Up to 96 chunks with a weight, size and shape. They fall, bounce, roll, split and strike a simulated ground |
| `psx_ruinstreetdsp` | Facade echoes, dust that muffles, a limiter |

`psx.ruin.js` builds each structure from real stiffness, density, thickness and tension, writes it to the buffer `ruinform`, and passes a failing object's load to its neighbours. `gen~` writes what happens to `ruinstate` and `ruinchunks`.

**The picture** comes from the same numbers. Each frame the script puts them in a 32 x 64 float texture, one row for each object, and `psx.ruin.jxs` reads it at every vertex: how far it is pulled and towards whom, how much each mass vibrates, which sixteenth of it is cracked, and how long ago it fell. Strands recoil from where they broke, panes tilt out of the frame, stones tumble. The surfaces are drawn by the shader, with no texture page.

## What differs from the browser version

- An object keeps its own voice, so nothing is cut off to make room, and its damage stays with it.
- Debris falls from where the object broke, in the scene. **Fall height** multiplies that height: 0.5 = as it is.
- Load goes to whatever stands nearest, not to the next key.
- There are no spectrum maps. The patch has a live spectrum.

## Checks

`node --test test/psx-ruin.test.mjs` runs the saved patch, its scripts and its `gen~` code without Max. It cannot check what Max, Jitter or your graphics card do.

If the sound breaks up, raise the signal vector size to 256 or more. Each object that is sounding takes a few per cent of a processor core.
