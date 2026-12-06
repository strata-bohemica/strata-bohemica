# LMED-RUIN-001 — Changelog

## r001 (initial return)

- **21 GLBs:**
  - `ruin_farmhouse_*` (5)
  - `ruin_farmhouse_small_*` (5)
  - `ruin_barn_*` (5)
  - `ruin_granary_*` (4)
  - `ruin_yard_set` (fence_down, gate_fallen, well_collapsed, tank_silting, tank_breached)
  - `ruin_debris_set` (6 pieces)
- **Materials:** two kit materials (`LMR_kit` opaque, `LMR_cards` MASK + doubleSided) on one procedural 1024² atlas.
- **Footprints:** fitted to the unmerged MED r001 PR-branch GLBs, a labelled stand-in because the MED returns are not on `main`.
- **Checks:** independent parser, Blender re-import, footprint drift, ridge sag, determinism, Godot 4.5.1 import, `check.gd` and GPU previews.
- During development, two fixes were made before release:
  - Sill-stone bottoms were jittered in xz; they are now exact, and footprint drift ≤ 1.65 cm.
  - The small-house sag was raised from 0.35 to 0.42 m, so the measured dip against the MED ridge is 0.34 m (brief: 0.3–0.6 m).
