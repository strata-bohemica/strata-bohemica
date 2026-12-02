# ENE-PERSON-001 r001 — changelog

- **Brief:** `art/briefs/eneolithic-batch1/ENE-PERSON-001.md` (Eneolithic batch 1), revision r001: "Řivnáč-period appearance on the exact PERSON r002 rig".
- **Contract:** `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`.
- **Metadata:** `templates/person-asset.json` (spec 1.0) plus a `models` list.

## What was made

**Models.** Three GLBs share one mesh on the PERSON r002 rig. `model.glb` is a byte copy of `models/person_ene_a.glb`.

| Model | Palette |
|---|---|
| `person_ene_a` | a: grey-brown tunic, dark-brown belt, bare lower legs, dark-brown hair |
| `person_ene_b` | b: oatmeal tunic, hide leggings, near-black hair |
| `person_ene_c` | c: dark-brown tunic with a muted red-brown edge trim (the one accent), tan belt, mid-brown hair |

**Mesh.** All three models share it:

- a knee-length short-sleeved tunic (hem 0.495 m at rest);
- a leather belt with a flat antler belt hook at the front: 34 triangles, bone-white, with a small back hook, part of the base mesh;
- a hide pouch at the left hip;
- hide wrap shoes tied at the ankle;
- bare forearms and lower legs;
- long hair tied at the nape.

Totals: 2370 triangles, 2 materials, one 256² palette per model.

**Hair styles.** The default is long hair tied at the nape. The shorter loose style is the glTF morph target `hair_short` (default weight 0); in Godot, call `set_blend_shape_value(0, 1.0)`. No clip animates it.

**Attachment empties.** Eight empty nodes were added under the r002 bones, exactly as listed in the brief. They are the only hierarchy additions:

- `neck_ornament`;
- `chest_fastener`;
- `belt_front`, `belt_side.R`, `belt_side.L`;
- `wrist_ornament.L/.R`;
- `back_carry`.

**Unchanged from PERSON r002:** bones, bind pose, skin joints, inverse bind matrices, the `PERSON_rig` root, `carry_anchor` and the five clips. They are byte-identical (`checks/parity_r002_*.json`). To guarantee this, the r002 generator is executed unchanged (`source/gen_person_r002.py`). The new mesh keeps r002's shoe rings, because r002's swing-clearance solver measures them.

## Design iterations

Crossings were measured with `source/garment_check.py` (edge/triangle crossings on the skinned GLB).

1. **Hook skinning.**
   - First build: the hook's vertices lay between the belt rings at 1.000 and 1.055 m. Their weights were interpolated in height, so linear-blend skinning let them drift off the belt in `walk`: hook vs torso up to 10.6 mm.
   - **Change:** two belt rings were added at exactly the hook's top and bottom (1.011 and 1.043 m). The hook got a constant height, so every hook vertex shares the weights of the belt ring beside it. The gap to the belt is 2 mm.
   - **Result:** 0 mm hook vs torso in all five clips.
2. **Hook shape.** The first hook was a plain bar. A small closed back-hook wedge (6 triangles) was added on its outer face, so the object reads as a hook rather than a buckle plate. The hook is 34 triangles, under the brief's 40.
3. **Rest pose.** Hook vs arms showed 18.56 mm in `rest`. It comes from r002's `rest` clip, where the forearms lie across the lap and pass through r002's own body and tunic. `source/rest_pose_forearms.py` measures this the same way on both files: r002 15.85 mm, ENE 18.56 mm. The clips must stay byte-identical, so it is recorded rather than fixed.
4. **Previews.** The placeholder primitives on `chest_fastener` (now a bone disc) and `belt_front` (now an alternative hook bar) were swapped to match the brief. The ortho-16 comparison crop was widened to include all six figures.

## Checks

Results are in `CHECKS.md`, and all of them pass:

- parity with r002: no unintended differences in all three models;
- 2370 triangles, 2 materials, one 256² palette, single-sided and opaque, no extensions;
- garment penetration through the legs in walk and carry_walk: 0 mm (16 frames per clip, and every key plus midpoint);
- pouch, hook and hair tail: 0 mm in every clip, except the inherited `rest` forearm crossing;
- sole minima ≥ −0.383 mm;
- POT-001 contact equal to r002;
- Godot 4.5.1 import clean, LOOP_LINEAR × 5;
- 163 GPU captures, including:
  - culling probes;
  - ortho-25 and ortho-16 village views;
  - an ortho-16 comparison with r002, NEO-PERSON-001 and EBA-PERSON-001;
  - hook readability crops;
  - placeholder ornaments on all eight nodes.

## Deviations

- **Hem in motion.** The tunic hem is 0.495 m at rest but drops to about 0.42 m in motion. This is inherited from the r002 pelvis and thigh motion.
- **Rest clip.** In `rest` the forearms pass through the lap and across the hook. This is inherited from r002; see CHECKS.md.
- **Hair as a morph target.** The second hair style is a glTF morph target (Godot blend shape), not a separate model. The parity table reports it as an intentional difference.
- **Godot node names.** Godot uses `_` for `.` in node names, for example `belt_side_R`.
- **Village staging.** HOUSE-001 stages the village views for scale only, because ENE-HOUSE-001 is not merged.
- **No WINTER variant.** It is optional in the brief and was not built. `chest_fastener` is ready for its bone-disc fastener.
- **Intake tool.** `tools/inspect_asset.py` does not know this ID. It was neither used nor edited; the independent checks in `checks/` replace it.

## Known limits

- NEO-PERSON-001 and EBA-PERSON-001 are unmerged sibling returns, used read-only in the lineup and comparison.
- Children and elders are not built; per the brief, they come from PERSON-VAR-001 / NEO-PERSON-002.
- Clip blending and poses outside the five r002 clips were not tested.
- All historical appearance is R (see `PROVENANCE.md`).
