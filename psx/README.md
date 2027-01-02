# psxkit

> **Slim branch.** Open `max/psx_ruin.maxpat` or `max/psx_hulk.maxpat`. The demo scenes, the overworld and the templates that use scans need the full library: for those, use `gely-overworld`.

> This folder is part of open-models. Run the commands below from inside `psx/`. The library one level up is found by itself, so `--library` is not needed.

A PlayStation 1 look for real-time 3D in Max 9 / Jitter: a reusable material, a converter that turns GLB models into PSX-style geometry, and nine demo scenes.

![Dungeon, city and Mars scenes](docs/kaykit-scenes.png)

## Try it

1. Download the repository and keep everything in `max/` together.
2. Open `max/psx_scenes.maxpat` in Max 9, using the default `glcore` graphics engine.
3. Click the toggle, then pick a scene: `dungeon`, `city`, `mars`, `hangar`, `fossils`, `reef`, `statues`, `anatomy` or `colossus`.

The scenes render at 320 x 180 and scale up 4x to a 1280 x 720 window.

![Sculpture garden, anatomy theatre and desert](docs/sculpture-anatomy.png)

## The overworld

`max/psx_overworld.maxpat` is one large map, sewn together from six of the big landscapes, with gates to all the other scenes.

```sh
python tools/build_overworld.py --only 20     # a quick start: the overworld and the 20 quickest scenes
python tools/build_overworld.py               # everything: 114 scenes, about 1.1 GB, 5 minutes or more
```

Then open the patch, click the toggle and click in the render window. Walk into one of the six paintings round the castle, or follow a road to
the gate in each land (a beam of light stands over it). The scenes with moving
fluid have their own gate, on the floor of a dried-out basin behind the castle. Each takes you through three of its scenes, picked by a seeded shuffle, so none comes up twice
until all have been seen. Every scene has a glowing gate somewhere you can walk to, which leads on, and in the end back to the overworld.

- **N** skips to the next scene, **O** goes back, **F** returns to the start of the scene.
- **Scenes per trip** and **Seed** are in the patch. The same seed always gives the same trips; 0 is different every time.
- **test 6** shows every built scene for six seconds each and lists the slowest. All visits are timed into `psx_performance.csv`, beside the patch.
  Click **fps 1000, sync 0** first to see how much speed is to spare; otherwise everything that keeps up reads 60.

Which gate leads where is set in `tools/make_overworld.py`: change `POOLS` (and `BASIN` for where the dry basin lies), run it, then `python tools/build_overworld.py overworld --rebuild`.

### Portrait or landscape

