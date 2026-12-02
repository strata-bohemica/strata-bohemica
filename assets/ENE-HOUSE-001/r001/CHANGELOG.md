# ENE-HOUSE-001 r001 — CHANGELOG

**Brief:** `art/briefs/eneolithic-batch1/ENE-HOUSE-001.md` (Sunken house kit), with the batch `README.md`, plus the contract in `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` + `RETURN.md` (kit spec 2.0). **Revision:** r001 (first delivery). **Status:** draft for manager review.

## r001 — initial delivery

### Delivered

- **Models (11 GLBs):**
  - full houses: `sunken_4x4`, `sunken_2room`, `sunken_rockcut`, `sunken_pair` (optional, delivered);
  - roof-off versions of all four;
  - three states: `sunken_4x4_abandoned`, `_collapsed`, `_infilled`.
- **Materials:** one material and one procedural 1024² atlas, shared by the whole kit.
- **Generator:** a reproducible pure-Python one (`source/ene_house_geom.py`), exported through Blender (`source/gen_ene_house.py`). Two consecutive builds give byte-identical GLBs.
- **Checks:**
  - independent GLB parser;
  - Blender re-import;
  - Blender BVH contact, headroom, support and passage check;
  - Godot 4.5.1 import and probe;
  - Godot GPU captures;
  - culling pixel diff.

### Deviations from the brief (all deliberate, all editable)

| ID | Brief says | Delivered | Why |
|---|---|---|---|
| D1 | Ridge along X (all models) | `sunken_pair`: each room's ridge runs along **Z**. The two roofs meet at the eaves over the common centre line, and the shared ramp and porch sit at the +Z front between them. | With two 4 × 4 m rooms side by side along X in an 8.5 × 4.2 m pit, X-ridges would give two parallel roofs with their gables at the front. That leaves no common eaves line, and the ramp has to cut through a gable. Z-ridges give "separate roofs touching at the eaves" literally. |
| D2 | Anchor list | Extra anchors `ramp_step_1`, `ramp_step_2` (rock-cut: only `ramp_step_1`, one step for 0.3 m depth) and `hearth_center`. The pair also has `hearth_center_e` / `hearth_center_w`. | The contact checks need foot positions on the ramp steps. Fire/pot placement needs the hearth centre separately from `hearth_spot`, the seated person's position. |
| D3 | `roof_repair_point` in each house | Omitted in `*_roofoff` (there is no roof). The **collapsed** state keeps only `entry`, `hearth_center`, `label_anchor`, `pit_spot_1/2`. The **infilled** state keeps only `interior_center`, `label_anchor`, `pit_spot_1/2`. | There is no usable floor, door or roof to anchor activities to. |
| D4 | Anchors at floor/ground level | Anchors are snapped onto the actual walk surface (`generator_report.json` → `anchor_snap_mm`): `entry` +34.6 mm onto the raised apron; `sleep_spot_1/2` +90 mm onto the bed pads; `hearth_center` +15 mm onto the hearth floor. In the rock-cut house, anchors follow the uneven floor. | Measured anchor gaps are 0 mm (see CHECKS). |
| D5 | Door 0.8 × 1.4 m under a small gable | The front wall plate is split at the door and stands on two jamb posts. Front rafters and laths are trimmed at the porch notch. The pair's front gable feet are cut back to x = ±0.5 m. | Without this, rafters, laths and the plate crossed the ramp. The measured clear height along the passage is now 1.404 m (4x4, 2room, pair), 1.306 m (rock-cut) and 1.302 m (abandoned, sagging). The limit is the 1.4 m door head measured from the floor/ramp. |
| D6 | `pit_spot_1..2` ground points 2.5 m outside | Delivered at ground level y = 0 outside the model footprint. | They are not on the house mesh, so their contact gap is `null`, not 0. |
| D7 | Roof-off ≤ 75 % of base | Roof-off ratios: 58 % (4x4), 60 % (2room), 58 % (rock-cut), 52 % (pair). | — |

### Not delivered / limits

- **NEO-HOUSE-001 comparison still: not produced.** NEO-HOUSE-001 is not on `main`, and the brief says to use it only "if merged".
- **ENE-PERSON-001 is not merged.**
  - Village views use PERSON r002, as the brief allows.
  - Foot-contact measurements use `person_ene_a.glb` from the unmerged branch `art/ene-person-001-r001` (read-only fetch, hash in `checks/input_hashes.json`).
- **Seated figure.** ENE-PERSON-001 r001 has no seated clip. The seated figure at `hearth_spot` is a **preview-only** static pose made by `source/make_seated_preview.py`. It is not returned as a model.
- **Pair section.** The section still through the pair cuts along the Z ridges, so the cut shows the roof flank rather than the gable profile. The 4x4, 2room and rock-cut sections show the gable profile.
