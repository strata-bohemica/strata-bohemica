# SLAV-WOODLAND-001 r001 — provenance

**Job.** Open-canopy woodland variants for the Early Slavic chapter (Prague-type hamlet, around AD 600): pine, birch, aspen, hazel scrub, fir log stack, cut oak stump (brief `art/briefs/slavic-batch1/SLAV-WOODLAND-001.md`, batch README). Contract: `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`, kit spec 2.0.

**Status.** `provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null` (no measured source for any tree, scrub or stack dimension). No historical approval is implied.

**Label (exact brief text).** “Early medieval woodland — after charcoal studies from Roztoky and Bohemia; forms are reconstruction” — stored in `asset.json` `label_text`; every model has a `label_anchor`.

## Evidence used (E), with locators

Source IDs are those of `content/research/slavic/settlement-subsistence.md` §1.1 and §3.8. I read the research note; I did not re-open the primary sources, so the locators below are the note's.

| Claim used | Source / locator | Label | Where it shows |
|---|---|---|---|
| Early Middle Ages (1400–800 BP): light-demanding pine increases (larger clearings); birch, hazel and aspen increase; growing human pressure; elm retreats at the lowest altitudes | SLAV-S7 p. 318 | E | Kit content: two pines, three birches, an aspen clump, hazel in scrub and patch understorey; no elm |
| Birch-rich sites mainly Roman/Migration period; birch stands may reflect succession on abandoned farmland and pasture | SLAV-S7 p. 318 | E (authors' interpretation) | `scrub_birch_hazel` as an old-field succession patch |
| Central Bohemia: oak dominant; pine 10–30 % on sandy substrates near rivers; on loess hornbeam, maple and beech occur with oak | SLAV-S7 p. 320 | E | `woodland_open_patch`: 4 oaks + 1 hornbeam + 1 pine |
| Roztoky: open-canopy woodland, significant human influence, no early-medieval fire events | SLAV-S6 (abstract) | E (abstract) / R (interpretation) | Spaced trees with light gaps; no fire scars, no burnt stumps |
| Potential natural vegetation: oak-hornbeam and lime-oak on plateaus; elm-oak and alder by water | SLAV-S3 p. 344; SLAV-S11 p. 558 | E (modern reconstruction) | Oak-hornbeam pairing in the patch (lime and maple are not modelled: R simplification) |
| Oven fuel mostly oak; building timber preliminarily fir, rare locally | SLAV-S1 pp. 420, 424 | E (preliminary) | `oak_stump_cut` (fuel cutting), `fir_log_stack` (transported building timber) |

**Comparator image.** SA20 `content/research/slavic/references/SA20-oak-hornbeam-woodland.jpg` (“PR Žernov (07).JPG”, Vojtech.dostal, CC BY-SA 3.0, Wikimedia Commons; see `CREDITS-A.md`). It was viewed for the general look of an oak-hornbeam stand only (modern managed forest). No pixels were copied; the atlas is painted procedurally.

## Reconstruction (R) and fiction (F)

- **R — all forms and sizes:** tree heights (pine 8 / 18 m, birch 2 / 7 / 15 m, aspen clump 8.0 / 6.7 / 5.6 m: brief targets, met exactly by uniform scaling), crown shapes, branch counts, bark colours (orange upper Scots-pine bark, white birch bark, grey-green aspen bark), autumn colours, the scrub mix and density, the patch composition (4 oaks, 1 hornbeam, 1 pine, 1 young birch, 2 birch saplings, 3 hazels), the acorn litter and acorn count, grass tufts, the log count/length (8 × 4 m: brief), log diameter (0.31–0.34 m), the 4-3-1 stack on bearers with retaining stakes, the split halves and wooden wedges, the stump's axe-cut faces, chips and billets.
- **F — placement:** where each plant stands inside the scrub and patch, where the pannage spots and pick/cut spots are, and the demo layout (house, patch, scrub, pine pair, log stack) in the previews.
- **Not shown (brief boundaries):** no spruce, no beech-dominated forest, no fir trees (fir only as transported logs), no coppice stools (the hornbeam is a single-stemmed standard), no metal (no axe, no iron wedges or clamps), no fire events.
- The open-patch oak is a simple stand-in because WOODLAND-001 (PR #86) is not merged in this clone.

## Original work and adapted project inputs

- All geometry, the atlas and all scripts were made for this job by the modelling agent, except the following adapted **same-project** sources from LT-WOODLAND-001 r001 (branch `art/lt-woodland-001-r001`, PR #196, unmerged; original project work, same unselected licence):
  - `source/geom.py` (mesh builder; extended with `poly_prism` and `chip`);
  - `source/inspect_glb.py`, `source/verify_reimport.py`, `source/reexport_from_blend.py`, `source/godot/check.gd` (measuring and re-export scripts, unchanged apart from names);
  - the painting helpers and the layout/structure of `paint_atlas.py`, `gen_woodland.py`, `run_godot.sh`, `shot.gd`, `compose_previews.py` and `make_asset_json.py`, rewritten for this kit.
- No third-party media are incorporated (`incorporated_resources = []`).
- Own-work licence: **unselected** (manager/owner decision).

## Fixtures (read-only, preview only, never re-exported)

Hashes are recorded in `checks/input_hashes.json` and `asset.json` `fixture_hashes`.

| Fixture | Path / origin | Use |
|---|---|---|
| PERSON r002 | `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` | 1.70 m scale figure (brief demo person) |
| SLAV-PERSON-001 r001 `person_slav_a/b.glb` | branch `art/slav-person-001-r001` (PR #198), same rig and 1.70 m height as r002 | Early Slavic people at the anchors |
| SLAV-HOUSE-001 r001 `house_312x298.glb` | branch `art/slav-house-001-r001` (unmerged) | house in the woodland-edge demo |
| LT-WOODLAND-001 r001 `hornbeam_mature.glb` | branch `art/lt-woodland-001-r001` (PR #196, unmerged) | La Tène hornbeam beside the species line-up (change of mix) |

The fixture copies sit in the scratch directory only; nothing from them is in `models/`.

## Museum use (SB-142)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24, SB-097, that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated. Material listed above as taken from other studio branches is the project's own work from the same project, not a third-party resource.