The key `\` stands the picture on end and lays it down again; so do **portrait** and **landscape** beside `v8 psx.screen.js`, for keyboards without that key. Portrait is a 540 x 960 window over a picture of 180 x 320. `windowsize 1080 1920` (or any other size) opens it larger and turns it to match. The two resolution messages work in both.

- The lens opens from 50 to about 75 degrees, on foot, riding and in the guided shots, so you see less to the sides and more above and below.
- The cards and credits have a layout for the narrow screen.
- Your choice is kept in `my_screen.json` beside the patch. Git ignores it, so there is no need to save the patch. Delete it to start wide again.
- The demo scenes in `psx_scenes.maxpat` stay wide.

## Ruin

![Things that come apart](docs/ruin.png)

`max/psx_ruin.maxpat` is eight scenes of cables, slabs, glass and cloth to pull, strike and grind until they come apart. Each is a note of a physical model that runs in `gen~`, and a shader bends and tears it from the same numbers. Ready to open: nothing to build. See [docs/ruin.md](docs/ruin.md).

![A creature made of Ruin's materials, in a city](docs/hulk.png)

`max/psx_hulk.maxpat` puts those materials into a game: a creature of concrete, rebar, glass and crystal wrecks a city, and loses speed and powers as its parts break. Hunt it, or be it. Ready to open. See [docs/hulk.md](docs/hulk.md).

## Make your own scenes

```sh
pip install -r tools/requirements.txt
python tools/scene_editor.py --library path/to/open-models
```

![The scene editor](docs/editor.png)

The editor opens in your browser and runs only on your computer. Without `--library` it looks for an `open-models` folder next to this one, then falls back to downloading each model as you use it.

1. Pick a model on the left and click in the view to place it. It stands on whatever is under the pointer.
2. Add lights, and set the look, ground and camera on the right.
3. **Play camera** and **Walk around** build the scene and test it with the same scripts and shaders Max uses.
4. **Build for Max** writes the files into `max/`. In the patch, click `scenes`, then pick yours from the menu.

After changing a scene, build it and pick it again in Max. To start from something finished, open `crystal-room` or `dungeon` under **Start from a copy**.

Scenes are plain JSON files: see [docs/scene-file.md](docs/scene-file.md). `python tools/build_scene.py max/psx_<name>_scene.json` builds one without the editor. Each build also writes `psx_<name>_credits.txt`. Most models are CC0; NASA's follow its media guidelines.

There are 37 smaller themed templates too, from `treasure-vault` to `empty-pool` and `mirror-lake`. They are written by
`tools/make_scenes.py`, `tools/make_quiet_scenes.py` and `tools/make_strange_scenes.py`, and their pictures by `tools/make_textures.py`.

**NIH 3D scenes:** `capsid-cathedral`, `ward-at-night`, `protein-forest`, `synapse`, `airway`, `antibody-migration`, `specimen-library` and `the-fold`
Here in open-models the NIH 3D models are already in the library, so those scenes load without fetching anything. The fetch script is only for getting the originals.

need `python tools/fetch_nih.py` first (about 515 MB, public domain and CC-BY). The first conversion of each big model takes up to a minute.

**Museum scenes:** 53 templates built round museum scans, listed with their moods in [docs/museum-scenes.md](docs/museum-scenes.md) and written by
`python tools/make_museum_scenes.py`. Their models are in the open-models library. A few scans are non-commercial, such as the British Museum's: each built scene's
`_credits.txt` gives the licences. To look for other scans, `python tools/fetch_museums.py find` writes a page to choose from and `get` downloads your picks with your own Sketchfab API token.

**Your own models:** drop a `.glb`, `.stl`, `.obj` or `.ply` file on the editor's window, or put it in `models/` and press **Refresh**.
It appears under **My models** and is converted like the scans. Git ignores that folder. See [models/README.md](models/README.md), and
[docs/models-to-download.md](docs/models-to-download.md) for some worth fetching.

For large maps (400 x 400 and up), open one of the templates such as `alpine-pass` or `lighthouse-isle` with **Open…**,
or choose a **Landform** in the Ground tab. These scenes are much heavier than the small ones: up to about 400,000
triangles, and a 15 to 60 MB mesh file after **Build for Max**.

## Who made this?

![Credits and outlines in four scenes](docs/credits.png)

**Right-click** something in the render window to see its title and creator. **Hold** the right button, or the **C** key, and
everything is outlined in the colour of its source while a reticule follows the mouse and drifts towards nearby works.
Take the mouse to the edge of the picture to turn. Right-click empty sky for a list of what is in the scene.

| Colour | Source |
|---|---|
| Amber | Museum scans: the `museum` and `smithsonian` parts of open-models |
| Blue | The rest of open-models: KayKit, NASA, Khronos, Poly Haven |
| Green | Your own files, from `models/`, `textures/` and `sounds/` |
| Pink | AI-generated: shapes, terrain, pictures and sounds made by code that Claude wrote |

Scans and pictures reduced for a scene are still credited to whoever made the original, never as AI-generated.
The library records who made a 3D model, which for a sculpture is often the museum that scanned it. The artists of some works are in
`data/artists.json`, checked against the museums' own records; add more there as `"source/id": "Name, year"`.
A picture of your own in `textures/` needs a text file of the same name: `Title by Creator, LICENCE, https://...`

`max/psx.works.js` runs this. It takes `drift 0.` to `drift 1.` (the pull of the reticule), `linger 6` (seconds a credit stays) and `page` (open the
web page of the last work). Scenes built before this was added need building once more.

## Cauldron

Press **B** while walking and a pot appears in front of you, in any scene. Hold **1** to **9** or **0** to pour, look into it to stir, **V** to tip it out. What is in it changes the scene: milk brings fog, violet goo lowers gravity, nougat stops time, and a brew that is still in streaks scrambles the textures until it comes together. Ingredients are in `max/cauldron.json`. See [docs/cauldron.md](docs/cauldron.md).

## Doodles

Draw an outline and it becomes a solid, jointed, moving part of a creature, plant, machine, building, instrument or arithmetic fractal, from ten centimetres to sixty metres tall. In the overworld press **G** while walking to call one, such as a house with legs, **R** to ride it, and **P** to draw your own in the air. Or draw in `max/psx_doodle.maxpat`, or in a browser with `python tools/build_doodle.py`. See [docs/doodle.md](docs/doodle.md).

## Fluid

![Fluid scenes](docs/fluid.png)

Eight scenes have a hollow in the ground with moving fluid in it, worked out on the GPU by the external `fluid.compute` (Windows) and drawn as one surface. Any scene with a landform can have one. See [docs/fluid.md](docs/fluid.md).

## Sound

Scenes can have sound: drones that come and go, bells, drips, a clock that stops while you watch it, footsteps. Everything is placed
round the camera, dulled by walls, bent by movement and given the echo of its room. Long silences are part of it. **M** mutes.

Every scene has it. The nine demos play straight away; for the rest, once you have built them, run

```
python tools/build_sound.py
```

A scene's sounds are a short text file in `sounds/scenes/`, where loudness, pitch, position and timing can follow the moving object, the
time you have spent there, how still you stand or which way you look. Your own patches can start sounds and be started by them.
[docs/sound.md](docs/sound.md) has all of it.

Texture scramble reaches the sound too: the same share of the scene's sound memory is read from the wrong place, on the same `step` and `tempo`.

## Memory

What you look at longest comes back in later scenes: among the pieces of a scramble, or by itself when you press **M**. [docs/memory.md](docs/memory.md) has the settings.

