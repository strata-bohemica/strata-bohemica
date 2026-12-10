# TC-MILLBANK-001 · r001

## Basis

Studio inputs at `c54531b48d91b71854126b7ff14660b52e2e5dbd`. Read-only museum fixtures and scene references at `d99a484c5c5e41c62fcc6c146230a6efd1a67b76`. The private source and return GLBs are authored in metres. The proof uses native fixture scale unless described below.

- Museum docs/twin-crowns/README.md landmark 10 reserves a supply channel and tailrace downstream of the bridge. museum/data/villages/high_medieval.json selects MED-MILL-001/mill_house.
- Studio content/research/medieval/settlement-subsistence.md §3.10, MED-S2 pp. 119, 124–125, 129. Side channels and a working platform at Ve spáleném prompted a mill hypothesis. The wheel is a reconstruction. The particular service equipment has no excavated prototype here.
- Studio art/briefs/medieval-batch1/MED-MILL-001.md, Design and Anchors. The original fixture CHECKS.md and checks/terrain_cut.json give the 1.2 m channel, wheel sweep, cut margins and two water levels. content/research/epochs/asset-review/D-medieval-economy-museum.md, MED-MILL-001 row, notes the previous terrain proof was provisional.

## Components

- **leat_inspection_landing** · E · Regional waterworks and project race. R · Cross-planked landing on bearers with guide cheeks and one bank-side rail. F · Service position and joinery.
- **removable_debris_screen** · E · Existing channel width is measured project geometry. R · Open timber grille with a raised handle and a vertical lift. F · Rack pitch, section and siting.
- **tailwater_scour_toe** · E · Regional use of stone in waterworks. R · Graded stones and pegged lengths of timber along the receiving bank. F · Local bedding and wear.
- **mill_service_distant** · E · Project landing and race alignment. R · Seven deck boards, an open rail and coarse toe stones retain the two bankside silhouettes. F · Switching distance.

## Reuse decisions

- `art/returns/medieval-batch1/MED-MILL-001/r001/models/mill_house.glb` · Native wheel, chute and tailrace locate this assembly. Use the thatch state.
- `art/returns/medieval-batch1/MED-MILL-001/r001/models/mill_leat_weir.glb` · Reuse the existing intake, weir, sluice and channel at its shared origin. This screen lifts separately at the landing.
- `art/returns/medieval-batch1/MED-MILL-001/r001/models/mill_pond_dam.glb` · Optional upstream impoundment at the same origin. The crest and dam already exist. Omitted from the short service reach.
- `art/returns/neolithic-batch1/NEO-LANDSCAPE-001/r001/models/alder_willow_clump.glb` · Existing foliage frames the 75 m approach.
- `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` · PERSON-001 r002 supplies worker scale on the landing.

Fixture hashes, mesh names and reopened bounds are in `checks/fixtures.json`. Fixture geometry and textures appear only in the packed demonstration. Original geometry and pigment colours are project work. Public licence and historical approval remain with the owner.
