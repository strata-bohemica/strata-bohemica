# POTTERY-001 r002 — checks

What was run for r002, and what was not. r001's full check set (Blender re-import, Godot import probes, GPU stills, craft simulation) is documented in [`../r001/CHECKS.md`](../r001/CHECKS.md); r002 re-ran the parts the change can affect and says so where something was left out.

## Run

| Check | Command | Result |
|---|---|---|
| Rebuild determinism | `source/build.py --out-dir DIR` + `source/build_transition.py --out-dir DIR` twice, and into `models/` | All seven GLBs byte-identical across the three outputs (`checks/rebuild_determinism.txt`) |
| Morph endpoints | falls out of `source/build_transition.py` | 0.000 mm point-to-surface on both kit bowls; the builder fails above 0.5 mm |
| Morph weight, hands, continuity, seams | `source/verify_morph.py models ../r001/models > checks/morph.json` | see the table below |
| Museum data, craft timeline, props, epoch reference | museum `checks/museum_village/run.sh` (34 groups) | all pass; `pottery_morph_problems` with a positive control, `POTTERY_EXIT_CUTS` [8.55, 7.05] |
| Museum exhibit, visitor view | Godot 4.5.1 + Xvfb stills at 1280×800 | `team/evidence/breznice/BREZ-009/01`–`08` in the studio repo; the running scene's blend-shape value equals the state's `morph` weight (0.5 at 1.0 s, 1.0 at 2.4 s) |

## Numbers the change has to keep (checks/morph.json)

| | Value |
|---|---|
| `form_exit` length | 9.0 s, 361 keys |
| keys where the wall moves | 77 (clip 0.0–2.0 s) |
| fingertip gap to the changing wall in that window | min 1.32 mm (L) / 0.46 mm (R); max 2.92 / 3.66 mm |
| fingertip gap over the whole exit | min 1.32 / 0.01 mm; no vertex inside the wall |
| keys with a hand on the wall in `form_exit` | 208 of 361 |
| `form_enter`, `form` against r001 | 0.000 mm per key |
| seams | enter end → form start 0.0 mm; form loop 0.0 mm; form end → exit start **128.3 mm (cut, known)**; exit end → enter start 0.0 mm |
| worst cut jump from any cycle key | 131.7 mm (r001: up to 134 mm) |
| max vertex step per key | 16.1 mm (enter), 9.0 mm (form), 29.9 mm (exit, r001: 29.5 mm at the same take moment) |

## Not run for r002

- **Blender re-import** (`source/blender_check.py`): Blender was not installed in this environment; the body mesh, rig, skin and palette are r001's bytes, so the r001 result is expected to carry, but it is not re-measured here.
- **Godot import probe of every clip** (`source/godot/*`): the museum's own headless suite imports the skin and plays the clips, which covers the import settings the museum needs (`optimizer/enabled=false`); the standalone probe and the GPU still set in `source/godot` were not re-run.
- **Craft simulation over 0.01 s steps** (`source/craft_sim.sh`): replaced by the museum's `test_data.gd` run over the same timeline and props, which now also checks the morph weight.
- **Qualified historical review** of the gesture: still pending (BREZ-008 human review).
