# ENE-INTERVAL-001 — CHANGELOG

## r001

Brief: `art/briefs/eneolithic-batch2/ENE-INTERVAL-001.md` (Interval: a new village on old land — Neolithic to Řivnáč). Contract: `art/handoffs/bronze-bohemia-opus-v2/RETURN.md` and `COMMON.md`. First revision.

### Contents
- `ene_interval_longhouse_states.glb`
  - State_Decay: proxy plus an Instance_* slot.
  - New: State_Mounds and State_Gone.
  - Anchor adze_find_spot.
- `ene_interval_barrow_states.glb`
  - New: State_TimberRotting.
  - BarrowUse and Eroded: Instance_* slots plus proxies.
- `ene_interval_ditch_states.glb`
  - DitchOpen, DitchSilting and DitchSilted (own meshes).
  - Snap points and per-state ditch_floor_mid.
- `ene_interval_terrace_hollows.glb`: Baden hollows, molehill_spot.
- `ene_interval_spur_states.glb`
  - New: SpurScrub (hawthorn, blackthorn and young oak bushes with crown cards, plus outcrops).
  - New: SpurCleared (stumps, brush_heap_1..2 and 22 pegs on ENE-SETTLE-001 palisade_line_0..21).
  - PalisadeTrench and PalisadeHalfbuilt: Instance_* slots plus proxies.
  - Anchor view_barrow.
- `interval_props.glb`: brush bundle, old adze and peg, each with a grip.
- `person_interval.glb`
  - The ENE-PERSON-001 body, unchanged.
  - New clips: brush_drag_enter, brush_drag_loop, brush_drag_exit, find_pick_up and look_over_land.
- One embedded 1024² procedural atlas. Two kit materials: opaque, and a MASK card material that is double-sided.
- No glTF extensions.

### Work during r001
- Reworked the scrub. Flat clumps became bushes with readable crown cards.
- All Godot GPU renders now go to an off-screen 1280×800 SubViewport (no visible window).
- The continuity checks are measured from GLB data and written to `checks/continuity.json`. The ditch edge metric walks outward from the floor, and an in-ditch comparison was added.
- The loop video is encoded at its rendered rate of 15 fps.
- Added a Blender `-b` re-import check, a byte-identical rebuild check, the asset.json kit metadata, PROVENANCE, CHECKS and BUILD.

### Deviations
- Dependencies (ENE-HOUSE, ENE-LONGBARROW, ENE-PALISADE, LAND-003, ENE-SETTLE) are unmerged on main 516805b. The kit ships Instance_* slots and labelled proxies (hide_when_instanced) instead of instances of merged GLBs. The previews with real dependencies use their PR branches read-only.
- State_DitchSilted is the kit's own mesh. It matches LAND-003 within 0.051 m in the ditch.
- The retarget clips (felling, digging, carrying) are not available, so the demo uses the brief fallback.
- Props are hidden with STEP scale 0.001, so hidden props are still drawn.
- Godot renames repeated node names on import (ditch_floor_mid2/3, grip2/3).
- The eroded long-barrow bank extends 0.2 m beyond the TimberRotting patch at its west end.
- The old intake tool was not used, because it only supports PERSON v1.0. This kit needs a manager kit review.
