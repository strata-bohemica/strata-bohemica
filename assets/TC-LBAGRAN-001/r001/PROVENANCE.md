# TC-LBAGRAN-001 · r001

## Basis

Studio inputs at `c15e46318c2e9b3ba4da014c3223811a3fe986e5`. Read-only museum fixtures and scene references at `d99a484c5c5e41c62fcc6c146230a6efd1a67b76`. The private source and return GLBs are authored in metres. The proof uses native fixture scale unless described below.

- Studio content/research/museum-lba/SB-050-verification.md §3, T1–T4. Cereal chaff, stalks and glume bases are recorded. The deposits do not identify threshing at the site. The floor, handling method and staging remain reconstructions.
- Studio art/briefs/economy-batch4/THRESH-001.md, Purpose and required GLBs. Existing stick, tray, actor and sheaf define the fit.
- Museum museum/data/villages/breznice.json, house 10 (Mlatec), and museum/data/asset_manifest.json THRESH-001 supply the scene and runtime inventory.

## Components

- **sheaf_leaning_frame** · E cereal processing debris. R temporary crossed-stick support for cut bundles. F arrangement and unloading sequence.
- **raised_drying_lath** · E the research records drying as a general processing step (SB-050 P4). R lashed poles and drying on laths. F yard and dimensions.
- **spill_and_chaff_strip** · E chaff and stalk impressions (SB-050 T1–T2). R visible fragment mix. F wind direction, amounts and distribution.

## Reuse decisions

- `art/returns/economy-batch4/THRESH-001/r001/models/person_threshing.glb` · THRESH-001, asset-review/D economy row. Reused two copies of the actor in static thresh and winnow poses. The documented 82.5° idle/winnow transition deviation applies to animated integration.
- `art/returns/economy-batch4/THRESH-001/r001/models/winnowing_tray.glb` · Existing tray and grip_r align with tray_hold on the winnower.
- `art/returns/economy-batch4/THRESH-001/r001/models/beating_stick.glb` · Reused the beating stick and its grip on the threshing actor.
- `art/returns/economy-batch4/THRESH-001/r001/models/threshing_floor_strewn.glb` · Existing strewn floor provides the working surface and worker_origin. The new scatter extends downwind beyond this tile.
- `art/returns/economy-batch4/THRESH-001/r001/models/sheaf_bundle.glb` · Reused the same tied sheaf on both supports and on the floor.
- `art/returns/latene-batch1/LT-STORE-001/r001/models/granary_4post.glb` · LT-STORE-001 author pass. The 3.95 m high four-post La Tène building is a store, while this yard stages open-air processing. Retain the granary in its own period.
- `art/returns/economy-batch9/DRYRACK-001/r001/models/drying_rack_empty.glb` · DRYRACK-001 r001 general hanging rack. The near-2 m rail lacks a low horizontal surface on which the existing cut bundles can rest.
- `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` · PERSON-001 r002, shared human reference in the metre-grid views.

Fixture hashes, mesh names and reopened bounds are in `checks/fixtures.json`. Fixture geometry and textures appear only in the packed demonstration. Original geometry and pigment colours are project work. Public licence and historical approval remain with the owner.
