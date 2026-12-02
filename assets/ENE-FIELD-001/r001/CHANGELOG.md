# ENE-FIELD-001 changelog

## r001 — first return (draft)

Brief: `art/briefs/eneolithic-batch1/ENE-FIELD-001.md`, Eneolithic batch 1.

- **Nine GLBs.** Every one is within budget and they share one 1024² atlas and two materials:
  - `plot_10m_{ploughed_cross,sown,stubble}`;
  - `fallow_10m_{young,grazed,old}`;
  - `turf_breaking_10m`;
  - `balk_10m`;
  - `plot_corner_marker`.
- **Module design.** 10 m modules with periodic 2.5 m texture blocks and edges that are exactly flat at y = 0, so any order and any 90° turn joins seamlessly. Each module has quadrant nodes so a 45 m plot can end on a half module.
- **Anchors.** `snap_n/s/e/w`, `crop_spot_grid` (361 child spots), `furrow_start_x/z`, `graze_spot_1..3` and `label_anchor`.
- **Pipeline.** Reproducible and byte-deterministic (`source/build_all.sh`). It includes an independent GLB inspector, Blender re-import and reopen/re-export checks, a contact check against PERSON r002, ANIMAL-001 and the ARD-001 PR share, a Godot 4.5.1 import probe and 89 GPU renders.

### Deviations

- ARD-001 is not merged. The required pass demo uses “ARD-001 pending” boxes. An extra, labelled pre-merge preview uses the PR #56 GLBs.
- NEO-FIELD-001/002 are not merged. The previews use FIELD-002 `wheat_mature` / `legume_mature` as labelled stand-ins.
- Extra helper nodes:
  - quadrants `q_nw/q_ne/q_sw/q_se`;
  - balk halves `balk_w/balk_e`;
  - `crop_spot_II_JJ` children of `crop_spot_grid`.
- Fallow turf relief reaches 34 mm. The 15 mm limit applies to tilled soil only.
