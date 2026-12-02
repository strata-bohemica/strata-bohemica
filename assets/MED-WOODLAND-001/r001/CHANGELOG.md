# MED-WOODLAND-001 changelog

## r001 (first return)

Brief: `art/briefs/medieval-batch1/MED-WOODLAND-001.md`.

- New kit: `oak_pollard` (large and medium pollards; bare, summer and autumn states; browse line),
  `hornbeam_pollard`, `coppice_stool` (cut, 1, 4 and 8 year states), `stumps_set` (6 axe-cut stumps),
  `brush_faggots`, `firewood_stack`, and the assembled `woodland_edge_patch` (40 × 30 m, hollow way, coupes, wood pasture).
- `person_woodland`: MED-PERSON-001 `person_med_a` with 5 new clips (fell_coppice, split_billet, lop_pollard, bundle_rods,
  carry_faggot) plus idle, and grafted props `prop_axe`, `prop_rods`, `prop_faggot`.
- Built on WOODLAND-001 r001 (economy batch 9) helpers; re-painted 1024² atlas.

### Deviations and known limits
- The faggot rides on the right shoulder and upper back, not flat on the back (the shoulder pose keeps the existing rig clean).
- `carry_faggot` is an in-place cycle; the stance foot slides at 1.1 m/s, which is the speed the root should be moved in game.
- `lop_pollard` bakes a 0.84 m root lift (standing on the ladder); the lop previews use the bare oak state (winter lopping).
- `bundle_rods` is a one-shot clip (4 s); the rods are visible from 0.96 s to 3.28 s.
- The axe on `firewood_stack` is a 44-tri stand-in named `axe_standin_pending_batch2`; MED-IRONKIT `axe_felling.glb` was unmerged.
- Hazel leaves stay green in every state; autumn colour applies to oak and hornbeam only.
- `coppice_stool.glb` lays its four states out side by side (separate child nodes) rather than as switchable copies on one spot.
- Extra anchors beyond the brief: `oak_large_head`, `oak_medium_head`, `hornbeam_head`, `rod_pile`, `cut_target_1/2`, `stump_1..6`,
  `lop_target`, `split_target`, `label_anchor`, `base_center`, plus person `carry_anchor` and `waist_tuck`.
- Fixture fit (cart, field strip, hollow way segment, pigs) was checked visually only.
- The `.blend` is not byte-deterministic (embedded metadata); every GLB is.
- In `village_ortho16.png` the fell_coppice person sits near the top edge; `village_ortho25.png` shows it fully.
- Only the fell and split GIFs hold 3 explicit loops; the other GIFs are one infinitely looping cycle (the MP4s hold 3 loops each).
