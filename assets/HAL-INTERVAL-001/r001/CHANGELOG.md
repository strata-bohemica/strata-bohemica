# HAL-INTERVAL-001 — CHANGELOG

## r001

This is the first return for brief `art/briefs/hallstatt-batch2/HAL-INTERVAL-001.md` (Hallstatt batch 2). It follows the contract `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`, kit spec 2.0.

### Delivered

- **`hal_interval_lbahouse_states.glb`**
  - `State_LBAHouse`: a HOUSE-001 instance node at identity.
  - New states `State_RoofIn`, `State_WallsDown` and `State_Grassed`.
- **`hal_interval_fields_states.glb`**
  - `State_LBAField`: the plot's own balks plus a FIELD-002 instance grid.
  - New states `State_Fallow` and `State_Scrub`.
- **`hal_interval_stakeout.glb`**
  - `State_Pegged`: four pegs, the cord, the annex peg and the turf strip.
  - `State_FenceLine`: 12 m of HAL-SETTLE-001 `fence_trench_open` instance nodes with labelled proxies, and an upright spade.
  - Every anchor from the brief, plus host work spots for the clips.
- **`stakeout_props.glb`:** `peg`, `mallet_wood` and `cord_coil`, each with a `grip`.
- **`person_stakeout.glb`:**
  - the unchanged HAL-PERSON-001 `person_hal_a` body and rig, plus `hand.L_prop` and `hand.R_prop`;
  - one-shot clips `peg_drive` (3.5 s), `cord_pull_a` and `cord_pull_b` (3.0 s each) and `look_over_land` (4.0 s);
  - every clip starts and ends on the HAL-PERSON idle pose.
- **Materials and format:**
  - one 1024² procedural atlas;
  - OPAQUE everywhere, except `hal_interval_card` (MASK), which is the listed exception;
  - no `doubleSided` material and no glTF extensions.
- **Previews:**
  - Godot 4.5.1 GPU interval MP4 and GIF (24.5 s) with a host overlay JSON for the interval text;
  - village views, the state strip, continuity overlays, contact close-ups, culling views and the repeated-instance demo;
  - the six standard stills.
- **Checks:**
  - an independent GLB parser and a motion evaluator;
  - a Blender re-import, a Godot import probe and continuity measurements;
  - a rebuild-determinism check.

### Deviations

D1–D9 are described in CHECKS.md and `asset.json`.
