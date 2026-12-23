# Low-poly library

1,084 models for art education, each under 18,000 triangles with textures no larger than 1024 px, plus the scraper that builds them.

Open `index.html` to browse. Models are in `assets/<source>/<id>/model.glb`, and `manifest.jsonl` records source, license and every change made.

| Source | Models | License |
|---|---|---|
| KayKit | 736 | CC0 |
| NASA | 334 (279 distinct subjects; 77 are uncolored STL) | NASA media guidelines, not CC0 |
| Khronos samples | 14 | CC0 |

**Read [ASSETS-LICENSE.md](ASSETS-LICENSE.md) before reusing NASA models.**

## Run it

Needs Node 22+ and Git.

```sh
npm ci
npm test
npm run verify                              # cap, textures, licenses
node src/cli.mjs build                      # add anything new from nasa, kaykit, khronos, manual
node src/cli.mjs build polyhaven --limit 5  # first live test of an untried source
node src/cli.mjs build nasa --force         # rebuild after changing config.json
```

The first build downloads the source repositories into `.cache/` (ignored by Git). Behind an HTTP proxy, set `NODE_USE_ENV_PROXY=1`.

## Sources not yet run

`polyhaven`, `smithsonian`, `threedscans` and `ambientcg` pass tests against mocked responses, but **have never run against the live services**. Nothing from them is in `assets/` yet.

```sh
npm ci
node src/cli.mjs build polyhaven,smithsonian,threedscans --limit 5   # check these first
node src/cli.mjs build polyhaven,smithsonian,threedscans             # then everything
node src/cli.mjs verify
```

Smithsonian is large (the API reported 21,586 files across all qualities), so a full run could outgrow a normal GitHub repository. Use `--limit`.

**Quaternius:** download pack zips from quaternius.com into `data/inbox/quaternius/`, then run `node src/cli.mjs build quaternius`. Three D Scans zips can go in `data/inbox/threedscans/` the same way.

For other hand-picked files, add entries to `data/manual.json`:

```json
[{ "title": "Bust", "creator": "Name", "license": "CC0-1.0", "licenseUrl": "https://...", "sourceUrl": "https://...", "file": "data/files/bust.stl" }]
```

## How reduction works

219 models needed simplifying. Gentle passes run first. If they are not enough, normals are dropped (faceted look) and several methods compete; the result closest to the original in shape and color wins. UVs and vertex colors are carried through, and materials are kept.

## Needs review (30)

The automatic checks flagged these. Some are fine; some are visibly damaged, notably solar panels made of many tiny cells (for example DART, which lost its panels). The checks can also miss damage, so look before using a model in a lesson.

| Model | Reason |
|---|---|
| `aqua-c` | crude simplification |
| `atmosphere-space-transition-region-explorer-astre` | crude simplification, color changed |
| `base-station` | missing texture |
| `cassini-assembly` | crude simplification |
| `cloudsat-a` | crude simplification |
| `communication-and-navigation-outage-forecast-system-cnofs` | crude simplification, color changed |
| `deformation-ecosystem-structure-and-dynamics-of-ice-desdyni` | crude simplification |
| `double-asteroid-redirection-test-dart` | shape changed, color changed |
| `gantry` | crude simplification |
| `hubble-space-telescope-b` | crude simplification, shape changed |
| `ice-clouds-and-land-elevation-satellite-2-icesat-2-a` | crude simplification |
| `international-space-station-iss` | color changed |
| `lunar-atmosphere-and-dust-environment-explorer-ladee` | crude simplification, color changed |
| `lunar-laser-communications-demonstration-llcd` | crude simplification, color changed |
| `magnetospheric-multiscale-mms-a` | crude simplification |
| `mars-2020-perseverance-rover` | crude simplification |
| `nancy-grace-roman-space-telescope-a` | crude simplification, shape changed, color changed |
| `nancy-grace-roman-space-telescope-b` | shape changed |
| `orbiting-carbon-observatory-oco-2` | crude simplification |
| `solar-dynamics-observatory` | crude simplification |
| `space-shuttle-d-door-prt` | missing texture |
| `space-shuttle-d-door-stb` | missing texture |
| `space-systems-loral-ssl-1300` | crude simplification, color changed |
| `station-explorer-for-x-ray-timing-and-navigation-sextant` | shape changed |
| `tall-dish-dish` | missing texture |
| `tall-dish-turntable` | missing texture |
| `terra` | missing texture |
| `tselina-2` | crude simplification |
| `vesta-numisia` | shape changed |
| `vesta-rheasilvia` | shape changed |

## Packs for Max/Jitter

1. Run `node src/cli.mjs gallery`, open `index.html`, tick **add to pack** on models, name the pack and click **Download pack file**.
2. Run `node src/cli.mjs pack path/to/mypack.json`.
3. Open the `.maxpat` in `packs/mypack/`.

A pack is self-contained: glTF files with separate textures (for `jit.gl.model`), `packloader.js` and `CREDITS.md`. In your own patch, send `js packloader.js` outlet 0 to `jit.gl.model`, and keep the patch in the pack folder. Messages: `load`, `next`, `prev`, or a model number.

This has been tested outside Max only.