## Walk around

Turn on `walk` in the patch, then click the render window.

![Walking views in six scenes](docs/walking.png)

| Key | Action |
|---|---|
| WASD or arrows | Move |
| Drag the mouse | Look |
| Space | Jump: hold for full height, tap for about half |
| Shift | Run |
| F | Back to the start |
| Mouse wheel, `-` and `=` | Walking speed |
| Tab | Walk, fly, orbit |

You can stand on what you can reach: crates, plinths, the steps of the anatomy theatre. Mars and the reef have low gravity, and the city street goes on for ever in both directions. Moving objects, such as the police car, are not solid.

`max/psx.walk.js` is the camera from [camrig](https://github.com/ciwat/camrig) with jumping, collision and head bob added. All of camrig's messages and hooks still work. Useful settings, sent to `v8 psx.walk.js`: `movespeed`, `sprintmult`, `jumpheight`, `gravity`, `eyeheight`, `bob` (0 = off), `respawn`. Its second outlet reports `step walk`, `step run`, `jump` and `land <speed>`, ready to trigger sounds.

What is solid comes from the geometry itself: the scene builder writes `psx_<scene>_walk.json`. Starting points, walking speeds and limits are in the `WALK` table of `tools/bake_demo_scenes.py`.

While walking, the texture warp is lowered to 0.7 so floors don't swim underfoot, and fog follows true distance (`fog_radial`) so it holds still while you look around. `set affine 1.` brings the full warp back.

## What the material does

`max/psx.material.jxs` works on any geometry drawn inside a low-resolution `jit.gl.node`.

| Effect | Parameters |
|---|---|
| Vertex wobble | `snap` (grid in pixels, `0 0` = off) |
| Affine texture warp | `affine` |
| 15-bit colour with the PlayStation dither pattern | `bits`, `dither` |
| Vertex lighting: ambient, sun, four point lights, baked light with flicker | `ambient`, `sun_dir`, `sun_color`, `l0_pos` ... `l3_color`, `baked`, `flicker` |
| Vertex fog | `fog_color`, `fog_range`, `fog_amount`, `fog_radial` |
| Silhouette: black shapes against the fog | `silhouette` |
| Texture scramble: swaps parts of the texture page around | `scramble`, `scramble_seed`, `scramble_cells`, `scramble_shift` |
| Memories of earlier scenes, from a second texture | `memory`, `recall` |

In the demo patch, send `set <parameter> <values>` to `js psx.scenes.js` to override any of these, `step` for a new scramble, `tempo 120` to scramble on every beat, and `clear` to reset. Both patches have a Scramble section for this, and the **X** key while you walk: tap it for a burst that heals in about a second, hold it to keep the picture and the sound torn. `burst 0.8` does the same as a tap from another patch, and `strength 0.3` makes X gentler.

![Scenes with and without texture scramble](docs/scramble.png)

## Convert your own models

`tools/psx_bake.py` turns a GLB into a `.jxf` geometry file and one small `.png` texture page.

```sh
pip install -r tools/requirements.txt
python tools/psx_bake.py model.glb mymodel                # already low-poly
python tools/psx_bake.py scan.glb myscan --tris 2000      # dense scan: rebuild it first
```

`--tris` reduces the mesh and gives every triangle its own few texels, coloured from the original. Thin parts can suffer; the tool warns when more than a quarter of the surface is lost. Other options: `--scale`, `--texture` and `--max-edge`. For CT scans, such as skulls, add `--shell` to drop the hidden inner surfaces first.

To show the result, with a `jit.gl.shader psxnode @name psxmat @file psx.material.jxs` in the patch:

- Send `read mymodel.jxf`, then a bang, to a `jit.matrix`. Connect it to `jit.gl.mesh psxnode @draw_mode triangles @shader psxmat @texture mypage`.
- Send `read mymodel.png` to `jit.gl.texture psxnode @name mypage @rectangle 0 @filter nearest`.

`psxnode` is the name of the low-resolution `jit.gl.node`; copy that part from the demo patch.

## Rebuild the demo scenes

The scenes come from [open-models](https://github.com/ciwat/open-models). Clone it, then:

```sh
cd max
python ../tools/bake_demo_scenes.py path/to/open-models          # all nine
python ../tools/bake_demo_scenes.py path/to/open-models reef     # just one
```

Layouts and baked lights are in `tools/bake_demo_scenes.py`. Camera paths, moving lights and fog are in the `SCENES` table of `max/psx.scenes.js`.

## If something looks wrong

- **Plain grey surfaces:** the texture did not load. Check the Max console.
- **Scrambled or black surfaces with your own texture:** it may be upside down. Send `param flipv 1.` to the shader. Pages made by `psx_bake.py` are detected automatically.
- **Too bright with your own model:** it may have ordinary vertex colours. Send `param baked 0.` to the shader.

## Credits

Models by Kay Lousberg (KayKit) and the Smithsonian Institution, all CC0. See [CREDITS.md](CREDITS.md) for every source.
