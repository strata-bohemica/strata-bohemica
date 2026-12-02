# ENE-WORKSHOP-001 — changelog

## r001

Brief: `art/briefs/eneolithic-batch1/ENE-WORKSHOP-001.md` (r001, priority 12) with `art/briefs/eneolithic-batch1/README.md`.
Contract: `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` + `RETURN.md`; kit spec 2.0 (`templates/kit-asset.json`).

### Added

- `models/bone_workshop_interior.glb`: dressing set for ENE-HOUSE-001 `sunken_4x4` (house origin, roof-off compatible). It holds a work log by
  the door light, anvil stone with a bone workpiece, splinter basket, antler offcut pile, 30 bone tools on a hide (16 awls + 14 points,
  shared meshes), hide stretched on a forked-post frame with sinew lacing, hide rolls, sinew bundles, a small grindstone and floor debris. 1 854 tris.
- `models/stone_spot_working.glb` and `models/stone_spot_idle.glb`: a 3 × 3 m outdoor spilite working spot.
  - Shared parts: seat stone, anvil boulder, sandstone grinding slab with a water bowl (stand-in), whetstone, raw blocks and green-grey flake heaps.
  - Working state adds: three blank stages, hammerstone + blank in work, rubber, a finished adze on a hide and a two-part grooved shaft smoother.
  - Idle state: hides drape over the anvil and the blank row, and the finished pieces are bundled.
  - The shared parts are vertex-identical across states and the anchors are identical. 1 152 / 1 124 tris.
- `models/debris_spilite.glb` (252 tris) and `models/debris_bone.glb` (262 tris): midden ground scatters.
- One 512² procedural atlas and one material (`ene_workshop_atlas`), opaque, single-sided, no glTF extensions.
- Anchors per the brief, plus the extras `seat_top`, `hide_work_target`, `grind_worker`, `water_bowl_spot` and `debris_center`.
- Reproducible generator and full check pipeline (`source/build_all.sh`); the rebuild is byte-identical.
- Independent checks:
  - pure-Python GLB parse;
  - Blender re-import with contact/collision measurement;
  - Godot 4.5.1 import probe;
  - 58 GPU captures;
  - GIF/MP4 motion previews;
  - Blender workbench sheets.

### Iterations inside r001 (before delivery)

- **Seated preview figure.** Re-posed (log axis, seat height) until the body-to-log distance was 0.0 mm with no penetration over 5 mm.
- **Hide frame.** Raised to the `work` clip's hand height, so that the hands touch the hide over the whole loop.
- **Debris scatters.** Remade because at ortho 16 the 1.4–4 cm flakes were sub-pixel and both scatters read as brown loam. Chip-spread litter patches were added and the flakes/splinters enlarged; the colour check now passes (CHECKS row 20).

### Deviations (also in `asset.json`)

- **D1** No ENE seated clip exists, so the seated worker is a preview-only pose derived from `person_ene_a` `work` frame 0.
- **D2** `grind_slab_spot` marks the slab hollow and `grind_worker` holds the worker origin. The ENE `work` stoop does not reach the slab: hands are 0.61–0.66 m above it. NEO-POLISH-001 (unmerged) was measured as a bonus.
- **D3** Own 512² atlas instead of ENE-HOUSE-001's, which has no bone, spilite or hide tones.
- **D4** Extra anchors beyond the brief.
- **D5** The 30 bone tools use glTF mesh reuse, not `EXT_mesh_gpu_instancing`.
- **D6** The interior occupies ENE-HOUSE-001 `store_spot_4`, `sleep_spot_3` and the `work_spot` area. The hearth, entrance path and bed pads stay clear.
- **D7** Stand-ins for the ENE-POTTERY-001 water bowl and the ENE-TOOLKIT-001 blanks and adze.
