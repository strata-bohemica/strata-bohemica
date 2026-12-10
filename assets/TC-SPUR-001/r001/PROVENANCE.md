# TC-SPUR-001 · r001

## Basis

Studio inputs at `98a06300912c1d59105208b752f0a67d88298093`. Read-only museum fixtures and scene references at `d99a484c5c5e41c62fcc6c146230a6efd1a67b76`. The private source and return GLBs are authored in metres. The proof uses native fixture scale unless described below.

- Museum museum/data/landscape/twin_crowns.json, 2 m height grid. It supplies landscape scale. Bed orientation, local relief and placements in the proof are illustrative.
- art/briefs/twin-crowns/long-run/03/TC-SPUR-001.md sets a 15–30 m game-placement target. The parent TC-BLUFF-001 CHECKS.md supplies a colour and scale comparison.

## Components

- **rib_nose** · R fractured leading end and loose foot stones. F chosen exposure.
- **dip_slope_section** · R stepped face and broad reverse dip. F repeat length and uphill grade.
- **buried_tail** · R thinning beds. F soil contact on the shoulder.
- **rib_distant** · R short assembly reduced to a continuous shell. F camera placement.

## Reuse decisions

- `art/returns/twin-crowns/TC-BLUFF-001/r001/models/bedrock_lip.glb` · TC-BLUFF-001 r001, author pass. Compact cliff lip has no repeatable uphill section.
- `art/returns/twin-crowns/TC-BLUFF-001/r001/models/recessed_ledge.glb` · Author pass. The recessed terrace serves a cliff edge. Retain it for that placement.
- `art/returns/slavic-batch1/SLAV-STONE-001/r001/models/stone_outcrop.glb` · SLAV-STONE-001, asset-review/C reports 31 pass and zero fail. A stone-gathering fixture, without continuous bed profiles.
- `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` · Existing PERSON-001 r002 used at native scale on the metre grid.
- `art/returns/bronze-bohemia-opus-v2/VEG-001/r001/models/oak_summer.glb` · Existing oak canopy and trunk reused at varied sizes around the proof.

Fixture hashes, mesh names and reopened bounds are in `checks/fixtures.json`. Fixture geometry and textures appear only in the packed demonstration. Original geometry and pigment colours are project work. Public licence and historical approval remain with the owner.
