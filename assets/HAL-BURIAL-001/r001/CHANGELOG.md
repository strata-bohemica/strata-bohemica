# HAL-BURIAL-001 — changelog

## r001 (2026-11-09)

Brief: `art/briefs/hallstatt-batch1/HAL-BURIAL-001.md` + `README.md` (Hallstatt batch 1, proposal) under the
`art/handoffs/bronze-bohemia-opus-v2/` COMMON.md / RETURN.md contract (kit spec 2.0).

First revision. Eight self-contained GLBs (`chamber_open`, `chamber_roofed`, `barrow_fresh`, `barrow_grassed`,
`barrow_memory`, `cremation_pit_open`, `cremation_pit_closed`, `cemetery_patch`) from one reproducible Blender
generator with one shared 512² atlas and two materials; editable `.blend`; full measurement and Godot GPU preview
pipeline (`source/build_all.sh`). The job was interrupted once (machine offline) and resumed: all generation,
measurements and renders were re-run end-to-end on 2026-11-09; the regenerated GLBs are byte-identical across two runs.

### Deviations from the brief

* **Vessels are not HAL-POTTERY-001 meshes.** That return is unmerged (PR #264) and its GLBs are too heavy to fit
  20 vessels plus chamber into 6 000 tris; the kit uses its own low-poly profiles after its types (painted 6,
  graphite 8, coarse 6).
* **HAL-WAGON-001 `wagon_dismantled` not shown** (not available); `wagon_spot` is exported and marked with a labelled
  footprint helper in previews.
* Mourners: PERSON r002 plus **unmerged** HAL-PERSON-001 r001 person_hal_a/b/c (PR #256), labelled.
* Extra anchors beyond the brief list: `terrain_cutout_nw/se`; barrow `center`, `chamber_center`, `stele`,
  `stand_spot` (+ `crest_point`, `stone_toppled` on memory); cemetery `barrow_spot`, `pit_grave_center`,
  `cremation_1..8`; cremation pit `urn_spot`, `pit_floor`, `marker_stone`.
* `chamber_open` / `chamber_roofed` bounds include the spoil heap and trampled ground (6.7 × 7.2 m), not just the
  4 × 3 m pit.
* `cemetery_patch` leaves a round cut-out (r 7.5 m) at `barrow_spot` that must be filled by one `barrow_*` model.
* `chamber_roofed` (1836 tris) is a closing state of the same pit, not an overlay on `chamber_open`; states are
  mutually exclusive.
