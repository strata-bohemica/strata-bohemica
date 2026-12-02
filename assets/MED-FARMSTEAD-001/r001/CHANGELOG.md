# MED-FARMSTEAD-001 r001 — CHANGELOG

## r001 (2026-11-06) — first return

**Brief:** `art/briefs/medieval-batch1/MED-FARMSTEAD-001.md` (yard kit: plot fence and gate, well, yard tank, dung heap, cellar, garden beds). The contract is `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` + `RETURN.md`, and the metadata is kit spec 2.0.

### Delivered

- **Required GLBs (11):** `fence_wattle_5m`, `gate_yard`, `gate_wicket`, `well_windlass`, `well_sweep`, `yard_tank`, `dung_heap`, `cellar_small`, `cellar_small_roofoff`, `garden_beds`, `yard_props`. All are within budget (per state where the brief says so).
- **Clips:** `gate_open`/`gate_close` 1.5 s; `wicket_open`/`wicket_close` 1.0 s; `bucket_lower`/`bucket_raise` 3.0 s (windlass); `sweep_lower`/`sweep_raise` 2.0 s. All are NLA clips at 24 fps, Godot `loop_mode` 0.
- **States as nodes:** `tank_full`/`tank_low`/`tank_dry`; `heap_low`/`heap_high`/`heap_carted`; `spring`/`summer`/`autumn`/`winter`.
- **Anchors:** every anchor in the brief, plus `wicket_center` and `label_anchor` on every model.
- **Materials and texture:** `MFS_kit` + `MFS_water` and one procedural 512² atlas. Everything is opaque and single-sided, with no extensions.
- **Terrain cuts** declared for the wells, the tank and both cellars; the kit's aprons, dams and collars cover the cut edges.
- **Source and rebuild:**
  - deterministic Blender 5.2.3 generator, `.blend`, independent GLB parser, Blender re-import;
  - Godot 4.5.1 import probe and GPU previews (39 stills, 4 GIFs);
  - three-build byte-identity check.

### Iterations made after viewing the GPU renders

1. **Real fixtures.** The first full preview pass used PERSON r002 and a grey placeholder house. When MED-PERSON-001 r001 (PR #229) and MED-FARMHOUSE-001 r001 (PR #228) appeared, the previews were re-rendered with `person_med_a`/`_b` and `farmhouse_three_part`. The house sits at (−13, 0, 16.6), gable to the green, over a terrain cut.
2. **Well placement.** The well moved from (−7.5, 14) to (−6.5, 14) to clear the farmhouse eaves.
3. **Sweep orientation in the plot.** In the 9-plot view the sweep beam (reach x −5.68) passed through the farmhouse, so the plot staging now turns `well_sweep` 180° to swing over the yard. This is a staging change only; the GLB is unchanged.
4. **Village camera targets.** These were moved from the plot centre to the house, well and heap yard (ortho 25 → (−1.5, 0, 14.5), ortho 16 → (−1, 0, 15)) so that both working villagers and the kit read at size 16.

### Deviations from the brief

- **D1 Shaft depth.** The well shaft is 2.4 m deep with water at −2.2 m, not the ~7 m exposed at Březová Lhota. A deeper shaft is invisible from the village camera, and the shorter rope keeps the windlass clip at 3 s. The cut-away previews are labelled.
- **D2 Persons.** The brief names PERSON r002. As the assignment requires, the previews use MED-PERSON-001 r001 (`person_med_a`/`_b`, 1.70 m) from the unmerged branch `art/med-person-001-r001@5beb904`. No new person clips were made.
- **D3 Farmhouse and barn.** MED-FARMHOUSE-001 r001 (`art/med-farmhouse-001-r001@b4675ac`, unmerged) is used in the plot views. The barn is still a labelled grey placeholder. No fixture is shipped.
- **D4 Extras.** `wicket_center` anchor and wicket clips. `yard_props` is laid out as one child node per prop.
- **D5 Waste pit.** It is listed as evidence only and not requested as a GLB, so it is not modelled.
