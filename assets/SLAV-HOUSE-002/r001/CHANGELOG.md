# SLAV-HOUSE-002 — changelog

## r001 (first return)

Brief: `art/briefs/slavic-batch1/SLAV-HOUSE-002.md` r001 — house life cycle: dig, build, abandoned (oven stones removed), levelled, refuse hollow, grassed.

- `models/`: `house_state_dig`, `house_state_frame`, `house_state_abandoned`, `house_state_levelled`, `house_state_refuse`, `house_state_grassed` (mutually exclusive states, 5 077 triangles together) and the preview-only `house_fill_section` (layers P, G, C, B). `house_state_lived` is a dependency on SLAV-HOUSE-001 `house_312x298.glb`, not duplicated.
- One shared kit atlas (2048 × 1024, 24 cells used) + one card atlas (512 × 512, MASK); 2 materials.
- Anchors in every state: `entry`, `oven_corner`, `spoil_drop`, `stone_pick`, `label_anchor`.
- Godot 4.5.1 GPU previews with SLAV-PERSON-001 r001 as the 1.70 m fixture, state GIF/MP4, contact and culling evidence.

### Deviations

- State strip: dig → frame spacing 7 m instead of 5 m (the dig spoil heap lies east of the pit); two reframed ortho-16 halves added because the full strip does not fit at ortho 16.
- Lived state in previews = labelled preview-only stand-in (SLAV-HOUSE-001 not available); not returned.
- Ridge pole centre at 2.35 m → thatch ridge top about 2.75 m (SLAV-HOUSE-001 brief: “about 2.6 m”, R).
- Entrance ramp with two cut steps is inside the pit's SE quarter (so the terrain hole stays the rectangular footprint); to be reconciled with SLAV-HOUSE-001.
- The atlas is 2048 × 1024 (wider than the ≤ 1024² SLAV-HOUSE-001 house atlas) to hold the fill, decay and vegetation variants of the life cycle.
- SLAV-PERSON-001 r001 used instead of PERSON r002 (per assignment, branch available at build time).
