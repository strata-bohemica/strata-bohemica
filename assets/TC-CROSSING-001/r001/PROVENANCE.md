# TC-CROSSING-001 · r001

## Basis

Studio inputs at `c15e46318c2e9b3ba4da014c3223811a3fe986e5`. Read-only museum fixtures and scene references at `d99a484c5c5e41c62fcc6c146230a6efd1a67b76`. The private source and return GLBs are authored in metres. The proof uses native fixture scale unless described below.

- Museum docs/twin-crowns/README.md, landmark 8, reserves the eastern reach for a later timber crossing. Placement and construction are hypothetical.
- Museum checks/museum_village/test_shared_landscape.gd, epoch-switch ford assertion at X 345, Z −124, and museum/data/landscape/twin_crowns.json supply the measured terrain datum. The proof samples the same grid bilinearly.
- Museum docs/twin-crowns/export_valley.py, ford_bed, and checks/museum_village/test_twin_crowns_walk.gd supply the local water profile. museum/data/villages/breznice.json supplies the 4 m brook width.

## Components

- **timber_sill_seat** · E project landmark calls for timber. R hewn bearing and end pins. F positions and size.
- **dry_stone_toe** · R loose coursed stone shoulder under the seat. F courses and extent.
- **raised_approach_fill** · R raised earth causeway with a worn walking crown and grass margins. F grade and length.
- **abutment_distant** · R simplified one-bank assembly. F mirrored placement at the proposed site.

## Reuse decisions

- `art/returns/neolithic-batch1/NEO-LANDSCAPE-001/r001/models/brook_ford_4m.glb` · NEO-LANDSCAPE-001 CHECKS, brook ford row, author pass. Reopened the shallow tile and Water node. Retain the loose-stone ford for early epochs. The approaches fit the larger Twin Crowns survey.
- `art/returns/eneolithic-batch1/ENE-PALISADE-001/r001/models/ditch_causeway.glb` · ENE-PALISADE-001 ditch causeway spans an enclosure ditch and fills the passage. This crossing needs an open water span.
- `art/returns/latene-batch1/LT-ENCLOSURE-001/r001/models/bank_ditch_entrance.glb` · LT-ENCLOSURE-001 CHECKS, entrance and bridge contact rows, author pass. The 0.12 m deck is integral to the bank-and-ditch entrance. Retain it for the enclosure.
- `art/returns/bronze-bohemia-opus-v2/VEG-001/r001/models/oak_summer.glb` · Existing summer oak provides canopy scale outside the seats.
- `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` · PERSON-001 r002, shared human reference in the metre-grid views.

Fixture hashes, mesh names and reopened bounds are in `checks/fixtures.json`. Fixture geometry and textures appear only in the packed demonstration. Original geometry and pigment colours are project work. Public licence and historical approval remain with the owner.
