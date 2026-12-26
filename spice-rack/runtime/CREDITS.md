# Credits: bones & art sample pack

Every model in `models/` is derived from a model in this repository's low-poly library , which in turn comes from the sources below.
All twelve are **CC0 1.0** (public domain dedication), so no credit is required; it is given here anyway.
CC0 covers copyright only, not trademarks or publicity rights.

Changes made for the spice rack: simplified to about 3,000 triangles, rotated from glTF Y-up to Z-up, centred, scaled to a bounding sphere of radius 1, base-colour texture reduced to 512 px, saved as Wavefront OBJ + MTL.
Models without a colour map in the library (deer skull, dancer figurine) get a plain material colour. Normal and occlusion maps are not carried over.

| Rack id | Original title | Creator | License | Triangles | Link |
|---|---|---|---|---|---|
| `deer-skull` | White-tailed Deer: Skull and Mandible | Smithsonian Institution | CC0-1.0 | 17636 → 3000 | [source](https://3d-api.si.edu/content/document/3d_package:fcc69841-d8be-4103-be0f-143e374c9ce6/PALDEERSKULL-150k-1024-low.glb) |
| `bison-femur` | Bison bison (Linnaeus): A: Femur | Smithsonian Institution | CC0-1.0 | 17640 → 3000 | [source](https://3d-api.si.edu/content/document/3d_package:c28aeffd-b452-44f0-9a81-ee340fbaef49/Bison_bison_-Linnaeus-150k-1024-low.glb) |
| `deer-vertebra` | Odocoileus hemionus: Vertebra. Cervical. | Smithsonian Institution | CC0-1.0 | 17640 → 3000 | [source](https://3d-api.si.edu/content/document/3d_package:e30c4375-f116-45e6-ae8d-eb257cb2b584/Odocoileus_hemionus-150k-1024-low.glb) |
| `sabre-tooth` | Smilodon fatalis (Leidy): tooth | Smithsonian Institution | CC0-1.0 | 17640 → 3000 | [source](https://3d-api.si.edu/content/document/3d_package:19a0e367-a669-499b-b8c6-6809e5c4a249/Smilodon_fatalis_-Leidy-150k-1024-low.glb) |
| `tusk` | Tusk | Smithsonian Institution | CC0-1.0 | 17640 → 3000 | [source](https://3d-api.si.edu/content/document/3d_package:8af570ba-2c32-455f-befd-4a8b7278c2f4/nmafa-74_20_1a-150k-1024-low.glb) |
| `bison-teeth` | Bison latifrons: Teeth | Smithsonian Institution | CC0-1.0 | 17640 → 3000 | [source](https://3d-api.si.edu/content/document/3d_package:2153b165-0392-4fa5-93ad-f3789cf56d8d/Bison_latifrons-150k-1024-low.glb) |
| `baluster-vase` | Baluster vase, from a five-piece garniture (F1980.190-.194) | Smithsonian Institution | CC0-1.0 | 17639 → 2999 | [source](https://3d-api.si.edu/content/document/3d_package:d8c6393a-4ebc-11ea-b77f-2e728ce88125/f1980_191-mesh-smooth-textured-150k-1024-low.glb) |
| `beaker-vase` | Beaker-shaped vase, from a five-piece garniture (F1980.190-.194) | Smithsonian Institution | CC0-1.0 | 17640 → 2999 | [source](https://3d-api.si.edu/content/document/3d_package:d8c63a70-4ebc-11ea-b77f-2e728ce88125/f1980_193-smooth-textured-150k-1024-low.glb) |
| `dancer` | Figure of a Dancer | Smithsonian Institution | CC0-1.0 | 17640 → 3000 | [source](https://3d-api.si.edu/content/document/3d_package:88de08dd-b8ab-470a-b987-ed6fe35def04/figure-of-a-dancer-150k-1024-low.glb) |
| `incense-burner` | Lidded incense burner (xianglu) with geometric decoration and narrative scenes | Smithsonian Institution | CC0-1.0 | 17640 → 3000 | [source](https://3d-api.si.edu/content/document/3d_package:ce850625-2cf1-4c6f-9086-0d5845d9a664/incense-burner-in-the-form-of-a-mountain-(boshanlu)-150k-1024-low.glb) |
| `ritual-vessel` | Ritual wine container (fangyi) with masks(taotie), serpents, and birds | Smithsonian Institution | CC0-1.0 | 17636 → 3000 | [source](https://3d-api.si.edu/content/document/3d_package:d8c62f94-4ebc-11ea-b77f-2e728ce88125/f1930_54-part_01-smartscan-fixed-textured-150k-1024-low.glb) |
| `picture-frame` | pictureframe large A | Kay Lousberg | CC0-1.0 | 60 → 60 | [source](https://github.com/KayKit-Game-Assets/KayKit-Furniture-Bits-1.0) |

Rebuild: see the `ciwat/open-models` repository, `spice-rack/pack/build_pack.mjs`.

## Camera

`camrig.js` is from https://github.com/ciwat/camrig (the same author as this pack), shipped unmodified.
