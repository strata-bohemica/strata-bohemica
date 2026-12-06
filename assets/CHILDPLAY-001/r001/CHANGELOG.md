# CHILDPLAY-001 r001 — changelog

Brief: `art/briefs/economy-batch8/CHILDPLAY-001.md` (batch README `art/briefs/economy-batch8/README.md`; shared rules `art/briefs/economy-batch4/README.md`; contract `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` + `RETURN.md`, kit spec 2.0). First revision.

## Delivered

- `models/person_childplay.glb` — PERSON-VAR-001 r001 child (1.145 m) with mesh, skin, bind pose, palette and materials byte-identical to `person_child.glb`; 1988 triangles, 2 materials, one 256² palette. Clips (60 fps keys, in place): `help_carry_small` 0.8 s loop (0.65 m/s), `chase_run` 0.6 s loop (1.8 m/s, flight phase), `follow_walk` 0.8 s loop (0.9 m/s), `crouch_enter` 1.0 s once, `crouch_play` 4.0 s loop, `crouch_exit` 1.0 s once. Anchors `bundle_hold` (hand.R), `toy_hold` (hand.L), `play_spot` (root).
- `models/toy_clay_animal.glb` — 354 triangles, small clay quadruped figurine (R).
- `models/pebbles.glb` — 720 triangles, 9 pebbles laid out for `crouch_play`.
- `models/small_bundle.glb` — 576 triangles, tied twig bundle for `help_carry_small`.
- All four: single-sided opaque core-PBR materials, no glTF extensions, embedded textures, identity roots, +Z front. Props share one material and one 64² palette.

## Iterations in this revision (from my own previews/checks)

1. First crouch was a deep squat (pelvis 0.23 m): out-of-reach hand targets (118 mm IK error) and the inherited skirt weights tore around the thighs. Moved the play area closer, added a reach lean, then changed to a stooped squat (pelvis 0.31 m, 48° pelvis tilt, knees less spread). IK error is now 0 and the skirt tear is reduced to a stretched front panel and lifted back hem (see limits).
2. Fingertip targets were corrected in 3D on the actual skinned fingertip vertices (first pass left 2–5 cm XY offsets). Measured fingertip-to-pebble gaps are now 1.0–4.5 mm at the six contact keys.
3. Bundle grips: the first hand frames pointed into the bundle (all 168 hand vertices inside it). Hands now cup the bundle from below; 0 body/hand vertices inside, 21 mm nearest body gap, hand drift in the bundle frame ≤ 1 µm.
4. Toy grip lowered twice (gap 19 mm → 2 mm).
5. Run: lower swing lift and stronger heel kick to reduce the knee pushing through the skirt front.
6. Pebble colours darkened after the first Godot GPU pass (they read as white eggs); bundle shifted so it rests on the floor when put down; village layout reworked so every activity faces the camera.

## Deviations from the brief / shared rules

- Uses the PERSON-VAR-001 r001 child rig from branch `art/person-var-001-r001` (6d956b1, not yet merged), as the brief prefers, instead of a root-scaled r002.
- Transitions start/end on the PERSON-VAR **child** idle t=0 pose (the r002 adult idle does not apply to the child skeleton). Locomotion loops are periodic gait cycles (like the PERSON-VAR walk clips) and are entered by crossfade.
- Extra clips `crouch_enter`/`crouch_exit` and extra prop `small_bundle.glb` (the brief names the bundle but lists only the toy and pebbles).
- `follow_walk` here (0.9 m/s, natural arm swing, head up) differs from PERSON-VAR's `follow_walk` (1.0 m/s, hand reach); same name in different files.
- Godot adapter needs `animation/fps=60` besides loop modes and optimizer off.
- `tools/inspect_asset.py` was not used or edited (it does not know this job's ID); own independent measurements are in `checks/`.
