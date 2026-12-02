# MED-MILL-001 changelog

## r001

This is the first return for brief `art/briefs/medieval-batch1/MED-MILL-001.md` (small undershot water mill kit, around 1320).

Added:
- `models/` (6 GLBs):
  - mill_house.glb (with the shingle variant);
  - mill_house_roofoff.glb (interior with stones, hopper, trough and gearing);
  - mill_leat_weir.glb (weir, leat, sluice gate and lever, tailrace);
  - mill_pond_dam.glb (pond full / low);
  - mill_backdrop_lod.glb;
  - person_mill.glb (MED-PERSON-001 person_med_a, unchanged, plus miller clips and a sack prop).
- `asset.json` (spec 2.0, measured values only).
- `PROVENANCE.md`, `CHECKS.md`, `checks/`, `previews/` (Godot GPU renders) and `source/` (procedural atlas, Blender generators, check and preview scripts).

Deviations (also listed in `asset.json` → `deviations`):
- Water is the kit's own opaque stylised material and follows WATER-001 conventions; WATER-001 is not instanced.
- The leat level does not drop when the sluice closes.
- No splash cards.
- Extra anchors and person clips beyond the brief's list, for game placement.
- The MED-PERSON-001 and MED-WAGON-001 inputs are from unmerged branches.
- The main village views are reframed "from the green". The README (18,18,18) direction is also supplied (`*_dir181818.png`).
