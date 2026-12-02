# ENE-SETTLE-001 r001 — Provenance

**Label on every preview:** "Řivnáč hilltop hamlet — invented layout after Denemark/Homolka patterns". This is **not** a reconstruction of Denemark, Homolka or Klučov.

## Sources

| ID | What | Use here |
|---|---|---|
| ENE-S1 | Neustupný (ed.) et al. 2008, *Archeologie pravěkých Čech 4. Eneolit*, ARÚ AV ČR (publisher PDF; printed page numbers). Cited only, nothing copied | Settlement-pattern facts quoted in the brief (pages below) |
| Brief | `art/briefs/eneolithic-batch1/ENE-SETTLE-001.md` (r001) | Required GLBs, anchors, budgets, demo and boundary |
| Research | `content/research/eneolithic/README.md` §3.1 Settlement location and layout, §2.5 Terrain zones | Context; no figures measured from the restricted Denemark plans (ENE-S1 Appendices 8–11 were not used) |

No third-party pixels, meshes or plans are in the kit. The atlas is painted procedurally by `source/generator/paint_atlas.py` and the geometry is generated procedurally by `source/generator/gen_kit.py`.

## E / R / F breakdown

| Element | Label | Basis / locator |
|---|---|---|
| Enclosed hilltop settlement surrounded by outlying farmsteads or small settlements | E | ENE-S1 p. 98 |
| Palisade with corridor gate and postern; houses along the perimeter and in the centre; outer settlement | E | ENE-S1 pp. 101–102 |
| Acropolis size c. 1100 m² → palisade polyline encloses **1080.5 m²** (measured from anchors) | E target, R geometry | ENE-S1 p. 101 |
| Sunken houses on the **S and E** sides (A1–A6); surface houses on the rocky crown (S1, S2) | E pattern, F placement | ENE-S1 p. 101 |
| Storage pits and rock-sunk round ovens on the acropolis (10 pits, 3 ovens) | E pattern, F count and placement | ENE-S1 p. 101 |
| Outer-settlement houses in one broad arc **20–25 m** from the palisade (O1–O5 at 21.0 / 23.5 / 22.0 / 24.0 / 21.5 m) | E pattern, F placement | ENE-S1 p. 101 |
| Houses along the summit edge; unknown whether the centre was open | E comparator (Homolka) | ENE-S1 p. 99 |
| Open central area with communal hearth ring and gathering spot | R | Brief R; the evidence leaves this open |
| Lowland clusters 50–100 m apart, houses standing alone; demo spacing 78 m | E pattern, F demo placement | ENE-S1 p. 102; Klučov comparator p. 36 |
| Farmstead 250–400 m from the gate (demo 313–315 m) | R | Brief |
| About 3 families per community; not all houses stood at once (population still: 4 inhabited) | E basis, F states | ENE-S1 pp. 16, 20 |
| Patch sizes 50 × 35, 60 × 25 and 20 × 15 m; terrain relief; outcrops; worn paths; middens; pig wallow and pen; woodpile; 30° postern path, 3 m wide, with roots and stones | R | Brief |
| Hole depth (1.0 m walls), plug nodes, hole footprints (4 × 4, 6 × 4.5, 5 × 4.5, 5 × 4.5 surface; silo mouths 1.0 / 0.9 m; ovens 1.2 m) | R | Sizes from the sibling briefs ENE-HOUSE-001/002 and ENE-PIT-001; technical choice for insertion |
| The hamlet, every placement and yaw, household states | F | — |

Excluded per the brief: streets, square plots, stone paving, cult buildings, "chief's hall" and market.

## Fixtures (used for previews only; not in the kit)

| Fixture | SHA-256 | Use |
|---|---|---|
| `fixtures/PERSON-001/model.glb` (PERSON r002) | `f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706` | Scale figure in all scale and contact views |
| ENE-PERSON-001 `person_ene_a.glb` from `origin/art/ene-person-001-r001` @ `802aeedcbc60e306c6a75b08ae270e42463b0660` (**unmerged PR**, fetched read-only) | `7137c3bf241c49600d42a28aaf49ba57137bd1decb2d0ff001cf0063103f199e` | Three of the figures in `previews/population_inhabited_abandoned_infilled.png` only; the caption says "unmerged PR" |

Houses, palisade, pits, ovens, pig pen and woodpile in the previews are **preview-only Godot placeholders** drawn by `source/godot/shot.gd`. The ENE-HOUSE-001/002, ENE-PALISADE-001 and ENE-PIT-001 returns were still unmerged when I worked (none was on `origin`). I measured their local in-progress GLBs read-only for information only: `checks/sibling_fit_informational.json`.

## Authorship and licence

All kit content is original procedural work generated for this job by the GitHub Copilot CLI agent. Own-work licence: **unselected** (manager/owner decision). Incorporated third-party resources: none.
