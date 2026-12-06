# SLAV-PIG-001 r001 — provenance

**Brief.** `art/briefs/slavic-batch1/SLAV-PIG-001.md` and `README.md`. This is the Early Slavic batch-1 proposal, not a frozen pack.

**Contract.** `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`. Character-motion rules come from `art/briefs/economy-batch4/README.md` (`origin/docs/economy-batch4-briefs`).

**Research read.**

- `content/research/slavic/settlement-subsistence.md` §2.4, §3.7, §3.8;
- `content/research/slavic/people-crafts.md`, which is the SLAV-PERSON-001 basis;
- `content/research/epochs/README.md` (zone E: woodland edge, pannage);
- `content/research/economy/subsistence.md` (`origin/docs/economy-research`): acorn use as food or fodder;
- reference SA16 with `references/CREDITS-A.md`.

SHA-256 of every input is in `checks/input_hashes.json`.

## Evidence (E), reconstruction (R), fiction (F)

| Claim used | Source and locator | Label | Where it shows |
|---|---|---|---|
| Roztoky: focus on pig husbandry, most probably linked to a large community | SLAV-S4 p. 59 (abstract) | E / R (link) | Pigs are the chapter's main herd animal |
| Skramníky (Kolín district, 30 fragments): pig 46.67 % of identifiable bones; a pig bone with butchery cuts | SLAV-S2 pp. 347–348 | E (small sample) | Label text; no slaughter scene (learning-panel topic) |
| Roztoky: pig about half of the animal bones | SLAV-S2 p. 348 (second-hand) | E | Label text |
| Previous epoch: cattle-led herds | SLAV-S8 p. 179 | E | ANIMAL-001 cattle appear only as a labelled scale fixture |
| Woodland around Roztoky open-canopy, strongly human-influenced | SLAV-S6 abstract | E (abstract) / R (suitable for pannage) | Woodland-edge demo with VEG-001 oak_autumn and hazel fixtures |
| Acorns as food or fodder | economy research C19 pp. 286, 295 (authors' alternatives) | E for acorns / R for feeding pigs | `acorn_ground.glb`, `shake_branch` |
| Turopolje sow with piglets (modern unimproved breed) | SA16, Wikimedia Commons, IKAl, CC BY-SA 2.5 | Comparator only | Silhouette and the spotted-coat idea. No pixels copied: every texture is painted from code. |

**R (design values; no measured source).**

- **Sizes.** Shoulder heights are about 0.65 m (sow), 0.5 m (young, brief), 0.70 m (boar) and 0.23 m (piglet). Measured rest heights including crest and ears are in `asset.json`. `physical_dimensions_m` is null.
- **Appearance.** Coat colours and patterns (`coat_dark` with a darker saddle, `coat_spotted`, `coat_grey`, juvenile `coat_striped`), the long snout, half-lop ears, bristle crest, boar mane and short tusks.
- **Body details.** 12 teats, the lateral nursing posture and six suckling slots.
- **Gaits.** Walk at 0.65–0.75 m/s; piglet trot at 1.0 m/s.
- **Herding.** A hazel herding stick (1.55 m) and a 3.4 m acorn pole. Herding with a stick, tapping a pig's flank, calling pigs while knocking the staff, and knocking acorns down are all R activities.
- **Season.** Autumn pannage.
- **Herd size.** In the demos it is R/F.

**F.** The woodland-edge scene, its placement and the herder.

**Historical boundary kept.**

- No pigsty building, no pig rings or bells, no modern pink breeds, no slaughter scene.
- No visible metal: the herder's knife sheath belongs to the SLAV-PERSON-001 fixture mesh and is unchanged.
- Label for the game: “Pigs — the main meat animals at Roztoky and Skramníky; appearance is reconstruction”.

## Original work and adapted code

All models, textures and animations are original project work made for this job by procedural generators. The own-work licence is **unselected** (manager/owner decision). No third-party media are incorporated.

Adapted project code. These are project-internal sources, used read-only:

| Source | What was adapted |
|---|---|
| ANIMAL-001 r001 `source/gen_animals.py` (`art/returns/bronze-bohemia-v3/ANIMAL-001/r001`) | Rig naming, ring/loft helpers, two-bone leg IK, floor correction, playback-dip repair and the export settings. Rewritten into `pig_mesh.py`, `pig_rig.py` and `gen_pigs.py`. |
| SLAV-OVEN-001 r001 `source/gen_person_oven.py` (`origin/art/slav-oven-001-r001` @ 284228c, unmerged) and WORK-001 r001 `gen_grinding.py` | Structure of the person-clip generator: open the fixture `.blend`, exec the r002 solver, key clips, add hold empties and STEP visibility tracks. |
| PERSON r002 `gen_person.py` | Executed unchanged (via SLAV-PERSON-001's byte-identical copy `gen_person_r002.py`) for the pose solver. |

## Fixtures

All fixtures are read-only and none is re-exported as new output, except the SLAV-PERSON-001 character mesh. That mesh is embedded in `person_herd_pigs.glb` byte-identically, as the brief requires.

| Fixture | Path / commit | Use |
|---|---|---|
| SLAV-PERSON-001 r001 `person_slav_a` | `origin/art/slav-person-001-r001` @ 0ea85e5 (PR #198), `models/person_slav_a.glb`, `source/person_slav_a.blend`, `palette_a.png`, `gen_person_r002.py` | Character of `person_herd_pigs.glb` (mesh, skin, bind pose, palette, `carry_anchor`, ten attachment empties and idle keys byte-identical: `checks/glb_inspect.json` → parity). Also used as a 1.70 m figure in the line-up. |
| PERSON r002 | `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` | 1.70 m scale fixture in the village and instance demos (labelled) |
| ANIMAL-001 r001 cattle | `art/returns/bronze-bohemia-v3/ANIMAL-001/r001/models/cattle.glb` | Labelled scale fixture (brief demo 1) |
| VEG-001 r001 oak_autumn, hazel_leafed | `art/returns/bronze-bohemia-opus-v2/VEG-001/r001/models/` | Woodland-edge context in the demo (labelled) |

ANIMAL-002 (Bronze Age pig) is not merged in this clone, so the line-up has no ANIMAL-002 pig.

## Museum use (SB-142)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24, SB-097, that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated. Material listed above as taken from other studio branches is the project's own work from the same project, not a third-party resource.
