# Third-party material

The SVG wordmark and tagline text in `docs/brand/` is converted to outlines from Fraunces (SemiBold), IBM Plex Sans and IBM Plex Mono, all published under the SIL Open Font License 1.1. The UI now bundles two subsets of those fonts in `museum/ui/fonts/`: IBM Plex Sans Regular and SemiBold, and Fraunces SemiBold, each under the SIL Open Font License 1.1 (`OFL-IBM-Plex-Sans.txt`, `OFL-Fraunces.txt`). They are shipped as files, not fetched from a CDN.

## Code in `site/vendor/`

- **three.js** r160, MIT (`site/vendor/three/LICENSE`), including the GLTFLoader, OrbitControls and SkeletonUtils examples.
- **meshopt decoder** from meshoptimizer 0.18, MIT, Copyright (C) 2016-2022 Arseny Kapoulkine (header in `site/vendor/three/examples/libs/meshopt_decoder.module.js`).

## Reference material

The models were built without copying third-party images or geometry. Reference photographs (some under CC BY-SA on Wikimedia Commons) were viewed only, as stated in each asset's `PROVENANCE.md`.

## Eneolithic and shared models in `assets/`

The `ENE-*` assets (houses, pits and ovens, palisade, field plots, pottery, tools, textile weights, ornaments, people, hunting, workshop, herding) and the shared `ANIMAL-003`, `PERSON-VAR-001`, `WATERCARRY-001`, `FENCE-001`, `LAND-003`, `NEO-WOODLAND-001` and `HAL-FIELD-001` are the project's own work: Blender and Python generators, no third-party images or geometry. Licence: CC BY 4.0 (`LICENSE-ASSETS.md`). The line "unselected" in their `asset.json` (`own_work_license`) and `PROVENANCE.md` predates that choice and is superseded by it. Reference photographs and plans cited there were viewed only and are not copied.

The selected `NEO-POLISH-001` models and animation are project originals under CC BY 4.0. The kit uses the original `NEO-PERSON-001` body and incorporates no third-party media.

## Medieval cart

`MED-WAGON-001` (only `cart_two_wheel` is copied) is the project's own work; no third-party images or geometry. Its `asset.json` lists `incorporated_resources` of project work (LT-HORSE-001, LT-CATTLE-001, MED-PERSON-001) that went into the team rigs and `person_wagon`, which are not copied. Licence: CC BY 4.0 (`LICENSE-ASSETS.md`), recorded in its `asset.json` and in a "Museum use" section of its `PROVENANCE.md`.

## House models of the epochs in progress

The house models `EBA-HOUSE-001`, `EBA-HOUSE-002`, `LT-HOUSE-002`, `HILL-HOUSE-001`, `ROM-HOUSE-001`, `ROM-HOUSE-002`, `MBA-HOUSE-001`, `MBA-HOUSE-002`, `LNE-HOUSE-001`, `FEN-HOUSE-001`, `MIG-HOUSE-001`, `STATE-HOUSE-001`, `STATE-CHURCH-001` and the ruin states `LMED-RUIN-001` (only the models the first, empty village of each epoch uses) are the project's own work: procedural generators, no third-party images or geometry (`incorporated_resources` is empty in each `asset.json`). Licence: CC BY 4.0 (`LICENSE-ASSETS.md`); each copy records this in its `asset.json` (`own_work_license`) and in a "Museum use" section of its `PROVENANCE.md`. Reference photographs cited there were viewed only and are not copied.

## Twin Crowns landscape, workshop models and collection studies

The TC and OBJ models and their seven supporting fixture models introduced with the museum collection are original project geometry and colours, released by the owner under CC BY 4.0 (see LICENSE-ASSETS.md). This selection supersedes draft studio licence fields for these models. Catalogue photographs belong to their respective rights holders and were used as visual references only. The collection labels identify the accession, institution and uncertainty; each object's provenance links to its museum record.

### Březnice Mini house maintenance

Strata Bohemica, CC BY 4.0. The roof caps, eave shapes and surface variants are project work based on the existing HOUSE-004 and HOUSE-005 models and their credited textures. The linked archaeological figures served as references. All comparison images show the museum running in Godot 4.5.1. [House schedule and sources](research/breznice-mini-house-maintenance.md)
