# SLAV-HOUSEWARE-001 — changelog

## r001 (2026-11-08)

First return for brief `art/briefs/slavic-batch2/SLAV-HOUSEWARE-001.md` (Early Slavic batch 2, priority 9), under the shared contract `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` / `RETURN.md`.

**Added**

- `models/`: trough_wooden_l, bowl_wooden_set, birchbark_box, basket_wicker_set, bucket_stave (optional R), sack_grain (states Full / Half / Empty), bedding_hides, shelf_plank — one shared atlas material, opaque, single-sided, no extensions, no animation.
- `models/interior_dressing_demo.tscn`: the kit with SLAV-POTTERY-001, SLAV-IRONKIT-001 and SLAV-OVEN-001 in a 3 × 3 m sunken-floor placeholder (R).
- `source/`: reproducible generator (Blender + Python), editable `.blend`, procedural atlas, independent inspectors, contact/layout/carry checks, Godot project builder and capture scripts, `build_all.sh`.
- `previews/`: six standard stills, product sheet with 0.1 m scale bars, village views at ortho 25 / 16 (grid and clean), interior views (placeholder and unmerged house), contact and culling close-ups, sack-state and lid GIFs, basket carry_walk GIF/MP4 and 16-frame sheet.
- `checks/`: GLB parse, Blender re-import, Godot import/check/GPU logs, contact, layout, carry, culling pixel diffs, determinism, fixture hashes, tool versions.

**Deviations from the brief**

- SLAV-HOUSE-001 not merged → placeholder staging (as the brief allows); an extra preview uses the unmerged house_312x298_roofoff.
- Fixtures SLAV-POTTERY-001, SLAV-IRONKIT-001, SLAV-OVEN-001 and SLAV-PERSON-001 used from their unmerged r001 branches (read-only).
- Extra anchors beyond `base_center`, `carry_grip`, `lid_seat`, `floor_contact` (listed in asset.json); `lid_seat` only on the lidded bark box.
- `shelf_plank` origin is its wall-mount point (shelf-top height), not a floor base centre.
- Bedding is placed on the ground-level bench (`bench_1`), not on the pit floor.
- `basket_wicker_set` and `sack_grain` hold alternatives in one GLB; the host shows one basket node / one sack state per instance.
