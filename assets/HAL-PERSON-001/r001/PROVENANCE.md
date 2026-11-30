# HAL-PERSON-001 r001 — provenance

## Status

HAL-PERSON-001 r001 dresses the exact PERSON r002 rig as a Hallstatt-period (Bylany culture, c. 650 BCE) villager. It is a draft for manager review, not a frozen asset:

- `historical_status = provisional_reconstruction`;
- `scale_basis = project_fit`;
- `physical_dimensions_m` are null.

The figure depicts no documented person, garment, hairstyle or textile. It does not claim a specific Bylany costume, a sex-specific cut or a social rank. Technical completion is not historical approval.

Preview label used on the renders: "Hallstatt-period (Bylany culture) villager — garment is a reconstruction."

## Author, tools and licence

- **Author:** GitHub Copilot, an autonomous AI modelling agent (Claude Opus 5.5, as stated by the dispatching harness; this cannot be verified from inside the session), for the Bronze Bohemia project.
- **Original work:**
  - `source/gen_hal_person.py` (garment, cloak, knife and hair mesh, the `hair_short` morph target, palettes, attachment nodes);
  - the HAL adaptations of the check and preview scripts listed in `source/README.md`.
- **Reused project work:**
  - The rig, weights solver, clips and `carry_anchor` come from the unchanged PERSON r002 generator (`source/gen_person_r002.py`, a byte-identical copy).
  - The r002 check scripts `glb_eval.py`, `inspect_glb.py` and `verify_reimport.py`.
  - The check and preview pipeline of LT-PERSON-001 r001 (branch `art/lt-person-001-r001`, commit 6ba3a73): `parity_r002.py`, `variant_check.py`, `garment_check.py`, `godot_project.py`, `godot_check.gd`, `godot_shots.gd`, `compose_previews.py`, `make_metadata.py` and `build_all.sh`. These were adapted for HAL: node list, morph-target parity, sparse accessors, the cloakless variant, knife pairs, hair-style shots and captions.
- **Tools:**
  - Blender 5.2.3 LTS with Khronos glTF Blender I/O v5.2.41;
  - Godot 4.5.1.stable.official (headless import checks; windowed GPU captures with `gl_compatibility` / `opengl3`, adapter "Apple M1 Pro");
  - Python 3.9.6 with NumPy and Pillow;
  - FFmpeg.
- **Licence:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (original project work; the studio unselected note is superseded). Incorporated third-party resources: none.

## Inputs (read-only)

| File | SHA-256 | Use |
|---|---|---|
| `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` | f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706 | Parity baseline (rig, skin, clips, anchor); 1.70 m fixture in previews |
| `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/source/gen_person.py` | 61b95fd808f6ed48f1beab43299ac00b6d71985a3bb9bf1496cabef5a1d32928 | Copied unchanged to `source/gen_person_r002.py` and executed without its `main()` call |
| `art/handoffs/bronze-bohemia-opus-v2/fixtures/POT-001/model.glb` | 9ea20160b718577e8091c6e91134b32bbd9c6e2379285f50371b756fe35120a0 | carry_walk contact measurement and previews; not in any model |
| `art/handoffs/bronze-bohemia-opus-v2/fixtures/HOUSE-001/model.glb` | 14be154b4c679230e9f8c997b8a249d04aad6646846425f4a08a44e795ccc88a | Village-angle scale previews only; not in any model |
| `art/handoffs/bronze-bohemia-opus-v2/templates/person-asset.json` | 9d314217987e9ff7ac43b6a051f376d889d57d293f562efe1f40050bd5bc12b9 | Metadata template (spec 1.0) |
| `art/briefs/hallstatt-batch1/HAL-PERSON-001.md` | a6ea44bd6bca1b1a377384f6bfc08cff98240e0af8206358aa562f029b1efe20 | Brief |
| `art/briefs/hallstatt-batch1/README.md` | f18586d9a6f5c3c5a19bf81f5556fbf9e85e07481e230611b571578507569fa1 | Shared batch rules |
| `content/research/hallstatt/README.md` (§3.12 and the source table) | 449bf843c270a505b7f52227e74e88b1eebd5ad85536e5837721b0d617bdf2c1 | Evidence limits |
| `content/research/hallstatt/references/HA07-hallstatt-bronze-bracelets-nm-188224.jpg` (CC BY-SA 4.0, Zde) | 73139f6736aca63454d25f9270a8bbe90b77e69d323fe6a32f36eb2a447b9aba | Viewed; ornament only, no clothing; no pixels used |
| `content/research/hallstatt/references/HA08-hallstatt-bronze-ring-nm-188229.jpg` (CC BY-SA 4.0, Zde) | e1e524bde723baa03151ac2fbf5bdb1e257c63dc7bd9106b26137343c7aa8896 | Viewed; ornament only, no clothing; no pixels used |
| `content/research/hallstatt/references/HA12-spectacle-bronze-brooch.jpg` (CC0, Hunt Museum) | d3fc566093e05fe51e937f14c61a5fd1d22a4db701cb3ea61e4b7be6070f7b8e | Viewed; ornament only, no clothing; no pixels used |

All repository inputs are from commit `518779f`. The HAL brief, research and returns folder are in the working tree of that clone.

Unmerged sibling returns were read from their origin branches, read-only, for the ortho-16 comparison only:

| File | Branch / commit | SHA-256 |
|---|---|---|
| EBA-PERSON-001 r001 `model.glb` | `art/eba-person-001-r001` @ fded89f68570af851186d52b6db63bcfa4115337 | 3de91e955e52ef3b834c901987fcb6b0bf7e41289e7b9151d09ef9eeeca4b4f4 |
| LT-PERSON-001 r001 `model.glb` | `art/lt-person-001-r001` @ 6ba3a73034a2d983d4b0f592e45976e7ce02bbf2 | 800e750fcbae2e3269026d44f3fee6f8a80898f82a8371b7c749030a08270281 |

