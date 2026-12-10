# TC-EBASTORE-001 · r001

## Basis

Studio inputs at `532e274117cd0264ad7d71bdadd01fa96da2aa92`. Read-only museum fixtures and scene references at `d99a484c5c5e41c62fcc6c146230a6efd1a67b76`. The private source and return GLBs are authored in metres. The proof uses native fixture scale unless described below.

- Museum museum/studies/twin_crowns/walk.tscn, GrainStore and StoredSheaf nodes; museum/data/homesteads/early_bronze/hs-05.json, house.model; museum/data/asset_manifest.json, EBA-HOUSE-002. The proof uses the matching roof-off section.
- Studio content/research/epochs/plan/early-bronze-plan.md, §2 inventory and EBA-HOUSE-002; art/briefs/eba-batch1/EBA-HOUSE-002.md, Short house evidence, EBA-S3 p. 103. The footprint has a comparative basis. Entrance, interior and store use are reconstruction.
- Studio content/research/eba/README.md §§3.6, 3.8 and 3.13: Kučeř barley/emmer, EBA-S9 pp. 215, 219; wooden troughs, baskets and vessels, EBA-S1 pp. 62–63. art/briefs/eba-batch2/EBA-STORE-001.md, Evidence: pit storage is supported, sealing details reconstructed.
- Studio art/briefs/eba-batch1/EBA-POTTERY-001.md, Later-phase forms (EBA-S1 pp. 45–47): barrel jars, roughened bodies and deep cylindrical lids with top handles. The type is supported; matching this lid to this jar is a project-fit decision.
- Studio content/research/epochs/asset-review/B-bronze-hallstatt.md, EBA-HOUSE-002, EBA-POTTERY-001 and HAL-PIT-001 rows. The prior carry-contact failure is outside the static jar state here.

## Components

- **grain_trough** · E · wooden troughs and vessels, EBA-S1 pp. 62–63. R · hollowed body, finish, grain use and dimensions. F · portable divider along the west storage bay, replacing the proposed fixed partition.
- **fitted_jar_lid** · E · deep cylindrical handled ceramic lid type, EBA-S1 pp. 45–47. R · flared skirt and fit to the existing storage jar. F · kept on the jar beyond the trough; replaces the proposed tied cover.
- **grain_drawdown_insert** · E · emmer and barley, regional comparator EBA-S9 pp. 215, 219. R · straw colour, scoop hollow, loose grains and fill depth. F · this partially used store.

## Reuse decisions

- `art/returns/eba-batch1/EBA-HOUSE-002/r001/models/shorthouse_8x5.glb` · Museum grain store; full closed exterior inspected for scale and orientation.
- `art/returns/eba-batch1/EBA-HOUSE-002/r001/models/shorthouse_8x5_roofoff.glb` · Used in proof to expose the west storage bay and east entry.
- `art/returns/eba-batch1/EBA-POTTERY-001/r001/models/storage_jar.glb` · Reused at source scale. Barrel width about 0.42 m; the rim radius measures 0.164 m.
- `art/returns/eba-batch1/EBA-POTTERY-001/r001/models/lid_cylindrical.glb` · Reference only. Its 0.100 m inner radius fits the smaller swallowtail pot. New lift-off cap fits the larger jar neck.
- `art/returns/hallstatt-batch1/HAL-PIT-001/r001/models/grain_basket.glb` · Reused as a cross-period scale comparator in the proof. Attribution of its weave to Únětice is unwarranted.
- `art/returns/economy-batch4/THRESH-001/r001/models/sheaf_bundle.glb` · Two existing sheaves occupy the rear storage edge.
- `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` · Proof-only 1.70 m scale rig with a static standing reach.
- `art/returns/economy-batch4/THRESH-001/r001/models/grain_heap_small.glb` · Reference only. Freestanding heap would fill the sides incorrectly; a shallow drawdown insert follows the trough interior.

Fixture hashes, mesh names and reopened bounds are in `checks/fixtures.json`. Fixture geometry and textures appear only in the packed demonstration. Original geometry and pigment colours are project work. Public licence and historical approval remain with the owner.
