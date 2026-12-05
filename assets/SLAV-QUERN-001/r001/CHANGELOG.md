# SLAV-QUERN-001 — changelog

## r001 (first return)

Brief: `art/briefs/slavic-batch1/SLAV-QUERN-001.md` (Early Slavic batch 1 proposal, priority 9).

Delivered (`models/`):

- `quern_rotary_slav.glb` (576 tris) — LT-QUERN-001 is not merged, so the quern was built new with the brief's node layout: `Base` (lower stone with convex grinding face and wooden spindle), `Runner` (rotates about +Y; animation `runner_turn`, 2.0 s = one revolution), `Handle` (child of Runner); anchors `grind_spot`, `grind_root`, `eye`, `handle_grip` (moves with the runner), `flour_out`, `label_anchor`.
- `quern_floor_set.glb` (620 tris) — hide mat, carved flour trough with flour, flour spill, grain pot with grain (SLAV-POTTERY-001 `pot_wide_s` geometry); anchors `quern_spot`, `grind_spot`, `grind_root`, `eye`, `handle_grip` (rest), `flour_out`, `grain_pot_spot`, `grain_surface`, `whisk_rest`, `wall_contact`, `label_anchor`.
- `quern_worn.glb` (492 tris), `quern_broken.glb` (476 tris), `quern_pit_pair.glb` (488 tris) — the three states.
- `person_grind_floor.glb` — SLAV-PERSON-001 r001 `person_slav_a` (byte-identical mesh/skin/bind/palette/attachments/idle) with `grind_kneel_enter`, `grind_rotary_kneel_floor` (2.0 s loop), `pour_grain`, `sweep_flour`, `grind_kneel_exit`, plus the unchanged `idle`.

Deviations from the brief (all documented in `asset.json` → `deviations`):

- New quern and clips instead of LT-QUERN-001 reuse (not merged).
- Two extra clips (`grind_kneel_enter`, `grind_kneel_exit`) so every clip chain starts and ends on the fixture `idle` pose (character rule); the brief's three clips start and end on the kneeling hub pose G0.
- The floor set carries no quern geometry; the quern is instanced at `quern_spot` and the triangles are reported together (1196).
- Extra anchors (`grind_root`, `quern_spot`, `grain_pot_spot`, `grain_surface`, `whisk_rest`, `wall_contact`, `deposit_center`, `piece_B`, prop grips). `grind_spot` is the knee midpoint as the brief asks; the character root goes on `grind_root` (0.115 m behind it).
- Demo house and oven are unmerged sibling returns used as read-only preview fixtures.

Iterations during the job (quality loop on Godot GPU renders and the independent checks): grinder moved closer (root 0.42 m from the quern axis) to keep the lean in the loop at 45–58°; pot and whisk rest moved toward the grinder; whisk picked 26 mm above its rod axis so the fist stays out of the floor; the right hand leaves and regains the handle through a hover pose above the runner (no path through the stone); stroke line moved out from the lower stone; scoop handle lengthened so the left hand stays at the pot rim; stone and flour colours toned down (plain mid-grey granular stone, off-white flour); camera framings fixed for the pit and side views.
