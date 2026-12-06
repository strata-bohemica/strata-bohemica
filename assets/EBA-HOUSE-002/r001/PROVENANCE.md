# EBA-HOUSE-002 r001 — provenance

**Job.** Short post house (8 × 5 m), foundation-trench house (10 × 6 m) and sunken workshop for the Early Bronze Age (later Únětice, “around 1900 BCE”) chapter. Brief `art/briefs/eba-batch1/EBA-HOUSE-002.md` with the batch README; contract `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` + `RETURN.md`; kit spec 2.0. Status: draft / `provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null`. Technical completion and historical acceptance are separate manager decisions.

## Evidence used (E / R / F kept apart)

Source IDs are those of the research note `content/research/eba/README.md` (§1.1). All page locators below are the ones the research note and the brief quote; no source was re-read for this job, and no figure was measured off a drawing.

| Element in the kit | Label | Source / locator | How it is used |
|---|---|---|---|
| Short post house about **8 × 5 m** with woven, daubed walls, in a row along a fortification at Plotiště nad Labem (later Únětice) | **E**, east Bohemian comparator, preliminary reports | EBA-S3 p. 103, citing Rybová – Vokolek 1964; 1966; Vokolek 1993 | `shorthouse_8x5` wall-post centres measured at **8.011 × 5.004 m**; wattle core with near-complete daub. The fortification/row context is **not** modelled. |
| Rectangular houses defined by **foundation trenches**, about **10 × 6 m** (three at Vliněves, one at Vraný) | **E**, Central Bohemian comparator | EBA-S1 p. 38 | `trenchhouse_10x6` measured at **10.003 × 6.001 m** (corner-post centres). The wall *construction* in the trench (vertical split planks) is **R**. |
| Sunken features are rarer, not clearly dwellings, often read as workshops | **E** (observation) / **R** (function) | EBA-S1 pp. 37–38 | The sunken building has work and store anchors only — no sleeping place, no dwelling furniture. |
| **Hlízov**: elliptical **480 × 324 cm**, floor smoothed and **fired red** at 170 cm below the surface, **hearth in the east part**, much pottery; function unclear, perhaps a round “cellar” | **E** (Kolín / Kutná Hora area; district given both ways, research §9 Q10) | EBA-S1 p. 38; EBA-S3 p. 105 | Pit rim measured at **4.80 × 3.20 m**; red-fired floor texture; hearth ring at the east end (`hearth_spot` x = +1.55 m). Pottery is left to the pottery kits. |
| Lomazice sunken hut 3.20 × 2.40 m; Bílina sunken feature with **four corner posts**; Vinoř **stepped**, about 6 m, with a hearth, read as a production feature (pottery?) | **E**, comparators | EBA-S1 pp. 37–38 | Four corner posts (Bílina) and a stepped entry (Vinoř) are combined with the Hlízov plan. The combination itself is **R**. |
| Little daub and no loam pits on Únětice sites; plank/groove walls possible | **E** (absence) / **R** | EBA-S3 pp. 100–101 | Supports offering the plank-walled trench house beside the daubed short house. |
| Hlízov's seven human skeletons; burials in or near houses | **E** — **excluded** | EBA-S1 p. 38; research §8 | Nothing of this is modelled or hinted at. |

**Reconstruction (R), all editable.**

- *Short house:* posts c. 0.18 m at c. 0.67 m (measured 0.664–0.669 m on the south wall); wall plates and tie beams; two ridge posts and an east-gable king post; gabled thatch at 38°, 0.28 m thick, eave edge **1.78 m**, ridge **4.57 m** (brief: eaves about 1.8 m, ridge about 4.5 m); daubed gable infill; door in the east gable (**0.94 × 1.78 m** clear) with an open split-plank leaf; trodden loam floor; stone-ringed hearth (KILN-001 `hearth_base` proportions, scaled down).
- *Trench house:* vertical split planks set 0.30 m into a trench, darker backfill strip flush with the ground, corner and door-jamb posts, three ridge posts plus a king post, same roof logic (eave edge 1.78 m, ridge 4.96 m), plank gables, east door **1.02 × 1.80 m** clear, hearth.
- *Sunken workshop:* **game depth 1.0 m below the ancient surface**. This is shallower than Hlízov's 1.70 m below the *modern* surface because the ancient surface was higher and for readability (brief instruction; Hlízov's depth is not reproduced). Slight batter of the walls (floor 4.50 × 2.90 m); trodden spoil lip; three earth treads with split-board risers on the west (rises 0.25–0.28 m incl. the lip); hearth ring on the fired floor; four corner posts outside the pit carrying N/S beams, 12 poles and a thatch slab as a low pent roof (17°, top 3.16 m, south eave c. 1.62 m above the ground). **No roof is evidenced over sunken features.** The sides are left open.
- *Abandoned state:* half filled (fill surface −0.62 m at the centre against the −1.00 m floor), slumped rim, collapsed thatch and fallen poles/beams, one leaning post, two stumps, one fallen post. This is an interval illustration following framework §1.5 and LAND-002, not a recorded fill sequence.
- *Anchors:* every anchor position is a game-fit choice.

**Fiction (F).** Who uses the short house (small household or outbuilding), which craft runs in the workshop (pottery firing or small-scale casting — brief: either), the people and their placement in the hamlet.

**Historical boundary kept.** Dimensions follow the comparators. Superstructures are R and labelled as such in every Godot still (“Short post house after Plotiště preliminary reports (east Bohemia)”; “Sunken work building — form after Hlízov and other Únětice features; roof is reconstruction”). The sunken building is not presented as a dwelling. No human remains, no burial, no metal objects, no kiln dome. KILN-001 `fire_lit` appears only as an open fire on the hearth ring in previews (economy research: open/pit firing; kilns not attested).

**Reference images.** None of `content/research/eba/references/EB01–EB16` shows a sunken feature or a short house; the brief cites none. No reference pixels were used anywhere.

## Original and third-party inputs

- **Original project work (this job):** all geometry, the procedural atlas `source/textures/ebahouse2_atlas.png` (numpy noise; no photographs), all scripts in `source/`. Licence: **unselected** — manager/owner decision.
- **Adapted project code (same project and batch, unmerged):** `kit_geom.py`, `kit_atlas.py`, parts of `kit_parts.py`, `inspect_glb.py`, `verify_reimport.py`, the Godot scripts and `write_asset.py` were adapted from EBA-HOUSE-001 r001, read-only from commit `8d42ebee4936e296b2350db9249ab475fd415f30` (PR branch `art/eba-house-001-r001`; the branch ref was later removed from this clone, the commit object stayed readable). The atlas shares its look with that kit on purpose.
- **Read-only fixtures (never re-exported):** PERSON-001 r002 (1.70 m stand-in, labelled “appearance pending EBA-PERSON-001”), POT-001 r001, HOUSE-001 r001 (LBA, scale only), KILN-001 r001 `fire_lit.glb`, and EBA-HOUSE-001 r001 `longhouse_21m.glb` (unmerged; one extra comparison still only). SHA-256 values are in `checks/input_hashes.json` and `asset.json → fixture_hashes`.
- **EBA-PERSON-001:** not used. `git fetch origin art/eba-person-001-r001` failed (remote not reachable from this clone) and no local ref existed, so PERSON r002 is the stand-in. The rigs are identical.
- **Third-party media:** none.

## Museum use (T0 import)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24 that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated (`incorporated_resources` is empty). Reference photographs listed above were viewed only.
- **Models copied:** only the house models one epoch village needs for its first, empty step; the other models of this asset stay in the studio.
