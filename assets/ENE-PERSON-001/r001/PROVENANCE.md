# ENE-PERSON-001 r001 — provenance

## Status

ENE-PERSON-001 r001 dresses the exact PERSON r002 rig as an Eneolithic villager of the Řivnáč culture (c. 2900 BCE). It is a draft for manager review, not a frozen asset:

- `historical_status = provisional_reconstruction`;
- `scale_basis = project_fit`;
- `physical_dimensions_m` are null.

The figure depicts no documented person, garment, hairstyle or textile. It does not claim a specific Řivnáč costume, a sex-specific cut, a fibre or a social rank. Technical completion is not historical approval.

Preview label used on the renders: "Eneolithic (Řivnáč) villager — garment is a reconstruction".

## Author, tools and licence

- **Author:** GitHub Copilot, an autonomous AI modelling agent, for the Bronze Bohemia project. The dispatching harness states the model as Claude Opus 5.5; this cannot be verified from inside the session.
- **Original work:**
  - `source/gen_ene_person.py`: tunic, belt, antler hook, pouch, hair tail, ankle ties, the `hair_short` morph target, palettes and attachment nodes;
  - `source/rest_pose_forearms.py`;
  - the ENE adaptations of the check and preview scripts listed in `source/README.md`.
- **Reused project work:**
  - The rig, weights solver, clips and `carry_anchor` come from the unchanged PERSON r002 generator. `source/gen_person_r002.py` is a byte-identical copy.
  - The r002 check scripts `glb_eval.py`, `inspect_glb.py` and `verify_reimport.py`.
  - The generator structure and the check and preview pipeline of HAL-PERSON-001 r001, from branch `art/hal-person-001-r001`, commit c3effde8. That pipeline was itself adapted from LT-PERSON-001 r001 and PERSON r002. The ENE versions change the node list, the palette cells, the garment pairs (pouch, hook, hair tail), the ENE/NEO/EBA lineups and captions, the hook ortho-16 shots and the metadata.
- **Tools:**
  - Blender 5.2.3 LTS with Khronos glTF Blender I/O v5.2.41;
  - Godot 4.5.1.stable.official: headless import checks, and windowed GPU captures with `gl_compatibility` / `opengl3` on adapter "Apple M1 Pro";
  - Python 3.9.6 with NumPy and Pillow;
  - FFmpeg.
- **Licence:** not selected. No project-wide licence exists and none is granted here. The project owner decides.

## Inputs (read-only)

| File | SHA-256 | Use |
|---|---|---|
| `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` | f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706 | Parity baseline (rig, skin, clips, anchor); 1.70 m fixture in previews; rest-pose comparison |
| `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/source/gen_person.py` | 61b95fd808f6ed48f1beab43299ac00b6d71985a3bb9bf1496cabef5a1d32928 | Copied unchanged to `source/gen_person_r002.py` and executed without its `main()` call |
| `art/handoffs/bronze-bohemia-opus-v2/fixtures/POT-001/model.glb` | 9ea20160b718577e8091c6e91134b32bbd9c6e2379285f50371b756fe35120a0 | carry_walk contact measurement and previews; not in any model |
| `art/handoffs/bronze-bohemia-opus-v2/fixtures/HOUSE-001/model.glb` | 14be154b4c679230e9f8c997b8a249d04aad6646846425f4a08a44e795ccc88a | Village-angle scale previews only (ENE-HOUSE-001 is not merged); not in any model |
| `art/handoffs/bronze-bohemia-opus-v2/templates/person-asset.json` | 9d314217987e9ff7ac43b6a051f376d889d57d293f562efe1f40050bd5bc12b9 | Metadata template (spec 1.0) |
| `art/briefs/eneolithic-batch1/ENE-PERSON-001.md` | 85796cb8e53a2da9b008719ace6afe569e7c9b7ff4b0154556fc579ff64884f9 | Brief |
| `art/briefs/eneolithic-batch1/README.md` | f72417d2d46535b1e4a8cd8f0678bf4e238ad110dcd909741342d25859db5ba0 | Shared batch rules |
| `content/research/eneolithic/README.md` (§1.1 source register, §3.12 and the anchor-site table) | 598368527c0ae16dd60ff69fe30b488cc0680e6097171730b6f1eefb30095a64 | Evidence limits |
| `content/research/eneolithic/references/EN13-cham-pottery-antler-tools.jpg` (Zde, CC BY-SA 4.0) | ed7cdb7a9ac4f0196e6877674e43e4b39d1f09994db8ddff410b6a3d8f8c4d12 | Viewed only. A Cham-culture museum case with pottery, antler hafts, whorls and weights, plus a fleece used as display. It shows museum reconstructions of fur and hafting and is **not dress evidence**. No pixels were used |

All repository inputs are from commit `518779f`. The ENE brief, the research note and the return folder are in the working tree of that clone.

Unmerged sibling returns were read read-only from their origin branches, only for the lineup and the ortho-16 comparison:

| File | Branch / commit | SHA-256 |
|---|---|---|
| NEO-PERSON-001 r001 `model.glb` | `art/neo-person-001-r001` @ fb789d6097abb1687c7547999468025cc00a28d4 | 211f4c20c280268a47802ea84b151d1dae29e6037665482d5fcbf8bb12299bfc |
| EBA-PERSON-001 r001 `model.glb` | `art/eba-person-001-r001` @ fded89f68570af851186d52b6db63bcfa4115337 | 3de91e955e52ef3b834c901987fcb6b0bf7e41289e7b9151d09ef9eeeca4b4f4 |
| HAL-PERSON-001 r001 `source/` | `art/hal-person-001-r001` @ c3effde8e5116d42f207ec4c5b0e732a257901d2 | Tooling adapted; see above |

