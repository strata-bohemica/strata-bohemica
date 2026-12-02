# ENE-POTTERY-001 r001 — provenance

All 21 GLBs were generated procedurally by `source/gen_set.py` (Blender 5.2.3 bpy), written for this job. No mesh, texture or pixel from any third-party source is in the return. The 512² atlas `enepot_atlas` (`source/textures/enepot_atlas.png`) is procedural: a seeded value-noise clay mottle, straw-wipe streaks, a smooth-neck band and dark-ware tiles. Pre-existing project assets were used only as scene fixtures (hashes below).

Evidence status: **E** = evidence (source and locator given), **R** = reconstruction (design value or choice), **F** = fixture or game convention.

## Sources

| ID | Locator | Used for | Status |
|---|---|---|---|
| ENE-S1 | Neustupný (ed.) et al. 2008, *Archeologie pravěkých Čech 4. Eneolit*, ARÚ Praha. Printed p. 105 | Řivnáč vessel classes: raised-handle and Bernburg cups (groove/rib band), jugs with broad strap or ansa lunata/cornuta handles, cylindrical mortars, wide cylindrical pans, bowls with funnel or inturned rims, two-handled and handleless amphorae, storage vessels with smooth neck and straw-wiped/“honeycombed” body; sparse decoration (cordons incl. vertical bundles on bowl/amphora shoulders, tongue lugs) | E (forms, decoration types) |
| ENE-S1 | p. 106 | clay spoons and short-handled ladles | E (type) |
| ENE-S1 | pp. 95–96 | Globular Amphora vessels as “representative” imports on Řivnáč sites → optional `amphora_gac_import` | E (presence); form and incision R |
| ENE-S1 | p. 22 | which Eneolithic vessels were used for cooking is unclear → no cooking-specific form claimed | E (uncertainty) |
| research | `content/research/eneolithic/README.md` §3.11 | job summary of the above | — |
| EN07 | Commons “Depot of Eneolithic jugs, 2900-2700 BC, City of Prague Museum, 175516.jpg”, rev. 1201309318, Zde, CC BY-SA 4.0 | comparator for the jug group | viewed only |
| EN08 | Commons “Pottery jug, 2900-2700 BC, City of Prague Museum, 175523.jpg”, rev. 1108674325, Zde, CC BY-SA 4.0 | horned-handle form (strap + crescent crest) | viewed only; R proportions |
| EN09 | Commons “Pottery jug, … A0074949-003, 175582.jpg”, rev. 1108675562, Zde, CC BY-SA 4.0; description gives height 190 mm | horned-handle form; the 190 mm figure lies between the two jug sizes | viewed only; E (Commons caption, not a catalogue check) |
| EN10 | Commons “Řivnáč culture pottery, Museum of Kladno, 176035.jpg”, rev. 1124737963, Zde, CC BY-SA 4.0 | straw-wiped storage body | viewed only |
| EN11 | Commons “Řivnáč culture pottery, Museum of Kladno, 176038.jpg”, rev. 946813976, Zde, CC BY-SA 4.0 | bowl comparator | viewed only |

No pixels from EN07–EN11 were copied, traced, sampled or used in the atlas. No profile was measured off any image.

## Parts and status

| Part | Status | Note |
|---|---|---|
| Vessel classes and decoration types | E | ENE-S1 p. 105/106 |
| Every dimension (heights, diameters, handle top), wall thickness, colours, which vessel serves which use | R | brief design values; wall thickness by vessel class |
| Horned handle geometry: strap rim→belly + crest plate with two tangentially spreading horns, 16° tilt | R | after EN08/EN09 |
| Bernburg cup with 4 ribs; cordon bundles of 3; tongue lug on +X; four storage lugs | R (counts/placement) | types E |
| Straw-wiped roughness as geometry jitter + atlas streaks (no normal map) | E feature / R rendering | brief rule |
| GAC import amphora incised shoulder band and lugs | R | learning prop labelled “import, learning prop” |
| Broken states (2–4 large pieces) and 12-sherd scatter/pile | R | |
| Anchors grip_secondary, carry_grip, break_top | F | adapter conventions; carry_grip copies POT-001's 0.23 m convention |
| Hand-hold and head-carry poses in previews | F/R | fixture clips sampled unchanged; not evidence of carrying practice |
| Preview label | F | “Řivnáč pottery set — forms after ENE-S1; sizes reconstructed” |

## Fixtures (read-only copies; never modified or re-exported)

| Copy | SHA-256 | Origin |
|---|---|---|
| `pot_r001.glb` | 9ea20160b718577e8091c6e91134b32bbd9c6e2379285f50371b756fe35120a0 | art/handoffs/bronze-bohemia-opus-v2/fixtures/POT-001/model.glb |
| `house_r001.glb` | 14be154b4c679230e9f8c997b8a249d04aad6646846425f4a08a44e795ccc88a | art/handoffs/bronze-bohemia-opus-v2/fixtures/HOUSE-001/model.glb (stand-in for unmerged ENE-HOUSE-001) |
| `person_r002.glb` | f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706 | art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb |
| `ene_person_a.glb` | 7137c3bf241c49600d42a28aaf49ba57137bd1decb2d0ff001cf0063103f199e | origin/art/ene-person-001-r001 @ 802aeedcbc60e306c6a75b08ae270e42463b0660, art/returns/eneolithic-batch1/ENE-PERSON-001/r001/models/person_ene_a.glb (unmerged, PR #275) |

The hashes of the brief, README, contract, template, research and reference images are in `checks/input_hashes.json`. Every copy is recorded as `identical_to_origin: true`.

## Authorship and licence

- **Own work:** generator, atlas, GLBs, check scripts and previews were written in this session by a GitHub Copilot CLI agent (dispatched as a Claude Opus 5.5 session; the model identity cannot be verified from inside the session).
- **Licence:** unselected original project work; manager/owner decision.
- **Incorporated third-party resources:** none.
