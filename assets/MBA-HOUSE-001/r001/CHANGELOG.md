# MBA-HOUSE-001 changelog

## r001 (first return)

- Nine GLBs: `trenchhouse_12x5` (+ `_limewash`, `_roofoff`), `trenchhouse_8x6` (+ `_roofoff`), `trenchhouse_25x8` (+ `_roofoff`), `trenchhouse_plan_set`, `trenchhouse_25x8_ruin`. All within budget; roof-off states 0.61–0.68 × base.
- Built as a variant of EBA-HOUSE-001 r001 (generator, atlas, roof module, check scripts adapted from the unmerged branch `origin/art/eba-house-001-r001`; node and anchor names kept).
- New: trench-set upright walls with wattle-and-daub panels, rounded west end on the 25 × 8 m house, small-house ridge on two internal posts plus gable king posts, 0.6 × 0.5 m floor hearth, lime-coat atlas strip, ground-only plan set, ruin generator.
- Checks: independent GLB parser, numpy contact/clearance checks, Blender re-import, reopen/re-export (byte-identical), two-run determinism (identical), Godot 4.5.1 import probe and 53 GPU captures.
- Godot probe fix relative to the EBA template: anchor positions/yaws are now composed from local transforms (the EBA `check.gd` read `global_transform` before the nodes were in the tree and reported every anchor at the origin). Godot anchors now match the parser for all 9 GLBs.
