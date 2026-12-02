# Third-party material

The SVG wordmark and tagline text in `docs/brand/` is converted to outlines from Fraunces (SemiBold), IBM Plex Sans and IBM Plex Mono, all published under the SIL Open Font License 1.1. The UI now bundles two subsets of those fonts in `museum/ui/fonts/`: IBM Plex Sans Regular and SemiBold, and Fraunces SemiBold, each under the SIL Open Font License 1.1 (`OFL-IBM-Plex-Sans.txt`, `OFL-Fraunces.txt`). They are shipped as files, not fetched from a CDN.

## Code in `site/vendor/`

- **three.js** r160, MIT (`site/vendor/three/LICENSE`), including the GLTFLoader, OrbitControls and SkeletonUtils examples.
- **meshopt decoder** from meshoptimizer 0.18, MIT, Copyright (C) 2016-2022 Arseny Kapoulkine (header in `site/vendor/three/examples/libs/meshopt_decoder.module.js`).

## Reference material

The models were built without copying third-party images or geometry. Reference photographs (some under CC BY-SA on Wikimedia Commons) were viewed only, as stated in each asset's `PROVENANCE.md`.

## Eneolithic and shared models in `assets/`

The `ENE-*` assets (houses, pits and ovens, palisade, field plots, pottery, tools, textile weights, ornaments, people, hunting, workshop, herding) and the shared `ANIMAL-003`, `PERSON-VAR-001`, `WATERCARRY-001`, `FENCE-001`, `LAND-003`, `NEO-WOODLAND-001` and `HAL-FIELD-001` are the project's own work: Blender and Python generators, no third-party images or geometry. Licence: CC BY 4.0 (`LICENSE-ASSETS.md`). The line "unselected" in their `asset.json` (`own_work_license`) and `PROVENANCE.md` predates that choice and is superseded by it. Reference photographs and plans cited there were viewed only and are not copied.

## Agent skills

- **caveman** output-style skill, `.agents/skills/caveman/SKILL.md`, copied from [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) at commit `41d4d9afb04a62a4ced3285326998b44895493b1`, Apache-2.0.
