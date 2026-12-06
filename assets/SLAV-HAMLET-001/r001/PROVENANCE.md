# SLAV-HAMLET-001 r001 — provenance

**Brief:** `art/briefs/slavic-batch1/SLAV-HAMLET-001.md`, with the folder rules in `art/briefs/slavic-batch1/README.md` and the contract in `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`.

**Research:**
- `content/research/slavic/settlement-subsistence.md` §2.4, §3.1–§3.5, §3.8–§3.10.
- `content/research/epochs/README.md` (terrain zones A–F).

Every input hash is in `checks/input_hashes.json`.

**Label:** “Prague-type hamlet — size after the Bohemian site count and Skramníky (Kolín district); layout is reconstruction”.

## Evidence used (E), with locators

| Claim | Source / locator | Used for |
|---|---|---|
| Only 10 of the 160 Prague-type sites known in Bohemia have more than three houses; none has more than ten (Roztoky apart) | SLAV-S1 p. 419 | Three standing houses, plus one levelled and one new pit |
| Skramníky: 2–3 houses, at most just under 40 m apart; all early medieval features are houses; no storage pits recognised | SLAV-S2 pp. 339, 341 | 40 × 40 m square; a single grain pit, labelled rare |
| Houses mostly aligned to the cardinal directions regardless of the river | SLAV-S1 p. 423 | Every house at yaw 0 |
| Pit plans: Štítary 520 is 394 × 366 cm, Skramníky 6 is 312 × 298 cm, Štítary 640 is 297 × 288 cm | SLAV-S3 pp. 373–374; SLAV-S2 pp. 339, 341 | Footprints of H1, H2 and H3 (H0 and H4 use the 312 × 298 base of SLAV-HOUSE-002) |
| Fill sequence: light layer C levels an old house pit with soil from a new house nearby; darker layer B in the settled hollow is a refuse area, often with stones laid as paving | SLAV-S1 pp. 425–426 (E for the layers, R for how they formed) | H0 levelled from H4's spoil (`spoil_drop_H0`); `refuse_hollow.glb` (dark B fill, light C patches, paving stones) |
| Skramníky houses 9 and 9a probably superimposed; the settlement was not short-lived | SLAV-S2 pp. 341, 349 | Rebuilding beside an old house (H4 next to H0) |
| Terrace edge on loess above a brook 180 m away | SLAV-S2 pp. 337–338 | Zone B on loess; path to the brook (zone A) |
| Oven fuel mostly oak | SLAV-S1 p. 424 | `woodpile_oven.glb` (split oak billets) |
| Oven stones were removed and reused; 300–500 kg of stone per oven, blocks up to 100 kg | SLAV-S1 p. 421; SLAV-S2 p. 343 (Skramníky 6 dismantled) | `stone_stack.glb`: 14 stones, 384 kg in total, largest 89 kg (R density 2700 kg/m³) |
| Skramníky oven of local Kouřim orthogneiss with much mica | SLAV-S2 pp. 339, 343; SLAV-S11 p. 558 | Grey stone with mica glints (colour R) |
| No fence, enclosure or fortification reported | SLAV-S1, S2, S3 (§3.10) | None modelled |

**Reference images (comparators only; no pixels copied).**
- SA07 and SA08 (Skramníky brook vegetation and terrace view; CC BY-SA, see `CREDITS-A.md`) were viewed for the setting: an open loess terrace with a brook-side tree line. They are modern landscapes, not measurements.
- SA01 (Březno reconstruction) was not used for any shape.

## Reconstruction (R)

- Every position, distance and orientation detail beyond the E items above:
  - H1–H3 are 17.0–18.6 m apart (centre to centre).
  - H0 is 4.0 m north-west of H2, read as corner-to-corner clearance.
  - H4 is 3.0 m east of H0, measured edge to edge.
- Path lines, path width profile and verge lips; the gathering spot; the pig and hen spots.
- Heap shape and volume:
  - Fresh heap: 5.41 m³ above ground, against the brief's “about 5.4 m³ loose”.
  - Weathered heap: 3.97 m³, slumped and grassed.
- Refuse-hollow content: sherds (generic plain pottery), animal long bones, nettles and goosefoot.
- Billet size and stacking, bearers and stakes.
- Stone count and form, and the fire-reddened faces.
- Colours, material response and every texture (procedural).
- The LAND-001 brook lies about 90 m south of zone B (shared terrain design). The Skramníky 180 m is the E anchor; the shared terrain is R.

## Fiction (F)

- The hamlet itself and its households.
- The three villagers in the demo: SLAV-PERSON-001 a/b/c, with their poses.
- Which house is old and which is new.

## Original and third-party inputs

- **Original project work.** All models, the atlas and the scripts. Licence: unselected original project work; the decision rests with the manager/owner.
- **Adapted project code.** `source/hamletlib.py` adapts helpers from the project-internal LT-FARM-001 r001 `farmlib.py`.
- **Third-party media.** None incorporated.

## Read-only fixtures

None of these is re-exported as output. They are extracted into the scratch folder by `source/fetch_fixtures.sh`.

| Fixture | Source | SHA-256 |
|---|---|---|
| SLAV-PERSON-001 r001 `person_slav_a.glb` | `origin/art/slav-person-001-r001` @ 0ea85e59 | c525090a4be054f4bb0e039594d206d45faa631a1fcb0620a2530a616cbcf9ee |
| SLAV-PERSON-001 r001 `person_slav_b.glb` | same | 5f1b636fefbd0a54bfe6910b1e16de2301b1f2036354b80a9f70917009e79481 |
| SLAV-PERSON-001 r001 `person_slav_c.glb` | same | 405daa511c7129ac5154d53ab666273c219022417110b51967e1d7673c99a20f |
| PERSON r002 `model.glb` (rig reference; SLAV-PERSON-001 uses the same rig and clips) | `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/` | f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706 |
| HOUSE-001 r001 `model.glb` (“LBA fixture, scale only”) | `art/handoffs/bronze-bohemia-opus-v2/fixtures/HOUSE-001/` | 14be154b4c679230e9f8c997b8a249d04aad6646846425f4a08a44e795ccc88a |
| LAND-001 r001 `terrain_base.glb` (heights, terrain demo) | `origin/art/land-001-r001` @ d2ad0a7a (PR #149, unmerged) | 87220061a226d449eeb249b98dba940b0193747ab867ca909e6dc7e237260f34 |
| LT-FARM-001 r001 `layout_reference.glb` (comparison still) | `origin/art/lt-farm-001-r001` @ 9241fc76 (PR #173, unmerged) | 09b99e2e3ef1a5f689dde982a9489ff63cb0ad9e0c5daff5919001b72a3e9450 |

SLAV-HOUSE-001, SLAV-HOUSE-002 and SLAV-PIT-001 have no returns yet. The demo uses labelled placeholder primitives of the exact pit footprints.

## Historical boundary kept

- Hamlet size and spacing are E-based; everything else is R.
- None of the following is modelled: fence, palisade, granary, well, post house, threshing floor, central square, Roztoky-scale density, or visible metal.
- The refuse hollow holds only generic sherds and animal bones; there are no human remains.
- No historical approval is implied.

## Museum use (SB-142)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24, SB-097, that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated. Material listed above as taken from other studio branches is the project's own work from the same project, not a third-party resource.
