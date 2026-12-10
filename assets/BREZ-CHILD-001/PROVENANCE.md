# Březnice Mini: the child at the grinder's yard

Strata Bohemica museum project contributors, CC BY 4.0. Pose tracks only: no mesh, skin, material or texture is added.

| File | What it is |
|---|---|
| child_watch.tres | Editable Godot `AnimationLibrary`: five clips (`watch`, `echo`, `pause`, `turn`, `jump`) as rotation keys on the 23 bones of the shipped child rig, plus the pelvis height of its idle pose. Open it on the child's AnimationPlayer to edit a key. |
| ../../tools/build_child_watch.gd | The pose table and the builder that wrote the library. Change an angle there and run Godot 4.5.1 from the project root: `--headless --path . --script res://tools/build_child_watch.gd`. |

## Inputs (unchanged)

- Body, rig, tunic, palette and base standing pose: `PERSON-VAR-001/r001/models/person_child.glb` (the `idle` clip at 0 s), CC BY 4.0 by [LICENSE-ASSETS.md](../../LICENSE-ASSETS.md); its own record is [PERSON-VAR-001 PROVENANCE](../PERSON-VAR-001/r001/PROVENANCE.md). The plain belted tunic is that model's garment.
- The stroke curve of the echo: the right hand of `WORK-001/r001/models/person_grinding.glb` along the grinder's front over her `grind` clip, sampled at five frames per second and interpolated between rotation keys by the builder.

## Credits and editable sources

GitHub Copilot's PERSON-VAR-001 modeller authored the child body, rig and original locomotion. The CHILDPLAY-001 modeller, also credited as GitHub Copilot in that return, authored the running and crouching clips. Both returns derive from the project's PERSON-001 adult. The editable studio assets are identified by their return IDs and revisions, PERSON-VAR-001 r001 and CHILDPLAY-001 r001. The shipped glTF files retain the skeleton, meshes, weights and animation channels.

Claude Code authored the shared gesture tracks and generator for this pilot. Codex commissioned the pilot, revised the approach, parallel stance, two forward strokes and retreat after spectator review, authored the airborne balance pose, choreographed the independent crossing in [child_play.gd](../../museum/core/child_play.gd), and integrated both moments. Strata Bohemica, CC BY 4.0 for the artwork.

## Evidence and scale

Both children are illustrative. The existing rig has a relatively large head and narrow shoulders. The shared scene uses 1.07 times the 1.145 m child body, about 1.225 m beside the 1.70 m adult. The design brief targeted 7–9 years. Age, stature, gestures, clothing cut and placements are choices for this scene. The model and images do not establish an age or gender division of labour. The [research note](../../research/breznice-childhood.md) gives the archaeological context and regional textile comparison.
