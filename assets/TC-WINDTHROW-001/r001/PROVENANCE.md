# TC-WINDTHROW-001 · r001

## Basis

Studio inputs at `532e274117cd0264ad7d71bdadd01fa96da2aa92`. Read-only museum fixtures and scene references at `d99a484c5c5e41c62fcc6c146230a6efd1a67b76`. The private source and return GLBs are authored in metres. The proof uses native fixture scale unless described below.

- Museum docs/twin-crowns/README.md, landscape identity and scale paragraphs. The woodland fringe and open meadow are the setting. The site drawing uses five metres per Blender unit.
- Studio content/research/epochs/asset-review/A-neolithic-to-final-eneolithic.md, NEO-WOODLAND-001 entry (draft, U); B-bronze-hallstatt.md, VEG-001 row. The former contains standing, felled and stump states.

## Components

- **upturned_root_plate** · R · uneven soil mantle caught on splayed oak roots, with a portal under the heel. F · position at the meadow edge.
- **hinged_trunk** · R · a static taper from flared heel to a broken fork. F · fall direction. The heel is a placement joint, with no animation or rotating pivot.
- **mossy_pit_lip** · R · elliptical floor, torn shoulder and turf; dimensions follow the plate. F · pit orientation.
- **windthrow_distant** · R/F · alternative single-piece silhouette of the same assembly, omitting turf, minor bark ribs and surface clods. Use in place of all three near meshes.

## Reuse decisions

- `art/returns/neolithic-batch1/NEO-WOODLAND-001/r001/models/oak_trunk_felled.glb` · Reference only. An 8.75 m felled prop lacks a lifted heel aligned to the torn plate.
- `art/returns/neolithic-batch1/NEO-WOODLAND-001/r001/models/oak_stump_old.glb` · Reference only. The existing 0.86 m high stump is grounded on all sides.
- `art/returns/bronze-bohemia-opus-v2/VEG-001/r001/models/oak_summer.glb` · Reused as a forest-edge fixture in the approach.
- `art/returns/twin-crowns/TC-PASTURE-001/r001/models/cropped_grazing_patch.glb` · Reused on the approach at the meadow edge.
- `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` · Reused for metre-scale comparison.

Fixture hashes, mesh names and reopened bounds are in `checks/fixtures.json`. Fixture geometry and textures appear only in the packed demonstration. Original geometry and pigment colours are project work. Public licence and historical approval remain with the owner.
