# ENE-HERD-001 — changelog

## r001

**Herding-day kit** for the Eneolithic spur settlement: four GLBs plus a herder person with 11 clips.

### Models

- **`gate_extras.glb`**
  - GateBar (oak, 3.6 m) and forked bar sockets, with the states BarOff and BarOn.
  - CorridorDung toggle.
  - Gate, bar, lean and count anchors in the gate_corridor_12m frame.
- **`pigpen_hurdle.glb`**
  - Six-panel wattle hurdle pen around a 3.6 × 2.7 m wallow, with a hinged door and a hollowed-log trough.
  - States: PenShut, PenOpen, PenMuddy.
- **`acropolis_daynight.glb`**
  - Trampled night-fold patch with leaf-fodder heap, dung and hoof-prints; states NightFold and DayEmpty.
  - Fold drop and land anchors.
- **`herd_props.glb`**: staff, switch, basket and leaf-fodder armful, with grip and tip empties.
- **`person_herd.glb`**: the ENE-PERSON-001 `person_ene_a` body, unchanged, plus `hand.L_prop` and `hand.R_prop` sockets.
  - Clips: bar_lift, bar_drop, gate_push_open, gate_pull_shut, count_through_enter / _loop / _exit, pen_door_open, pen_door_shut, trough_tip and fodder_throw.
  - Clip metadata (events, contact times, gate, door and fodder curves) is in `source/gen_report_person.json`.

### Other contents

- One 1024² herd_atlas (OPAQUE) and a herd_wattle MASK material. No double-sided materials and no glTF extensions.
- Checks, Godot 4.5.1 GPU previews, demo MP4 and GIF, and provenance.

### Changes made in the resume run (same revision)

- **Rebuilt from source and confirmed byte-identical exports.** See `checks/generator_determinism.txt`.
- **Moved the village-view scale trio.** The two adults and the cow are now at the inner corridor mouth, and the PERSON-001 fixture and 1.70 m pole are beside them. Before, they were hidden by the corridor wall.
- **Switched to off-screen GPU capture.** Renders now come from a 1280 × 800 SubViewport inside a borderless, no-focus window placed off screen; nothing appears on screen.
- **Added a Blender re-import check:** `source/checks/blender_reimport.py`.
- **Added a root-transform record:** `checks/root_transforms.txt`.
- **Re-ran all checks, previews and the demo.** Wrote asset.json, PROVENANCE, CHECKS and `source/README.md`.

### Deviations and limits

These are also listed in `asset.json` and CHECKS.md.

- **GateBar is 3.6 m instead of 3.2 m.** The sockets must clear the leaf sweep.
- **Herd clips are not retargeted.** The retarget sources (LMED-HERD, LNE-FLOCK, SLAV-PIG, GRAZE, FODDER, NEO-CATTLE) are unmerged. FENCE-001 is also unmerged, so the hurdles use this kit's own material.
- **Interpolated sole samples dip below −1 mm** (worst −5.35 mm), although every keyed frame meets the rule.
- **The count_spot soles are 20 mm above bare terrain.**
- **The default fold patch overlaps the SETTLE hearth / house_S2 area.** The host must shift it.
- **The staff contact is solved for cattle only.**
