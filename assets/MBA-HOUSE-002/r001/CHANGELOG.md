# MBA-HOUSE-002 changelog

## r001 (first return)

- **GLBs.** Five files, all within budget:
  - `posthut_4x6`: 1792 tris;
  - `posthut_4x6_roofoff`: 1088 tris, 0.61 × base;
  - `posthut_4x6_noporch`: 1608 tris;
  - `posthut_4x6_plan`: 470 tris;
  - `posthut_4x6_abandoned`: 1770 tris.
- **Conventions.** Follows MBA-HOUSE-001 r001 (unmerged branch `origin/art/mba-house-001-r001`): node and anchor names, the roof-off rule, and the generator/check architecture, with scripts adapted. The geometry, atlas (`posthut_atlas`, 1024²) and materials (`POSTHUT_*`) are new.
- **New in this kit.**
  - Earth-fast bark-on posts in post-holes (no trench) on a trapezoidal plan, with wattle and a lower daub band.
  - Gable-post ridge.
  - East porch on two posts.
  - East-gable door with an inward leaf.
  - Stepped central hearth, three hearth posts with a drying rack.
  - Ground-only post-hole plan.
  - Decay state.
- **Checks.**
  - Independent GLB parser and numpy contact checks (posts in the ground, plate contact, feet, lanes, door, roof frame inside the thatch).
  - Blender re-import.
  - Reopen/re-export (byte-identical).
  - Two-run determinism (identical).
  - Godot 4.5.1 import probe and 70 GPU captures (66 preview PNGs plus the 4 GIF frames).
- **Review fixes before return.**
  - The ridge-cap ends were inset and lowered: from the east they read as a chimney.
  - The door leaf was switched from the plank strip to the wood strip: it read as grey concrete.
  - The type-comparison stills were reframed (ortho 18; front view raised so the terrain hides the post bases).
