# ENE-SETTLE-001 — Changelog

## r001 (first delivery)

Brief: `art/briefs/eneolithic-batch1/ENE-SETTLE-001.md` (r001), contract `art/handoffs/bronze-bohemia-opus-v2` (COMMON.md, RETURN.md, kit spec 2.0). A previous run was stopped and left no output, so I rebuilt this return from scratch.

### Added
- `models/layout_acropolis.glb`, `layout_outer_arc.glb`, `layout_farmstead.glb`, `path_steep_10m.glb`, `midden_small.glb`, `midden_large.glb`: one shared opaque atlas material, all within budget.
- A procedural, deterministic generator with layout validation, atlas painter, independent GLB inspector, Blender re-import, Godot import and preview scripts (`source/`).
- Godot GPU previews: six standard sheets, village views at ortho 25/16, an overview, a top plan with distances, a landscape plan, a population still, and contact and culling close-ups.

### Deviations
- Sunken houses, pits and ovens are holes with 1 m inward walls plus flush removable `Plug_<anchor>` nodes instead of flat markers.
- The two acropolis middens are baked low mounds; the separate midden GLBs are also delivered.
- Extra anchors: postern_path_snap, wallow, midden_1/2, palisade_ref, path_to_hamlet, snap_top/snap_bottom.
- Ortho 25/16 village views frame the acropolis centre (the 60 × 60 m layout does not fit); I added a size-58 overview.
- House, palisade, pit and oven assets in the previews are placeholders because the sibling returns were unmerged. The population still also uses the unmerged ENE-PERSON figure, and the caption says so.
