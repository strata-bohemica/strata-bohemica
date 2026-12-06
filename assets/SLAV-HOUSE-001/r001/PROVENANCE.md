# SLAV-HOUSE-001 r001 — provenance

**Brief:** `art/briefs/slavic-batch1/SLAV-HOUSE-001.md` and the batch README. This is the Early Slavic batch 1 proposal, not a frozen pack.

**Research:** `content/research/slavic/settlement-subsistence.md`, mainly §3.2 (house) and §3.3 (oven corner, floor). The framework is `content/research/epochs/README.md`, terrain zone B (lower terrace).

**Contract:** `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`, kit spec 2.0.

**Status:** `provisional_reconstruction`, `scale_basis = project_fit`. No historical approval is implied.

## Evidence labels

### E — bounded source observations (as quoted in the brief and research note)

| What | Source / locator | Used for |
|---|---|---|
| Single-room, square, semi-sunken houses with a stone oven in one corner | SLAV-S1 p. 415 | Kit concept |
| Floor area 4–17 m², most common 9–12 m²; plans near square (side ratio ≈ 1.1); main post on the longer side | SLAV-S1 p. 419 | Plan logic, main post |
| Sunken 10–100 cm as preserved; original surface lost, so original depth unknown | SLAV-S1 p. 419 | Depth stays R (0.60 m) |
| Second ridge post usually missing in the pit, probably outside at ground level, making a raised bench | SLAV-S1 p. 419; SLAV-S2 pp. 341–343 (type 2B) | Second post 0.9 m north of the pit, in a bench |
| Main post always in the middle of the wall opposite the firebox opening; 80 % of ovens in the NW corner | SLAV-S1 p. 423 | Main post south, oven corner NW |
| Walls probably vertical planks held by corner posts or a frame; wattle unlikely | SLAV-S1 p. 420 | Plank lining with corner posts |
| Building timber preliminarily mainly fir | SLAV-S1 p. 420 | Grey-brown split-fir planks |
| Entrances: almost no information | SLAV-S1 p. 419 | Door and ramp are R |
| **Skramníky house 6: 3.12 × 2.98 m**, 0.26 m deep as preserved, posthole Ø 0.14 in the middle of the south wall | SLAV-S2 pp. 339, 341 | `house_312x298` footprint |
| **Kolín-Štítary house 520: 3.94 × 3.66 m**, 0.22 m deep; postholes mid south wall and NE corner; oven NW | SLAV-S3 p. 373 | `house_394x366` footprint |
| **Kolín-Štítary house 640: 2.97 × 2.88 m**, 0.48 m deep; postholes mid W, E and S sides | SLAV-S3 p. 374 | `house_297x288` footprint and `Posts_side` |
| Floors swept, not covered with mats or planks | SLAV-S1 p. 424 | Bare beaten-earth floor |

Numbers are quoted from the brief and the research note. No drawing was measured and no figure was copied.

### R — reconstruction and design choices (all editable in `source/gen_house.py`)

- **Pit and lining.**
  - Pit depth 0.60 m. The preserved 0.22–0.48 m are minimums.
  - Split-fir plank lining: planks 0.20–0.30 m wide, 0.04 m thick, from floor to ground level.
  - Corner posts Ø 0.12 m. The NW post stands behind the lining so the oven corner stays free.
  - Mid-wall short posts in `house_297x288` only.
- **Ridge posts and bench.**
  - Main post Ø 0.20 m.
  - Second post Ø 0.20 m, 0.9 m north of the pit edge.
  - Bench: earth core 0.9 m deep with its top at +0.10 m and a plank front board. It is 3.1 m wide (2.95 m in `house_297x288`).
- **Roof.**
  - Ridge N–S at 2.60 / 2.90 / 2.55 m, pitch ≈ 50°.
  - Straw thatch 0.24 m thick, with eaves reaching the ground on sill logs east and west.
  - Rafter pairs and battens.
  - Plank gables with a smoke gap under the ridge (see the deviation in `CHANGELOG.md`).
- **Entrance.** Plank door leaf in the south gable east of the main post, folded open to the west. The earth ramp has a threshold and two cut steps (treads −0.20 / −0.40).
- **Ground apron.** A trampled-ground patch (game fit) around each house.
- **Museum alternative.** `house_roof_variant_ground` reproduces the idea of the Březno open-air reconstruction: roof to the ground on all sides. SA01 is a modern reconstruction and is used as a comparator only.

### F — fiction

The households, who lives in which house, and placement in the hamlet. Preview people are fixtures shown for scale only.

## Reference images viewed (comparators, not measurements)

`content/research/slavic/references/` with `CREDITS-A.md` and `SLAVregistry-A.json`:

- SA01 Březno sunken-house reconstruction (Gortyna, CC BY-SA 4.0)
- SA02 Březno overview
- SA04 Slavic half-dugout museum display (Silar, CC BY-SA 4.0)
- SA05 excavated corner stone oven on a lecture slide (Silar, CC BY-SA 3.0)

I looked at them for silhouette and material read only. **No pixels were copied.** The atlas is generated procedurally by `source/make_atlas.py`.

## Original and third-party inputs

- **Original project work:** all geometry, the atlas, the scripts and the previews. The licence is **unselected**; that is a manager/owner decision.
- **Third-party media incorporated:** none.
- **Read-only fixtures** (used for scale and contact previews and checks only; none is re-exported, and none is inside any GLB in `models/`):

| Fixture | Path / origin | sha256 |
|---|---|---|
| SLAV-PERSON-001 r001 `model.glb` (= `models/person_slav_a.glb`) | `origin/art/slav-person-001-r001` @ `0ea85e5` (fetched read-only; PR branch, not merged) | `c525090a4be054f4bb0e039594d206d45faa631a1fcb0620a2530a616cbcf9ee` |
| SLAV-PERSON-001 r001 `models/person_slav_b.glb` | same commit | `5f1b636fefbd0a54bfe6910b1e16de2301b1f2036354b80a9f70917009e79481` |
| PERSON-001 r002 `model.glb` (rig reference; copied into the check project, not shown) | `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/` | `f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706` |
| HOUSE-001 r001 `model.glb` (LBA scale fixture in the village views) | `art/returns/bronze-bohemia-v1/HOUSE-001/r001/` (identical to `art/handoffs/bronze-bohemia-opus-v2/fixtures/HOUSE-001/model.glb`) | `14be154b4c679230e9f8c997b8a249d04aad6646846425f4a08a44e795ccc88a` |

SLAV-PERSON-001 r001 is used instead of PERSON r002, as the dispatch asked. It has the same rig and is 1.70 m tall. Its own historical review is pending.

## Historical boundary kept

- Square plans aligned to the cardinal directions.
- Oven corner NW, main post opposite the oven mouth.
- No windows, chimneys, plank floors, upper storeys, painted walls, carved gables, fences or metal.
- No human remains, no "ritual" deposits, no miniature oven.

Label used in previews: "Prague-type sunken house — plans after Skramníky and Kolín-Štítary; superstructure is reconstruction". The GLB root `extras.label` holds the same text in ASCII (no diacritics).

## Museum use (SB-142)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24, SB-097, that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated. Material listed above as taken from other studio branches is the project's own work from the same project, not a third-party resource.
