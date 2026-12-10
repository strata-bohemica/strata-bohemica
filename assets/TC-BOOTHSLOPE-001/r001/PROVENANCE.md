# TC-BOOTHSLOPE-001 · r001

## Basis

Studio inputs at `98a06300912c1d59105208b752f0a67d88298093`. Read-only museum fixtures and scene references at `d99a484c5c5e41c62fcc6c146230a6efd1a67b76`. The private source and return GLBs are authored in metres. The proof uses native fixture scale unless described below.

- Museum museum/data/landscape/twin_crowns.json, 2 m height grid. It supplies landscape scale. Bed orientation, local relief and placements in the proof are illustrative.
- museum/data/villages/middle_bronze.json, stream.width_m = 4, and museum/data/landscape/twin_crowns_brook.json provide the brook reference. The view uses a local four-metre channel.

## Components

- **lee_bank** · R turf-faced crescent under a break of slope. F exposure, curvature and footprint.
- **sheltered_floor** · R worn sheltered grass with a short outer fringe. F rest positions.
- **trampled_entrance** · R paired hoof marks on a worn, tapered entry. F direction and density.
- **hollow_distant** · R simplified landform, worn approach and resting surface. F trial setting.

## Reuse decisions

- `art/returns/twin-crowns/TC-PASTURE-001/r001/models/broken_turf_scarp.glb` · TC-PASTURE-001 r001 author pass. The 4.59 m broken scarp is a short edge, unsuitable for the complete curved shelter.
- `art/returns/twin-crowns/TC-PASTURE-001/r001/models/cropped_grazing_patch.glb` · Author pass. Reused the cropped grazing patch outside the exit.
- `art/returns/twin-crowns/TC-PASTURE-001/r001/models/tufted_rush_hollow.glb` · Author pass. Wet rush clumps suit a damp hollow, whereas the flock needs a dry resting surface.
- `art/returns/bronze-bohemia-v3/ANIMAL-001/r001/models/sheep.glb` · Four ANIMAL-001 sheep imported at native scale and held in a grazing pose.
- `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` · Existing PERSON-001 r002 used at native scale on the metre grid.
- `art/returns/bronze-bohemia-opus-v2/VEG-001/r001/models/oak_summer.glb` · Existing oak canopy and trunk reused at varied sizes around the proof.

Fixture hashes, mesh names and reopened bounds are in `checks/fixtures.json`. Fixture geometry and textures appear only in the packed demonstration. Original geometry and pigment colours are project work. Public licence and historical approval remain with the owner.
