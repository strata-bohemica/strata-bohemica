# LT-HOUSE-002 — changelog

## r001 (2026-11-07)

First return for brief `art/briefs/latene-batch1/LT-HOUSE-002.md` (La Tène batch 1, priority 3).

**Added**
- `models/house_12x6.glb`: 12 × 6 m two-aisled post-built house. Wattle-and-daub walls with a `Limewash` patch, hipped thatch, south door with a plank leaf, partition, fired hearth slab, 19 anchors.
- `models/house_12x6_beam.glb`: horizontal-beam wall variant (same plan, roof, interior and anchors).
- `models/house_12x6_roofoff.glb`: without `Roof` and `RoofFrame_upper`.
- `models/house_states.glb`: `State_Frame`, `State_Wattle`, `State_Old`, `State_Ruin` (mutually exclusive).
- `models/shed_3x3.glb`: four-post shed, wattle on three sides, single-pitch roof, open front.
- Reproducible Blender generator, editable `.blend`, independent GLB, Blender, Godot and contact checks, Blender stills, 43 Godot GPU captures, state strip, GIF and MP4.

**Deviations / interpretations**
- **D1 eaves.** “Eaves c. 1.9 m” is read as the thatch drip edge (1.84 m underside, 2.20 m top). The wall plates sit at 2.38 m, so a 1.70 m person passes the 1.80 m door under the drip edge.
- **D2 roof-off.** The walls already end at the eaves line (wall plates; a hipped roof has no gables). The ridge posts are cut at 2.60 m in the same cut-away. Wallplates and tie beams are kept, so `chain_hook` is the same in all three house GLBs.
- **D3** LT-HOUSE-001 is not merged. The village views use HOUSE-001 r001, labelled “LBA fixture, scale only”, plus the kit shed.
- **D4** LT-PERSON-001 has no PR. PERSON-001 r002 is a labelled stand-in.
- **D5** `quern_spot_inside` is in the north-west corner of the east room, beside the partition. That spot is visible from the standard village angle and is clear of the door leaf. The brief only says “east room corner”.
- **D6** The economy-batch4 README and the economy research were not checked out at the dispatch paths. They were read with `git show` from local branches (see PROVENANCE). No git state was changed.
- The repo intake tool `tools/inspect_asset.py` was not used (it does not know the batch IDs) and was not edited. Independent measurements are in `checks/`.
