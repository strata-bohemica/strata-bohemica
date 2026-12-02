# MED-MILL-001 r001 — provenance

Job: `art/briefs/medieval-batch1/MED-MILL-001.md` (High medieval batch 1, “around 1320”), research `content/research/medieval/settlement-subsistence.md` §3.10.
Author: Opus 5.5 3D modeller agent (GitHub Copilot CLI, detached run, model claude-opus-5.5). All geometry, textures and clips are original procedural work made for this job, except the incorporated MED-PERSON-001 person listed below.

## Evidence classes (E = evidence, R = reconstruction, F = fiction)

| Element | Class | Source / locator |
|---|---|---|
| The mill as the first machine in the village environment; Bohemian mill archaeology very modest | E (author's statement) | MED-S2 (Klápště 2016, *Archeologické rozhledy* 68, doi 10.35686/ar.2016.6) p. 121 |
| Presumed simple water mill at Ve spáleném (wide first dam, side channels, 10 × 21 m stone-walled platform, hollow below); not proven by excavation | E | MED-S2 pp. 119, 124–125, 129 |
| Vertical **undershot** wheel in the side channel (author's hypothesis; pond 1 m deep, channel slope 8–10°) | R (by the source author) | MED-S2 p. 129 (citing Lohrmann 1996) |
| Pond scale (first reservoir about 33 × 42 m, 1 m deep) → kit pond about 20 × 30 m | E estimate → R | MED-S2 p. 129 |
| Timber-framed mill house, thatched roof, undershot wheel in a plank-lined leat | comparator image (English, c. 1325–1335) | MA13, Luttrell Psalter f. 181, BL Add MS 42130 (`content/research/medieval/references/CREDITS-A.md`, CC0). Used for form only; no pixels copied |
| House 7 × 6 m, 50° thatch, board and daub walls, stone footing on the water side, door to the yard, loading door | R | brief “Design (R)” |
| Wheel Ø 3.2 m × 0.8 m, 16 flat paddles, octagonal oak shaft, iron gudgeons only | R | brief |
| Interior: one pair of Ø 1.1 m millstones on a timber platform, hopper and shoe, meal trough, pit wheel and lantern (simplified), sacks, scale beam with a stone counterweight (no metal weights), iron spindle and rynd only | R | brief |
| Weir 0.6 m (timber and stone), leat 1.2 m (plank-lined near the wheel), sluice gate on a lever, tailrace back to the brook | R | brief |
| Water levels, 4 s revolution, gear ratio 4 : 1, sluice timing | R (game fit) | this job |
| Miller and villagers, their actions | F | this job |
| Leads not read | — | MED-L1 (Galusová 2015, Maříková 2005, Nekuda 2006) |

Label (verbatim from the brief, shown in the village previews at `label_anchor`): “Water mill — a presumed mill is known from a deserted village near Kouřim; the building and wheel are reconstruction”.

Historical boundary kept: no overshot wheel, windmill, multi-storey or stone mill house, tiled roof, sack hoist or iron gears.

## Inputs and fixtures

| Input | Use | Locator | sha256 |
|---|---|---|---|
| MED-PERSON-001 r001 `person_med_a.blend`, `palette_a.png`, `gen_person_r002.py` | incorporated: base of `person_mill.glb` (copies in `source/fixtures/MED-PERSON-001/`) | branch `origin/art/med-person-001-r001` @ `5beb904c2a145c44c39bee2a62e7a7eb581e2d9d`, `art/returns/medieval-batch2/MED-PERSON-001/r001/` | blend `fab6ad68…dc916`, palette `3c4e8015…a71ee`, script `61b95fd8…2d928` |
| MED-PERSON-001 r001 `models/person_med_a.glb` | parity reference only | same branch | `656bfb05…ce4072` |
| PERSON-001 r002 `model.glb` | 1.70 m scale figure in previews (read-only) | `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` | `f2be7a0f…e84706` |
| MED-WAGON-001 r001 `cart_two_wheel.glb`, `wagon_loads.glb` (`load_sacks`) | cart at `cart_stop` in previews (read-only) | branch `origin/art/med-wagon-001-r001` @ `0e5f85603e597ba55d6ca8fc1c18889ac3b4da0c` | `227f9e13…be46`, `fd31460b…8f12` |
| WATER-001 | conventions only (opaque stylised water colours); the 4 × 4 m bank patch is not instanced | — | — |

Full hashes: `asset.json` → `fixture_hashes`, `fixture_commits`. The two branch inputs were unmerged at the time of this run; they were fetched read-only and extracted into the scratch dir. No shared fixture or existing return was modified.

## Original work

`source/textures/mill_atlas.png` (procedural, fixed seeds, `source/mill_atlas.py`), all kit meshes (`source/gen_mill.py` + parts modules), all new person clips and the sack prop (`source/gen_person_mill.py`). Own-work licence: unselected (manager/owner decision).
