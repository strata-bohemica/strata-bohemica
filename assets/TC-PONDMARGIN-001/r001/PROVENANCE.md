# TC-PONDMARGIN-001 · r001

## Basis

Studio inputs at `c54531b48d91b71854126b7ff14660b52e2e5dbd`. Read-only museum fixtures and scene references at `d99a484c5c5e41c62fcc6c146230a6efd1a67b76`. The private source and return GLBs are authored in metres. The proof uses native fixture scale unless described below.

- Museum docs/twin-crowns/README.md landmark 9 reserves a future impoundment above the bridge. museum/data/villages/high_medieval.json, pond, calls the common pond a reconstruction.
- Studio content/research/epochs/plan/high-medieval-plan.md M15 records water tanks at Horní Lhotka (MED-S1 pp. 4–5, 8–9). Neither a surveyed silt pattern nor local rhizome species is established.
- Studio art/returns/medieval-batch1/MED-VILLAGE-001/r001/source/village_design.py, POND_BASIN and POND_WATER_LOW/FULL, and the reopened village_green_pond control the fitted bank. content/research/epochs/asset-review/D-medieval-economy-museum.md MED-VILLAGE-001 row flags the flat terrain texture. VEG-001 r001 CHECKS.md records 80 triangles for grass_wet.

## Components

- **drawdown_crack_patch** · E · Project pond levels and basin. R · Shrinkage seams split a sloping skin of silt into irregular plates. F · Extent, individual cracks and placement.
- **reed_rhizome_edge** · E · Project wet-margin context. R · Patchy blades rise above jointed underground stems laid bare at the receding edge. F · Species, clump spacing and season.
- **strandline_belt** · E · Upper pond state in the project fixture. R · Broken lengths of pale stems and driftwood lie along the former margin. F · Deposit extent and duration.
- **drawdown_bank_distant** · E · Same project basin. R · Coarser cracked surface, blade groups and strandline arcs preserve the bank silhouette. F · Switch distance.

## Reuse decisions

- `art/returns/medieval-batch1/MED-VILLAGE-001/r001/models/village_green_pond.glb` · Retain the basin and both original mutually exclusive water surfaces. The eroded skin is fitted to the south arc.
- `art/returns/bronze-bohemia-opus-v2/VEG-001/r001/models/grass_wet.glb` · The 0.42 m wet grass uses masked cards. At household distance its dark cards obscured the strandline in the first proof. Retain it for separate broad wetland dressing. The new fringe needs solid blades and exposed runners.
- `art/returns/twin-crowns-long/TC-BACKWATER-001/r001/models/silty_shelf.glb` · Existing moulded shelf curves around a backwater plug. It suits that abandoned bend and lacks shrinkage polygons or a former pond waterline.
- `art/returns/neolithic-batch1/NEO-LANDSCAPE-001/r001/models/alder_willow_clump.glb` · Alder clumps frame the far bank for the approach view.
- `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` · PERSON-001 r002 in both metre-grid views.

Fixture hashes, mesh names and reopened bounds are in `checks/fixtures.json`. Fixture geometry and textures appear only in the packed demonstration. Original geometry and pigment colours are project work. Public licence and historical approval remain with the owner.
