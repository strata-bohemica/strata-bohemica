# CHILDPLAY-001 r001 — provenance

All output is `provisional_reconstruction`, `scale_basis=project_fit`, `physical_dimensions_m: null`. Own-work licence: unselected (manager/owner decision). No third-party media, models, textures or animation data are incorporated.

## Evidence classes

| Item | Class | Basis |
|---|---|---|
| Children helping with light tasks (carrying a small bundle, following an adult) | F | `content/research/economy/subsistence.md` (branch `docs/economy-research` @ d8918fd) §2.11: "Age and sex labour division, child labour, elders: nothing inspected. R/F." F7: "Children could be gatherers in a fictional household (F)". F13: capacity weights "older child 0.5 (light tasks: gathering, herding)" (F). |
| Children playing (chase, pebbles, clay toy) | F | No source inspected on Bronze Age children's play. Game illustration only. |
| Clay animal figurine | R | Generic small fired-clay quadruped (horn stubs, ~0.11 m long incl. horns/tail). Does **not** claim a local find, type, site, date or function. |
| Pebbles, twig bundle with bast bands | R | Plausible everyday materials; sizes and binding are design choices. |
| Child body, tunic, palette | — | Inherited unchanged from PERSON-VAR-001 r001 (its own R/F record applies). |
| Poses, timings (0.65 / 1.8 / 0.9 m/s), crouch posture, hand actions | R/F | Game-fit motion design; no biomechanical source measured. |
| Colours of props | R | Earthy palette matched to the integrated village (POT/HOUSE fixtures, PERSON palette). |

No reference images are cited by the brief; none were used.

## Inputs and fixtures (SHA-256 in `checks/input_hashes.json`)

| Input | Use | SHA-256 (first 16) |
|---|---|---|
| `art/briefs/economy-batch8/CHILDPLAY-001.md` | brief | 4a55325dfb779054 |
| `art/briefs/economy-batch8/README.md` | batch rules | 7e848b0a64b926b1 |
| `art/handoffs/bronze-bohemia-opus-v2/COMMON.md`, `RETURN.md`, `templates/kit-asset.json` | contract | 8e22c54cbacf2f03, 5a54eec9cd6be178, 2e49186cb1bd1f13 |
| PERSON-VAR-001 r001 `source/gen_variants.py` (copied unchanged to `source/fixture_PERSON-VAR-001_r001/`) | executed child mesh/rig/solver code | 0e721e2cc40df58f |
| PERSON-VAR-001 r001 `models/person_child.glb` (copied unchanged) | parity reference; idle pose for transitions | 0c3477f9fb558fba |
| PERSON-001 r002 `model.glb` | actual 1.70 m adult in previews only | f2be7a0f948e5549 |
| PERSON-001 r002 `source/gen_person.py` | read only (ancestor of the PERSON-VAR generator) | 61b95fd808f6ed48 |
| POT-001 / HOUSE-001 fixtures `model.glb` | village previews only | 9ea20160b718577e / 14be154b4c679230 |

PERSON-VAR-001 r001 files were taken from branch `art/person-var-001-r001` (commit 6d956b1, "Return PERSON-VAR-001 r001 (economy batch 6)"); the work6 return copy has identical hashes. That branch is not merged to main at the time of writing.

Fixtures are never exported into the returned models; they appear only in preview scenes. Grid, reference bars and ground planes are preview helpers.

## Original work

`gen_childplay.py`, `gen_props.py`, all check/preview scripts and every exported GLB were written/produced for this job by the GitHub Copilot modelling agent. The PERSON-VAR generator code that `gen_childplay.py` executes is earlier project work (PERSON-VAR-001 r001, itself derived from PERSON-001 r002).
