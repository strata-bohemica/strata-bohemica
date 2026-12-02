# MED-LOOM-001 r001 — provenance

Key: **E** = evidence (cited), **R** = reconstruction (modeller's choice informed by evidence), **F** = fiction / game fit.
Source IDs and page locators are the ones given in the brief `art/briefs/medieval-batch2/MED-LOOM-001.md`. The modeller did not have the source texts; nothing below was taken from them directly.

## Evidence used

| Item | Class | Source / locator | How it is used |
|---|---|---|---|
| Iron loom-temple ends from the Semonice manor near Jaroměř, each c. 7 cm long, flat triangular toothed blade, open socket Ø 1.45–1.5 cm; oldest material evidence of the horizontal loom in the Czech lands, dated by a Wenceslas II groschen (1300–1305) to the beginning of the 14th c. | E | MED-B5 pp. 673–674, 679, 681 | `temple_iron_end_L/R`: length 0.070 m measured in the GLB, toothed blade, socket on a wooden temple bar across the cloth |
| Most likely a **two-treadle** horizontal loom | E | MED-B5 p. 677 | two treadles, two shafts on a pulley bar |
| Temples north of the Alps from the 12th–13th c.; no medieval depiction of a loom from the Czech lands | E | MED-B5 p. 675 | the frame form is therefore R, after a later foreign comparator |
| Countryside: a longer life of the older vertical loom is **assumed**; village women wove linen for the household; whether peasants used horizontal looms is unknown | E (of an assumption) | MED-B5 p. 681 (citing Březinová 2007), pp. 680–681 | default = vertical loom; the label says "assumed" |
| One weaving sword, no loom weights among 13th–15th c. tools | E | MED-B6 p. 165 (via review) | vertical loom has a weaving sword and **no loom weights** |
| Nuremberg house-book weaver, c. 1425: four-post horizontal loom, heddles on pulleys, two treadles, beater, shuttle | E (later, urban comparator) | MB06 | general layout of the horizontal loom only |

## Reconstruction / fiction

- **R** — vertical loom type: upright two-beam loom, upper and lower beams, heddle rod with two notches (natural shed and counter-shed), shed rod, sword, bobbin. Height 1.86 m and cloth width 0.70 m follow the brief's "c. 1.8 m" and "c. 0.7 m".
- **R** — horizontal loom: frame 1.64 × 1.84 × 1.85 m, warp beam, breast beam that is also the cloth beam (ratchet and pawl), pulley bar, hanging beater with reed, bench, boat shuttle with bobbin, cloth bolt. All dimensions are project-fit.
- **R/F** — the breast beam doubles as the cloth beam and the bench is a perched seat (top 0.695 m). Both are forced by the rigid skirt of the MED-PERSON fixture (the seated lap must fit under the warp line at 0.93 m). This is not an evidence claim.
- **F** — the weaver (a woman from MED-PERSON-001), her dress, technique and rhythm (3.0 s and 1.6 s loops), and the enter/exit motions.
- Atlas colours (oak, linen, wool, iron) are generic procedural noise (R/F), with no photographic textures.

## Inputs and hashes

| File | sha256 | Origin |
|---|---|---|
| `source/fixtures/person_med_b.glb` | `afa9d0b9190995fd9cd3e719ea914a87998468239c018b4b49851caa0f7c5366` | MED-PERSON-001 r001 `models/person_med_b.glb`, branch `origin/art/med-person-001-r001`, commit `5beb904c2a145c44c39bee2a62e7a7eb581e2d9d` (fetched read-only). Embedded unchanged in `models/person_weave.glb` (binary prefix, nodes, skins, materials and original clips are byte-identical; see `checks/return_checks.json` → `person_base_preserved`). |
| `source/fixtures/gen_person_r002.py` | `61b95fd808f6ed48f1beab43299ac00b6d71985a3bb9bf1496cabef5a1d32928` | PERSON-001 r002 generator, kept as a read-only reference for the rig and axis conventions; not executed by the build. |
| `source/loom_atlas.png` | `14bfd4d0b5a0885b056f4caa7ca834ad33a3b747bb07542a6d8d9b965f368cce` | Original. Written by `source/gen_props.py` (procedural). |

No third-party meshes, textures, fonts or scans are included. Godot's default font is used only in the preview renders and is not shipped. All other files are original work for this job. Licence: unselected (owner decision).

## Model hashes (r001 as delivered)

See `asset.json` → `models[].sha256`. Running `./build_all.sh` twice produced byte-identical GLBs (determinism check, 2026-11-08).
