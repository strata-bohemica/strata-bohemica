# ENE-ADORN-001 r001 — provenance

## Status

ENE-ADORN-001 r001 is a draft kit for manager review. It contains the few personal ornaments of the Řivnáč culture (c. 2900 BCE), built as attachments for the ENE-PERSON-001 villagers and the PERSON-VAR-001 child.

- `historical_status = provisional_reconstruction`
- `scale_basis = project_fit`
- `physical_dimensions_m = null`

No model copies a specific excavated object.

- **Evidence (E):** the object *types* follow ENE-S1:
  - bone discs with one or two holes (p. 109);
  - antler bar belt hooks type Ig, with a back hook on the outer face (p. 109);
  - small clay ring bracelets (pp. 109–110);
  - neck ornaments of perforated teeth and bone discs (p. 24, general Eneolithic);
  - one wire spiral, Denemark (p. 110).
- **Reconstruction (R):** sizes, shapes, number and choice of teeth, colours, wearing positions and set combinations. The child reading of the bracelets is the handbook author's.
- **Excluded:** pins, metal bracelets, lock rings, amber, faience, Spondylus and gold.

Preview label used on every render: "Řivnáč ornaments — types after ENE-S1 p. 109; wearing reconstructed".

## Author, tools and licence

- **Author:** GitHub Copilot, an autonomous AI modelling agent, for the Bronze Bohemia project. The dispatching harness states the model as Claude Opus 5.5. This cannot be verified from inside the session.
- **Original work:** all files in `source/` except `glb_eval.py`, plus `ornament_sets.json` and the atlas.
- **Reused project work:**
  - `source/glb_eval.py` is an unchanged copy of the PERSON r002 / ENE-PERSON-001 r001 evaluator.
  - The script structure (`inspect_glb.py`, `verify_reimport.py`, the Godot check and shot pipeline) follows ENE-PERSON-001 r001 and was rewritten for a rigid-attachment kit.
- **Tools:**
  - Blender 5.2.3 LTS with Khronos glTF Blender I/O;
  - Godot 4.5.1.stable.official: headless import and check runs, plus windowed GPU captures with `gl_compatibility` / `opengl3` on adapter "Apple M1 Pro";
  - Python 3.9 with NumPy 1.26 and Pillow 11.3;
  - FFmpeg.
- **Licence:** not selected. No project-wide licence exists and none is granted here. The project owner decides.
- **Incorporated third-party resources:** none. The atlas is painted procedurally by the generator.

## Inputs (read-only; none are incorporated into the GLBs)

| File | SHA-256 |
|---|---|
| ENE-PERSON-001 r001 models/person_ene_a.glb | 7137c3bf241c49600d42a28aaf49ba57137bd1decb2d0ff001cf0063103f199e |
| ENE-PERSON-001 r001 models/person_ene_b.glb | a82142cd4a8155d044273e931bed6d85117e8bf34a48b241e587bd82c29cab03 |
| ENE-PERSON-001 r001 models/person_ene_c.glb | 0dcd35b8127b6eef9ad245ae3d6c33448db5464a504d9360029e5484b793490f |
| PERSON-VAR-001 r001 models/person_child.glb | 0c3477f9fb558fba91c67dfa078682c4d642a61487ce54ea9eccbceb4f6e0a20 |
| art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb | f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706 |
| art/handoffs/bronze-bohemia-opus-v2/fixtures/HOUSE-001/model.glb | 14be154b4c679230e9f8c997b8a249d04aad6646846425f4a08a44e795ccc88a |
| art/handoffs/bronze-bohemia-opus-v2/fixtures/POT-001/model.glb | 9ea20160b718577e8091c6e91134b32bbd9c6e2379285f50371b756fe35120a0 |

Uses of these inputs:

- **person_ene_a:** the generator fits the hook back and the necklace cord to its bind-pose surface. The a, b and c bodies share the same body mesh.
- **person_ene_a/b/c and person_child:** clipping check, Godot check and previews.
- **PERSON r002:** the 1.70 m fixture in the village views. No ornaments are fitted to it.
- **HOUSE-001:** village scale only.
- **POT-001:** copied into the check project but not shown.

ENE-PERSON-001 r001 (PR #275) and PERSON-VAR-001 r001 (PR #57) are unmerged. They were read from their origin branches `art/ene-person-001-r001` (commit 802aeedc) and `art/person-var-001-r001` (commit 6d956b12) without changing them.

## Sources

- Brief: `art/briefs/eneolithic-batch1/ENE-ADORN-001.md` and the batch README.
- Research: `content/research/eneolithic/README.md` §3.12.
- ENE-S1 = Neustupný (ed.) et al. 2008, *Archeologie pravěkých Čech 4. Eneolit*, pp. 24, 109, 109–110 and 110. The book itself was not opened in this session; all locators come from the research file and the brief.