## Incorporated resources

None. No third-party mesh, texture, scan, photograph or motion data was used.

- The three palettes are flat colour cells written by the generator.
- POT-001, HOUSE-001, PERSON r002, NEO-PERSON-001 and EBA-PERSON-001 appear only in previews and measurements.
- The placeholder ornaments in `previews/ornaments_placeholder_*.png` are Godot primitive meshes created in the preview scene. They are not ENE-ADORN-001 and are not exported.

## Evidence classification

### E — bounded source observations

ENE-S1 is Neustupný, E. (ed.) – Dobeš, M. – Turek, J. – Zápotocký, M. 2008, *Archeologie pravěkých Čech 4. Eneolit*, Archeologický ústav AV ČR, Praha (ISBN 978-80-86124-77-3; open PDF at arup.cas.cz).

- The source is **cited only**; no text or images were copied.
- Page numbers are printed page numbers (printed page = PDF page − 1), as in the research note.

| Observation | Locator | How it is used here — and the limit |
|---|---|---|
| Wool was "apparently much used", inferred from the many spindle whorls | ENE-S1 p. 19 | This is the **author's inference**, not a find of wool. **No fibre is claimed**: the tunic is shown only as flat undyed colours, and neither wool nor linen is stated anywhere in this return |
| Neck ornaments dominate (perforated teeth, shells, bone discs). Bracelets are not part of adult dress in this culture | ENE-S1 p. 24 | The neck is left clear and `neck_ornament` is placed on the neck axis. The wrist nodes are documented as children's only. No ornament is in the base mesh |
| Spindle whorls, spools and loom weights are frequent | ENE-S1 p. 106 | Textile production is evidenced, so cloth tunics are plausible. Cut, fibre and colour remain R |
| Antler belt hooks: flat bars of type Ig with a back hook, found at Řivnáč and Bylany–Okrouhlík. Bone discs. Workshops for bone tools, or for sewing garments from textiles or hides | ENE-S1 p. 109 | The antler belt hook is modelled as a **category** (a flat bone-white bar with a small back hook at the front of the belt); its size, exact shape and placement are R. The leather belt is implied by the hook. Hide shoes, leggings and pouch are R choices consistent with hide working. `chest_fastener` exists for a bone disc |
| Small clay ring bracelets, probably for children (the author's reading) | ENE-S1 pp. 109–110 | `wrist_ornament.L/.R` exist for child bodies only. No bracelet is modelled |
| Metal practically absent | ENE-S1 p. 110 | No metal anywhere in the mesh or in the placeholders (bone, clay, stone and hide stand-ins only) |

**Reference image.** EN13 (Cham culture case, Museum of Western Bohemia) shows museum reconstructions of fur and hafting. It is not evidence of dress and was not used to shape any garment. No reference image in the register shows Eneolithic clothing.

### R — reconstruction and design choices (all editable in `source/gen_ene_person.py`)

No Řivnáč garment survives and no pigmentation study was inspected. Everything below is R.

- **Tunic.** A plain belted tunic, knee-length (hem 0.495 m at rest), with short sleeves covering the top of the upper arm. It has a hem lining band and an edge-trim cell at the hem, neckline and sleeve ends. The trim matches the tunic colour except on palette c.
- **Belt and hook.** A leather belt at the waist. A flat antler hook (0.115 × 0.032 m, 8 mm thick) is bowed along the front of the belt, with a small downward back hook on its outer face.
- **Pouch.** A small hide pouch hangs on a short strap at the front-left hip.
- **Legs and shoes.**
  - Hide wrap shoes on the r002 shoe geometry, tied at the ankle by a separate band.
  - Bare lower legs in palettes a and c.
  - Hide leggings from knee to ankle in palette b only.
  - Bare forearms in all three palettes.
- **Hair.**
  - Default: long hair tied at the nape with a cord, hanging as a tail down the upper back.
  - Shorter loose hair: the `hair_short` morph target pulls the tail and tie into the skull, leaving the r002 hair cap.
  - Both styles leave the neck bare for `neck_ornament`.

**Palettes.** These are undyed earthy tones. Skin is the r002 value and the hook cell is bone-white in every palette.

| Model | Tunic | Accent | Belt | Lower legs | Hair |
|---|---|---|---|---|---|
| a | Grey-brown | None | Dark brown | Bare | Dark brown |
| b | Oatmeal | None | Dark brown | Hide leggings | Near-black |
| c | Dark brown | Muted red-brown edge trim (the one accent) | Tan | Bare | Mid-brown |

**Attachment-node positions** are game-fit placements on the neck axis, the forearm axis and the garment surfaces. `chest_fastener` is prepared for a later winter hide cape fastened with a bone disc; this return builds no winter variant.

**Skinning choices** for the tunic, hook, pouch and hair tail are animation-fit choices measured against crossings. They are not evidence of how cloth behaves.

### F — fiction

Individuals, ages, households and roles.

### Not used, by brief

- any metal;
- pins, fibulae, buttons and tailored trousers;
- bright colours;
- fur-trimmed "cave-man" clichés and horned headgear;
- LBK shell belts;
- Bronze Age DRESS-001 parts.

## Measured vs inferred

- **Measured on the exported GLBs (see CHECKS.md):** triangles, bounds, flags, skin, morph target, parity with r002, sole minima, carry contact and garment crossings.
- **Inferred (R):** everything about the historical appearance.
