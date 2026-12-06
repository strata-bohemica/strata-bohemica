# EBA-HOUSE-002 — changelog

## r001 (2026-11-07)

First return for brief `art/briefs/eba-batch1/EBA-HOUSE-002.md` (EBA batch 1 proposal, priority 8).

**Added**

- `models/shorthouse_8x5.glb` and `shorthouse_8x5_roofoff.glb`: short post house after the Plotiště comparator (8 × 5 m), posts + wattle with daub, gabled thatch (eave edge 1.78 m, ridge 4.57 m), east-gable door, hearth.
- `models/trenchhouse_10x6.glb`: foundation-trench variant (10 × 6 m) with a continuous vertical plank wall set in a trench.
- `models/sunken_workshop.glb`, `sunken_workshop_roofoff.glb`, `sunken_workshop_abandoned.glb`: Hlízov-form pit (4.8 × 3.2 m, 1.0 m game depth), red-fired floor, west steps, east hearth ring, four corner posts with a low pent roof (R); roof-off; abandoned state (half fill, collapsed roof).
- Reproducible generator, editable `.blend`, procedural atlas, independent GLB/Blender/Godot checks, ray-cast contact checks, Godot GPU previews (village ortho 25/16, demos 1–4, culling, close-ups, work-clip GIF/MP4, state GIF).

**Deviations from the brief** (details in `asset.json → deviations`)

- Extra nodes: `Wallplates_ties` (houses), `Trench_fill` (trench house), `Beams` (workshop); abandoned state uses `Roof_collapsed` / `RoofFrame_collapsed` and has no `Floor`/`Hearth` (buried).
- `Door_E` is the open door leaf; no separate door plane.
- `work_spot_1..3` only in the workshop GLBs; they are standing points for the PERSON r002 `work` clip.
- EBA-HOUSE-001 not merged → village views use HOUSE-001 r001 (labelled); one extra still uses the unmerged EBA-HOUSE-001 `longhouse_21m`.
- EBA-PERSON-001 not reachable → PERSON r002 stand-in (labelled).
- The workshop needs a host terrain cut (ellipse 2.70 × 1.90 m semi-axes).
