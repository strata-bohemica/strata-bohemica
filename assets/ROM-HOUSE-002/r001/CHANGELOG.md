# ROM-HOUSE-002 — Changelog

## r001

Brief: `art/briefs/roman-period-batch1/ROM-HOUSE-002.md` r001 — surface post house c. 6 × 5 m, roof-off; byre-house option labelled "not found in Bohemia".

### Delivered

- `models/house_600x500.glb` (2 840 tris), `house_600x500_roofoff.glb` (1 632), `house_560x500.glb` (2 780, mirrored door), `house_states.glb` (Build 1 626 / Abandoned 3 314 / Demolished 1 302), `byrehouse_1400x500_option.glb` (5 560, off by default), `byrehouse_option_roofoff.glb` (3 068).
- One shared 1024² procedural atlas, 4 materials (`M_Daub`, `M_Timber`, `M_Thatch`, `M_Earth`), all OPAQUE, `doubleSided=false`, no glTF extensions, no animations.
- All brief anchors plus `hearth_center`; option anchors `stall_1..4`, `feed_spot`, `muck_spot`, `entry_north`.
- Reproducible generator (`source/gen_atlas.py`, `source/gen_house.py`), byte-identical double build, independent checks (`source/inspect_glb.py`, `verify_reimport.py`, `headroom_raycast.py`, `contact_check.py`), Godot 4.5.1 import probe and 45 GPU previews + state GIF/MP4.

### Changes during r001 work (before return)

- Thatch atlas cells toned down (darker grey-brown straw, stepped courses, stronger weathering) to sit with HOUSE-001 / LT thatch; all GLBs re-exported.
- Godot probe `check.gd`: anchor/AABB transforms now computed from local transforms (nodes are not in the tree during `_init`; the first run reported every anchor at the origin).
- Preview fixes: true cross-section for headroom, readable labels on the roof-off view, seated close-up camera, wider state sheet spacing.

### Deviations

- D1 ROM-PERSON-001 not on origin → PERSON-001 r002 stand-in in previews.
- D2 No sit clip in PERSON r002 → seated pose on `bench_seat_1` is a preview-only bone override (not exported).
- D3 ROM-HOUSE-001 not on origin → no medium hut in the village views.
- D4 LT-HOUSE-002 not merged → shown read-only from its open-PR branch, labelled, scale only.
- D5 LT-CATTLE-001 not merged → ANIMAL-001 r001 cattle.
- D6 Extra anchors (`hearth_center`, `entry_north`, state-sheet anchors).
- D7 Byre roof-off also keeps `Purlins` and `Posts_aisle` (structure, not roof cover).
