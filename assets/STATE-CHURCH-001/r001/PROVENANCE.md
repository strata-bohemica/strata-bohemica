# STATE-CHURCH-001 r001 — Provenance

## Brief and contract

- **Brief:** `art/briefs/early-state-batch1/STATE-CHURCH-001.md`, plus the batch rules in `art/briefs/early-state-batch1/README.md`.
- **Research:** `content/research/early-state/README.md`. Used sections: §3.15 Church, §2.2, §6, and the source table (STATE-S1…S8).
- **Contract:** `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`, kit spec 2.0 (`templates/kit-asset.json`).
- **Input hashes:** the SHA-256 of every input file read is in `checks/input_hashes.json`.
- **MED-CHURCH-001 brief:** `art/briefs/medieval-batch1/MED-CHURCH-001.md` was read only to build the Godot comparison proxy.

## Evidence grading (E / R / F / L)

**E — evidence.** All source statements are cited from the early-state research pack, as graded there. No source was re-read beyond the pack's records.

| Grade | Statement | Source and locator | Used for |
|---|---|---|---|
| E (local, signage, weak) | Kouřim sv. Vojtěch: "a small church of elongated aisleless plan", built in the 12th century, in the middle of a 12th–13th-century cemetery. | STATE-S7: interpretive board, read from Commons photo ST02; research README §3.15 and source table. Possible seat of a duke's official: STATE-S1 p. 567. | Plan type of the default: an aisleless nave with an apse, in a churchyard. |
| E (local) | Žabonosy: pre-Romanesque single nave → basilica → new aisleless Romanesque church. A tribune was inserted and a tower added **later**. | STATE-S5: Hendrychová – Frolík 2016, journal abstract. | Aisleless default. No tower in any state. |
| E (local) | Kouřim St George / St Clement: stone fragments and **mortar** after ploughing. The churches were of early-medieval origin. | STATE-S2: Archeologický atlas Čech, printed pp. 167–168. | Mortared rubble walls. Lime heap and mortar trough in `State_Footings` and `State_Walls`. |
| E (comparator) | Possible older timber church under a 13th-century village church (Libkovice). | STATE-S8: Vařeka 2020, abstract. | `church_timber.glb`, labelled "optional earlier state, R". |
| E (comparator) | St Clement, Stará Boleslav, c. mid-12th century. | STATE-S6: Boháčová – Koštová 2024, abstract. | Date context only. |
| L | Rotunda as a common Bohemian type. | Images ST07 (Říp) and ST08 (Vyšehrad, sv. Martin). | `church_rotunda.glb`, labelled "variant, comparator Říp/Vyšehrad". It continues HILL-CHURCH-001. |
| R | All of the following are reconstructions: | — | — |
| | • every dimension (nave 9.0 × 6.5 m outer, walls 0.9 m thick and 5.5 m high, apse Ø 4.0 m, rotunda Ø 7.0 m with 5.0 m walls, timber church c. 7 × 5 m) | | |
| | • roof pitch (45°) and oak-shingle covering | | |
| | • window count and position (3 south, 1 apse, 1 west gable), door position and plain round arch | | |
| | • lime render, quoins | | |
| | • interior: floor, chancel platform, altar block, bench | | |
| | • wattle churchyard fence and roofed lych gate | | |
| | • scaffold, putlogs, ladder | | |
| | • footing trench depth (0.6 m) | | |
| | • gate swing clearance (0.10 m) | | |
| F | That our spur had a church. Its dedication, which is not shown. | Research README fiction paragraph. | Placement only. |

### Images used as comparators only

All images were viewed only. No pixels, outlines or measurements were copied.

| Image | Licence | Used for |
|---|---|---|
| ST04 Žabonosy (Stribrohorak) | CC BY-SA 3.0 | Nave proportion in a churchyard. The Baroque tower and render were ignored. |
| ST05 / ST06 Jakub (Palickap) | CC BY-SA 3.0 | Apse, small round-headed windows. Made much plainer: no arcade frieze, no reliefs. |
| ST07 Říp (ŠJů), ST08 Vyšehrad sv. Martin (Michal Klajban) | CC BY-SA 3.0 | Rotunda silhouette. |
| ST09 Tismice (VitVit) | CC BY-SA 4.0 | Stone colour only ("what our church is not"). |

Credits are in `content/research/early-state/references/CREDITS.md`.

### Historical boundary (kept)

- No tower, belfry or bells.
- No buttresses, pointed arches, tracery or Gothic portal.
- No Baroque elements.
- No relief figures, inscriptions, wall paintings or crosses.
- No priest or ritual.
- The dedication is not shown.

## Original work

- Geometry is procedural and was written for this job (`source/gen_church.py`).
- The texture atlas `source/textures/state_church_atlas.png` (1024², numpy noise, fixed seeds) is original. It contains no photo pixels.
- Licence of own work: **unselected**. This is a manager/owner decision.
- Incorporated third-party resources: **none**.

## Fixtures (read-only; not modified, not included in the ZIP)

| Fixture | SHA-256 | Use |
|---|---|---|
| `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` | `f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706` | 1.70 m scale stand-in on the anchors ("appearance pending HILL-PERSON-001"). |
| `art/handoffs/bronze-bohemia-opus-v2/fixtures/HOUSE-001/model.glb` | `14be154b4c679230e9f8c997b8a249d04aad6646846425f4a08a44e795ccc88a` | Village context in the Godot repeat demo. |

## Proxies (Godot evidence scenes only; not returned models)

- **Bank proxy.** A 1.5 m earth mound at x ≈ −15 (west of the churchyard).
  - Used because `wall_10m_eroded` (HILL-RAMPART-001) is not on main.
  - It is labelled in the shot captions.
- **MED-CHURCH-001 proxy.** Built from that brief's footprint:
  - nave 12 × 8 m, chancel 6 × 6 m
  - west tower 5 × 5 m to 16 m eaves, pyramid cap
  - The nave and chancel wall heights (7 m and 6 m) are **my assumptions**.
  - Used because MED-CHURCH-001 is not merged.

## Agent

- Detached GitHub Copilot CLI run, reporting itself as Claude Opus 5.5 (`claude-opus-5.5`). This cannot be independently verified.
- Tools: Blender 5.2.3, Godot 4.5.1-stable, Python 3 (numpy, Pillow) and ffmpeg, on macOS with an Apple M1 Pro.

## Museum use (T0 import)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24 that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated (`incorporated_resources` is empty). Reference photographs listed above were viewed only.
- **Models copied:** only `church_aisleless` (the default aisleless Romanesque nave with an apse), the one the first, empty village step of the early-state epoch needs; the other models of this asset stay in the studio.
