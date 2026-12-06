# SLAV-HOUSEWARE-001 r001 — provenance

**Job.** Wooden, bark and basketry containers for house interiors (Early Slavic batch 2, Prague-type hamlet, “around AD 600”). Brief `art/briefs/slavic-batch2/SLAV-HOUSEWARE-001.md` (SHA-256 `e49392a4…`) and `README.md` (`4769453e…`); contract `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`.

**Label (asset.json `label`).** “Perishable household goods — reconstruction; only the pots and the oven survive in the ground.”

**Status.** Every item is **R** (reconstruction). No Early Slavic wooden, bark or basketry container from Bohemia was inspected. `physical_dimensions_m = null`, `scale_basis = project_fit`, `historical_status = provisional_reconstruction`. Technical completion and historical acceptance are separate manager decisions.

## E — bounded observations used (as quoted in the brief and research; not re-read beyond them)

| Observation | Source / locator | Used for |
|---|---|---|
| Regular contents of Roztoky houses: stone ovens and vessels sunk into the floor; otherwise mostly small finds | SLAV-B4 p. 123 (people-crafts §4.9) | Why all containers here are R; the demo shows the sunk pot (SLAV-POTTERY-001) beside the oven |
| Settlement finds are limited because people cleared houses when they moved | SLAV-B1 p. 150 | Same |
| House sizes: Roztoky 7–9 m² (SLAV-B3 p. 161); Libice house 17 c. 14.2 m² (SLAV-B2 p. 181); Moravian houses 6.5–16 m² (SLAV-B6 p. 426); research A: most common 9–12 m², Skramníky house 6 = 312 × 298 cm (SLAV-S1 p. 419; SLAV-S2 pp. 339, 341) | brief; settlement-subsistence §3.2 | 3 × 3 m placeholder; props ≤ 40 % of the floor (measured 9.5 %) |
| Single post opposite the oven → possible covered storage at ground level behind the oven; second ridge post outside the pit → elevated bench for sleeping or storage | SLAV-B4 p. 67; SLAV-S1 p. 419 (research A governs) | Bedding and storage items placed on the ground-level bench (as SLAV-HOUSE-001 `bench_1/2`) |
| Hearthside vessel sunk into the floor near the oven (sometimes only a hole); Štítary 520: vessel right of the oven mouth | SLAV-S1 p. 421; SLAV-S3 p. 373 | Sunk pot kept visible; oven-front zone kept clear |
| Floors probably not covered by mats or planks but swept | SLAV-S1 p. 424 | No floor covering; floor kept readable |
| Wooden troughs and bowls, birch-bark boxes and baskets listed as R for this chapter | people-crafts §4.7 (R) | Kit content |
| Baskets used in gathering (R); wickerwork a fall/winter household task (S-BA26 p. 39, ethnographic R); straw as bedding by-product | economy research `subsistence.md` (gathering table, by-product reuse), `crafts-exchange.md` (wattle rods) on branch `docs/economy-research` | Willow wicker, straw layer |

## R — design decisions (all editable in `source/hw_models.py`, `source/gen_atlas.py`)

- **trough_wooden_l** 0.80 × 0.35 × 0.14 m (brief c. 0.8 × 0.35), carved from a half log, wall 35 mm (sides) / 50 mm (ends), rim rising to the ends.
- **bowl_wooden_set** bowls 0.24 / 0.18 / 0.13 m, ladle (cup 76 mm, handle 0.20 m) resting in the large bowl.
- **birchbark_box** 0.18 m × 0.20 m (brief c. 0.2 m), 4.5 mm bark wall, wooden base, skirt lid on `lid_seat`.
- **basket_wicker_set** round basket 0.49 × 0.21 m; carrying basket 0.435 × 0.305 m whose outer radius at the hand height is set so that the PERSON right hand steadies it on the head (0.9 mm clearance) with the POT-001 adapter rule; leather strap lying on the +X wall.
- **bucket_stave** 0.27 × 0.28 m, 12 staves, two withy hoops (no iron), withy handle — **optional R** (not attested in the cited sources).
- **sack_grain** linen/hemp sack, states `Full` (0.615 m), `Half` (0.31 m), `Empty` (folded).
- **bedding_hides** straw layer 1.91 × 0.90 m, brown cattle hide, pale sheepskin, folded undyed wool cloth with a muted reddish band; laid along one wall (front +Z to the room).
- **shelf_plank** 0.90 × 0.24 × 0.035 m plank on two 34 mm pegs driven 0.12 m into the wall.
- Colours: earthy, restrained (grey-brown and warm woods, cream birch bark, straw, undyed linen, muted hides); no baked shadows, no ornament, no museum stands or signage.
- **Excluded by the historical boundary:** tables, chairs, chests with locks, iron hoops, any other furniture.

