# SLAV-PERSON-001 r001 — provenance

## Status

SLAV-PERSON-001 r001 dresses the exact PERSON r002 rig as a villager of the culture with Prague-type pottery (Early Slavic, scene label "around AD 600"). It is a draft for manager review, not a frozen asset:

- `historical_status = provisional_reconstruction`;
- `scale_basis = project_fit`;
- `physical_dimensions_m` are null.

**No Early Slavic textile, garment, footwear or dress evidence from Bohemia was inspected.** Every garment, its cut, length, fibre, colour, the turnshoes, hair, head-cloth, beard and skin are reconstruction (R). No reference image in the research registry shows Early Slavic clothing. The figures depict no documented person (F). Technical completion is not historical approval.

Preview label used on every render: "Early Slavic villager, around AD 600 — clothing is a reconstruction; no garments survive."

## Author, tools and licence

- **Author:** GitHub Copilot, an autonomous AI modelling agent dispatched as the requested Opus 5.5 modeller for the Bronze Bohemia project. The model identity is as stated by the dispatching harness; it cannot be verified from inside the session.
- **Original work:**
  - `source/gen_slav_person.py` (garment meshes, head-cloth, braid, beard, knife sheath, palettes, attachment nodes);
  - `source/carry_headtop_check.py`, and the adaptations of the check and preview scripts listed in `source/README.md`.
- **Reused project work:**
  - the rig, weights solver, clips and `carry_anchor` come from the unchanged PERSON r002 generator (`source/gen_person_r002.py`, byte-identical copy);
  - r002 check scripts `glb_eval.py` and `verify_reimport.py` (unchanged), `inspect_glb.py` (extended);
  - the check/preview pipeline and the garment-fit tables for the knee-length skirt, the ankle-length dress (`DRESS`), trousers and leg bindings come from LT-PERSON-001 r001 (`origin/art/lt-person-001-r001` @ 6ba3a73034a2d983d4b0f592e45976e7ce02bbf2, an unmerged PR branch by the same project; read via `git archive` into a scratch folder outside the repository). All fits were re-measured here.
- **Tools:**
  - Blender 5.2.3 LTS with Khronos glTF Blender I/O;
  - Godot 4.5.1.stable.official (headless import checks; windowed GPU captures with `gl_compatibility` / `opengl3`, adapter "Apple M1 Pro");
  - Python 3.9.6 with NumPy and Pillow;
  - FFmpeg.
- **Licence:** not selected. No project-wide licence exists and none is granted here. The project owner decides.
- **Third-party assets:** none incorporated. No reference pixels were used in textures; the palettes are flat colour cells.

## Inputs (read-only)

| File | SHA-256 | Use |
|---|---|---|
| `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` | f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706 | Parity baseline (rig, skin, clips, anchor); 1.70 m fixture in previews |
| `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/source/gen_person.py` | 61b95fd808f6ed48f1beab43299ac00b6d71985a3bb9bf1496cabef5a1d32928 | Copied unchanged to `source/gen_person_r002.py` and executed without its `main()` call |
| `art/handoffs/bronze-bohemia-opus-v2/fixtures/POT-001/model.glb` | 9ea20160b718577e8091c6e91134b32bbd9c6e2379285f50371b756fe35120a0 | carry_walk contact measurement and previews; not in any model |
| `art/handoffs/bronze-bohemia-opus-v2/fixtures/HOUSE-001/model.glb` | 14be154b4c679230e9f8c997b8a249d04aad6646846425f4a08a44e795ccc88a | Village-angle views **for scale only**. It is a Bronze Age house, not an Early Slavic sunken house; the batch-1 sunken house is not merged |
| LT-PERSON-001 r001 `models/person_lt_a.glb`, `person_lt_b.glb` (branch above) | 800e750fcbae2e3269026d44f3fee6f8a80898f82a8371b7c749030a08270281, 6faf5505838cf6bbfc6732d5798b6cde7be580dd4ecd4eb550f497aee3dcee48 | Ortho-16 side-by-side comparison only (`previews/godot_compare_ortho16*.png`) |

Not available in this clone and therefore not used: EBA-PERSON-001, NEO-PERSON-001 (comparison), the batch-1 Early Slavic sunken house (staging), SLAV-POTTERY-001 `pot_vase_m` (second carry test).

## Evidence used (E), with exact locators

All E statements are taken from the research note `content/research/slavic/people-crafts.md` (§3, §4.1, §4.2, §4.4, §4.5) and its source register; the modeller did not re-read the primary PDFs.

