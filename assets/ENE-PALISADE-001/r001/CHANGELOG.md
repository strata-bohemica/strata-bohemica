# ENE-PALISADE-001 — changelog

## r001
- First return. Contains:
  - 19 GLBs: 16 required (including the 5 optional fortress pieces), plus `ditch_terminal_start` and `ditch_terminal_end` (rounded ditch ends; deviation, see asset.json).
  - One shared material (`ene_palisade_atlas_mat`) with an embedded procedural 1024² JPEG atlas.
  - Opaque, single-sided, no extensions, no animations. `GateLeaf` and `PosternDoor` are hinge-pivoted nodes for runtime rotation.
- Anchors per the brief, plus `path_top`, `postern_door_hinge`, `causeway_mid` and `wall_top_mid`. After each export the generator renames the export objects so the GLB anchor names carry no Blender `.001` suffixes.
- Ditch pieces list the host ground cut rectangles (`host_ground_cut_xz`); the postern needs a host slope.
- Godot 4.5.1 Compatibility previews and measurements:
  - Stills, village ortho 25/16, scale, construction, ditch states, late state, contact, culling, seams, anchors, the 132 m repeated enclosure.
  - Walk sequences as GIF/MP4.
  - Contact gaps in mm.
- Independent checks: glTF parser, ray measurements, Blender re-import, Godot import, deterministic rebuild.
- Known limits: the unfinished ditch does not snap to the finished ditch; postern steps without a stair clip; −11.7 mm sole sink on the ditch floor relief (see CHECKS.md).
