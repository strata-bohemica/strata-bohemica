# ENE-FIRING-001 — changelog

## r001 (this return)

Brief: `art/briefs/eneolithic-batch2/ENE-FIRING-001.md` (Eneolithic batch 2, priority 3).

### Added
- `models/oven_loaded.glb` — `State_Loaded` (962 tris): ENE-PIT-001 `oven_dome_cold` geometry with the inner mouth
  jambs widened 0.05 m, three vessels inside (baked low-poly proxies at `pot_slot_1..3`), embers raked back, `MouthStone`
  leaning on the mouth with a bottom gap; anchors `kneel_mouth`, `band_throw_spot`, `cool_spot_1..3`, `label_anchor` + work spots.
- `models/sherd_band_states.glb` — `State_Band_s1/s2/s3` (144/277/500 tris); s3 = ENE-PIT-001 `oven_firing_spill` footprint.
- `models/firing_props.glb` — `fire_paddle`, `hook_stick`, `fuel_twigs`, `ember_rake`, `MouthStone` (288 tris), each with `grip`.
- `models/person_firing.glb` — ENE-PERSON-001 `person_ene_a` body (byte-identical) + `ember_push_back`, `pot_paddle_in`,
  `mouth_stone_set`, `mouth_stone_lift`, `twig_feed_enter/loop/exit`, `pot_hook_out`, `failure_throw` (+ the five fixture
  clips kept); props 208 tris under `hand.R_prop` / `hand.L_prop`; no new bones.
- `source/` generators, check scripts, Godot project builder and capture scripts; `checks/`; `previews/`.

### Changes during the run (before delivery)
- `pot_paddle_in`: pelvis sit-back keys lowered (thigh.R passed ~4 cm under the apron at f60–63 / f89–91); now 0 frames
  with > 1 cm penetration.
- `source/ground_check.py` added: body vs y = 0 and vs the actual apron surface, every frame.
- Godot captures moved to a 1280×800 SubViewport with an invisible borderless/no-focus window off screen; HUD time format fixed.

### Deviations
- Dependencies used from unmerged origin branches (ENE-PIT/POTTERY/PERSON/SETTLE/HOUSE-001 r001), read-only.
- Retarget clips (NEO-POTTERY-002, MBA-FIRING-001) not merged: demo uses this job's clips only.
- Known contact limits (MouthStone finger grip under the apron, sole vs apron relief, IK reach error, hook/handle overlap): CHECKS.md.
