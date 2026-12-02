# MED-CHURCH-001 — Changelog

## r001 (first return)
Brief: MED-CHURCH-001, stone parish church in a walled churchyard with two LODs (medieval-batch1). Kit spec 2.0.

### Contents
- `models/church_parish.glb`
  - Nave, square chancel, west tower with a shingled pyramid roof, and a bell in the chamber.
  - Material sets `variant_rendered` (default) / `variant_bare`.
  - Clip `bell_swing` (1.6 s loop).
- `models/church_parish_apse.glb`: the same church with a semicircular apse.
- `models/churchyard.glb`: stone wall ring, shingled gateway with leaves, grave mounds with wooden crosses, lime tree.
- `models/church_lod_far.glb`: silhouette LOD of church + wall + gateway + tree, with node sets for both plans and both finishes.
- Previews:
  - 10 stills.
  - 5 village views on LAND-001: ortho 25/16, clean, wide from the green, and apse/bare.
  - 13 close-ups and the variant line-up.
  - LOD comparison and close LOD views.
  - `bell_swing`, `bell_swing_tower` and `lod_switch` as GIF + MP4.
  - Shot logs.
- Checks: independent GLB inspection with a bell clearance sweep, Blender re-import, Godot 4.5.1 import/check, input hashes and preview settings.
- Full source (`source/`) with a one-command rebuild (`source/build_all.sh`); the rebuild is byte-identical.

### Deviations from the brief
- Material sets are node visibility (`variant_rendered_coat` node + root `extras.material_sets`), not KHR_materials_variants, which Godot 4.5.1 does not import.
- `church_lod_far` holds all four variant silhouettes as node sets (`extras.visible_sets`).
- Extra anchors:
  - `bell_rope_top`, `nave_floor_center` for MED-PARISH-001.
  - `lime_tree_base`.
- The wall ring measures 46.6 × 35.7 m (brief: about 45 × 35 m).
- The interior is not modelled: the buildings are closed solids, and only the bell chamber is open.
