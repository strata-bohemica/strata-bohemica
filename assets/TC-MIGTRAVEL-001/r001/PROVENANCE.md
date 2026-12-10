# TC-MIGTRAVEL-001 · r001

## Basis

Studio inputs at `51f128b9cffbc24f76bd571b312a7350a342f877`. Read-only museum fixtures and scene references at `d99a484c5c5e41c62fcc6c146230a6efd1a67b76`. The private source and return GLBs are authored in metres. The proof uses native fixture scale unless described below.

- Studio content/research/epochs/plan/migration-period-plan.md, K4–K5 and MIG-POTTERY-001 inventory. Březno supplies a comparator for the inturned bowl. Klučov supplies local finds of both hand-built and wheel-made pottery in graves.
- Studio content/research/migration-period/README.md §3.10, MIG-S1 pp. 158–159, 180–181; art/briefs/migration-period-batch1/MIG-POTTERY-001.md, “Shapes and decoration”. E covers the regional household vessel forms. Travel equipment and packing practice are illustrative.
- Museum museum/data/villages/migration_period.json, houses 1–2 and settlement note. The two-hut farm is hypothetical. Studio C-latene-to-slavic.md, MIG-POTTERY-001, grade B for hand-to-jug contact; this proof uses stationary vessels.

## Components

- **bundle_saddle_pad** · E · forms of pottery in the load only. R · folded textile saddle pad, construction and dimensions. F · packed state and position. Animal fit is unverified.
- **nested_vessel_padding** · E · regional beakers and coarse inturned bowls (MIG-S1 pp. 180–181). R · foot cushion and bent fibre separator. F · this pair packed together.
- **partly_unlashed_load** · E · vessel goods in this stage. R · folded load with a fixed belt and second strap trailing from a stitched attachment. F · exact unloading moment and arrangement.

## Reuse decisions

- `art/returns/economy-batch7/VISIT-001/r001/models/pack_bundle.glb` · Full native VISIT-001 pack sits on the neighbouring pad for scale. Its frame and contents stay in the proof.
- `art/returns/migration-period-batch1/MIG-POTTERY-001/r001/models/bowl_conical_inturned.glb` · Native inturned bowl reused as the outer vessel.
- `art/returns/migration-period-batch1/MIG-POTTERY-001/r001/models/beaker.glb` · Period beaker nested inside the bowl at authored scale.
- `art/returns/migration-period-batch1/MIG-HOUSE-001/r001/models/hut_s_corner_320x280.glb` · Native migration-period small corner hut sets the yard and working distance.
- `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` · Original PERSON-001 scale reference in the proof or metre-grid plates.

Fixture hashes, mesh names and reopened bounds are in `checks/fixtures.json`. Fixture geometry and textures appear only in the packed demonstration. Original geometry and pigment colours are project work. Public licence and historical approval remain with the owner.
