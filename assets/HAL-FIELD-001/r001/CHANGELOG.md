# HAL-FIELD-001 — Changelog

## r001 (first return)

**Added**

- 22 kit GLBs:
  - `fallow_grazed_{spring,summer,autumn,winter}`
  - `spelt_{young,green,ripe,stubble}`
  - `poppy_bed_{green,flower,capsule}`
  - `vetch_bed_{green,flower}`
  - `field_fence_{wattle_4m,deadhedge_4m,gap}`
  - `tree_lopped_{elm,ash,lime}` (states `Leafy`/`Lopped`/`Winter`)
  - `leaf_bundle`, `leaf_fodder_rack` (`Fresh`/`Dried`), `leaf_fodder_stack`
  - The kit shares 11 materials and 11 embedded atlases. Every file is within budget.
- 4 motion GLBs on the HAL-PERSON-001 r001 base (`person_hal_a`):
  - `person_lop_branches`: loop 2.5 s, socketed-axe proxy, labelled “prop pending”.
  - `person_tie_bundle`: 5 s, starts and ends on idle.
  - `person_feed_leaves`: 3 s, carry then throw over a pen fence; ends on idle.
  - `person_set_fence`: loop 3 s, mallet and rod.
- Seeded generators and painters, `.blend` sources and the check and preview tooling in `source/`.
- Godot 4.5.1 GPU previews for demos 1–5, the turntable, wireframe, culling views and 11 contact shots. Each clip has a GIF and an MP4, and the full fodder sequence has its own GIF and MP4.

**Fixed during production**

- `field_fence_gap` was over budget. The hinge rings were reduced to 4 segments, bringing it to 288 tris (≤300).
- The zone D orthographic layout was reframed. The main view uses 4 abutting fallow tiles so the fallow clearly dominates, and a literal 3-tile variant was added.
- The ortho 16 and isometric/wireframe cameras were reframed so the tree crowns are not clipped.
- The person `.import` needs `gltf/naming_version=2`; without it, Godot drops bone-attached empties. This is documented, and recommended `.import` files are shipped.

**Deviations** (also listed in `asset.json`)

- Builds on HAL-PERSON-001 from its open PR #256, which is not merged. The assignment allows this once the PR exists.
- Axe proxy: HAL-IRON-001 (PR #266) is not merged.
- Spelt is built here because LT-FIELD-001 (PR #179) is not merged.
- `feed_leaves` starts in the hip-carry pose; the host blends in from idle.
- The zone D main view uses 4 fallow tiles. A 3-tile variant is provided.
