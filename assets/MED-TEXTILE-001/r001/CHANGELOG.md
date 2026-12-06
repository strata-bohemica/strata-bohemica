# MED-TEXTILE-001 — changelog

## r001 (2026-11-08)

First return for brief `art/briefs/medieval-batch2/MED-TEXTILE-001.md` (medieval batch 2, proposal; research §3, §4.5).

**Delivered (`models/`).** Kit 1,737 / 2,500 triangles without the person. One material, `med_textile_kit`, on one 512² atlas. All single-sided and opaque; no extensions.

- `flax_bundles.glb`: pulled flax in small sheaves; 520 triangles. States:
  - `Drying`: five sheaves on a post-and-rail section;
  - `Retting`: six bundles weighted by split logs and stones in an opaque brook-edge pool, with `retting_slot_0…5`;
  - `Retted`: stooks.
- `flax_brake.glb`: brake on legs with a hinged beater; 210 triangles.
  - Node clip `brake_beat`, 1.4 s, synchronised with `brake_flax`.
  - Anchors `brake_seat`, `beater_grip`, `fibre_line`.
- `scutch_board.glb`: upright board with notch, foot block and struts, plus the wooden knife (node `knife`) and a hanging strick; 128 triangles.
- `hackle.glb`: board with 24 iron teeth on a post, plus a strick (node `strick`); 134 triangles.
- `fibre_bundles.glb`: three twisted *obláč* bundles, one tied *pověsmo* and tow; 220 triangles. Anchor `handover_bundle`.
- `distaff_long.glb`: 1.0 m distaff with dressed fibre; 169 triangles. Anchors `tuck`, `draft_point`.
- `spindle_whorl.glb`: 0.25 m drop spindle, low biconical clay whorl Ø 30 mm. 110 triangles for all states.
  - Cop states `Empty`, `Half`, `Full`.
  - A 0.30 m thread up to the `hang` anchor.
- `yarn_skeins.glb`: hank, twisted skein and niddy-noddy; 194 triangles.
- `bench_plank.glb`: extra R helper for `spin_sit`; 52 triangles. Anchors `seat_0`, `seat_1`.
- `person_spin.glb`: MED-PERSON-001 r001 body b, byte-identical, with its five base clips unchanged.
  - 18 new in-place clips: `spin_stand`, `spin_sit`, `spin_walk`, `brake_flax`, `scutch` and `hackle_pull`, each with `_in` / `_out` transitions from and to `idle` t0.
  - New nodes: `hand_spindle` (hand.R, keyed), `hand_tool` (hand.R), `hand_fibre` (hand.L), `distaff_tuck` (pelvis).

**Deviations from the brief (also in `asset.json`).**

- **Unmerged person fixture.** MED-PERSON-001 is not merged. The rig is its r001 body b from the unmerged branch (PR #229 @ `5beb904`). `spin_walk` is proved retargetable to PERSON-001 r002: identical joints, rests and IBMs, and 26 / 26 Godot tracks resolve.
- **Loops and transitions.** The loops start and end on their own work pose. "Start/end on idle" is met through the `_in` / `_out` one-shots.
- **Tuck node.** `distaff_tuck` is a new pelvis node 35° forward of `belt_side.L`; `belt_side.L` is unchanged. The distaff butt sits under the girdle by design.
- **Spindle spin.** There is no separate spindle-spin clip. The turn is keyed on `hand_spindle` inside every spin clip.
- **Extra helper.** `bench_plank.glb` is an addition to the brief.
- **Staging house.** The village stills use the unmerged MED-FARMHOUSE-001 r001 `farmhouse_small` (PR #228), for staging only.
- **Conventions.** SPIN-001 is not merged; conventions follow the unmerged SLAV-TEXTILE-001 r001 (PR #210).
- **Intake tool.** `tools/inspect_asset.py` was not used.

**Known limitation.** In `scutch` (and its transitions), 110–115 body edges per key pass through the scutching board: the left hand and forearm grip over the board top, and the left thigh and shin reach the lower board (CHECKS row 25).

**Iteration notes (before the final build).**

- `godot/shot.gd` could save the previous shot's image when the window ticked without drawing. Captures now also wait for 3 drawn frames. Two runs are byte-identical, and match the frames used for `previews/`.
- The Godot anchor check listed only 37 of the 40 anchors (`whorl`, `head_wear` and `shoulder_cape` were missing from its name list). The list was completed and all 40 resolve.
- `contact_check.py` gained the body/board edge-crossing count for the scutching board after a 0.0 mm body/board distance was found.
- Added `seam_check.py` so that seams are measured on the exported keys, not only in the generator report. Joint scale is removed before the angle is taken.
- The preview label wrapped off-screen; it now word-wraps inside a 1256 px box.
