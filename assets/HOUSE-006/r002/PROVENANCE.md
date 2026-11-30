# HOUSE-006 r001 — PROVENANCE

Provisional reconstruction (R with F details) of the Ha C house from Hradiště u Písku, adapted into the museum's house kit. **Not a plan of a Březnice house.** Footprint, two rooms, central ridge partition and pebble hearth are R (transferred from another site); wall fill, roof form, heights, door and furnishing are F/R.

## Evidence and how it was used

The implementation did not re-read the primary publication. The values below are taken from the studio research record `content/research/museum-lba/EPOCH-2-settlement.md`, which cites Fröhlich 2001 and APČ 6.

| Part | Class | Basis |
|---|---|---|
| Outer footprint 8.4 × 4.7 m; long axis; two rooms; central partition carries the ridge | R | Fröhlich 2001, 119 (N6, N7, N10); SB-068; brief SB-076 |
| North room about 4.7 m, south room about 3.7 m | R | Fröhlich 2001, 119 (N10) |
| Pebble hearth in the north room, roughly central | E existence / R position | Fröhlich 2001, 119–120, table 3 (N11); the model's 0.9 × 0.7 m paved spot is R |
| Post-built above-ground house; larger posts in the south | E (post-holes) / R (diameters) | Fröhlich 2001, 119–120 (N7, N8); diameters are F |
| Saddle roof, wall fill, wall height, thatch, door, bench, store spots, irregular timber | R/F | SB-076; common house kit (HOUSE-005 r002) conventions; no Březnice house plan exists |
| Two entrances in the beveled corners (source) | not modelled | The museum kit uses one door for the worker path; this is a known simplification, F |

## Generation

The model was produced with the same deterministic procedural generator as HOUSE-005 r002 (bpy 5.0.1, Python 3.11, seeded). Only the type parameters differ: footprint, partition, hearth, anchors and the HOUSE-006 identity. Geometry is original procedural work; no third-party mesh or texture was incorporated. The three finishes share the geometry and anchors.

- Triangle budget: 5000 (type B / SB-076); each finish is 4648 triangles.
- Node names and anchors: `Wall`, `Frame`, `Roof`, `DoorRecess`; `entry`, `door_inside`, `interior_center`, `hearth_spot`, `store_spot_1..3`, `label_anchor`.
- Heights: ridge top 4.94 m, eave 2.2 m; door 1.75 × 0.85 m. These are F.

## Limits

The source describes two entrances in beveled corners; the model has one door. No floor mesh is shipped (the terrain is the floor). The hearth is a paved spot, not a reconstructed fire installation. The model is a project-fit reconstruction for the museum scene, not a measured survey.
