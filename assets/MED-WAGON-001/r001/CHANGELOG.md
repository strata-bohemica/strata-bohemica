# MED-WAGON-001 — Changelog

## r001 (first return)
Brief: MED-WAGON-001, medieval ladder wagon, two-wheeled cart, loads, team rigs and wagon person clips (medieval-batch1). Kit spec 2.0.

### Contents
- `models/wagon_four_wheel.glb`
  - Ladder wagon with a pivoting front axle (`front_pivot`) and pole.
  - Body variants: bare, ladders (default), box. Optional iron tyres.
  - Clips: `wheels_roll`, `front_axle_turn_L/R`.
- `models/wagon_loads.glb`: sheaves, hay, manure, firewood and sacks, plus `load_manure_cart`. Every load sits on `load_root`.
- `models/cart_two_wheel.glb`: hand/ox cart with shafts, grips and `wheels_roll`.
- `models/team_wagon_horses.glb`, `models/team_wagon_oxen.glb`
  - Wagon + harness/yoke + two animals in one rig.
  - Clips: `team_idle`, `team_walk`, `team_turn_L/R`, `team_stop`, `wheels_roll`, `front_axle_turn_L/R`.
- `models/person_wagon.glb`
  - MED-PERSON-001 `person_med_a` skeleton with fork, whip, goad and sheaf props.
  - Clips: `idle`, `drive_walk`, `drive_walk_ox`, `load_pitch`, `unload_pitch`, `push_cart`, `climb_on_load`.
- Previews:
  - The six stills.
  - Variant, load and team line-ups.
  - Village views at ortho 25/16 plus clean helper-free views.
  - Barn through-fit, closeups and person contact sheets.
  - Eight GIF/MP4 clips.
- Checks: independent GLB inspection, Blender re-import, Godot 4.5.1 import/check, input hashes, preview settings.
- Full source (`source/`) with a one-command rebuild (`source/build_all.sh`).

### Deviations from the brief
- Wheel diameters are 0.796/0.955/0.849 m instead of 0.8/1.0/0.9 m, so loop seams roll by whole spokes with no visible slip.
- The optional `brake_pole` anchor is omitted: no brake gear is modelled, and the brief bans brake shoes.
- Extras beyond the brief:
  - Load node `load_manure_cart`.
  - Anchors `climb_spot` (wagon) and `handler_spot`, `shaft_grip_L/R` (cart).
  - Person clips `idle` and `drive_walk_ox` (goad).
- `drive_walk` uses a whip; no reins are modelled.
- Team rigs use the LT-HORSE-001 / LT-CATTLE-001 animals and a horn-yoke stand-in, because MED-HORSE-001 and MED-PLOUGH-001 are not merged.
- Hoof slip on the resampled stand-in gaits is 7–18 % (horses) and 11–25 % (oxen). This is reported as **failed** in CHECKS row 24.
- `team_stop` rounds the wheel roll to whole spokes, giving ≈4 % wheel slip over the stop.
- `climb_on_load` ends 0.815 m up on the bed, so the host re-parents the person to `load_root`.
- At barn doors the driver at `driver_spot_L` clears the jamb by only 0.041 m, so the host should have the driver lead the horse or walk behind.
