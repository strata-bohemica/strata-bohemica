# TC-HILLGATE-001 · r001

## Basis

Studio inputs at `a4dd7932deb6c053b7dee199fc95efcc84d884a7`. Read-only museum fixtures and scene references at `d99a484c5c5e41c62fcc6c146230a6efd1a67b76`. The private source and return GLBs are authored in metres. The proof uses native fixture scale unless described below.

- Studio content/research/epochs/plan/hillfort-age-plan.md, D1 and §2 HILL-RAMPART/HILL-GATE. Dvořáček 2023 p. 558 supports fortification at Stará Kouřim. HILL-GATE-001 brief, Evidence, cites HILL-S15 p. 179 for the lighter bailey palisade comparator at Tismice. The fixture opening and posts are reconstructed.
- Studio art/briefs/hillfort-age-batch2/HILL-RAISE-001.md, Evidence and Required models, classifies skids, rope lifting and joints as R. A plain hewn post, simple sling and loose stone packing avoid a claim of excavated joinery. Asset-review/D-medieval-economy-museum.md records the missing bar_grip in HILL-GATE and 37 author passes in HILL-RAISE.
- Museum museum/data/villages/hillfort_age.json, note and houses, reserves a hypothetical village and describes the T0 layout without a rampart. The studio gate proof is a proposed work scene.

## Components

- **replacement_post_staging** · E · Regional fortification and timber-post comparator. R · Plain shaft, socket and braced staging. F · Replacement episode, dimensions and tilt.
- **rope_haul_layout** · E · No excavated sling or knot identified in the period plan. R · Fibre turns around the staged timber and two trailing leads. F · Length and position.
- **packing_stone_heap** · E · Stone-and-timber fortification comparator in HILL-RAMPART provenance. R · Hand-sized packing stones. F · Heap and intended repair use.

## Reuse decisions

- `art/returns/hillfort-age-batch1/HILL-RAMPART-001/r001/models/bailey_gate.glb` · Native bailey_gate at origin, with its leaf turned on the authored hinge.
- `art/returns/hillfort-age-batch1/HILL-RAMPART-001/r001/models/bailey_ditch_fence_10m.glb` · Existing ten-metre palisade and ditch join at the right edge of the gate module.
- `art/returns/hillfort-age-batch2/HILL-GATE-001/r001/models/bailey_gate_leaf_anim.glb` · Inspected animated leaf. The static proof opens the original gate leaf directly.
- `art/returns/hillfort-age-batch2/HILL-RAISE-001/r001/models/raise_props.glb` · Raise props already include wall logs with notches, skids and a loose coil. Use a distinct angled post, earth socket and slack laid hauling line.
- `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` · PERSON-001 r002 supplies the scale figure in the metre-grid plates.

Fixture hashes, mesh names and reopened bounds are in `checks/fixtures.json`. Fixture geometry and textures appear only in the packed demonstration. Original geometry and pigment colours are project work. Public licence and historical approval remain with the owner.
