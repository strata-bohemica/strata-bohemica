# HAL-PERSON-001 r001 — changelog

- **Brief:** `art/briefs/hallstatt-batch1/HAL-PERSON-001.md` (Hallstatt batch 1, priority 1), revision r001, "Bylany-culture appearance on the exact PERSON r002 rig".
- **Contract:** `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`.
- **Metadata:** `templates/person-asset.json` (spec 1.0) plus a `models` list.

## What was made

**Models.** Four GLBs share the PERSON r002 rig. `model.glb` is a byte copy of `models/person_hal_a.glb`.

| Model | Content | Palette |
|---|---|---|
| `person_hal_a` | Belted knee-length tunic; short shoulder cloak gathered at the right shoulder; leather belt with an iron knife in a sheath at the right hip; leg wraps and flat hide shoes; long hair gathered at the nape | a: oatmeal tunic, grey-brown cloak, red-brown border |
| `person_hal_b` | Mesh of a | b: linen-white tunic, muted red-brown cloak, fair-brown hair |
| `person_hal_c` | Mesh of a | c: grey-brown tunic, oatmeal cloak, near-black hair |
| `person_hal_nocloak` | Mesh of a without the cloak shell (−332 triangles) | a |

**Hair styles.** The default is long hair gathered at the nape. The shorter style is the glTF morph target `hair_short` (default weight 0); in Godot, call `set_blend_shape_value(0, 1.0)`. No clip animates it.

**Attachment empties.** Eleven empty nodes were added under the r002 bones, exactly as listed in the brief. These are the only hierarchy additions:

- `fibula_shoulder.R/.L`;
- `fibula_chest`;
- `neck_ring`;
- `wrist_ornament.L/.R`;
- `ankle_ornament.L/.R`;
- `belt_front`, `belt_side.R`, `belt_side.L`.

**Unchanged from PERSON r002:** bones, bind pose, skin joints, inverse bind matrices, the `PERSON_rig` root, `carry_anchor` and the five clips. They are byte-identical (`checks/parity_r002_*.json`). To guarantee this, the r002 generator is executed unchanged (`source/gen_person_r002.py`). The new mesh keeps r002's shoe rings because r002's swing-clearance solver measures them.

## Design iterations

Crossings were measured with `source/garment_check.py` (edge/triangle crossings on the skinned GLB).

1. **First cape: a full shoulder cape skinned to the torso.**
   - Result: the raised right arm in `carry_walk` and `work` pierced it over the right shoulder.
   - Blending arm weights into the cape near the shoulder did not fix it. It moved the crossing and distorted the shell.
   - **Change:** over the right shoulder the cloak narrows to a collar band beside the neck. That is where the cloak is gathered and the fibula sits, so the shoulder joint stays free. The cloak is now weighted from the tunic beneath it (bilinear interpolation), and a BVH relax pass keeps an 8 mm gap from the tunic.
   - **Result:** 0 mm arms vs cloak in all five clips.
2. **Knife position.** At 141° around the body (side of the hip), the right elbow struck the hilt during `work`. The knife moved forward to 119–124° (front-right hip). Every knife vertex takes the skirt weights of the tunic point beneath it.
   - **Result:** 0 mm knife vs legs, arms and skirt in every clip. The brief's "worst frame in walk" has no crossing frame at all.
3. **Skirt ring.** An extra skirt ring was removed. It added triangles without changing the silhouette (2494 → 2462 triangles).
4. **Hair morph default.** Blender 5 initialises a new shape key at value 1, so the first export showed the short style by default and hid the nape bun. The key is now explicitly set to 0 before export; Godot reports `default_value` 0 in all four models.

## Checks

Results are in `CHECKS.md`, and all of them pass:

- parity with r002: no unintended differences in all four models;
- 2462 / 2130 triangles, 2 materials, one 256² palette, single-sided and opaque, no extensions;
- worst garment and cloak penetration: 0 mm in all clips; knife vs thigh: 0 mm;
- sole minima ≥ −0.383 mm;
- POT-001 contact equal to r002;
- Godot 4.5.1 import clean, LOOP_LINEAR × 5;
- 266 GPU captures, including culling probes, an ortho-16 comparison with r002, EBA-PERSON-001 and LT-PERSON-001, and placeholder ornaments on all eleven nodes.

## Deviations

- **Cloak over the right shoulder.** The cloak narrows to a collar band beside the neck over the right shoulder instead of covering the shoulder cap. This keeps the raised right arm clear. From the side it reads as front and back panels joined over the shoulder tops.
- **Hem in motion.** The tunic hem is 0.43 m at rest but drops to about 0.36 m in motion. This is inherited from the r002 pelvis and thigh motion; r002's own hem does the same.
- **Hair as a morph target.** The second hair style is a glTF morph target (Godot blend shape), not a separate model. The parity table reports it as an intentional difference.
- **Godot node names.** Godot uses `_` for `.` in node names, for example `fibula_shoulder_R`.
- **Village staging.** HOUSE-001 stages the village views for scale only, because HAL-HOUSE-001 is not merged.
- **Intake tool.** `tools/inspect_asset.py` does not know this ID. It was neither used nor edited; the independent checks in `checks/` replace it.

## Known limits

- HAL-HOUSE-001 is not merged; the village views use HOUSE-001 for scale only.
- EBA-PERSON-001 and LT-PERSON-001 are unmerged sibling returns, used read-only in the comparison.
- Clip blending and poses outside the five r002 clips were not tested.
- All historical appearance is R (see `PROVENANCE.md`).
