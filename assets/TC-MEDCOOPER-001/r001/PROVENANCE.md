# TC-MEDCOOPER-001 · r001

## Basis

Studio inputs at `c54531b48d91b71854126b7ff14660b52e2e5dbd`. Read-only museum fixtures and scene references at `d99a484c5c5e41c62fcc6c146230a6efd1a67b76`. The private source and return GLBs are authored in metres. The proof uses native fixture scale unless described below.

- Studio content/research/medieval/people-crafts.md §4.6 records a wooden barrel lid from a 14th-century town pit at České Budějovice (MED-B2 p. 630). The same section labels the coopered household forms reconstructed. No rural cooper's workshop is established by the lid.
- Studio content/research/epochs/plan/high-medieval-crafts.md §2, woodworking, and high-medieval-plan.md §3 treat wood processing as inferred for this village. art/briefs/medieval-batch2/MED-HOUSEWARE-001.md, Evidence and Required GLBs, specifies finished vessels and wooden hoops as reconstructions. The split stock, peg former and sequence shown here are illustrative craft mechanics.
- Museum museum/data/villages/high_medieval.json and museum/data/homesteads/high_medieval/hs-02.json identify the farmyard and three-part house context. museum/data/crafts/high_medieval/woodworking.json uses a chopping block and axe. The bay is a fictional allocation of yard space.
- Studio content/research/epochs/asset-review/D-medieval-economy-museum.md MED-HOUSEWARE-001 row flags a back-basket strap contact issue. The proof uses the barrel and empty bucket. The MED-FARMHOUSE-001 row records the native building dimensions and unverified oven poses.

## Components

- **stave_seasoning_stack** · E · Town barrel-lid comparator establishes the vessel context. R · Tapered and hollowed staves on cross-bearers with separating slips. F · Stock size, species, drying arrangement and owner.
- **hoop_forming_block** · E · The finished project barrel carries hoops. R · A split wooden band bends round a plain disk on a peg bench. F · The former, leg arrangement and work height. No dated tool of this configuration has been identified.
- **half_raised_cask** · E · Barrel lid comparator only. R · Thirteen shaped staves stand within a raising hoop, one loose stave beside the opening. F · Joinery, raising order and shell dimensions.

## Reuse decisions

- `art/returns/medieval-batch2/MED-HOUSEWARE-001/r001/models/bucket_coopered.glb` · Finished hoop-and-stave bucket, placed empty beside the stack.
- `art/returns/medieval-batch2/MED-HOUSEWARE-001/r001/models/barrel_small.glb` · Use the finished 0.60 m barrel as product comparator.
- `art/returns/latene-batch2/LT-WOODWORK-001/r001/models/bucket_stave.glb` · Earlier-period complete bucket. The studio needs loose curved stock and an open raising state.
- `art/returns/medieval-batch1/MED-FARMHOUSE-001/r001/models/farmhouse_three_part_roofoff.glb` · Use the roof-off three-part house to locate the yard doorway and test the approach.
- `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` · PERSON-001 r002 stands on the worker side of the forming bench, frozen in an idle pose.

Fixture hashes, mesh names and reopened bounds are in `checks/fixtures.json`. Fixture geometry and textures appear only in the packed demonstration. Original geometry and pigment colours are project work. Public licence and historical approval remain with the owner.
