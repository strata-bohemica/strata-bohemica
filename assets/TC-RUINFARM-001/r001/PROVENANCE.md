# TC-RUINFARM-001 · r001

## Basis

Studio inputs at `c54531b48d91b71854126b7ff14660b52e2e5dbd`. Read-only museum fixtures and scene references at `d99a484c5c5e41c62fcc6c146230a6efd1a67b76`. The private source and return GLBs are authored in metres. The proof uses native fixture scale unless described below.

- Studio content/research/epochs/plan/late-medieval-plan.md §1, S1 and S6, distinguishes the settlement layout from the present-day platform and cut traces. S6 is marked for verification. art/briefs/late-medieval-batch1/LMED-RUIN-001.md, Evidence and States, cites Horní Lhotka (LMED-S1 pp. 4, 9) and the low stone-footing comparator at Březová Lhota (LMED-S2 report pp. 9, 13). Its salvage sequences and intermediate states are reconstructions.
- Studio content/research/epochs/plan/high-medieval-research-gaps-01a.md §2, Construction and Hearth, records Klír 2008 pp. 167, 183–184: some low stone footings beneath timber, and corner ovens at Kří. The oven material and exact floor construction remain unspecified. The exposed clay and wear in this scene are interpretations.
- Studio art/briefs/medieval-batch1/MED-FARMHOUSE-001.md and the MED-FARMHOUSE-001 and LMED-RUIN-001 r001 asset.json anchors establish the shared house plan. content/research/epochs/asset-review/D-medieval-economy-museum.md, LMED-RUIN-001 row, notes earlier footprint comparisons used unmerged returns. Here the finished fixture and vacant platform are both reopened at the same origin.
- Museum museum/data/villages/late_medieval.json, houses 1–3, describes fictional epilogue platforms on a 500 m disc. museum/data/villages/high_medieval.json and homesteads/high_medieval/hs-02.json provide the occupied three-part house context. No claim is made for a particular museum plot.

## Components

- **threshold_settlement** · E · Project doorway on the +X yard wall. R · Low trodden entry with worn stones between two turf shoulders. F · Wear, paving and final arrangement.
- **robbed_sill_line** · E · Regional low stone-footing comparator and the project house footprint. R · Intermittent footing stones and low turf retaining parts of the long wall and two returns. F · Robbing sequence, extent and stone spacing.
- **collapsed_oven_apron** · E · Corner ovens at the Kří comparator and the occupied project oven position. R · An incomplete fired-clay lip, dark hearth bed and fallen fragments at the mouth. F · Material, fracture pattern and stage of abandonment.

## Reuse decisions

- `art/returns/late-medieval-batch1/LMED-RUIN-001/r001/models/ruin_granary_platform.glb` · A compact granary platform already exists. Its 5 × 5 m bounds and building function do not fit a domestic doorway and hearth together.
- `art/returns/late-medieval-batch1/LMED-RUIN-001/r001/models/ruin_farmhouse_platform.glb` · Reuse the existing full farmhouse platform. The low trace meshes are fitted to its Base; retain its original vegetation and door/hearth anchor positions.
- `art/returns/medieval-batch1/MED-FARMHOUSE-001/r001/models/farmhouse_three_part_roofoff.glb` · Occupied comparison uses the original three-part roof-off house at the same origin and yaw.
- `art/returns/medieval-batch1/MED-DESERT-001/r001/models/desert_plot_ruin_mounds.glb` · The existing deserted plot combines whole-plot mounds with other remains. Retain for broad village dressing.
- `art/returns/late-medieval-batch1/LMED-RUIN-001/r001/models/ruin_debris_set.glb` · The debris set includes loose hearth stones, wood and clay clusters. Retain for scattered debris; the new crescent and worn apron occupy the original oven corner.
- `art/returns/neolithic-batch1/NEO-LANDSCAPE-001/r001/models/alder_willow_clump.glb` · Existing foliage frames the surrounding plot in the scene proof.
- `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` · PERSON-001 r002 provides a surveyor-sized standing figure and the two scale plates.

Fixture hashes, mesh names and reopened bounds are in `checks/fixtures.json`. Fixture geometry and textures appear only in the packed demonstration. Original geometry and pigment colours are project work. Public licence and historical approval remain with the owner.
