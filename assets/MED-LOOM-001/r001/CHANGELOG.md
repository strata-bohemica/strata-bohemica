# MED-LOOM-001 changelog

## r001 — 2026-11-08

First return for the brief `art/briefs/medieval-batch2/MED-LOOM-001.md` (medieval batch 2, c. 1320).

**Delivered**

- `models/loom_vertical_twobeam.glb` (default): upright two-beam loom, no loom weights. States: Warped, Half_woven, Cut_off. Node animation `weave_vertical` (3.0 s loop).
- `models/loom_horizontal_treadle.glb` (gated: manor_or_weaver): four-post two-treadle loom with a pulley bar and two shafts, a hanging beater, a toothed temple with 0.070 m iron ends, and a bench. Same three states. Node animation `weave_treadle` (1.6 s loop).
- `models/shuttle_boat.glb` and `models/cloth_bolt.glb`.
- `models/person_weave.glb`: MED-PERSON-001 r001 `person_med_b`, unchanged, plus the clips `weave_vertical`, `weave_treadle` and the extra `weave_vertical_enter/_exit` and `weave_treadle_enter/_exit`.
- Reproducible generators and `build_all.sh` (deterministic). Independent GLB checks. Blender re-import. Godot import report. 50 Godot GPU stills and 5 motion sequences (MP4/GIF/sheet).

**Deviations from the brief**

- *Horizontal loom.* The breast beam is also the cloth beam (cloth wound on it, with ratchet and pawl). The brief names separate warp and cloth beams. The seated knees of the rigid MED-PERSON skirt need the space where a lower cloth beam would sit.
- *Bench.* It is a perched seat (top 0.695 m) for the same reason.
- *Vertical loom.* It stands free on foot blocks; it does not lean. Place it against a wall.
- *Interior demo.* It uses a labelled wall patch because MED-FARMHOUSE-001 is not merged.
- *Extra clips.* The enter/exit clips were added so the weaver can get from `idle` into the loop and back without a pop.

**Open issues** (see CHECKS.md)

- The skirt intersects the bench top by up to 10 mm in the loop and 50 mm during enter/exit.
- The shuttle dips 7.3 mm below the analytic lower warp layer.
- Collisions with the farmhouse are untested.
- The vertical loom type and the village assumption need review by a qualified reviewer (open question 3).
