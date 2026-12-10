# TC-EBAYARD-001 · r001

## Basis

Studio inputs at `532e274117cd0264ad7d71bdadd01fa96da2aa92`. Read-only museum fixtures and scene references at `d99a484c5c5e41c62fcc6c146230a6efd1a67b76`. The private source and return GLBs are authored in metres. The proof uses native fixture scale unless described below.

- Museum museum/studies/twin_crowns/walk.tscn, GrindingSlab, Handstone, WinnowingTray and GrainStore nodes. The proof keeps approximately the 10.8 m slab-to-store distance, with illustrative camera-side staging. museum/data/homesteads/early_bronze/hs-01.json reuses the paired grinding action; museum/data/asset_manifest.json lists WORK-001.
- Studio content/research/epochs/plan/early-bronze-plan.md, §2 craft table, Mletí: use WORK-001 for the paired action and the EBA saddle form as a comparator. art/briefs/eba-batch1/EBA-TOOLKIT-001.md, Evidence, EBA-S1 p. 40, settlement grinding stones. content/research/eba/README.md §3.6, EBA-S9 pp. 215, 219, Kučeř cereal grains.
- Studio art/briefs/eba-batch1/EBA-POTTERY-001.md, Later-phase forms (EBA-S1 pp. 45–47): bowls with T-rims and pierced colanders. Their form is supported, flour screening in this particular yard is unverified.
- Studio content/research/epochs/asset-review/B-bronze-hallstatt.md, WORK-001 row: verified pairing, loop and knee-contact caveats. D-medieval-economy-museum.md, THRESH-001 and INTERIOR-001 rows: carrying-tray angle failed and kneeling contact was unverified, respectively. Neither pre-existing animation is used for these props.

## Components

- **quern_seating_pad** · E · the saddle-quern activity is documented. R · shallow packed-earth bedding and local stones are a working fit. F · site, extent and location of the bed.
- **kneeling_surface** · R · two depressions and flattened stalks show repeated kneeling in earth and chaff. F · precise pose, wear and yard location. A built kneeling platform has no evidence here.
- **flour_receiver_insert** · E · cereal processing and T-rim bowl form. R · loose meal collecting below the inward lip, including colour, grain and amount. F · bowl beside the stone. The existing bowl plus this fill replaces the proposed screened receiver.

## Reuse decisions

- `art/returns/bronze-bohemia-opus-v2/WORK-001/r001/models/quern.glb` · Reused as working stone with its original worker_origin and hold geometry.
- `art/returns/bronze-bohemia-opus-v2/WORK-001/r001/models/person_grinding.glb` · Reused paired grinding rig. Two held poses show opposite ends of the stroke; costume is a scale and technique fixture.
- `art/returns/bronze-bohemia-opus-v2/WORK-001/r001/models/handstone.glb` · Reused at the working hand's hold anchor; placed on the tray when stored.
- `art/returns/eba-batch1/EBA-TOOLKIT-001/r001/models/quern_saddle_eba.glb` · Period comparator. The paired WORK-001 stone provides the museum-approved hand travel.
- `art/returns/economy-batch4/THRESH-001/r001/models/winnowing_tray.glb` · Reused flat in the yard. Holds the handstone in the stored layout.
- `art/returns/eba-batch1/EBA-POTTERY-001/r001/models/bowl_trim.glb` · Existing T-rim bowl is the receiver. The new fill sits within its cavity and below the inward lip.
- `art/returns/economy-batch10/INTERIOR-001/r001/models/floor_mat_reed.glb` · The 1.39 × 0.80 m reed mat reaches 95 mm high. A lower, worn courtyard surface preserves the paired knee and saddle heights.
- `art/returns/economy-batch4/THRESH-001/r001/models/sheaf_bundle.glb` · Reused at the field-facing edge of the arrangement.
- `art/returns/eba-batch1/EBA-HOUSE-002/r001/models/shorthouse_8x5.glb` · Existing short store shows the distance from the station to the building.
- `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` · PERSON-001 scale figure appears on the 16 m and 25 m inspection grids.

Fixture hashes, mesh names and reopened bounds are in `checks/fixtures.json`. Fixture geometry and textures appear only in the packed demonstration. Original geometry and pigment colours are project work. Public licence and historical approval remain with the owner.
