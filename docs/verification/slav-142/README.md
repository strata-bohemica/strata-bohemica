# Epocha SLAV — import the v1 GLB set and its licence (SB-142)

Evidence for the card `team/museum-kanban/tasks/SB-142.md`. The museum was imported on base `9929aab`
(`origin/main`) and the checks were run at the head that contains this file. The studio returns are the
`art/returns` tree of `/home/johnny/projects/strata-bohemica-studio` (read-only; nothing in it was changed).

## 1. The selection

`museum/data/asset_manifest.json` lists the 16 SLAV packs of the plan
(`content/research/epochs/plan/early-slavic-plan.md` §2.2) and exactly the 92 models of its v1 set; no
`roofoff`, `hamlet_markers`, `house_state_levelled/grassed`, PIT, WORKSHOP, EXCHANGE, BURIAL, COMB, ADORN,
TEXTILE, WOODWORK or STONE model is imported. The GLB byte total is checked against the plan's figure:

| Pack | Models | Bytes |
|---|---:|---:|
| SLAV-HOUSE-001 | 3 | 1 560 988 |
| SLAV-HOUSE-002 | 5 | 8 819 784 |
| SLAV-OVEN-001 | 6 | 2 075 868 |
| SLAV-INTERIOR-001 | 5 | 2 697 764 |
| SLAV-HOUSEWARE-001 | 8 | 3 763 492 |
| SLAV-PERSON-001 | 4 | 1 668 280 |
| SLAV-POTTERY-001 | 9 | 7 251 380 |
| SLAV-POTTERY-002 | 7 | 4 077 200 |
| SLAV-QUERN-001 | 5 | 2 749 324 |
| SLAV-PIG-001 | 6 | 5 342 040 |
| SLAV-HEN-001 | 4 | 1 118 444 |
| SLAV-FIELD-001 | 5 | 9 570 876 |
| SLAV-WOODLAND-001 | 5 | 6 337 088 |
| SLAV-HAMLET-001 | 6 | 5 281 620 |
| SLAV-BUILD-001 | 5 | 3 192 192 |
| SLAV-IRONKIT-001 | 9 | 131 784 |
| **Total** | **92** | **65 638 124** |

Full import log: `import.log` (83 manifest entries, 16 of them SLAV, `wrote museum/data/assets.json`). The sync was run with
`--allow-anchor-errors` because MED-PLOUGH-001 from an earlier import still has 70 position-less anchor names
(document edit `error`, no SLAV error in the log); no SLAV anchor is in error. Godot 4.5.1 imported the tree
without a script error and `checks/museum_village/run.sh` passed at this head (`slav_import` 48 assertions, all
other suites green). `checks/sync_assets/test_slav_import.py` (7 tests) owns the data side of the same facts.

## 2. Web conversion (`.pck` delta)

Same command and the same 4.5.1 web templates on both trees:

```sh
$GODOT --headless --path . --import --quit   # twice, plus tools/import_settings.py
$GODOT --headless --path . --export-release "Web" build/web/index.html
```

| Tree | `index.pck` |
|---|---:|
| base `9929aab` | 44 465 408 B |
| this head | 62 810 196 B |
| **delta** | **+18 344 788 B (+17.49 MiB)** |

That is 27.9 % of the 65 638 124 B of source GLB: the textures are re-encoded to lossy WebP and the meshes
packed by the import, as the existing assets are.

## 3. Anchors

`Catalogue.anchor` reads the four anchors the card names on all three houses (`house_297x288`,
`house_312x298`, `house_394x366`): `entry_inside` (pit floor y = −0.60 m), `oven_corner`, `bench_1`,
`smoke_vent` (y > 1 m, in the gable). They are model-space points (`frame: model`, no `parent`), so the later
village/homestead cards can place the oven, the bench and the smoke without a house-side adapter. The house
anchors match the imported `asset.json` (`position_m`) to 1e-6 m.

## 4. `sheath_hold` on `knife_convex`

The IRONKIT return ships the adapter in `person_attachment.knife_at_belt`
(`node_name: sheath_hold`, parent `belt_side.R`, translation `[0.03559, 0, -0.07524]`, quaternion
`[-0.056864, -0.356026, -0.09568, 0.927824]`) plus the rule
`knife_convex (Sheathed) = belt_side.R * sheath_hold * inverse(belt_hook)`. The imported `asset.json` and
`catalogue` carry the adapter and both anchors; `checks/museum_village/slav_sheath_hold.json` records the
measurement and `test_slav_import.gd` applies the rule in the engine (the `belt_hook` anchor lands on the
`sheath_hold` node to < 0.0005 mm).

Re-run of the asset's own check on the **imported** GLBs (Python 3 + NumPy 2.5.5, `source/belt_adapter_search.py`
and `source/contact_check.py`, 16 samples per clip in the search / 60 Hz in the contact check):

| Placement | Worst sheath↔body crossing | Min. clearance |
|---|---:|---:|
| `belt_side.R`, no offset (before) | **51.03 mm** | – |
| `belt_side.R * sheath_hold` (after) | **0.00 mm** | 2.70 mm (`carry_walk`, person_slav_b/a) |

The r002 body keeps 0.23 mm minimum clearance. Re-measuring the assembled scene over every clip is SB-147;
this card verifies the adapter data and the rule that places the knife.

## 5. Licence and provenance

The owner decision recorded in SB-097 covers the models of all further epochs (CC BY 4.0 under
`LICENSE-ASSETS.md`). Every imported SLAV pack now carries it in `asset.json` (`own_work_license`) and in a
`## Museum use (SB-142)` section of `PROVENANCE.md`; the studio "unselected" note is marked superseded. The
material the returns list as taken from other studio branches (BUILD, QUERN) is the project's own work from
the same project; no third-party resource is incorporated. The field photographs SA/SB stay comparators only
and are not copied into the museum.

## 6. `_loop` clips and `Helpers`

Godot 4.5.1 imports a clip named `dig_spade_loop` as `dig_spade` and turns its loop on. `tools/sync_assets.py`
now stores the trimmed name (and the four older `count_through_loop`, `suckle_loop`, `graze_loop`,
`peck_loop` entries were renamed with their data references), so `PoseDriver.apply` finds the clip. The BUILD
clips `dig_spade` and `tamp` are checked in the engine, loop mode included.

`Helpers` occurs only in `hamlet_markers.glb`, which the plan marks reference-only and the 92-model selection
excludes. `Catalogue.instantiate` hides any node named `Helpers` (Godot ignores `KHR_node_visibility`), and the
suite checks the guard on a tree that has one; no imported v1 model has such a node.

## 7. Limits

- The `.pck` delta was measured locally on this machine with the 4.5.1 templates; it is not a browser load
  measurement and no FPS claim is made (SB-124/SB-098 own performance).
- The sheath penetration is measured by the asset's own checker on the imported GLBs, not re-implemented in
  GDScript; the assembled contacts of the SLAV scene are SB-147.
- The class-F village layout, the epoch manifest and the craft cards are other cards (SB-143 to SB-146); this
  import only makes the 92 models and their anchors/adapters available.
- `museum/data/assets.json` was not hand-edited: the SLAV entries and `SLAV-HOUSE-002` are the sync output. The
  entries of the other epochs keep the bytes they had (`epoch 1 unchanged`, SB-072); the only other change is the
  four `_loop` clip names. A later full sync will also normalise the older entries to the richer anchor shape
  (frame/source_key), which the code already reads.
