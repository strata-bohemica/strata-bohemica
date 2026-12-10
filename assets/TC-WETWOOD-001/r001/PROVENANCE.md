# TC-WETWOOD-001 · r001

## Basis

Studio inputs at `a4dd7932deb6c053b7dee199fc95efcc84d884a7`. Read-only museum fixtures and scene references at `d99a484c5c5e41c62fcc6c146230a6efd1a67b76`. The private source and return GLBs are authored in metres. The proof uses native fixture scale unless described below.

- Museum docs/twin-crowns/README.md, landmarks 13–14, calls for a flood meadow below the terrace and a continuous brook. The 4 m water width follows museum/data/villages/early_state.json, stream.width_m. E here documents project terrain and source fixture geometry.
- Studio art/returns/neolithic-batch1/NEO-LANDSCAPE-001/r001/source/gen_landscape.py, TREES and build_clump, locates two alder stems and a four-stem willow. Review A-neolithic-to-final-eneolithic.md grades the landscape pack U (draft). TC-BANK-001/r001/CHECKS.md measures the exposed bank roots.

## Components

- **multi_stem_base** · E · Three stem positions from the project fixture. R · Tapered collars with spreading root toes. F · Root directions and inundation height.
- **waterline_litter** · E · Floodable meadow in the terrain plan. R · A discontinuous strand of trapped twigs and broad leaves. F · Deposition event and drift direction.
- **raised_root_island** · E · Floodplain context. R · Dry turf crown, damp skirt and sedge tufts. F · Footprint, relief and spacing.
- **grove_floor_distant** · R/F · Combined simplified crown, root and drift silhouette for distant use.

## Reuse decisions

- `art/returns/neolithic-batch1/NEO-LANDSCAPE-001/r001/models/alder_willow_clump.glb` · Retained at native scale at each crown. Foot positions informed the three tapered stools.
- `art/returns/twin-crowns/TC-BANK-001/r001/models/alder_root_fan.glb` · The 4.65 m fan belongs against a cut face. A low radial base is needed on top of a dry island.
- `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` · PERSON-001 r002 supplies the scale figure in the metre-grid plates.

Fixture hashes, mesh names and reopened bounds are in `checks/fixtures.json`. Fixture geometry and textures appear only in the packed demonstration. Original geometry and pigment colours are project work. Public licence and historical approval remain with the owner.
