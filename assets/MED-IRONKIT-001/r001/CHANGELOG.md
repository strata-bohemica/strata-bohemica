# MED-IRONKIT-001 — changelog

## r001 (first return)

Brief: `art/briefs/medieval-batch2/MED-IRONKIT-001.md` (r001, High medieval batch 2, proposal) with the batch README and the bronze-bohemia-opus-v2 COMMON.md / RETURN.md contract.

- New kit: 16 GLBs in `models/` (15 tools + `toolrack_med`), shared 512² atlas, two materials (`MED_IRONKIT_matte`, `MED_IRONKIT_iron`), all single-sided and opaque, no glTF extensions.
- Semonice-measured items matched within ± 5 mm; smith's mark on `sickle_smooth` and `knife_med`; `knife_med` states `Bare` / `Sheathed` by sheath-node visibility.
- Reproducible generator (`source/gen_ironkit.py` → `kit_build.py`, `tools_a/b/c.py`, `kit_common.py`, `kit_geom.py`); two runs give byte-identical GLBs.
- Person adapters (`source/adapters.json`) for sickle and axe in `hand.R` and the sheathed knife at `belt_side.R`, found by grid search on the exported GLBs (`source/adapter_search.py`).
- Godot 4.5.1 Compatibility import, headless check and GPU previews (six standard stills, village ortho 25, interior ortho 16, contact, culling, GIF/MP4).
- Resume run: added `source/make_metadata.py` (asset.json from `checks/`), `source/blend_reopen.py` + `checks/blend_reopen.txt`, PROVENANCE/CHECKS/CHANGELOG, ZIP.

### Deviations

- Fixtures MED-PERSON-001 r001 and MED-FARMHOUSE-001 r001 are unmerged drafts; previews must be re-shot if they change.
- No axe clip exists in MED-PERSON-001: the axe still uses `idle` at t = 1.5 s. Over the whole idle loop the axe crosses the body (max 19 mm person_med_a, 56 mm person_med_b) — recorded as info, the deliverable is the still.
- `toolrack_med` exposes `hang_<tool>` anchors (one per peg) plus `label_anchor` instead of a single `hang`.
- Village-angle ortho 16 view is the interior cut-away (`godot_interior_ortho16_grid.png`) so the rack is readable; the exterior village view is at ortho 25 (plus 8 and 4).
- `tools/inspect_asset.py` does not know this ID; it was not run or edited. Independent measurements are in `checks/`.
