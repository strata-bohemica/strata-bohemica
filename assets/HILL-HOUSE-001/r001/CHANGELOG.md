# HILL-HOUSE-001 r001 — CHANGELOG

## r001 (2026-11-06) — first return

**Brief:** `art/briefs/hillfort-age-batch1/HILL-HOUSE-001.md` "HILL-HOUSE-001 r001 — Above-ground log house, wattle variant and acropolis hall; roof-off; build and decay states", with the shared rules in `art/briefs/hillfort-age-batch1/README.md`. Research: `content/research/hillfort-age/README.md` §3.2 and §3.3. Contract: `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`, kit metadata spec 2.0. Input SHA-256 hashes are in `checks/input_hashes.json`.

### Delivered

- **8 GLBs** in `models/`:
  - `loghouse_450x400`, `loghouse_450x400_roofoff`
  - `wattlehouse_450x400`, `wattlehouse_450x400_roofoff`
  - `hall_800x600` (alternative roof nodes `RoofThatch` and `RoofShingle`), `hall_800x600_roofoff`
  - `loghouse_states` (six exclusive `State_*` nodes)
  - `yard_kit` (separable `Woodpile`, `ChoppingBlock`, `HenHouse`, `GardenBed`)
- **Material and texture:** one material, `HILLHOUSE_atlas`, and one procedural 1024² atlas. Everything is opaque and single-sided, with no glTF extensions and no animations.
- **Anchors:** all the anchors the brief requires, plus `door_sill` and `oven_tend`.
- **Source:**
  - generator `source/gen_house.py` and atlas painter `source/gen_atlas.py`;
  - native `source/hill_house_kit.blend`;
  - one-command rebuild and verification `source/build_all.sh`;
  - independent checks: `inspect_glb.py`, `verify_reimport.py`, `contact_check.py`, `reopen_check.py`, and the Godot probe and capture scripts in `source/godot/`.
- **Previews:** 42 Godot GPU stills (six standard views plus two wireframes, village, hall, roof-off, states, scale, repeat demo, yard kit, contact and culling), plus `states_sequence.gif` and `states_sequence.mp4`.

### Deviations

- **D1 orientation.** The brief's "ridge along X, door in the +Z gable" cannot hold, because a gable end is perpendicular to the ridge. I kept the door in the +Z gable and the +Z model front, so the ridge runs along **Z**. The log house is 4.0 m (X) × 4.5 m (Z) and the hall 6 m (X) × 8 m (Z). File names keep the brief's `_450x400` and `_800x600`.
- **D2 extra anchors.**
  - `door_sill`: threshold top.
  - `oven_tend`: a person's root in front of the oven, facing the mouth.
  - Hall `bench_sit_1..2` are aliases of `feast_seat_1` and `feast_seat_5`, so generic sitting code works in the hall.
  - The hall has no oven and therefore no `oven_mouth`.
- **D3 own oven.** SLAV-OVEN-001 is not merged, so the clay dome oven is my own geometry, in the same (−X, −Z) corner at floor level.
- **D4 node split.**
  - Tie beams are a separate `TieBeams` node, kept in the roof-off files (brief: "top log course and tie beams kept").
  - Gable infill is `GableBoards` and is dropped in roof-off.
  - The full hall file contains both roof nodes. Its 2 452 triangles count both; the thatch-only figure is 2 288 and shingle-only 2 212.
- **D5 dependencies not merged.**
  - HILL-PIT-001: no pits are shown in the farmstead view.
  - SLAV-HOUSE-001: the scale comparison uses the HOUSE-001 fixture instead, labelled "scale only".
  - HILL-PERSON-001: PERSON r002 and SLAV-PERSON-001 villager A from the unmerged PR #198 branch stand in.
- **D6 seated previews.** PERSON r002 has no seated clip. The seated previews use bone rotations applied in Godot for the preview only, and no character file is changed or shipped.

### Fixes made during r001 (before return)

- Two kinds of exactly coincident inner faces left unbalanced edges in the hall `RoofShingle`. The two ridge boards are now one closed inverted-V solid, and the first shingle rows start 0.02 m from the ridge line. All 8 GLBs are now watertight and oriented.
- The sleep anchors were raised to the top of the blanket (+0.03 m). The ray-cast gap to the surface is 0.000 m for every tested anchor.
- The `roof_repair_*` anchors are emitted only when the full walls exist (Roofing, Done and Abandoned states and the houses), not on the Sill and Walls states.
- The hearth was moved out of the door path to (−0.5, 0.38). The tie beams stay in roof-off.
