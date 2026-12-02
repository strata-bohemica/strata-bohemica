# MED-BARN-001 r001 — Provenance

Label: **"Barn, granary and stable — positions after deserted-village relics; forms are reconstruction"**

Status: `provisional_reconstruction`, `scale_basis: project_fit`, `physical_dimensions_m: null`.
Tags: **E** evidence, **R** reconstruction or comparator, **F** fiction or game convenience.

## Evidence and comparators used

| Item | Tag | Source and locator | How it is used |
|---|---|---|---|
| Outbuildings next to the dwelling house; relics hard to identify | E | MED-S1 p. 10 (Horní Lhotka) | Justifies having a farm-building kit at all |
| Plot II: raised circular object in the NE corner, possibly a granary (*sýpka*) | E/R | MED-S3 rp. 10 (Březová Lhota, comparator, phase uncertain) | `granary_round` (form R) |
| Plot II: square object on a stone footing, open towards the house (stable or barn) | E/R | MED-S3 rp. 10 | Stone sill under all log walls; stable door faces the yard |
| Plot IV: two rectangular rear objects, probably a through barn (*průjezdová stodola*) | E/R | MED-S3 rp. 10 | `barn_through` placed across the plot rear |
| Plot VII: barns apparently not drive-through | E/R | MED-S3 rp. 11 | `barn_closed_back` |
| Plot II house: trapezoidal annex on the west, possibly a stable or byre | E/R | MED-S3 rp. 9–10 | Stable as an annex at the store-room end of the farmhouse |
| "Other relics" up to 20/30 × 8/10 m | E | MED-S3 rp. 13, Table 1 | Barn 14 × 8 m stays inside this range |
| Želejov log barn, Kouřim open-air museum | R (post-medieval comparator) | MA07 | Bays, central threshing floor and double doors |
| Research summary | R | `content/research/medieval/settlement-subsistence.md` §3.3 | General context |

## Reconstruction (R)

All forms, construction, heights, doors and fittings are reconstruction (R).

**Barn**
- Bays of horizontal logs with notched corners (courses alternate between long and end walls), on a dry stone sill.
- Threshing floor (*mlat*) 4.5 m wide, of beaten clay.
- Hipped thatch at 50° down to 2.2 m eaves, with shed dormers over 3.0 × 3.2 m double doors.
- Board door leaves with iron strap hinges.
- Fill states: `empty`, `half`, `full` (stepped sheaf stacks), `straw`.

**Granaries**
- `granary_log`: 3 × 3 m log body on four 0.5 m stone blocks, a stone step and a squared-timber step, a lockable board door with an iron hasp and staple, and a pyramid thatch roof.
- `granary_round`: 2.6 m diameter wattle-and-daub drum on a stone base, with a conical thatch roof.

**Stable**
- 6.3 × 4 m, posts with daub panels.
- Two stalls with boards, a board manger with hay, and straw litter.

**Pigsty**
- 3 × 2 m plank walls on posts, a low board door and a board mono-pitch roof.

Checked against the historical boundary: no brick, tiles, dovecotes, hay lofts, gambrel roofs or decoration. The only metal is hinges, hasps and staples.

## Fiction and game convenience (F)

- Fill stacks are stylised stepped courses, narrowed under the roof slopes.
- States are mutually exclusive sibling nodes.
- Anchors are empties.
- Stall groups contain only empty placement markers (`horse_1/2`, `ox_1/2`); host code instances the animals.
- The village layout in the previews is a demo arrangement.

## Inputs, originality and fixtures

**Own work**
- All geometry is generated procedurally by `source/medbarn_geo.py` through `source/gen_barn.py` (Blender bmesh), with no third-party meshes.
- The textures are procedural, made by `source/gen_atlas.py`.

**Adapted from the sibling MED-FARMHOUSE-001 r001** (unmerged, same project, own work)
- `source/gen_atlas.py` and `source/mb_lib.py` are adapted from that job's atlas generator and mesh-builder library. Snapshot hashes are below.
- `medbarn_atlas.png` is the farmhouse atlas extended with new tiles. Rows 0–959 are byte-identical to the farmhouse atlas; only the bottom band changed (see `checks/atlas_compare.json`). This keeps the kit on one shared palette (logs, daub, thatch, stones, boards, clay, straw, sheaf ends).
- The snapshots were taken from the shared checkout before that folder was removed. They are not shipped.

No third-party textures, meshes or fonts are shipped. Godot's default font is used only in the preview captions.

**Preview fixtures** (not authored output; sha256 also in `checks/input_hashes.json`)

| Fixture | Use | sha256 |
|---|---|---|
| PERSON-001 r002 `model.glb` | 1.70 m person stand-in (appearance pending MED-PERSON-001) | f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706 |
| ANIMAL-001 r001 `models/cattle.glb` | Oxen stand-in in the stalls (rest pose) | f4e8ea48ec44c823f0cc7130f4cbea6737814505df61ba0adb3b72feca63f67c |
| MED-FARMHOUSE-001 r001 three_part GLB (unmerged snapshot) | Farmhouse in village views and the stable fit | 7b3727a2b1cedfacfd9f21b0c5bf1dbd373c28042b4bb95f48eab27afc1bfbf8 |
| MED-FARMHOUSE-001 atlas png (snapshot) | Base of `medbarn_atlas` | 1b4ebce0dc914e30571d23925be70831867d352c0afd54143c1297d576ab56a8 |
| MED-FARMHOUSE-001 `gen_atlas.py` (snapshot) | Adapted into `source/gen_atlas.py` | b4d2f02532868615216efdbd8a7fb29819cd5c1cba28441ecf9c0dde2afdbbf7 |
| MED-FARMHOUSE-001 lib (snapshot) | Adapted into `source/mb_lib.py` | 480229f1717686a49baefcd930eef06f413317b1a5f8c0ebbdc4041cb3f966b6 |

The wagon placeholder (a 2.0 × 4.5 m red box) and the loaded-wagon gauge (2.0 × 3.0 m) are Godot preview primitives created in `shot.gd`. They are not shipped as models.

Licence: unselected original project work; the decision rests with the manager/owner.
