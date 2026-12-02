# MED-PLOUGH-001 — changelog

## r001 (first return)

**Brief.** `art/briefs/medieval-batch1/MED-PLOUGH-001.md` (medieval batch 1 proposal) with the batch README; contract `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md` (kit spec 2.0).

### Delivered

| GLB | Content |
|---|---|
| `models/plough_wheeled.glb` | Wheeled plough with the required nodes `Coulter`, `Share`, `Mouldboard`, `Forecarriage` and `Staff`, plus `PloughBody` and `Wheel_L` / `Wheel_R`. Anchors: `handle_L`, `handle_R`, `share_tip`, `coulter_tip`, `forecarriage_center`, `staff_hang`, `hitch`, `label_anchor`. |
| `models/harrow_frame.glb` | Harrow frame with wooden tines and a withy bridle to an iron ring. |
| `models/yoke_withers.glb` | Two-ox withers yoke with bows and a draught ring. |
| `models/harness_collar.glb` | One horse collar with hames, hooks and traces. Its origin is the `collar` anchor of the `horse_lt_tall` stand-in rig (MED-HORSE-001 pending). |
| `models/team_ox_plough.glb` | Two oxen, the yoke, a draught chain and the plough in one rig. |
| `models/team_horse_plough.glb` | Two horses, collars, bridles, doubletree and whippletrees, traces and the plough in one rig. |
| `models/team_horse_harrow.glb` | Two horses and the harrow in one rig. |
| `models/person_plough.glb` | MED-PERSON-001 `person_med_a` with ploughman and driver clips, plus the `Staff_prop` and `Goad_prop` props. |

The source files are reproducible bpy generators, `build_all.sh`, the reports, and per-frame placement tracks (`source/tracks_*.json`) for the ploughman and the driver.

### Deviations and decisions

- **Stand-ins.**
  - Oxen are ANIMAL-001 cattle, *appearance pending LT-CATTLE-001*.
  - Horses are LT-HORSE-001 `horse_lt_tall`, *appearance pending MED-HORSE-001*.
  - The people are MED-PERSON-001 `person_med_a`, which the brief allows instead of PERSON r002. It came from its unmerged branch, and its body is byte-identical.
- **Extra clips** beyond the brief:
  - Ploughman: `plough_hold`, `plough_start`, `plough_stop`, `plough_turn_R`, `plough_turn_horse`, `plough_turn_R_horse`, `plough_enter`, `plough_exit`.
  - Driver: `drive_enter`, `drive_exit`, and the turn clips `drive_turn`, `drive_turn_R` (ox) and `drive_turn_horse`, `drive_turn_R_horse`. In the turns the driver walks their own path beside the leaders with world-planted feet; `drive_lead` played on a curved path slid about 0.24 m.
  - Enter and exit clips start or end on the MED `idle` pose, following the batch character rules.
  - The brief's `plough_turn` is the ox left-turn clip; the right turn and the horse turns are separate clips because the team paths differ.
- **Extra anchors**: `ploughman_root`, `hitch`, `draught_ring`, `collar_L` / `collar_R`, `harrow_center`, `trace_ring`, and on the person `handle_hold_L` / `handle_hold_R`, `staff_tip`, `goad_tip`, `goad_hold`.
- **Turns.** The turn clips carry root motion. The plough follows its chain as a towed pursuit curve, which cuts inside the U-turn, and eases back onto the furrow line before the clip ends. A plain "point on the team path" rail is undefined when the turn is narrower than the chain chord.
- **Ox draught chain in the turns.** The plough lags the pivoting team, so a straight chain from the yoke ring to the hitch would cut through the inner ox for about 11 s of each turn. The chain has two bones (`draught`, `draught2`). In the turns, a bend point is solved per frame against the posed, skinned ox bodies: a Viterbi path over a team-frame grid that minimises the distance from the straight line plus the frame-to-frame motion, then smoothed. The chain keeps ≥ 2 cm (axis to skin) from both oxen. On straight work the chain is straight. The horse teams are unchanged.
- **Plough staff.** It hangs on the **right** handle. The ploughman takes it with the right hand while the left stays on its handle. Prop swapping is game-side (see `source/README.md`).
- **Field stand-ins.** MED-FIELD-001 strips were not available, so the previews use flat labelled planes.
- **Physical dimensions.** `physical_dimensions_m` is null: there is no measured source, and every form is R.

### Tooling

- `source/godot/run_godot.sh` captures with an always-on-top window and fails on duplicate frames (`UNIQUE_FRAMES`). macOS stops drawing occluded windows, which had produced stale frames.
- `source/compose_previews.py` builds the preview sheets and the loop-seam pixel check from the Godot captures.
- `source/inspect_glb.py` is an independent glTF parser (no Blender) that writes `checks/glb_inspect.json` and `checks/glb_contact_timeseries.json`.
- `source/write_asset_json.py` writes `asset.json` from the GLBs and reports.
- The withers yoke was refitted (+3.9 mm clear of the necks) and the horse driver moved 8 cm out from the near horse.

### Known limits

See `CHECKS.md` → *Unknowns / limits*.
