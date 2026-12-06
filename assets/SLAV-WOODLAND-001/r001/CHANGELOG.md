# SLAV-WOODLAND-001 r001 — changelog

## r001 (first return)

**Brief.** `art/briefs/slavic-batch1/SLAV-WOODLAND-001.md` (priority 8) and the batch README; contract `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md` (kit spec 2.0).

**Delivered (`models/`, 10 GLBs).**

- `tree_pine_young.glb` (8 m) and `tree_pine_mature.glb` (18 m): Scots pine, orange upper bark, open crown of needle pads; one evergreen crown node.
- `tree_birch_sapling.glb` (2 m), `tree_birch_young.glb` (7 m), `tree_birch_mature.glb` (15 m): silver birch, white bark, hanging sprays; `Summer` / `Autumn` state nodes over a shared `wood` node.
- `tree_aspen_young.glb`: three-stem aspen clump, 8 m; `Summer` / `Autumn`.
- `scrub_birch_hazel.glb`: 10 × 10 m old-field succession (hazel, birch saplings, blackthorn, grass); `Summer` / `Autumn`.
- `woodland_open_patch.glb`: 20 × 20 m open-canopy patch (4 oaks, hornbeam, pine, birch and hazel understorey, grassy floor with acorn litter and acorns).
- `fir_log_stack.glb`: 8 bark-on fir logs 4 m long on bearers, two split halves and three wooden wedges.
- `oak_stump_cut.glb`: freshly axe-cut oak stump with chips and two billets.
- Anchors: `log_pick_1..2`, `fuel_cut_spot`, `pannage_spot_1..3`, `edge_1..4` (patch and scrub), `label_anchor` (every model).

**Deviations from the brief (see also `asset.json` `deviations`).**

- WOODLAND-001 (PR #86) and LT-WOODLAND-001 (PR #196) are not merged in this clone. The kit follows LT-WOODLAND-001 r001 conventions and reuses its geometry helper and measuring scripts; the patch oaks are simple stand-ins and the hornbeam is a new single-stemmed tree.
- “Material variants” for autumn colours are delivered as `Summer` / `Autumn` state nodes (core glTF, no `KHR_materials_variants`).
- `woodland_open_patch` is a single summer composition; seasonal swaps use the standalone tree GLBs.
- The brief's demo person is PERSON r002. Previews show SLAV-PERSON-001 r001 `person_slav_a/b` (PR #198 branch, same rig and height) together with PERSON r002. The demo house is SLAV-HOUSE-001 r001 `house_312x298` from its PR branch.
- `edge_1..4` exist on both tiling models (patch and scrub), because the brief does not assign them to one model.
- No authored LODs. The recommended Godot import disables auto-generated LODs (`meshes/generate_lods=false`).
