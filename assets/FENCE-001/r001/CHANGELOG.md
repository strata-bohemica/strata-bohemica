# FENCE-001 r001 — changelog

Brief: `art/briefs/economy-batch4/FENCE-001.md` r001 (economy batch 4 proposal, not a frozen pack) with the shared rules in `art/briefs/economy-batch4/README.md`; base draft `content/research/next-batch/settlement-features.md` §6 "FENCE-001 r001"; contract `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` + `RETURN.md` (kit spec 2.0).

## r001 (first return)

- Six fence GLBs from one reproducible generator (`source/gen_fence.py`): `hurdle_straight` (2.0 m, 4 stakes, 236 tris), `hurdle_short` (1.0 m, 2 stakes, 144), `stake_corner` (26), `gate_hurdle_closed` / `gate_hurdle_open` (346 each, shared hinge root, posts and leaf; open = leaf node +90°), `pen_demo` (5 × 4 m preview assembly, 2482). One opaque single-sided material and one 512² procedural atlas; woven rods are real geometry (no cards).
- `person_gate.glb`: PERSON-001 r002 (byte-identical mesh/skin/bind pose/palette) with one new in-place one-shot clip `gate_open` (3.0 s) for opening the gate from the `open_stand` anchor; host-side leaf-yaw table in `source/person_gate_report.json`.
- Independent checks (GLB parser, snapping/z-fight/gate swing, skinning contact, Blender re-import/reopen, clean rebuild, Godot import + scene check) and Blender + Godot GPU previews incl. village ortho 25/16, ring/chain/pen snapping, culling and contact close-ups, GIF/MP4 of the gate opening.
- Work was resumed after a runtime restart: the previously exported fence GLBs were verified (clean rebuild byte-identical, parsed and re-imported) and kept unchanged; the person clip, checks, previews and metadata were completed in the resumed session.

## Deviations from the brief

- Extra GLB `person_gate.glb` (README character-motion rule) — not in the required list.
- Extra anchors: `base_center` (hurdles, stake_corner), `open_stand` (gates), `gate_hinge` (pen_demo).
- Hurdle stake counts 4 (straight) and 2 (short) to keep a uniform 0.5 m stake rhythm across joints; gate bay has its own two posts.
- Atlas 512² (under the 1024² ceiling).
- The draft brief's names (`hurdle_2m`, `hurdle_gate`, `post_end`, `snap_a/snap_b`) are superseded by the batch-4 brief names used here.
- No `gate_close` clip; the latch loop is static; leaf swing after the push (20°→90°) is a host tween.