| Source | Locator | What it supports here |
|---|---|---|
| SLAV-B1 — Profantová 2013, *Památky archeologické* 104 | p. 149 | Metal dress items are very rare "apparently not because members of the KKPT wore an extremely plain and undecorated dress, but rather because of their burial rite" (cremation). Hence: no garment survives; the base mesh carries no metal. Ornaments are female-linked in the sources (pp. 149, 179) and are a separate job (SLAV-ADORN-001); only attachment nodes are provided. |
| SLAV-B4 — Kuna et al. 2013, *Památky archeologické* 104 | p. 88 (Tab. 11 legend) | Flax and hemp among the Roztoky plant taxa → linen and hemp tones as the main palette. |
| SLAV-B4 | pp. 104, 106 | Sheep/goat 2.8 % of identified farm-animal remains; sheep mainly for milk and wool → only "a little" undyed wool (grey-brown trousers on a, grey-brown shirt on c, grey-brown dress on d). |
| SLAV-B6 — Jelínková 1980, *Archeologické rozhledy* 32 (Moravian comparator) | p. 429 | "Spindle whorls are common in settlement finds with Prague-type pottery" → spinning at home; textiles of local fibre (no weave or cut evidence). |
| SLAV-B7 — Farkaš et al. 2021 (Slovak comparator) | p. 394 | An iron knife with convex blade (preserved 8.2 cm) from the Senica sunken house → one knife per adult, worn at the belt; the sheath length (13 cm) stays small. Knives among cremation-grave goods: images SB04, SB08 — museum captions only (L). |

Reference images viewed: SB04 (Praha-Bohnice cremation grave goods, caption "6th century") and SB08 (Liebersee grave 4510) — comparators for knife size only. They show museum stands and labels, which were not modelled. No image shows clothing.

## Reconstruction (R)

| Part | Choice | Basis |
|---|---|---|
| a "shirt and leg-wraps" | Knee-length (hem 0.545 m) long-sleeved shirt-tunic, belted with a narrow (3 cm) leather belt; plain cloth trousers; bands wrapped below the knee; leather turnshoes; a knife in a leather sheath at the left hip with a wood/antler-tone handle (blade not visible) | Research §4.1 "R — garments" (long-sleeved tunic-like shirts, wrapped legs, leather turnshoes, a belt carrying a knife are design choices) |
| b "long shirt-dress" | Ankle-length (hem 0.125 m) long-sleeved shirt-dress, belted with a woven band; a head-cloth wrapped over the crown, covering the upper ears and tied at the nape with two short ends; a long braid down the back; bare legs with an ankle band; turnshoes | Research §4.1 ("simple head-cloths for some women"), brief |
| Hair | a/c: short cropped (r002 hair shell); b/d: long hair in one braid under the head-cloth | Brief (two styles), no appearance study inspected |
| Beard | Palette variant on one shell: a full beard (hair colour), c short stubble (60 % skin + 40 % hair) | Brief (beard via palette allowed) |
| Colours | a: off-white linen shirt, grey-brown wool trousers, light-brown hemp bands, no dyed accent. b: flax-grey linen dress, off-white head-cloth, accent = woven belt in faded weld yellow. c: grey-brown wool shirt, flax-grey trousers, dark wool bands, no dyed accent. d: grey-brown wool dress, accent = head-cloth in faded red-brown, greying braid. No embroidery, patterns, stripes, checks or bright colours | Brief colour rule; no dye evidence inspected |
| Skin | r002 skin tone unchanged | No pigmentation study inspected |
| Metal | None in the base mesh (no brooch, buckle, ornament, weapon) | Brief |
| Attachment nodes | 10 empties at game-fit positions | Brief table; ornaments come from SLAV-ADORN-001 |

Not modelled (brief exclusions): fixed metal, brooches, metal buckles, weapons, helmets, fur trim, bast shoes, 19th-century peasant dress, embroidery or *vyshyvanka* motifs, Viking-age or Avar items, La Tène or Roman items.

## Fiction (F)

Which villager wears which silhouette, sex and role of a figure, and the individuals shown in the previews.

## Generator determinism

`source/build_all.sh` ran the generator twice; all five GLBs were byte-identical between runs (`checks/generator_determinism.txt`).

## Museum use (SB-142)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24, SB-097, that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated. Material listed above as taken from other studio branches is the project's own work from the same project, not a third-party resource.
