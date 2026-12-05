# SLAV-HEN-001 r001 — changelog

## r001 rework — glTF extension fix (2026-11-08)

- Coordinator review: `hen.glb`, `cock.glb`, `chick.glb` (and also `hen_roost.glb`) declared `KHR_materials_specular` (`specularFactor 0.5`), which the contract forbids. Cause: `gen_fowl.kit_material()` set Principled BSDF Specular IOR Level 0.25.
- Fix: `kit_material()` now sets Specular IOR Level 0.5, Specular Tint white and IOR 1.5 (glTF defaults), so the exporter writes no material extension. All four GLBs now have no `extensionsUsed` / `extensionsRequired`.
- Rebuilt with `source/build_all.sh`: GLBs, `.blend` sources, every check and every preview regenerated. Geometry, triangle counts, skins, clips, anchors, bounds, contact measurements, Blender re-import and the Godot check are unchanged apart from file sizes/SHA-256 (about 104–108 bytes smaller each). Two generator runs identical; `.blend` re-exports SHA-identical.
- Godot 4.5.1 import: clean, no warnings/errors. Godot GPU renders are pixel-identical to the first build (Godot does not use the extension), so the visuals did not change.
- `CHECKS.md` corrected: the first build reported "no extensions" while `glb_inspect.json` listed `KHR_materials_specular`.
- Folder and ZIP rebuilt; byte parity re-verified.

## r001 (first return)

Brief: `art/briefs/slavic-batch1/SLAV-HEN-001.md`, Early Slavic batch 1 (priority 13). Contract: bronze-bohemia-opus-v2 `COMMON.md` / `RETURN.md`, kit spec 2.0.

### Delivered

- `models/hen.glb` (834 tris), `models/cock.glb` (1 010), `models/chick.glb` (346), `models/hen_roost.glb` (348). One shared material `HEN_kit`, one embedded 512² atlas. No extensions, all single-sided and opaque.
- Hen clips idle, walk, peck, scratch, flutter (one-shot), roost; cock the same plus crow (one-shot); chick idle, run, peck. All in place, 30 fps keys, loops seamless, one-shots start and end on idle.
- Plumage variants brindle, brown, grey (+ dark) as atlas columns.
- Anchors `roost_1..4`, `nest`, `scratch_area` (extras `radius_m = 0.9`) on `hen_roost`; `base_center`, `beak_tip` on each bird.
- Reproducible generators, `.blend` sources, independent GLB/Blender/Godot checks, Godot GPU previews and GIF/MP4 motion previews.

### Deviations from the brief

- Variants use atlas columns selected with `uv1_offset` instead of a glTF material-variants extension; a fourth column `dark` was added.
- Extra anchors `base_center` and `beak_tip` on the birds.
- `roost` is a state loop (sitting/perching); it does not start on the idle pose and there is no sit-down transition clip.
- Toes stay flat in `roost`; on the pole the toe tips overhang its curve (hidden under the body).
- SLAV-HOUSE-001's eaves reach the ground on the long sides, so the demo roost stands at the south gable's drip line west of the door rather than under a side eave.
- The scratch drag runs 1.5 mm above the ground (30 fps playback-dip allowance).
- Demo uses SLAV-HOUSE-001 r001 and SLAV-PERSON-001 r001 `a` from their PR branches (read-only) next to PERSON r002.

### Packaging

`../SLAV-HEN-001-r001.zip` contains exactly `SLAV-HEN-001/r001/` (deflate). Members are byte-identical to the folder; no caches, `.DS_Store`, `__pycache__` or `.blend1`. Size, member count and identity were verified after packing.
