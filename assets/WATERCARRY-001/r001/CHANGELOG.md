# WATERCARRY-001 — changelog

## r001 (2026-11-07)

This is the first return for the brief `art/briefs/economy-batch6/WATERCARRY-001.md`. It is part of economy batch 6, which is a proposal and not a frozen pack. The shared rules are in `art/briefs/economy-batch4/README.md`, and the contract is `bronze-bohemia-opus-v2` COMMON/RETURN with kit spec 2.0.

### Added
- `models/person_water.glb`. The PERSON-001 r002 body, rig, skin, bind pose, materials and palette are byte-identical, and `carry_anchor` is unchanged. Four new in-place clips are added:
  - `fill_enter` (3.2 s, one-shot): r002 carry_walk t=0 → kneel with the pot on the head → pot rolled down to a front hold.
  - `fill_kneel` (3.0 s, loop): the pot tips mouth-first into the WATER-001 water, then lifts back.
  - `fill_exit` (3.2 s, one-shot): front hold → pot back on the head → stand → r002 carry_walk t=0.
  - `pot_lift` (6.9 s, one-shot): r002 idle t=0 with the pot on the floor → kneel, lift, regrip, onto the head → stand → r002 carry_walk t=0.
- New nodes: `pot_lift_grip` (child of `hand.L`), `pot_floor_spot` and `water_dip_target` (children of `PERSON_rig`).
- Reproducible generator `source/gen_watercarry.py`, which reuses the unchanged r002 solver copy. Editable `source/person_water.blend`.
- Independent checks: GLB parse, Blender re-import, contact/water/seam check against the actual POT-001, WATER-001 and PERSON r002 GLBs, Godot 4.5.1 import plus a headless check, and GPU captures.
- Previews: the six standard stills, village views at ortho 25/16 with grid and clean versions, contact/culling/seam close-ups, 16-sample sheets for every clip, and two MP4/GIF sequences.

### Deviations from the brief and shared rules
- **pot_lift uses a second hand node.** The brief asks for POT-001 to follow the carry_anchor contract, and the three fill clips do so in every frame. An upright pot standing on the floor, though, cannot be held in the r002 carry grip (fingers up the wall) by arms coming from above. So in pot_lift keys 57–96 the pot follows `hand.L × pot_lift_grip`, using a fingers-down grip. Both hands then turn to the carry grip at chest height, and carry_anchor takes over at key 97 with an exactly measured hand-over of 0.0 m / 0.0°.
- **fill_enter starts on carry_walk t=0, not on idle.** The figure arrives carrying the pot on the head. The batch-4 rule says clips start and end on idle; the brief asks for fill_exit to end on carry_walk, so the entry was made symmetric with it. pot_lift starts on idle t=0.
- **The dip target is 0.10 m beyond WATER-001 `water_touch`.** At `water_touch` the water is only 1.9 cm deep, so the dip uses the deeper water at z 0.90.
- Small contacts are documented in CHECKS rows 17–19: forearms rest ≤7.5 mm into the pot belly during the floor lift, and knees press ≤3.4 mm into the ground in the deepest bow.
- The intake tool `tools/inspect_asset.py` was not used or edited, because it does not know batch-6 IDs. Independent measurements are in `checks/`.
- Godot projects, XDG roots and raw frames were kept in a scratch folder outside the repository.
