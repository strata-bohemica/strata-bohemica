# SLAV-BUILD-001 — changelog

## r001 (first return)

Brief: `art/briefs/slavic-batch1/SLAV-BUILD-001.md` r001. It covers house-building motions (dig the pit, carry spoil to the old pit, set the main post, line the walls) and the wooden prop kit.

- `models/person_build_dig.glb`: dig_spade_loop, fill_basket, dig_in_pit and idle.
- `models/person_build_carry.glb`: basket_lift, basket_carry_walk, basket_tip, tamp_loop and idle.
- `models/person_build_post.glb`: post_raise_a/b (frame-locked, 9.0 s), post_hold_a, post_release_a, post_ram_b and idle, plus the root anchors `post_hole`, `pair_b_root` and `pair_b_ram`.
- `models/person_build_plank.glb`: plank_lift, plank_carry, plank_set, wedge_kneel_enter, wedge_split_kneel, wedge_kneel_exit and idle.
- `models/build_props.glb` (536 tris): Spade, Basket (+ load), Rammer, Maul, Wedge_1–3, Plank, Post, Post_half, and Log_split with wedges.
- Base character: SLAV-PERSON-001 r001 person_slav_a, unchanged (parity checked). Tools are under `hand.R` and are visibility-switched.
- Godot 4.5.1 GPU previews include the 20 s work-party demo at ortho 16, the post-raise sync proof, contact proofs, cull checks and per-clip sheets.

### Deviations

- Five extra chaining clips: basket_lift, plank_lift, wedge_kneel_enter/exit and post_release_a.
- Godot names: `dig_spade` and `tamp`, because the engine strips `_loop` from clip names.
- Grip anchors are prefixed per tool.
- In the demo, the post raising is staged north of the dig pit, because house_state_frame already contains its posts.
- Known limit: B's body interpenetrates the post by 2–8 cm in post_raise_b.

Details are in `CHECKS.md` and `asset.json`.
