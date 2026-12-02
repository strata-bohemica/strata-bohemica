# ANIMAL-003 r001 — changelog

## r001 (first revision)

Brief: `art/briefs/economy-batch11/ANIMAL-003.md` ("goat and young livestock") with the batch-11 README and the shared batch-4 rules, executed under the opus-v2 `COMMON.md` / `RETURN.md` contract and following ANIMAL-001 r001 conventions.

### Delivered

- `models/goat.glb`: 788 triangles (≤ 900). Clips: idle, walk, graze, browse_up (reaching a shrub), lie_down, lie_idle, stand_up.
- `models/calf.glb`: 692 triangles (≤ 700). Clips: idle, walk, follow_trot, suckle_loop. The suckle_loop is placed beside ANIMAL-001 cattle with a documented and measured offset.
- `models/lamb.glb`: 496 triangles (≤ 500). Clips: idle, walk, skip.
- Shared ANIMAL-001 rig names, `base_center` and `head_lead` anchors, one material and one 512² kit atlas with four coat columns per species. The calf and lamb columns match the ANIMAL-001 parents.
- Editable `.blend` sources and a deterministic generator. Independent GLB, Blender and Godot checks, and the suckle fit.
- Six standard stills, village views at ortho 25/16 with the actual PERSON r002, and a demo with the ANIMAL-001 herd. GPU GIF/MP4 for every clip, the ground speeds and the herd. Contact and culling close-ups.

### Deviations and notes

- The Godot 4.5.1 importer renames `suckle_loop` to `suckle` (it strips the `_loop` suffix). The GLB keeps the brief's name; the documentation and import settings use `suckle` on the Godot side.
- ANIMAL-001 cattle have no udder (read-only, unchanged). The calf muzzle meets the inguinal belly, and the nudges press ≤ 9 mm into it.
- `browse_up` is one 3 s clip from idle to idle (rise, two tugs, drop), so it can loop or play once. The goat body shifts 50 mm back while rearing; the root stays fixed.
- The walk loops hold 2 (goat, calf) or 3 (lamb) stride cycles per 1 s loop, keeping the herd speed of 0.8 m/s.
- The repo intake tool was not run or edited; independent checks are in `checks/`.
- No FENCE/fodder props: not part of this brief.