## F — fiction

The arrangement in `interior_dressing_demo.tscn` (which item stands where, who sleeps where) is fictional.

## Reference images

- **SA04** (`content/research/slavic/references/SA04-slavic-half-dugout-museum-display.jpg`, SHA-256 `3bf3c60c…`; Kraków museum display; CC BY-SA 4.0, see `CREDITS-A.md`) — **museum reconstruction, R**; viewed as a silhouette comparator for troughs, baskets, sacks and bark containers. No pixels copied; no measurement taken; its stands, labels and open hearth are not modelled.

## Original work and third-party inputs

- Geometry, UVs, the procedural atlas (`source/gen_atlas.py`, fixed seed, no photographic pixels), scripts and previews are original project work. Licence: **unselected** (owner decision). `incorporated_resources = []`.
- `source/glb_eval.py` is an unchanged copy of SLAV-PERSON-001 r001 `source/glb_eval.py` (project work, SHA-256 `20811b24779509a0a8126ef8cfbf0b2d28a1542dd2ba796b0984a7897226e185`).

## Fixtures (read-only, never re-exported)

SLAV-HOUSE-001, SLAV-POTTERY-001, SLAV-IRONKIT-001, SLAV-OVEN-001 and SLAV-PERSON-001 were **not merged** when this job ran. They were read from their r001 PR branches (`origin/art/slav-<id>-r001` at `a669c49` house, `c287c0e` pottery, `3ef48a9` ironkit, `284228c` oven, `0ea85e5` person) via `git archive` into the scratch folder. Full SHA-256 list: `checks/fixture_hashes.txt`. Used files:

| Fixture | File | SHA-256 (start) | Use |
|---|---|---|---|
| SLAV-PERSON-001 r001 | person_slav_a.glb / person_slav_b.glb | `c525090a…` / `5f1b636f…` | 1.70 m scale figure, basket carry check (a–d all checked) |
| PERSON r002 | model.glb | `f2be7a0f…` | Carry check on the original rig |
| SLAV-HOUSE-001 r001 | house_312x298_roofoff.glb | `21a225c3…` | Extra preview staging only (unmerged); anchors used for the layout (bench_1/2, store spots, oven_corner, entry_inside) |
| SLAV-OVEN-001 r001 | oven_stone_nw.glb, oven_front.glb | `708edac0…`, `aa13c815…` | Oven corner (node `Sunk_pot` of oven_front hidden, replaced by the pottery sunk pot) |
| SLAV-POTTERY-001 r001 | pot_sunk_floor, pot_vase_l, pot_vase_m, pot_squat_s, cup_small | `2d9e7daf…`, `1f89bf1d…`, `47499d63…`, `9ead361f…`, `11ab83d0…` | Sunk pot and pots on bench / shelf |
| SLAV-IRONKIT-001 r001 | knife_convex, axe_shafthole | `c410e03a…`, `e99d869a…` | Knife on the shelf, axe on the floor |

**Staging.** Because SLAV-HOUSE-001 is not merged, the acceptance stills and the demo scene use a **3 × 3 m sunken-floor placeholder labelled R** (pit floor −0.60 m, ground-level bench strip on the north side as in SLAV-HOUSE-001, south ramp). It is not an Early Slavic house model. The same layout is also shown inside the unmerged `house_312x298_roofoff` (labelled “unmerged PR branch, preview only”).

## Museum use (SB-142)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24, SB-097, that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated. Material listed above as taken from other studio branches is the project's own work from the same project, not a third-party resource.
