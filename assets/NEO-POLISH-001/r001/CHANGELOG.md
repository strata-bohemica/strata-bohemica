# NEO-POLISH-001 r001 — changelog

## r001 (first return)

Brief: `art/briefs/neolithic-batch2/NEO-POLISH-001.md` (priority 10), Neolithic batch 2 proposal; shared rules `README.md`; contract COMMON.md / RETURN.md (kit spec 2.0).

### Added

- `models/adze_blank_chipped.glb` — flaked metabasite roughout, shoe-last proportion (high D-section back, flat underside), 0.215 × 0.031 × 0.044 m, flat-shaded jittered facets, pale weathered-crust patches, blunt working end (136 tris).
- `models/adze_blank_partground.glb` — the same blank half ground: underside, lower flanks and edge zone smooth (polished material), back still faceted with one crust patch, 0.209 × 0.028 × 0.041 m (136 tris).
- `models/adze_finished.glb` — fully ground, dark green-grey, bevelled ~20 mm edge, 0.203 × 0.025 × 0.038 m = NEO-ADZE-001 `adze_blade_shoelast` bounds (136 tris).
  All three: identity root, base centre at the origin, edge at +Z, shared `blade_center` (0, 0.0205, 0) so they swap as states.
- `models/sandstone_grinder_slab.glb` — buff / grey-red sandstone slab 0.37 × 0.08 × 0.49 m with a shallow polished lengthwise hollow (12 mm, floor arc R 1.6 m) and two narrow grooves; anchors `grind_target`, `worker_origin` (+ `base_center`, `blade_rest`, `water_bowl_spot`) (288 tris).
- `models/sandstone_rubber.glb` — hand-held sandstone block with a worn flat face; anchor `grip` (76 tris).
- `models/water_bowl.glb` — small coarse bowl with opaque water (192 tris).
- `models/blank_hoard.glb` — five chipped blanks in an opened bark wrap in a small pit with a spoil ring (stored state) (360 tris).
- `models/grinding_slurry_patch.glb` — decal-like grey-green slurry patch around the slab (42 tris).
- `models/person_polishing.glb` — NEO-PERSON-001 r001 body (byte-identical) with `polish_enter` (1.4 s), `polish_blade` (1.6 s loop, two ±45 mm strokes along the hollow arc, both hands across the blade), `polish_edge_enter` / `polish_edge_exit` (0.5 s), `polish_edge` (1.2 s loop, blade tilted 24°, two ±22 mm strokes), `polish_exit` (1.4 s), `rub_enter` / `rub_exit` (1.6 s), `rub_handheld` (1.4 s loop, seated, blade upturned in the left hand, rubber in the right, two ±22 mm rubs); new nodes `blade_hold` (`hand.R`) and `blade_hold_L` (`hand.L`).
- One shared 512² atlas, two materials for the props (`NEOPOL_matte`, `NEOPOL_polished`).
- Reproducible generators, native .blend sources, independent checks, Blender and Godot GPU previews, GIF per clip and MP4 per sequence.

### Deviations

- Base body: NEO-PERSON-001 r001 from its origin branch (not merged on `main`; the assignment directs its use). Clips retarget to PERSON r002 by bone name.
- Extra one-shot clips `polish_edge_enter` / `polish_edge_exit` (switch between the two kneeling loops) and `rub_enter` / `rub_exit` (the seated loop must be entered/left through one-shots, README rule 4). The brief's `polish_enter` / `polish_exit` are the kneel-down / rise clips.
- `rub_handheld` is seated with the legs forward and together: knees-up sitting stretched the NEO-PERSON-001 skirt between the thighs (seen in iteration; NEO-POTTERY-002 reports the same).
- Extra anchors on the slab (`base_center`, `blade_rest`, `water_bowl_spot`) and `base_center` on the bowl, hoard and slurry patch.
- Kit totals 4 materials / 2 textures because the character keeps the NEO-PERSON-001 materials and palette byte-identical; the props alone use 2 materials and one 512² atlas (brief limit).
- NEO-ADZE-001 is not merged: the finished blade matches its PR #118 `adze_blade_shoelast` export bounds (read from commit 6a0ea30, dimensions only) and NEO-ADZE-001.md; the mesh is new. Exaggeration ×1.0.
- HOUSE-001 (Bronze Age fixture) stands in for NEO-HOUSE-001 in the demo, for scale and eaves only.
- `tools/inspect_asset.py` was not used or edited (it does not know this ID); independent measurements are in `checks/`.

### Iteration notes (what changed before return)

- Slab shortened from 0.56 to 0.50 m nominal and the worker moved to 0.54 m after the skirt hem was measured 2 cm inside the slab's near edge.
- Hands: hand direction flattened and finger curl reduced after fingertips were measured below the slab top beside the hollow; palm line lowered so the palms rest 3–5 mm above the blade.
- Rubber `grip` raised 7 mm after the palm was measured 6 mm inside the block.
- Seated pose: pelvis height tuned until the lowest non-shoe vertex is +0.4 mm.
