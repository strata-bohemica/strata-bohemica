# EBA-HOUSE-001 — changelog

## r001 (7 Nov 2026)

First delivery for brief `art/briefs/eba-batch1/EBA-HOUSE-001.md` (EBA batch 1, proposal; contract `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` + `RETURN.md`, kit spec 2.0).

- Seven GLBs: `longhouse_21m`, `longhouse_16m`, `longhouse_21m_wattle`, `longhouse_16m_wattle`, `longhouse_21m_roofoff`, `longhouse_16m_roofoff`, `annex_leanto`. One shared 1024² procedural atlas, three materials (`EBAHOUSE_wood`, `EBAHOUSE_earth`, `EBAHOUSE_thatch`), all opaque, single-sided, no extensions.
- Reproducible Blender generator + editable `.blend`; independent GLB parser, contact/clearance checker, Blender re-import, Godot 4.5.1 import probe and 48 Godot GPU captures (+ variant sheet and state-cycle GIF composed from them).

### Deviations and decisions

- **Character fixture:** EBA-PERSON-001 was not merged; no `origin/art/eba-person-001-r001` ref existed in the clone and `git ls-remote origin` failed ("Repository not found") from this environment, so PERSON-001 r002 is used as the labelled 1.70 m stand-in in every preview.
- **NEO-HOUSE-001:** not merged; its r001 `longhouse_3part.glb` was read from the unmerged branch `origin/art/neo-house-001-r001` for one chapter-comparison still, labelled "unmerged branch – comparison only" and rotated 90° to lie E–W. Not part of this return's outputs.
- **Extra node `DoorLeaf`** (brief: optional) — an open plank leaf hinged inside the north jamb.
- **Porch** parts live in existing nodes (posts in `Posts_wall`, beam in `Wallplates_ties`, rafters in `RoofFrame_upper`, thatch in `Roof`), so the roof-off variant also drops the porch roof and rafters.
- **Hearth** is in its own node `Hearth` (12 field stones round an ash bed, c. 1.15 m across) — the KILN-001 `hearth_base` footprint (1.19 m), not its mesh.
- **Wall-post spacing:** 0.75–0.76 m on the long walls (brief c. 0.75 m), 0.72–0.73 m on the gables, 0.52–0.53 m on the 1.06 m chamfer cuts; all inside the E 0.5–1.0 m range.
- **Three-aisled western third (21 m):** inner posts at x = −7.0 and −3.5, z = ±1.95 m, carrying side purlins; section x = −10.5…−3.5 (one third of 21 m).
- **Annex:** to join under the 1.9 m main eave, its board roof (not thatch, R) is pitched 7° and its front beam underside is 1.39 m — a stooping storage lean-to, not a walk-in room (function R). Five annex anchors added (`attach_wall`, `annex_center`, `annex_store_1/2`, `annex_front`).
- **Ridge height:** 6.09 m (21 m house, ridge cap top) and 5.90 m (16 m, same pitch over a narrower span) against the brief's "about 6.0 m".
