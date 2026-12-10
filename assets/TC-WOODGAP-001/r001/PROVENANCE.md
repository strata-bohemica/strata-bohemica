# TC-WOODGAP-001 · r001

## Basis

Studio inputs at `51f128b9cffbc24f76bd571b312a7350a342f877`. Read-only museum fixtures and scene references at `d99a484c5c5e41c62fcc6c146230a6efd1a67b76`. The private source and return GLBs are authored in metres. The proof uses native fixture scale unless described below.

- Museum docs/twin-crowns/README.md, “The place across epochs”, “Landmarks to preserve or reserve” and “Scale and fit”. Terrain is a design reference. All kit dimensions are project fits in real metres. Pins 1–2 place a woodland break on the grazing shoulder.
- Studio content/research/epochs/asset-review/A-neolithic-to-final-eneolithic.md, NEO-WOODLAND-001 (draft U), and C-latene-to-slavic.md, SLAV-WOODLAND-001 (A). E for all parts is limited to these source assets and the designed woodland margin.

## Components

- **split_standing_snag** · R · Torn bole with a returning inner rim, exposed pale wood and three branch stubs. F · fall and location.
- **sapling_island** · R · Five unequal young stems, leaf masses and grass at the foot. F · cohort density and ages.
- **rotting_nurse_log** · R · Receding bark scales, projecting deadwood, moss and shelves on a tapered low log. F · decay stage and alignment.
- **canopy_gap_distant** · R/F · Combined replacement retaining split crown, mid-height leaves and low log. Use at the separate assembly origin in scene_fit.json.

## Reuse decisions

- `art/returns/neolithic-batch1/NEO-WOODLAND-001/r001/models/oak_dead_standing.glb` · 12.53 m whole standing dead oak. The new shorter snag exposes a hollow split crown.
- `art/returns/slavic-batch1/SLAV-WOODLAND-001/r001/models/tree_birch_sapling.glb` · Existing 2.00 m sapling supplies a separate margin tree in summer state. The island supplies an uneven regeneration cohort.
- `art/returns/twin-crowns-long/TC-WINDTHROW-001/r001/models/upturned_root_plate.glb` · The upturned plate describes a freshly uprooted tree. Omitted from this older, decaying fall.
- `art/returns/bronze-bohemia-opus-v2/VEG-001/r001/models/oak_summer.glb` · Summer oak reused round the rear edge at 1.35–1.80× scale.
- `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` · Original PERSON-001 scale reference in the proof or metre-grid plates.

Fixture hashes, mesh names and reopened bounds are in `checks/fixtures.json`. Fixture geometry and textures appear only in the packed demonstration. Original geometry and pigment colours are project work. Public licence and historical approval remain with the owner.
