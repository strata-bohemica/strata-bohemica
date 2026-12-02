# PERSON-VAR-001 r001 — changelog

Brief: `art/briefs/economy-batch6/PERSON-VAR-001.md`, child and elder variants. Batch README: `art/briefs/economy-batch6/README.md`. Shared rules: `art/briefs/economy-batch4/README.md`. Contract: `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` + `RETURN.md`, kit spec 2.0. First revision.

## Delivered

- `models/person_child.glb`: 1988 triangles, 2 materials, 1.1448 m tall at rest. Clips: idle 2.0 s, walk 0.8 s, follow_walk 0.8 s, work 2.0 s and rest 2.0 s, keyed at 60 fps. No `carry_anchor`.
- `models/person_elder.glb`: 2052 triangles, 2 materials, 1.6148 m tall at rest with the slight stoop. Clips: idle 2.0 s, walk 1.0 s, carry_walk 1.0 s, work 2.0 s and rest 2.0 s, keyed at 30 fps. `carry_anchor` under `hand.R`.
- Both use the r002 rig: 23 deforming bones with the same names, order and parents. Neither has an exported helper mesh. Both are single-sided and opaque, embed one byte-identical 256² palette, have an identity root and face +Z.

## How proportions were changed (per-bone bind pose / scale)

Each r002 bone gets an affine `A_b = Rx(pitch) · diag(sx, sy, sz)` in Blender axes (x = width, y = depth or foot length, z = height). Rest heads are propagated as `h'_child = h'_parent + A_parent (h_child − h_parent)`. The skinned r002 mesh is mapped by `v' = Σ w_b (h'_b + A_b (v − h_b))`, and the result is shifted so the sole plane stays at y = 0. Full table with rest heads: `source/gen_report_<v>.json` → `rig`.

| Bone kind | Child (sx, sy, sz) | Child length ratio | Elder (sx, sy, sz) | Elder pitch | Elder length ratio |
|---|---|---|---|---|---|
| pelvis | 0.70, 0.72, 0.66 | 0.66 | 0.98, 0.97, 0.958 | 0° | 0.958 |
| spine | 0.70, 0.74, 0.70 | 0.70 | 0.98, 0.98, 0.958 | 3° | 0.958 |
| chest | 0.70, 0.74, 0.70 | 0.70 | 0.97, 0.97, 0.958 | 17° | 0.958 |
| neck | 0.66, 0.66, 0.50 | 0.50 | 0.95, 0.95, 0.958 | 14° | 0.958 |
| head | 0.93 uniform | 0.93 | 0.958 uniform | 0° (level) | 0.958 |
| clavicle.L/R | 0.70, 0.74, 0.70 | 0.70 | 0.958 uniform | 17° | 0.958 |
| upper_arm/forearm/hand/fingers | 0.66, 0.68, 0.64 | 0.641 | 0.93, 0.93, 0.958 | 0° | 0.957 |
| thigh / shin | 0.66, 0.66, 0.62 | 0.62 | 0.93 / 0.92, …, 0.958 | 0° | 0.958 |
| foot / toe | 0.70, 0.68, 0.68 | 0.68 | 0.96, 0.958, 0.958 | 0° | 0.958 |

The child's head is relatively large (0.93), with a short neck, torso and legs: about six heads tall. The elder is 0.958 of r002, with the stoop in the bind pose. Spine, chest and neck are pitched forward and the head is pitched back to level, so the face looks ahead and a head load stays level. The arms hang vertically from the forward shoulders.

## Clips

The clips use the r002 pose solver and gait code (treadmill feet, heel-off about the toe joint, swing clearance), re-run on each variant skeleton. Positional targets are rescaled by arm-length, leg-length and hip-width ratios. Specific changes:

- Child `follow_walk` replaces `carry_walk`, as the brief allows. It is a brisk 1.0 m/s gait, the r002 walk speed, so the child can keep pace with an adult. The right hand reaches forward and up to about 0.70 m and the head tilts up. No contact with the adult's hand is solved.
- Elder: knees a little more flexed, lower foot lift (0.05 × leg ratio), softer push-off (26°), smaller arm swing and longer double support (duty 0.64). `carry_walk` partly straightens the trunk. `work` uses less added trunk flexion because the stoop is already in the bind pose, and the hands work closer to the body.
- Durations were chosen so all ten variant clips loop together in 4.0 s (0.8 / 1.0 / 2.0 s).

## Iterations in this revision (from my own previews/checks)

1. The first child (head 0.88) read as a small adult. Head scale went to 0.93, neck to 0.5 and torso to 0.70.
2. Elder stoop was moved from the spine into the chest/neck (3/17/14°) for a rounded upper back. Idle knee flex was reduced.
3. The elder `work` target was out of reach (30 mm IK error). Added trunk flexion and the hand target were reduced, giving 0 error.
4. Child walk had a 3 mm toe-off slip at a non-key phase. Duty was changed to 0.625 so toe-off falls on a key.
5. The first follow_walk (0.7 s) and elder gait (1.2 s) had no short common loop period. They were changed to 0.8 s and 1.0 s.
6. The longer child follow_walk stride overstretched the legs (5.8 mm reach error). The pelvis was lowered 18 mm × leg ratio.
7. Child follow_walk sagged −1.35 mm between 30 fps keys in late stance. The child is now keyed at 60 fps (−0.54 mm), and the Godot import uses `animation/fps=60` for the child.

## Deviations from r002 / brief wording

- The child has no `carry_walk` and no `carry_anchor`.
- The child drops the r002 back hair knot (shorter hair): 1988 instead of 2052 triangles.
- Child clips are keyed at 60 fps; elder clips at 30 fps, like r002.
- Gait durations differ from r002's 1.0 s for both variants.
- The Godot adapter needs `animation/fps=60` for the child in addition to the r002 loop and optimizer settings.
