# TC-RAVINE-001 · r001

## Basis

Studio inputs at `adc4a6ef09fbbb2e7a45fcea406ff9252f9a6c07`. Read-only museum fixtures and scene references at `d99a484c5c5e41c62fcc6c146230a6efd1a67b76`. The private source and return GLBs are authored in metres. The proof uses native fixture scale unless described below.

- Studio art/briefs/twin-crowns/long-run/02 and its README, art/handoffs/bronze-bohemia-opus-v2/COMMON.md and RETURN.md. The brief defines the intended scene.
- Studio content/research/epochs/asset-review/A-neolithic-to-final-eneolithic.md, §3 individual kit rows and cross-cutting limitations. Prior draft-kit verdicts are separate from these author checks.
- Museum docs/twin-crowns/README.md, “The place across epochs”, landmark table and “Scale and fit”. Pin 2 is the wooded ridge, 13 the flood meadow and 14 the continuous brook bend. The terrain study uses 5 m per source unit. All returned GLBs already use metres.

## Components

- **gully_head** · R: headwall fading to the intact slope. F: location and vegetation spacing.
- **incised_middle** · R: wandering gravel bed below a broader turf hollow, cut material and secondary grassy slopes. F: profile and grade.
- **fan_toe** · R: shallower, wider sediment apron and scattered stones at the outlet. F: extent and placement.
- **ravine_distant** · R: full landform at lower sampling density. F: shared placement. E for all four is limited to the project terrain reference.

## Reuse decisions

- `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` · Shared PERSON-001 r002 scale fixture, proof and metre grids only.
- `art/returns/neolithic-batch1/NEO-LANDSCAPE-001/r001/models/loess_cut_bank_4m.glb` · NEO-LANDSCAPE-001, review U. Its 4 m single cut face cannot supply the joined, two-sided head, middle and outlet.
- `art/returns/bronze-bohemia-opus-v2/VEG-001/r001/models/oak_summer.glb` · Summer oak canopy frames the lip at native or explicitly scaled size.

Fixture hashes, mesh names and reopened bounds are in `checks/fixtures.json`. Fixture geometry and textures appear only in the packed demonstration. Original geometry and pigment colours are project work. Public licence and historical approval remain with the owner.
