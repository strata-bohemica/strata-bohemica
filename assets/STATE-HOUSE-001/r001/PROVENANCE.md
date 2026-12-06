# STATE-HOUSE-001 r001 — PROVENANCE

All five models are a **provisional_reconstruction** with `scale_basis = project_fit`. Every preview carries the label: *"Kouřim area, around AD 1120 — sunken feature 508: Ø 4.4 m, floor 0.60 m (measured); superstructure, use and the official's house: reconstruction."*

## The historical boundary in one sentence

Only the **plan diameter (c. 4.4 m) and floor depth (0.60 m)** of the sunken building are measured (Kouřim, Komenského St, feature 508; **STATE-S1 pp. 560–561**). Everything above the pit, its use as a workshop or poor dwelling, and the whole official's house are **R** (reconstruction) or **F** (fiction).

## Evidence used (E) and how it was accessed

I did **not** re-read the primary publications for this job. Every E statement comes from the brief `art/briefs/early-state-batch1/STATE-HOUSE-001.md` (+ batch `README.md`) and the research document `content/research/early-state/README.md` §3.2–3.3, as those documents cite them. SHA-256 hashes of these inputs are in `checks/input_hashes.json`.

| ID | Locator (as cited) | Used for | Label |
|---|---|---|---|
| STATE-S1 | pp. 560–561 | Feature 508: Ø c. 440 cm, 60 cm deep (85 cm below the present surface); fills with daub bearing organic impressions and 61 g slag | **E** → `physical_dimensions_m.sunken_440` (diameter 4.4, depth 0.6); daub lumps in `State_Filled` |
| HILL-S23 | abstract | Above-ground buildings on the Stará Boleslav acropolis, 10th c. | comparator only for the official's house |
| STATE-S3 | p. 660 | Libice: a castellan's seat of the 11th c. can be separated on the inner hillfort; no plan | comparator only; no dimension taken |

## What is R or F

| Part | Label | Notes |
|---|---|---|
| Round-cornered plan (superellipse, 4.40 m on X/Z, c. 4.6 m diagonally), vertical pit walls, flat floor | R | Diameter and depth are E. |
| Post ring, 0.80 m wattle-and-daub wall, conical thatch, smoke vent, eyebrow over the +Z door, earth steps | R | |
| Hearth, table, bench, chopping block, straw pallet; workshop or poor-dwelling use | R/F | |
| Slag | not interpreted | 61 g could be vitrified daub as much as metalworking. **No smithing, forge or metallurgy is shown or claimed.** |
| State_Dug / State_Abandoned / State_Filled | R | Filled = shallow hollow with fired-daub lumps, i.e. what the excavation sees. |
| Official's house: c. 9 × 6 m (brief design value), log technique, two rooms, loft, shingle roof c. 50°, porch, windows, chest | R/F | The official and his household are F. |

Kept out (brief boundary): stone or brick houses, chimneys, glazed windows, tiled roofs, Gothic or later doors and hinges. Iron is limited to plain door straps, a pull and a chest hasp.

## Own work, code reuse and fixtures

- All geometry and the 1024² atlas are procedural and new for this job (`source/gen_state_house.py`, `source/gen_atlas.py`). No third-party assets, scans or textures.
- **Code reuse:** helper functions (closed-solid primitives, log walls, shingle roof, door leaf, export plumbing), the check scripts and the Godot scripts are adapted from this project's own **HILL-HOUSE-001 r001** return, read from the unmerged branch `origin/art/hill-house-001-r001`.
- **Fixtures used in previews only (not incorporated in any GLB):**
  - PERSON-001 r002: 1.70 m scale stand-in, labelled *appearance pending HILL-PERSON-001* (not merged). Seated poses are preview-only bone rotations in Godot.
  - HOUSE-001 fixture: scale line-up (byte-identical in `art/returns/bronze-bohemia-v1/HOUSE-001/r001` and the opus-v2 handoff fixtures).
  - HILL-HOUSE-001 r001 `loghouse_450x400.glb` (unmerged branch): one extra labelled line-up, `scale_lineup_ortho16_grid.png`.

## Museum use (T0 import)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24 that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated (`incorporated_resources` is empty). Reference photographs listed above were viewed only.
- **Models copied:** only the house models one epoch village needs for its first, empty step; the other models of this asset stay in the studio.
