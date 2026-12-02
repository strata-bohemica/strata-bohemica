# MED-BARN-001 — Changelog

## r001 (first return)

Brief: `art/briefs/medieval-batch1/MED-BARN-001.md` r001, "Barn with threshing floor, raised granary, stable/byre lean-to; fill states".

### Added

**Models (8 GLBs, all inside budget)**

| Model | Description |
|---|---|
| `barn_through` | 14 × 8 m log barn with a 4.5 m threshing floor and double doors on both long sides (each with open/closed nodes). Fill nodes `fill_empty/half/full/straw` |
| `barn_through_roofoff` | The same barn without the roof, for viewing the interior and fill states |
| `barn_closed_back` | Doors on one side only |
| `granary_log` | Raised 3 × 3 m log granary with a pyramid thatch roof and `door_closed/open` nodes |
| `granary_round` | 2.6 m wattle-and-daub drum on a stone base with a conical thatch roof |
| `stable_leanto` / `stable_leanto_roofoff` | 6.3 × 4 m post-and-daub stable: two stalls, manger, litter, door. State groups `stalls_empty/two_horses/two_oxen` hold placement markers only |
| `pigsty` | Optional 3 × 2 m plank sty with a low door |

**Other additions**
- **Atlas:** `medbarn_atlas` (1024²) is the MED-FARMHOUSE-001 atlas plus three new tiles (`sheaf_end`, `ears`, `straw_loose`) in its spare band at y 960–1023. The kit uses one material.
- **Anchors:** all brief anchors, plus `pig_spot` and `sty_door` on the pigsty.
- **Source and checks:** procedural sources, an independent GLB inspector, a Godot check probe and preview scripts, a determinism check, and the previews and GIFs.

### Deviations from the brief

1. **Stable form.** The stable "lean-to" is a gabled annex that continues the farmhouse roof 0.30 m lower. A mono-pitch roof against the 6.3 m gable would be too flat for thatch.
2. **Closed-back barn.** `barn_closed_back` has no `door_back`, and its `wagon_stop` faces +Z (the wagon backs in).
3. **Tie beams.** There are no mid-bay tie beams, so the full stacks clear the roof structure.
4. **Full stacks.** Full stacks are stylised stepped courses.
5. **Stand-ins and fixtures.**
   - Horses are represented by markers only (MED-HORSE-001 pending); ANIMAL-001 cattle stand in for oxen.
   - People are PERSON r002 stand-ins.
   - The farmhouse in previews is a snapshot of the unmerged MED-FARMHOUSE-001 r001.
6. **Pigsty anchors.** The pigsty has extra anchors (`pig_spot`, `sty_door`) that the brief does not list.

### Fixed during development, before submission

- **Round granary seam.** The last segment's mid-angle wrapped around, which flipped faces and left a gap in the cone.
- **Shed dormer sign error.** The dormer slab floated outside the eave.
- **Stack clearance.** Full stacks intersected the tie beams and hip rafters. Fixed by removing the mid-bay ties and raising the stack roof clearance to 0.40 m.
