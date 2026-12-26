# The cauldron

A pot you can call up in any scene. What you pour into it, how much, and how well you stir it change the scene around you: its colour, fog, light, texture, gravity, pace and time.

| Key | |
|---|---|
| B | bring the pot to you (you have to be walking), or put it away when you are beside it |
| 1 to 9, 0 | pour, for as long as the key is held |
| look into the pot | the spoon goes round where you look. Look away and it carries on by itself |
| V | tip it out: the scene goes back to how it was |

Both patches have the same controls as buttons, in the CAULDRON section on the far right.

| Key | Ingredient | A pot full of it |
|---|---|---|
| 1 | slime green | green air, nearer fog, wobbling corners, textures that sway |
| 2 | violet goo | violet, stars come out, low gravity |
| 3 | ember | red air, lamps burn brighter and flicker. It is hot: it glows and bubbles |
| 4 | pearl | fog lifts, more light, no dither |
| 5 | chocolate | dark brown, heavy, slow |
| 6 | ganache | everything becomes a silhouette |
| 7 | caramel | golden, wading pace, the scene's clock runs at a third |
| 8 | milk | thick white fog |
| 9 | nougat | time all but stops, few colours |
| 0 | milk chocolate | sepia |

- **How much** is in the pot sets how far the scene goes. It holds four ingredients at a time; a fifth takes the place of whichever there is least of.
- **How well it is mixed** matters too. While two or more ingredients lie in streaks, the scene's textures (and sounds) are scrambled. They settle as the brew comes together. Thin things mix quickly; chocolate and nougat take patience.
- Putting the pot away keeps the brew in force. A new scene starts with an empty pot, unless **keep between scenes** is on.
- Objects are not changed: geometry and lamp positions are baked.

## Messages to `[v8 psx.cauldron.js]`

`fetch`, `away`, `tip`, `pour <number or name> [seconds]` (names with spaces: `pour violet_goo 2`), `pour off`, `stir look|auto|off`, `strength 0..1`, `carry 0|1`, `report`.

## Your own ingredients: `max/cauldron.json`

The order of the list is the order of the keys. `tau_y` to `slope_y` say how it flows, as in the `presets.json` of the original patch: `tau_y` is the push it needs before it moves at all, `K` how thick it is, `n` below 1 thins when stirred. `color`, `spec` and `glow` are its look, `heat` what pouring adds, `rate` how fast it pours (0.05).

`scene` is what a full pot of it does. Anything left out is not touched.

| Field | |
|---|---|
| `air`, `tint` | colour the light and fog lean to, and how far (0 to 1) |
| `fog` | times the fog distance: 0.2 = close, 2 = far |
| `light`, `lamps` | times the daylight, times the baked lamps |
| `flicker`, `stars`, `silhouette`, `scramble` | added to the scene's own |
| `snap` | times the vertex grid: 0.3 = heavy wobble |
| `sway` | how far textures slide to and fro, as a share of the page (0.005) |
| `coarse`, `smooth` | bits of colour taken away; 1 = no dither |
| `gravity`, `pace`, `time` | times falling, walking, and the clock of moving things |

`unmixed` at the top is how much a streaky brew scrambles the scene.

## How it works

It is the solver of the spice rack cauldron (Herschel-Bulkley fluids sharing one flow), ported from its GPU passes to a script on 64 x 64 cells instead of 256 x 256 (512 x 512 for the ingredients). Being this small, it needs no GPU passes and no reading back, so the script always knows exactly what is in the pot. The surface is 234 triangles and the liquid a 64 x 64 texture that is redrawn every frame, both drawn with `psx.material`.

Compared with the original: at the same grid size and with matching settings, speed, pressure, heat and ingredients agree closely (correlation 0.99). At 64 cells the overall swirl is similar, but streaks are fewer and land elsewhere. Also different on purpose: nothing is lost while stirring, and the pattern that shows the flow slowly recovers. Left out: herbs, melting, reactions and dents.
