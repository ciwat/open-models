# Spice rack

The herb rack for the non-Newtonian cauldron Max patch, with a bones & art sample pack built from this library's models.

- `runtime/` is the distribution: open `nn_cauldron_herbs.maxpat` in Max 9. See `runtime/README.md`. Released as a zip on the Releases page.
- `pack/build_pack.mjs` turns library models into rack models (`node spice-rack/pack/build_pack.mjs <outdir>`, after `npm ci`); `pack/preview_pack.py` makes a contact sheet.
- `src/` has the generators: `build_cauldron_herbs.py` writes the patch, `make_catalog.py` writes `herbs.json` from its recipes plus `herbs_kitchen.json` and any `herbs_pack_*.json`.
- `src/herbs_test.cjs` is a Node test of `herbs.js` with mocked Max objects: `cd spice-rack/runtime && node ../src/herbs_test.cjs`.

```sh
cd spice-rack/src
python3 build_cauldron_herbs.py --out ../runtime     # patch, shaders, presets
python3 make_catalog.py --out ../runtime/herbs.json  # catalog
```

Models are CC0; see `CREDITS.md`.
