# HAL-BURIAL-001 r001 — provenance

Barrow cemetery kit for the Hallstatt batch 1 chapter (Bylany culture, Kolín area, “around 650 BCE”): chamber grave
(open / roofed), low barrow (fresh / grassed / memory layer), cremation pits (open / closed) and a cemetery ground tile.
Status `provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null`. **Learning layer, off
by default**, opened from the learning panel. Preview label on every labelled capture:
**“Bylany-culture burial customs — after Bohemian cemetery records; layout is a reconstruction; no human remains are
shown”**. No historical approval is implied.

## Evidence (E), reconstruction (R), fiction (F)

| Item | Label | Source / locator | How it is used |
|---|---|---|---|
| Cemeteries on raised places; Hradenín cemetery 250–400 m from the settlement | E | HAL-S1 p. 60; HAL-S2 p. 27 | placement note only (the tile is a separate learning-layer scene) |
| Biritual rite: inhumation and cremation | E | HAL-S1 p. 60 | chamber grave + cremation pits in one kit / one tile |
| Barrows usually not preserved; marked by a stone ring or a ditch, or by grave spacing | E | HAL-S1 p. 60 | ring ditch + kerb stones on `barrow_fresh` / `barrow_grassed`; faint traces on `barrow_memory` |
| Chamber graves mostly rectangular, 5–25 m², 70–275 cm deep; log chamber, sometimes corner posts; roof of horizontal beams weighted with stones; barrow above (Rvenice) | E | HAL-S1 p. 60 | pit 4.0 × 3.0 m (12 m²), 1.6 m deep (R inside the E range); 6 courses of horizontal logs, four corner posts; 19 E–W beams + 60 stones on `chamber_roofed` |
| Barrows marked on top with stone stelae or natural blocks (Poláky) | E (as a type) | HAL-S1 p. 60 | one upright stone on top; toppled on `barrow_memory` |
| Pit graves 1.5–10 m² | E | HAL-S1 p. 60 | closed pit-grave outline 1.6 × 2.6 m (4.16 m²) on `cemetery_patch` |
| Small pit / urn cremation graves Ø 30–100 cm; urn covered by a bowl, sherd or stone | E | HAL-S1 p. 60 | `cremation_pit_open` Ø 0.6 m, 0.5 m deep, urn + inverted bowl lid + small cup; `cremation_pit_closed` |
| Main burial in the middle of the chamber; N–S orientation prevails (central / east-central groups): body north, goods south | E | HAL-S1 p. 60 | long axis N–S (−Z north); closed bier in the north half, all 27 floor objects in the south half (`checks/contact_check.json`) |
| Animal bones (pig, sheep/goat, cattle) with a small iron knife; clay discs; vessels in rows along walls; amphora-like storage jar usually in the SW corner; 30–70 vessels | E | HAL-S1 p. 60 | covered meat joints in a bowl + small iron knife; perforated clay disc (HA05-like); 20 vessels in rows along S, W, E walls + short inner row (brief count; fewer than real Ha C graves); storage jar at `jar_corner_SW` |
| Small cremation graves increase from Ha C3, near or between chamber graves | E | HAL-S1 pp. 62–64 | 8 closed cremation pits clustered near the barrow on `cemetery_patch` |
| Grave pottery weakly fired, more decorated | E | HAL-S1 p. 51 | painted (6) and graphite (8) vessels dominate (14/20) |
| Graves often robbed; wagon graves for old men | E | HAL-S1 pp. 62–63 | **not shown** (brief boundary); `wagon_spot` anchor only |
| Barrow Ø 12 m × 1.2 m, memory state Ø 14 m × 0.5 m, ditch widths, chamber size, timber details, bier, madder cloth, meat-joint wraps, spoil heap, mourner spots | **R** | brief | all geometry |
| Funeral scene with six mourners | **R/F** | brief | previews only |
| Who is buried | **F** | — | nobody is depicted |

Reference images (viewed; no pixels used): HA05 (clay grave goods incl. perforated disc), HA06 (rich grave inventory
reconstruction), HA09 (cremation pit grave reconstruction), HA14 (Großmugl barrow — **scale warning only**, quoted on
`previews/scale_still.png`). Paths and SHA-256 in `checks/input_hashes.json`.

Sources (full references in `content/research/hallstatt/README.md` §3.15, §2.6):

* **HAL-S1** Venclová, N. (ed.) et al. 2008: *Archeologie pravěkých Čech 6. Doba halštatská.* Praha: ARÚ AV ČR —
  cited only, pp. 51, 60, 62–64.
* **HAL-S2** Šaldová, V. 1997: Sídliště bylanské kultury v Hradeníně. *Archeologické rozhledy* 49, 19–27 — cited
  only, p. 27 (wagon-grave cemetery 250–400 m east of the settlement).

## Historical boundary kept

No human remains, no pyre, no robbing, no animal sacrifice on screen. The bier is closed under a flat cloth; offerings
are wrapped joints in a bowl; the urn is closed by its lid (section render `previews/section_cremation.png` shows no
contents modelled). Barrows are low (1.2 m fresh, 0.5 m memory); no Großmugl-type mound.

## Original work and third-party inputs

* All geometry and the 512 × 512 atlas (`source/textures/hal_burial_atlas.png`) are original procedural project work
  made by `source/gen_atlas.py` and `source/gen_kit.py`. No third-party meshes, textures or photo pixels.
* Vessel shapes are this kit's own low-poly profiles **after** HAL-POTTERY-001 r001 types (origin branch
  `art/hal-pottery-001-r001` @ 8784450, PR #264, unmerged) — reference only, no mesh reused.
* Memory-layer conventions (terrain skirt, faint relief) after LAND-003 r001 (@ 9c0fe99) — reference only.
* Pipeline tooling adapted from HAL-IRON-001 r001 (@ 45091ec).

## Fixtures (preview only, never re-exported)

| Fixture | Rev | SHA-256 |
|---|---|---|
| `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` (1.70 m PERSON) | 518779f | `f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706` |
| `art/returns/hallstatt-batch1/HAL-PERSON-001/r001/models/person_hal_a.glb` | c3effde (PR #256, unmerged) | `dd991fc036e582d61cddbee3e84f4363d4176d34e4e73694c7416ef691dfd8f9` |
| `…/person_hal_b.glb` | c3effde | `055ee2815099f90bf28ac38e52aeb07db5cdae2e49d6387632df14a0c0e72f8d` |
| `…/person_hal_c.glb` | c3effde | `3ede772c162415d772d956cad2bec79367470e8442d40a7037eef3e1dc22aa0e` |

Copies were taken with `git show <rev>:<path>` into the scratch dir; the copies hash identically
(`checks/input_hashes.json`). HAL-WAGON-001 `wagon_dismantled` has no branch in the clone (and the network was
unavailable during this run), so it is **not** used; previews show a labelled footprint helper box at `wagon_spot`.

## Museum use (SB-079)

The barrow and the house states are reconstructions (R) as assets. In the Ha C scene they are used as a **class-F memory layer**: the choice, placement and interpretation are fiction; no claim is made about a burial ground at Březnice.
