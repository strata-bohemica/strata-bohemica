# LNE-HOUSE-001 r001 — changelog

## r001 fix pass — no glTF extensions

Coordinator fix note: `lnehouse_antae.glb` declared `KHR_node_visibility`, which the contract forbids.

- Removed `source/glb_post.py` and its calls in `gen_lnehouse.py` and `reopen_check.py`. Every GLB is now written exactly as Blender exports it; `extensionsUsed` is empty kit-wide.
- `PorchRoof` stays in `lnehouse_antae.glb` (brief node list) as a normal visible node. It is a host state node, hidden by default (porch unroofed) and shown for the optional roofed porch. This is documented in the new `asset.json` field `host_state_nodes`.
- Only `lnehouse_antae.glb` changed. Re-ran determinism, reopen, GLB inspection, Blender re-import, contact checks, input hashes, the Godot import and the Godot check.
- Re-rendered `godot_close_antae_ends.png` and `godot_close_antae_porchroof_shown.png` with updated captions. No other preview depends on the change.
- Corrected the documented source paths of the two unmerged fixtures in `input_hashes.py` and `run_godot.sh` (NEO-POTTERY `neolithic-batch2/.../storage_vessel_large.glb`; NEO-HOUSE @ 3d291ede). The hashes are unchanged.
- Rebuilt the folder and ZIP.

## r001 — first return

Brief: `art/briefs/late-neolithic-batch1/LNE-HOUSE-001.md`, under the bronze-bohemia-opus-v2 contract (COMMON.md, RETURN.md, kit spec 2.0).

### Delivered

- Ten GLBs in `models/`:

| GLB | Triangles |
|---|---|
| `lnehouse_apse` | 5411 |
| `lnehouse_antae` | 5061 |
| `lnehouse_postboat` | 5728 |
| `*_roofoff` (apse / antae / postboat) | 2887 / 2519 / 3192 |
| `lnehouse_apse_whitewash` | 5683 |
| `lnehouse_construction` | 3543 |
| `lnehouse_decay` | 3262 |
| `lnehouse_plan_set` | 1166 |

- Three shared materials and one 1024² atlas. Everything is single-sided and opaque.
- NEO-HOUSE-001 node names. Anchors per the brief: 21–23 per house and 4 on the plan set.
- A reproducible generator and a native `.blend`. Reopening the `.blend` re-exports all 10 GLBs byte-identical.
- Independent checks, 55 Godot 4.5.1 GPU previews and 2 state GIFs.

### Iteration during the job (from viewing the GPU previews)

- **Walls and finishes:** thickened the walls to 0.22 m; tuned the daub colour; kept the whitewash band simple (3–5 stripes).
- **Anchors and decay:** moved the store spots clear of the posts; capped the decay rubble.
- **Texture:** added a mip-bleed guard between atlas strips.
- **Plan set:** split it into `TrenchStrip` and `PlanMarkers`.
- **Apse floor:** fixed a degenerate triangle at the tip so the floor is fully manifold.
- **Previews:** hid `PorchRoof` at runtime in Godot (default host state); set `lod_bias` 128 to avoid auto-LOD thatch smears; corrected the plan labels (Kolín F/G) and the lane-label text; disabled shadows on labels.

### Deviations (recorded in asset.json)

- **`PorchRoof` default.** `PorchRoof` is a plain node, visible in the file. The brief's default (unroofed porch) is a host toggle: hide the node after instancing (`asset.json` `host_state_nodes`).
- **Roof-off contents.** The roof-off files also drop `PorchRoof`. Gable infill and the upper ridge-post extensions sit in `RoofFrame_upper`, as in NEO-HOUSE-001.
- **`TrenchStrip`** is a surface overlay, not a terrain cut.
- **Decay state** has no `Door_S` and no `roof_repair_point`. Construction has no `roof_repair_point`.
- **Measured lengths** include the wall thickness: 24.17 / 21.21 / 20.22 m against 24.0 / 21.0 / 20.0 m centre-line.
- **Eave** is 1.72–1.75 m against the brief's "c. 1.8".
- **Fixtures.** PERSON r002 stands in for NEO-PERSON-001. The NEO jar comes from an unmerged branch. HOUSE-001 r001 is the comparison house because NEO-HOUSE-001 is unmerged.
