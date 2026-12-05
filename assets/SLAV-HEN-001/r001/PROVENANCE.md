# SLAV-HEN-001 r001 — provenance

Brief: `art/briefs/slavic-batch1/SLAV-HEN-001.md` (Early Slavic batch 1, proposal, not a frozen pack). Contract: `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`, kit spec 2.0. Research: `content/research/slavic/settlement-subsistence.md` §3.7 (table rows on Skramníky, Roztoky and the previous epoch; design line “a few hens at the houses”).

Label for the learning layer (from the brief): **“Hens — a few bones at Skramníky and Roztoky; appearance is reconstruction”**.

## Evidence (E), reconstruction (R), fiction (F)

| Item | Status | Source and locator |
|---|---|---|
| Domestic fowl present at a Prague-type settlement in the Kolín district: two fowl bones and one probable bird bone in house 9 at Skramníky; with one doubtful piece fowl are 20 % of a sample of only 30 fragments | **E** (very small sample) | SLAV-S2 (Baloun – Zemanová 2010, *ASČ* 14) pp. 347–348 |
| Roztoky: fowl about 1 % of the animal bones | **E**, second-hand | SLAV-S2 p. 348, citing Kuna – Profantová 2005, 230–231 |
| Previous epoch (Migration period): dog and fowl among the domestic animals | **E**, previous epoch | SLAV-S8 (Droberjar 2008) p. 179 |
| Breed, size (hen about 0.36 m, cock about 0.46 m, chick about 0.11 m to the top), body shape, single comb, plumage colours and the four variants, behaviour, gaits and every clip | **R** | Project-fit; heights follow the brief's R values |
| Roost pole on two forked sticks, wicker basket with a straw nest, their sizes and materials | **R** | No evidence read for hen roosts, nests or baskets at these sites; the brief marks them R |
| No hen house, no geese or ducks | brief boundary | brief “Historical boundary” |
| Flock size (four hens, one cock, three chicks), their placement at the door of a house, the roost at the gable, the people | **F** | Demo layout only (`source/make_layout.py`) |

Physical dimensions: `null` (no measured source). `scale_basis = project_fit`, `historical_status = provisional_reconstruction`. No historical approval is implied.

## Reference image (comparator only)

- **SA18** `content/research/slavic/references/SA18-czech-landrace-hen-chicks.jpg` — “Česká slepice zlatá kropenatá s kuřaty”, Martin Paclík, Wikimedia Commons, CC BY-SA 4.0 (see `CREDITS-A.md`). A modern landrace reconstituted in the 20th century. Viewed for size, posture, the single comb and the general brindled tone only. **No pixels were copied, traced or sampled**; the atlas is drawn procedurally by `source/make_atlas.py`.

## Original work

All meshes, the rig, the clips, the atlas and the scripts are original project work produced for this return by the generators in `source/`. No third-party models, textures, motion or code are incorporated (`incorporated_resources = []`). Original-project licence: **unselected** (manager/owner decision).

## Fixtures (read-only, not returned as output)

Used only for scale, contact and placement previews in the isolated Godot project; none of them is re-exported or included in the ZIP.

| Fixture | Source | SHA-256 |
|---|---|---|
| SLAV-PERSON-001 r001 `person_slav_a.glb` | `origin/art/slav-person-001-r001` @ 0ea85e5 (PR #198), `art/returns/slavic-batch2/SLAV-PERSON-001/r001/models/` | c525090a4be054f4bb0e039594d206d45faa631a1fcb0620a2530a616cbcf9ee |
| SLAV-HOUSE-001 r001 `house_312x298.glb` | `origin/art/slav-house-001-r001` @ a669c49, `art/returns/slavic-batch1/SLAV-HOUSE-001/r001/models/` | 82dd9b4464756ce61ca479f56f0aeca0dbd8bf8e057504b8c1e97a50a398136a |
| SLAV-HOUSE-001 r001 `house_312x298_roofoff.glb` | same branch | 21a225c3637a83fae0d2490a2357900ed72d2c2f42ee26d9c7c68f8e4726a8d7 |
| PERSON-001 r002 `model.glb` | `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/` | f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706 |

The fixture SHA-256 values of SLAV-HOUSE-001 match that return's own `asset.json`. Every input read (brief, README, contract, template, research note, SA18, CREDITS-A, ANIMAL-001 `asset.json`) is hashed in `checks/input_hashes.json`.

Conventions followed from the accepted ANIMAL-001 r001 return (read only): root on the floor between the feet, +Z = head, in-place clips, `root` bone non-deforming and never animated, `base_center` anchor, `doubleSided = false`, loop modes set in the Godot import file with the optimizer off.

## Museum use (SB-142)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24, SB-097, that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated. Material listed above as taken from other studio branches is the project's own work from the same project, not a third-party resource.
