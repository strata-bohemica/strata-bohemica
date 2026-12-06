# STATE-HOUSE-001 r001 — CHANGELOG

## r001 (2026-11-06) — first return

**Brief:** `art/briefs/early-state-batch1/STATE-HOUSE-001.md` with `art/briefs/early-state-batch1/README.md`. Research: `content/research/early-state/README.md` §3.2, §3.3. Contract: `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`, kit spec 2.0. Input hashes: `checks/input_hashes.json`.

### Delivered

- **5 GLBs** in `models/`: `sunken_440`, `sunken_440_roofoff`, `sunken_440_states` (`State_Dug`, `State_Done`, `State_Abandoned`, `State_Filled`), `house_official`, `house_official_roofoff`.
- One material `STATEHOUSE_atlas`, one 1024² procedural atlas; all opaque, single-sided, no extensions, no animations.
- Brief anchors plus extras (`work_spot`, `chopping_block`, `door_inner`, `table_center`, `chest_front`, `ladder_foot`, `loft_center`, `spoil_top`, `hollow_center`).
- Source: generator, atlas painter, native `state_house_kit.blend`, `build_all.sh`, independent checks, Godot scripts.
- 54 GPU stills plus `states_sequence.gif/.mp4` in `previews/`.

### Fixes made during the run (before return)

- Tie-beam ends and top gable-course log ends pierced the official's roof: gable courses are now clipped to the roof plane and tie beams stop inside the walls.
- Removed a repeated dark oval from the daub atlas region.
- `State_Abandoned` wall: neighbouring daub and wattle arcs shared end sections (9 non-manifold edges); they are now separated by a 5 mm crack, so every arc is a closed solid. `write_asset.py` now fails if any model is not closed or over budget.
- `door_front` of the sunken house moved to host ground y = 0; `work_spot` moved to the chopping block (it coincided with the bench).

### Deviations

See `asset.json` → `deviations` (D1 ridge along Z, D2 host-terrain hole r 2.5 m, D3 outer-ring head clearance, D4 extra anchors, D5 unmerged dependencies, D6 preview-only seated poses).
