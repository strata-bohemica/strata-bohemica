# VISIT-001 r001 — provenance

Brief: `art/briefs/economy-batch7/VISIT-001.md` (economy batch 7 proposal, not a frozen pack) with
`art/briefs/economy-batch7/README.md`, the shared rules in `art/briefs/economy-batch4/README.md` (incl. the
character-motion rules) and the opus-v2 contract `COMMON.md` / `RETURN.md` (kit spec 2.0). Input hashes:
`checks/input_hashes.json`.

All output is `provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null`.
Historical acceptance and any public release stay with the manager/owner. Original-project licence:
**unselected**.

## Evidence used (E / R / F)

The research was read in `content/research/economy/crafts-exchange.md` (branch `docs/economy-research`,
read with `git show`, hash in `checks/input_hashes.json`): §1 source table, §2.6 Bronze, §2.7 Salt and routes,
§2.8 Exchange mechanisms, §F9 Exchange visit, §5.5 ranked recommendation; and `subsistence.md` (flax rare/absent
in South Bohemian LBA assemblages, AR24/SP23 §90; Březnice and Hvožďany self-sufficient in plant production,
S22 p. 12). No other primary source was opened for this job and no image was copied.

| Item | Label | Basis (source ID, locator, via crafts-exchange.md) |
|---|---|---|
| Copper reaching South Bohemia from Alpine ores as flat/plano-convex ingots, refined and alloyed in the region | **E (regional, abstract only)** | S-KM20 Kmošek et al. 2020, abstract (§2.6) |
| Copper cake ingots and ingot fragments in a South Bohemian hoard (1 whole cake + 11 fragments, copper); whole cakes rare, mostly fragments | **E (regional)** | S-KR24 Chvojka et al. 2024, pp. 234–239, Tab. 2 (§2.6) |
| `copper_ingot_fragment`: sector of a plano-convex cake, ~0.12 m, flat face down, patina colours | **R** | form simplified from the E above; size/thickness/colours are game-fit |
| Hallstatt Bronze Age salt mining; Hallstatt-type picks in South Bohemian hoards link the region to it | **E (regional link)** | S-RK19 p. 99; S-KR24 pp. 238–240 (§2.7) |
| Salt at Březnice | **R** (assumed import, unquantified; no briquetage in inspected data) | §2.7 "Not found" |
| `salt_cake`: moulded oval loaf ~0.15 m | **R** | brief; Hallstatt BA salt was mined as rock salt — the moulded cake is a readable game simplification, not an attested trade form |
| Route Alps–Central Bohemia past Březnice carrying copper and salt | **inherited assumption** | S-SA22 p. 3 (§2.7) |
| Exchange as visits, gifts and hospitality; no money, prices, standard units, merchants or markets | **R / F** (no Březnice evidence of mechanism) | §2.8 (E-negative), §F9 |
| Off-peak (not winter) travel | **R** (ethnographic) | S-BA26 p. 39 (§2.7) |
| `pack_bundle`: wooden frame, hide-wrapped sack, rolled hide, leather straps tied to the belt | **R** | organic, no survival; design choice |
| `gift_bundle`: undyed wool cloth parcel with gathered knot; contents unspecified | **R / F** | cloth fibre follows flax being absent/rare (subsistence.md; crafts-exchange.md §2.3) |
| Postures: walking with a back load (forward lean, hands on the straps), greeting (raised open hand, small bow and nod), two-handed presentation with a bow, handover window | **R** | no source describes gestures; kept generic and restrained |
| Who visits whom, the demo scene at the HOUSE entry, the host, the walker | **F** | placement only |

## Inputs and fixtures (read-only)

| Input | Use | SHA-256 |
|---|---|---|
| `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` | byte comparison of the character; 1.70 m scale figure in previews | in `checks/input_hashes.json` |
| `…/PERSON-001/r002/source/person_001.blend`, `gen_person.py`, `person_palette.png` | **copied unchanged** to `source/fixture_PERSON-001_r002/source/` (copies verified identical); the rig, skin, mesh and palette of `person_visit.glb`; the r002 pose solver is executed unchanged; the bind-pose body mesh is read to fit the pack straps | same |
| `art/handoffs/bronze-bohemia-opus-v2/fixtures/HOUSE-001/model.glb`, `POT-001/model.glb` | preview context (HOUSE entry anchor at (0, 0, 1.54), door on +Z) | same |
| `art/returns/bronze-bohemia-opus-v2/VEG-001/r001/models/oak_autumn.glb`, `art/returns/bronze-bohemia-v3/KILN-001/r001/models/hearth_open_top.glb`, `fire_lit.glb`, `art/returns/bronze-bohemia-v3/POTTERY-003/r001/models/bowl_with_food.glb` | preview context only (hospitality setting) | same |

Fixtures were copied into a throwaway Godot project outside the repository; none is shipped in `models/`.

## Original work

All geometry, the procedural atlas (`source/textures/visit_atlas.png`, painted with seeded numpy noise), the
clips and every script in `source/` are original project work by the GitHub Copilot modelling agent for this
job. The check/preview pipeline was adapted from the same project's SPIN-001 r001 / GATHER-001 r001 returns
(private project material). No third-party media, meshes or textures are incorporated.
