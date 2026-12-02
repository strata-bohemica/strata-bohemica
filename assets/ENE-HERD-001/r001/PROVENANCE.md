# ENE-HERD-001 r001 — provenance

**Brief:** `art/briefs/eneolithic-batch2/ENE-HERD-001.md` (batch 2 proposal). Shared rules: `art/briefs/eneolithic-batch2/README.md`, `art/briefs/economy-batch4/README.md`, `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`.
**Research:** `content/research/eneolithic/README.md` §3.5, §3.7, §3.8 and §5 (rules 2, 7 and 8); `content/research/epochs/README.md` (terrain zones C, D and E).
**Status:** `provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null`. The original-project licence is **unselected**. Technical completion and historical acceptance are separate manager decisions.

## Evidence labels

| Item | Label | Source / locator |
|---|---|---|
| Dog, cattle, sheep/goat and domestic pig are osteologically attested; there is **no evidence for stalling** | E | ENE-S1 p. 19 |
| Winter leaf fodder (the fodder armful and the fold's leaf-bundle heap) | E comparator (south German–Swiss area) → R here | ENE-S1 p. 19 |
| Pigs "could be kept inside the settlement" at Homolka (`pigpen_hurdle` inside the palisade) | E comparator; the reason is the author's | ENE-S1 p. 110 |
| Corridor gate with one or two gates; 3 × 12 m corridor at Cimburk; ~25 m at Čertovka | E | ENE-S1 pp. 99, 101–102; p. 65 (older local comparator) |
| Woodland grazing and grazed fallow (the herd leaves by day) | E as the author's reading of pollen / handbook model | ENE-S1 pp. 16, 18 |
| Daily rhythm: gate opened at dawn and closed at night | R (research rule 2 marks the night closure as R) | research §5 |
| Night fold on trampled open ground inside the gate, unroofed | R; consistent with "no stalls", not attested | — |
| Hurdle pen: 6 panels of 1.8 × 0.9 m around a 3.6 × 2.7 m wallow; hinged door; 1.0 m hollowed-log trough | R | research §3.7 design |
| Oak gate bar of 3.6 m in two forked stake sockets (the brief asks for 3.2 m; the sockets stand outside the leaf sweep, 3.50 m apart) | R | — |
| Corridor dung and hoof-churned mud; fold dung; footprints | R | — |
| Herd size in the demo: 8 cattle, 2 sheep, 2 goats, 4 pigs, 1 dog | R | research §3.7 design, brief acceptance 7 |
| Every gesture, timing and contact frame | R | — |
| The herders, the day, the animals | F | — |

Nothing in the exclusion list is shown: byres, stalls, stables, riding, wagons, milking and slaughter. Preview label: "Herding day on the spur — no stalls are attested; the daily routine is a reconstruction".

No reference image shows Eneolithic herding, and none was used (as the brief states). No measurement was taken from any drawing.

## Original work

All new geometry, the 1024² `herd_atlas` texture (painted procedurally by `source/paint_atlas.py`), the 11 new clips and the curves, the check scripts and the Godot scripts are original project work. They were made in this job by the GitHub Copilot CLI running Claude Opus 5.5. The licence is unselected.

## Incorporated project material (private, no public sublicence)

| Input | Use | Origin | SHA-256 |
|---|---|---|---|
| `source/inputs/person_ene_a.blend` | body, rig, skin and 5 base clips of `person_herd.glb`, unchanged (checked in `checks/parity_person.json`) | ENE-PERSON-001 r001, origin `art/ene-person-001-r001` @ `802aeedcbc60` | see `asset.json` → `fixture_hashes` |
| `source/inputs/person_ene_a.glb`, `palette_a.png`, `gen_person_r002.py` | parity reference; body palette; generator lineage | same | see `asset.json` |
| `source/checks/glb_eval_core.py` | NumPy glTF skin/animation evaluator | HAL-PERSON-001 r001 `source/glb_eval.py`, copied unchanged | — |
| `source/checks/glb_util.py` | minimal GLB reader | HAL-BROOK-001 r001, copied unchanged | — |

## Read-only fixtures and dependencies

These were instanced in previews and checks only. They are **not** re-exported, and none of them is part of `models/`.

| Dependency | Path / branch | SHA-256 |
|---|---|---|
| ENE-PALISADE-001 `gate_corridor_12m.glb` (`GateLeaf`, `gate_leaf_hinge`, `gate_outer`, `gate_inner`) | origin `art/ene-palisade-001-r001` @ `0be594fede2e` (open PR) | f8635d2203d0b45eaaecfc7b1602bef6782d6a04740efb3bb1fe9506738ab034 |
| ENE-SETTLE-001 `layout_acropolis.glb` (`gate_spot`, `pigpen_spot`) | origin `art/ene-settle-001-r001` @ `609d0d7c8427` (open PR) | 2063bc1e40512f11361c071300d224ea10c51bb1e05ebee367c24994549707a4 |
| ANIMAL-001 `cattle.glb`, `sheep.glb` | `art/returns/bronze-bohemia-v3/ANIMAL-001/r001` (origin/main) | f4e8ea48…dcb7, beefdac8…11b0 |
| ANIMAL-002 `pig.glb` | origin `art/animal-002-r001` @ `96a8b9e` (open PR) | 25b7f8e442dd43683b555765a7de86fb794d7361ac347ade94d942708a80dcb7 |
| ANIMAL-003 `goat.glb` | origin `art/animal-003-r001` @ `7673a59` (open PR) | 856724f3d4e599406ab529389d71dfa3e09362930f4288ac72a0889f99a9503f |
| DOG-001 `dog.glb` | origin `art/dog-001-r001` @ `224bae7` (open PR) | e3a969ad8039d0c2f3c5c8d39859d24bc1fd68437a655d876f5c46933aa8eaaf |
| PERSON-001 r002 `model.glb` (the actual 1.70 m scale fixture) | `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/` | f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706 |

Every hash above was recomputed from `git show <branch>:<path>` and matched the staged copies.

**Not merged, so not used:**

- **FENCE-001:** the hurdles use this kit's own material.
- **LMED-HERD-001, LNE-FLOCK-001, SLAV-PIG-001, GRAZE-001, FODDER-001 and NEO-CATTLE-001:** their clips were not retargeted. Each of these jobs exists only as an open PR branch.
