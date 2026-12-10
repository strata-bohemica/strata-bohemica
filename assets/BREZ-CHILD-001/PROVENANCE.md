# Březnice Mini: the child at the grinder's yard

Strata Bohemica museum project contributors, CC BY 4.0. Pose tracks only: no mesh, skin, material or texture is added.

| File | What it is |
|---|---|
| child_watch.tres | Editable Godot `AnimationLibrary`: four clips (`watch`, `echo`, `pause`, `turn`) as rotation keys on the 23 bones of the shipped child rig, plus the pelvis height of its idle pose. Open it on the child's AnimationPlayer to edit a key. |
| ../../tools/build_child_watch.gd | The pose table and the builder that wrote the library. Change an angle there and run Godot 4.5.1 from the project root: `--headless --path . --script res://tools/build_child_watch.gd`. |

## Inputs (unchanged)

- Body, rig, tunic, palette and base standing pose: `PERSON-VAR-001/r001/models/person_child.glb` (the `idle` clip at 0 s), CC BY 4.0 by [LICENSE-ASSETS.md](../../LICENSE-ASSETS.md); its own record is [PERSON-VAR-001 PROVENANCE](../PERSON-VAR-001/r001/PROVENANCE.md). The plain belted tunic is that model's garment.
- The stroke curve of the echo: the right hand of `WORK-001/r001/models/person_grinding.glb` along the grinder's front over her `grind` clip, sampled at 10 frames per second by the builder.

## Authorship

The pose table, the builder, the clip timings and the choreography were written for this pilot by Claude (Anthropic model `claude-opus-5-5`, Claude Code) as the modeller and animator, directed by the project owner. No third-party geometry, animation or images were used.

## Evidence

| Element | Class | Note |
|---|---|---|
| A child in a Late Bronze Age household | F | Children are not attested at Březnice (as the Mini tableau's earlier note said); a household of about five people is a model input (PERSON-VAR-001 PROVENANCE). |
| A child watching the grinding and copying one stroke | F | Game illustration of learning by watching. No source on Bronze Age children's tasks or learning was read for this pilot. |
| Stature about 1.22 m (the child model scaled by 1.07 evenly, so the narrow shoulders and the large head keep their proportion) | R/F | A game-fit stature for a 7–9 year old beside the 1.70 m adult; no skeletal source was read. |
| The echo's stroke curve | R (inherited) | Copied from the grinder's own clip, whose reconstruction is described on the grinding card. |
| Timings: one stroke observed, one echoed, 1.2 s pause, 0.8 s turn back, once per work segment | F | Choreography chosen for readability at the default focus distance. |