Before any edit, the unmodified r002 generator was run in a scratch copy. It reproduced the shipped r002 `model.glb` byte-for-byte (SHA-256 f2be7a0f…4706).

## Incorporated resources

None. No third-party mesh, texture, scan, photograph or motion data was used.

- The three palettes are flat colour cells written by the generator.
- The POT-001 and HOUSE-001 fixtures, PERSON r002, EBA-PERSON-001 and LT-PERSON-001 appear only in previews and measurements.
- The placeholder ornaments in `previews/ornaments_placeholder_*.png` are Godot primitive meshes created in the preview scene. They are not HAL-ADORN-001 and are not exported.

## Evidence classification

### E — bounded source observations

HAL-S1 is Venclová (ed.) et al. 2008, *Archeologie pravěkých Čech 6. Doba halštatská*. Page numbers are printed page numbers, as in the research README §3.12; the source is cited only.

| Observation | Locator | How it is used here |
|---|---|---|
| Flax and wool were the main yarn materials | HAL-S1 p. 37 | Undyed linen-white and oatmeal tunics; grey-brown wool tones. Shown only as flat palette colours; no weave is modelled |
| Weaving was an important women's activity (iconography). Shoes with an upturned toe are depicted only in LT A | HAL-S1 p. 39 | Upturned toes **not used**; the shoes have flat toes. No role or sex is assigned |
| A belt with an iron hook belonged to warrior gear. Short iron knives up to 25 cm are tools | HAL-S1 p. 52 | A plain leather belt (no hook in the mesh; the hook node is `belt_front`). An iron knife in a 0.21 m sheath |
| Fibulae are few but characteristic (spectacle Ha C; harp and saddle; boat; serpentine Ha D1); pins rare. Neck rings with eyelet and hook; open rod bracelets; anklets. Needle cases from the middle phase | HAL-S1 pp. 53–54 | Fibula nodes (`fibula_shoulder.R/.L`, `fibula_chest`), `neck_ring`, `wrist_ornament.L/.R`, `ankle_ornament.L/.R`, `belt_side.L` (needle case). No metal in the base mesh |
| Linen textiles are rare finds; plain (tabby) weave recorded (Rvenice; Bylany grave 41). A small iron knife accompanies animal bones in graves | HAL-S1 p. 60 | Plain undyed cloth colours; the knife as an everyday tool |
| Bracelets often in pairs | HAL-S1 p. 62 | Paired wrist nodes |

**Reference images.** HA07 (bronze bracelets), HA08 (bronze ring) and HA12 (spectacle brooch) show ornaments only; none shows clothing. They were viewed only to choose the placeholder primitives' bronze colour. No pixels were used.

### R — reconstruction and design choices (all editable in `source/gen_hal_person.py`)

No Bylany garment survives and no pigmentation study was inspected. Everything below is R.

- **Tunic.** Plain belted tunic of the r002 type, reaching below the knee (hem 0.43 m at rest), with short sleeves.
- **Short shoulder cloak (cape).** A separate closed shell, 12 mm thick, with a woven border band in the accent colour.
  - It covers the back, the left shoulder and the chest, and is open at the front.
  - It is gathered at the right shoulder, where `fibula_shoulder.R` sits. Over the right shoulder it narrows to a collar band beside the neck, so the raised right arm (carry_walk, work) stays clear.
  - It is skinned from the tunic beneath it (bilinear interpolation of the tunic weights), then relaxed off the tunic surface by a BVH pass (8 mm rest-pose gap).
- **Belt and knife.** A plain leather belt. An iron knife in a leather sheath sits at the front-right hip: sheath 0.21 m, hilt 0.08 m with an iron bolster and pommel. The knife's position and its carrying method are R.
- **Legs and shoes.** Wool leg wraps and flat hide shoes on the r002 shoe geometry.
- **Hair.**
  - Default: long hair gathered in a bun at the nape, with a tie.
  - Shorter style: the `hair_short` morph target pulls the bun and the long back hair in towards the skull.
  - Both styles leave the neck bare for `neck_ring`.

**Palettes.** These are undyed tones plus one muted red-brown accent per figure. No bright or saturated colour is used, and skin is the r002 value.

| Model | Tunic | Cloak | Accent | Hair |
|---|---|---|---|---|
| a, nocloak | Oatmeal (undyed) | Grey-brown wool | Red-brown cloak border | Dark brown |
| b | Linen-white (undyed) | Muted red-brown (the accent) | Grey-brown border | Fair brown |
| c | Grey-brown (undyed dark wool) | Oatmeal | Red-brown border | Near-black |

**Attachment-node positions** are game-fit placements on the garment surfaces. The `fibula_chest` node is the brief's "women's variant (R)" option; this return does not assign a sex to any model.

**Skinning choices** for the tunic, cloak and knife are animation-fit choices measured against crossings. They are not evidence of how cloth behaves.

### F — fiction

Individuals, ages, households and roles.

### Not used, by brief

- fixed metal ornaments in the base mesh (they come from HAL-ADORN-001);
- tailored trousers, buttons, upturned shoes, helmets and swords;
- bright saturated colours;
- horned or fur-trimmed clichés;
- LBA DRESS-001 or EBA parts.

## Measured vs inferred

- **Measured on the exported GLBs (see CHECKS.md):** triangles, bounds, flags, skin, morph target, parity with r002, sole minima, carry contact and garment crossings.
- **Inferred (R):** everything about the historical appearance.
