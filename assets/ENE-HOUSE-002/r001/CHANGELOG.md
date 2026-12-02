# ENE-HOUSE-002 — changelog

## r001 (9 Nov 2026)

First delivery for brief `art/briefs/eneolithic-batch1/ENE-HOUSE-002.md` (Eneolithic batch 1; contract `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` + `RETURN.md`, kit spec 2.0).

- **Models:** four GLBs (`surface_5x4`, `surface_5x4_roofoff`, `surface_5x4_abandoned`, `surface_5x4_ruined`). They use one material (`ene_house_atlas`) with one embedded 1024² procedural atlas, and are opaque, single-sided and extension-free.
- **Tooling:** a reproducible Blender generator plus an editable `.blend`, and independent checks:
  - GLB parser.
  - Contact and clearance checker.
  - Blender re-import and `.blend` reopen/re-export.
  - Godot 4.5.1 import probe.
  - 34 Godot GPU captures, plus a state sheet and a state-cycle GIF composed from them.

### Deviations and decisions

- **Atlas:** the brief says "shares the ENE-HOUSE-001 atlas", but ENE-HOUSE-001 was not merged and no branch ref existed. This kit ships its own procedural atlas under the same material name (`ene_house_atlas`, 1024², 4 × 4 cells). Re-point to the merged atlas at integration if it differs.
- **Demo substitutes:** ENE-SETTLE-001 `layout_acropolis` and ENE-HOUSE-001 `sunken_4x4` are not merged. The village views use a preview-only rock patch with outcrops and HOUSE-001 r001 (labelled "LBA fixture, scale only").
- **Character fixture:** ENE-PERSON-001 was not merged (PR open). Per the batch README, PERSON-001 r002 is the 1.70 m fixture, labelled in every preview.
- **Extra node `Debris`** in the abandoned and ruined states. The ruined state has no `Roof`, `RoofFrame` or `Door` (only stumps, packing, rubble banks, floor and hearth remain).
- **Node contents:**
  - The two wall plates are in `Posts`.
  - Rafters, battens and the ridge beam are in `RoofFrame`.
  - Wedge stones and clay collars are in `PostPacking`.
  - The door jambs, threshold stone and hurdle leaf are in `Door`; the wall plate is the lintel.
- **Roof pitch:** 30°, the result of the briefed ridge (3.4 m), wall height and overhang. Flagged as a limit (thatch usually c. 45°).
- **Eave slot:** an open 0.12 m slot between the wattle top and the wall plate on the long walls (R: smoke outlet). It also lets the 1.6 m door rise above the 1.5 m wall line.
- **Hearth:** centred at (−0.40, −0.40), slightly behind the house centre, to keep the door lane and `entry_inside` clear.
