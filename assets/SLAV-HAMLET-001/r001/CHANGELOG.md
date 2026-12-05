# SLAV-HAMLET-001 — changelog

## r001 (first return)

**Brief:** `art/briefs/slavic-batch1/SLAV-HAMLET-001.md`. The folder README and the bronze-bohemia-opus-v2 COMMON/RETURN contract also apply.

### Delivered

- **`models/hamlet_layout.json`.** Layout data in the LAND-001 zone B frame. It covers:
  - three standing houses H1, H2 and H3 at the measured pit sizes, 17.0–18.6 m apart and square to the grid;
  - H0, levelled, 4 m north-west of H2;
  - H4, the new pit, 3 m east of H0;
  - the grain pit, clay pit and refuse hollow;
  - fresh and weathered spoil heaps, the stone stack and three woodpiles;
  - the gathering spot, pig and hen spots, entries and the spoil drop;
  - path polylines to the brook (zone A) and the plateau (zone D), continuing along LAND-001 `path_node_*`;
  - 17 path-piece placements, ground-hole rectangles, and LAND-001 terrain heights for every anchor and joint.
- **Models.**

  | File | Triangles |
  |---|---|
  | `spoil_heap_fresh.glb` | 416 |
  | `spoil_heap_weathered.glb` | 320 |
  | `refuse_hollow.glb` | 888 (cards MASK) |
  | `path_segments.glb` | straight 128, curve 128, fork 221 |
  | `woodpile_oven.glb` | 536 |
  | `stone_stack.glb` | 336 |
  | `hamlet_markers.glb` | 48 (helper outline) + empties for every brief anchor |

- **`source/hamlet_demo.tscn`.** The layout with the kit, labelled placeholder houses and pits, three SLAV-PERSON-001 r001 villagers and HOUSE-001 r001 (“LBA fixture, scale only”).
- **Previews.**
  - Six standard stills.
  - Village views at ortho 25, 16 (two framings) and 40, each with grid and clean versions.
  - A top view with the 40 m square and cardinal grid.
  - The comparison with the LT-FARM-001 layout.
  - LAND-001 terrain views.
  - Path chain and seams; contact and culling close-ups; the heap state GIF.

### Deviations

- **Houses and pits.** SLAV-HOUSE-001/002 and SLAV-PIT-001 are not returned yet. The demo uses labelled placeholder primitives of the exact pit footprints. The all-houses triangle total is an estimate from the brief ceilings.
- **Brief readings.** “4 m north-west of H2” is read as 4 m of corner-to-corner clearance on the NW diagonal. “3 m beside H0” is read as a 3 m edge gap, to the east.
- **One file for three path pieces.** `path_segments.glb` keeps the three pieces as mutually exclusive siblings at one origin; the host shows one per instance.
- **Hidden helpers.** No core glTF way exists, and Godot 4.5.1 ignores KHR_node_visibility (probe in `checks/`). The helpers are hidden in the Blender source and in the demo scene, not inside the GLB.
- **Reframed village views.** The 40 m square does not fit ortho 25 from (18,18,18), so targets are reframed and an ortho 40 view is added.
- **Unmerged inputs, used read-only.** LAND-001 r001 (PR #149) and LT-FARM-001 r001 (PR #173) come from their branches.
- **Brook distance.** The shared terrain puts the brook about 90 m south of zone B, not the 180 m of Skramníky (E). The path data follows the shared terrain.
