# MED-POULTRY-001 r001 — changelog

Brief: `art/briefs/medieval-batch1/MED-POULTRY-001.md` (priority 12). Revision r001 is the first return.

## r001

- **New GLBs:**
  - `hen`, `cock`, `chick`, `goose`, `gander` and `gosling`: rigged, with the brief's clips plus extras (hen/cock `roost`, goose `idle`).
  - `poultry_props`: hen-house on stilts with a ramp, perch and nest box; wicker basket with a lid; switch; feed bowl; grain scatter; anchors.
  - `person_poultry`: MED-PERSON-001 `person_med_a` plus `scatter_feed`, `catch_hen`, `hold_hen`, `basket_handover`, `basket_receive` and `herd_geese`.
- **Shared atlas:** one 512² atlas and one material for the whole kit. There are four plumage variants via UV offset.
- **Previews:** Godot 4.5.1 GPU previews and four GIF/MP4 sequences.
- **Checks:** independent GLB parser, Blender re-import, base-parity check and Godot runtime check.

### Fixes made during r001, before submission

- `gen_person_poultry.py`: the static rest scale of hidden props is `REST_SCALE = 1e-4` instead of 0. Godot 4.5 import rejected a zero basis with 132 errors; the animated keys still use 0.
- `gen_props.py`: the goose switch is dropped onto the floor after rotation. It used to sink 9.6 mm below y = 0.

### Deviations from the brief

- SLAV-HEN-001 is not merged, so the birds are new. SLAV-HEN-001 r001 appears only in the size still.
- MED-PERSON-001 is used from its unmerged branch (commit 5beb904); the brief prefers it over r002 when available.
- Props in `person_poultry` are rig children animated to follow new `grip.R`/`grip.L` nodes under the hands, rather than children of the hand bones.
- Godot strips `_loop` from the imported clip names.
- The hen-house "ladder" is a slatted ramp.
- The economy-batch4 README was unavailable; the batch README character rules were used instead.
- See `asset.json` → `deviations`.
