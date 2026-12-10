# TC-BACKWATER-001 · r001

## Basis

Studio inputs at `c15e46318c2e9b3ba4da014c3223811a3fe986e5`. Read-only museum fixtures and scene references at `d99a484c5c5e41c62fcc6c146230a6efd1a67b76`. The private source and return GLBs are authored in metres. The proof uses native fixture scale unless described below.

- Museum museum/data/villages/breznice.json stream.width_m and landscape/twin_crowns_brook.json provide the scale and bend reference. The oxbow is a fictional local addition.
- Studio content/research/epochs/asset-review/B-bronze-hallstatt.md, HAL-BROOK-001 row, identifies coupling between stream water and terrain.

## Components

- **oxbow_neck** · R gravel and silt sill with a depressed centre. F mouth and crest elevation.
- **silty_shelf** · R asymmetric band of wet silt, submerged bed and drier turf. F width and curvature.
- **vegetated_plug** · R accumulated sediment and dense emergent blades across the second mouth. F height, cover and location.
- **backwater_distant** · R reduced bend, sill and plug preserving the crest silhouettes. F landscape placement.

## Reuse decisions

- `art/returns/hallstatt-batch2/HAL-BROOK-001/r001/models/brook_shallows.glb` · HAL-BROOK-001 r001, review B §4, author pass with terrain integration caveat. The reopened 10 m shallows and water node form a live stream segment, unsuitable for an abandoned bend.
- `art/returns/economy-batch9/SEASONVEG-001/r001/models/mud_puddle_patch.glb` · SEASONVEG-001 r001, review D, 28 author passes. The reopened seasonal puddle is a small surface decal. Retain it for local mud.
- `art/returns/bronze-bohemia-opus-v2/VEG-001/r001/models/oak_summer.glb` · Existing oak for bank canopy and scale.
- `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` · PERSON-001 r002, shared human reference in the metre-grid views.

Fixture hashes, mesh names and reopened bounds are in `checks/fixtures.json`. Fixture geometry and textures appear only in the packed demonstration. Original geometry and pigment colours are project work. Public licence and historical approval remain with the owner.
