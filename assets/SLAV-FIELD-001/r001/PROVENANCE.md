# SLAV-FIELD-001 r001 — provenance

**Brief:** `art/briefs/slavic-batch1/SLAV-FIELD-001.md` with the batch `README.md` (Early Slavic batch 1, proposal, not a frozen pack). Contract: `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`; metadata `templates/kit-asset.json` (spec 2.0).
**Status:** `provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null` (no measured source for plots or plants).
**Scene label:** “Early Slavic fields — crop mix after Roztoky; plot layout is reconstruction”.

## Evidence used (E / R / F)

| Claim used by the kit | Source / locator | Label | How it is used |
|---|---|---|---|
| Millet is the most significant crop at Roztoky by number of finds, but apparently not the main one economically | SLAV-S4 p. 59 (abstract), via `content/research/slavic/settlement-subsistence.md` §3.6 | E | Millet stays a small patch (FIELD-002 `millet_*` reused, no new model) |
| Roztoky crop shares by weight: naked wheat ~40 %, barley ≤20 %, millet >10 %, spelt ~10 %, rye <10 %, oats ~5 %, emmer <5 % | SLAV-S5 p. 471 and English summary p. 474, citing SLAV-S4 Fig. 24 | E (second-hand) | Plot sizes in the demo follow the **order**, not the percentages: wheat plot largest, spelt plot, rye as narrow edge strips, oats small patch. No percentages are shown in the scene |
| Weeds of winter crops (brome) and spring crops (yellow foxtail) indicate old arable fields and both spring and winter sowing | SLAV-S5 pp. 474–475 | E, Ukrainian comparator | `mixed_plot_mature`: brome panicles and foxtail spikes in thin weedy patches and along the margin |
| Long-fallow farming assumed in the previous epoch, fallow used as pasture; wooden ard | SLAV-S8 p. 178 | E crops / R system | `fallow_long_young` / `fallow_long_old` with trampled grazing paths; ground textures show only shallow criss-cross ard scratches, no mouldboard furrows |
| Fallow area 4–6× the cultivated area (earlier-epoch model input) | economy research `subsistence.md` M6 (branch `docs/economy-research`) | E model input / R | Context only: two fallow patches in the demo next to five crop plots; no ratio is claimed |
| Spelt often a winter cereal; millet always spring-sown | economy research `subsistence.md` (AR24 p. 185) | E (earlier periods) | Context only; no seasonal labels in model names |
| Comparator images: millet and spelt exhibition fields at Biskupin, millet and rye habitus, ripe bread wheat | SA11, SA12, SA13, SA14, SA15 (`content/research/slavic/references/`, credits in `CREDITS-A.md`) | Comparators, modern cultivars | Viewed for silhouette only (spelt: tall, slender flat ears, golden; rye: long awned nodding ears, grey-green to straw; wheat: dense golden ears). **No pixels copied**; every texture is procedurally painted |

## R values (design reconstruction; documented for acceptance item 3)

| Crop / state | Target (R) | Measured visible height (`checks/visible_height.json`, alpha-tested) |
|---|---|---|
| rye mature | 1.4–1.6 m (brief) | max 1.505 m, p99 1.387, p95 1.289 |
| spelt mature | 1.1–1.3 m (brief) | max 1.205 m, p99 1.115, p95 1.051 |
| wheat mature (FIELD-002 r001, reused as naked wheat) | ~1.0 m | max 1.023 m, p95 0.893 |
| barley mature (FIELD-001 r001) | ~0.9 m | max 0.917 m, p95 0.757 |
| oats mature | ~1.0 m (brief); kept below barley so the brief's order holds | max 0.867 m, p99 0.787, p95 0.726 |
| millet mature (FIELD-002 r001) | ~0.8 m | max 0.814 m, p95 0.715 |
| growing states (spelt / rye / oats) | 0.35–0.5 m | max 0.399 / 0.463 / 0.358 m |
| harvested stubble (spelt / rye / oats) | 0.2–0.3 m (sickle-height stubble, R) | max 0.270 / 0.301 / 0.234 m |
| young fallow | goosefoot/thistle to ~0.9 m | max 0.864 m, p95 0.417 |
| old fallow | grass ~0.45 m, thorn seedlings ~1 m, birch saplings to ~2.3 m | max 2.263 m, p95 0.325 |

The brief's order **rye > spelt > wheat > barley > oats > millet** holds for max, p99 and p95 (`order_*` entries in `visible_height.json`). Oats are “about 1.0 m” in the brief but must stay under barley (0.92 m) for the required order; 0.87 m is the compromise and is R.

Other R choices: plot outlines are superellipse-based irregular rounded shapes with low-frequency wobble (no straight balks); spelt plot ~9.9 × 9.6 m, rye edge strip ~9.9 × 3.3 m, oats patch ~6.7 × 6.0 m, mixed plot ~9.9 × 9.7 m, fallows ~9.8–9.9 m. Colours: spelt russet-gold, rye grey-green straw, oats pale straw with hanging spikelets, naked wheat bright gold. Edge kit: three oak stumps, a ~1.65 × 1.47 m, 0.37 m high pile of 20 picked field stones (grey gneiss with mica glints, local Kouřim orthogneiss after the batch README), a ~6 m brushwood edge with three lying branches.

## F (fiction)

Which household works which plot, where plots sit relative to the hamlet, and the people in the previews are F. Anchors (`work_row_*`, `sheaf_drop`) are places to stand, not claims about work organisation.

## Historical boundary kept

- Plots, not percentages; one site (Roztoky, second-hand) sets the crop list.
- No straight-balk strip fields, no hay meadow, no flax or legume beds.
- No iron-shod plough furrows; tillage stand-in is ARD-001 (not modelled here, labelled in the brief).
- No visible metal in any model. No fences, signage or museum furniture.

## Original work and third-party inputs

- All geometry, textures and scripts are original project work generated by `source/` (procedural Python painter + Blender bpy generator). No third-party textures, models, fonts or photos are embedded. The system font used for preview captions (macOS Arial) appears only in preview PNGs.
- Licence: **unselected** (owner decision). No public licence is granted.
- `incorporated_resources`: none.

## Fixtures and inputs (read-only; SHA-256 in `checks/fixture_hashes.json`)

| Input | Use |
|---|---|
| SLAV-PERSON-001 r001 `models/person_slav_a.glb` (origin branch `art/slav-person-001-r001` @ `0ea85e59`, PR #198; byte-identical to its `model.glb`) | 1.70 m scale figure in every Godot preview (idle / work / walk poses at fixed times). Fetched with `git fetch origin art/slav-person-001-r001:refs/remotes/origin/art/slav-person-001-r001` and read with `git show`; copied only into the scratch Godot project |
| PERSON-001 r002 `model.glb` | Not rendered; recorded because SLAV-PERSON-001 is the r002 body/rig with Early Slavic appearance |
| FIELD-001 r001 `barley_*.glb` | Barley plot in the plateau demo, height comparison |
| FIELD-002 r001 `wheat_*.glb`, `millet_*.glb` | Naked-wheat plot and millet patch in the plateau demo, height comparison |
| SA11–SA15 reference photos | Viewed only (silhouette comparators) |

Fixtures are never re-exported and are not included in this return.

## Museum use (SB-142)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24, SB-097, that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated. Material listed above as taken from other studio branches is the project's own work from the same project, not a third-party resource.
