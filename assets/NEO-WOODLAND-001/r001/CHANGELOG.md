# NEO-WOODLAND-001 r001 — changelog

## r001 (first return)

- **Brief:** `art/briefs/neolithic-batch1/NEO-WOODLAND-001.md` (batch 1 proposal), contract `bronze-bohemia-opus-v2` COMMON/RETURN, kit spec 2.0.
- **Delivered 15 GLBs**, all named exactly as in the brief:
  - Open-grown oak: `oak_open_grown_summer`, `oak_open_grown_winter`.
  - Edge trees and shrubs: `oak_young_edge`, `hazel_edge_clump`, `hazel_edge_clump_bare`.
  - Minor trees: `ash_tree`, `elm_tree`.
  - Girdling sequence: `oak_ringbarked_standing`, `oak_dead_standing`.
  - Stumps: `oak_stump_adze`, `oak_stump_old`.
  - Felling debris: `oak_trunk_felled`, `brush_pile`.
  - Clearing patches: `clearing_patch_fresh`, `clearing_patch_burnt`.
- **Kit:** 3 materials (`wl_wood`, `wl_leafmass` OPAQUE; `wl_card` MASK 0.5). No material is `doubleSided`. There are 2 embedded 1024² atlases, no glTF extensions and no animations.
- **Budgets:** every model is within its triangle budget, and the measured counts are in `asset.json` and CHECKS.
- **Anchors:**
  - Trees have `base_center`.
  - Stumps have `base_center` and `work_point`.
  - The felled trunk has `base_center`, `chop_point`, `split_point` and `drag_point`, plus `chop_stand`.
  - The patches have `base_center`, stump work points and a pile/burn centre.
- **Previews:**
  - Every preview is a real Godot 4.5.1 Compatibility GPU capture of the exported GLBs, with the 1.70 m NEO-PERSON-001 fixture.
  - Acceptance scenes: the woodland edge at ortho 25 and 16 (grid and clean, plus a winter variant and an ortho 50 overview), ortho-16 close-ups, a seasonal GIF/MP4, culling from both isometric sides, root contact views, and a 40-tree density test.

### Deviations and decisions

- **Scale.** The open-grown oak family is c. 15 m tall, following the brief (14–18 m). VEG-001's project_fit oak is c. 4.8 m. Mixing the two kits needs a host-side scale decision.
- **Godot import setting.** `meshes/generate_lods=false` is required (set in the test project's `[importer_defaults]`). With Godot's default automatic LODs, the disconnected MASK cards vanish at distance. Evidence: `checks/lod_import_comparison.png`.
- **Extra anchors.** Some anchors are not named in the brief: `chop_stand` on the trunk, and the patch-internal stump work points and pile/burn centre.
- **Clearing patch shape.** The patch is a rounded irregular overlay inside the 8 × 8 m footprint, not a hard square. Its edge lies on y = 0 and its interior is lifted 2 cm.
- **Brush pile size.** Measured bounds are 3.30 × 1.66 × 2.91 m (W × H × D), including the twig-card extents. The brief asks for 3 × 2 m.
- **Season pair.** It is captured at ortho 30 with a raised target so the oak crowns are in frame.
  - In winter, the girdled oak is replaced by `oak_dead_standing` and labelled "1–2 years later".
  - Ash, elm and young oak have no winter state in this brief, so they are omitted from the winter frame.
- **Not modelled.** Coppicing and pollarding (R options) have no GLB states, because none was requested.
