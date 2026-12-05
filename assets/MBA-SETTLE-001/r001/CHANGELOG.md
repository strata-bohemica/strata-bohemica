# MBA-SETTLE-001 — changelog

## r001 (2026-11-07)

First return for brief `art/briefs/middle-bronze-batch1/MBA-SETTLE-001.md`: the Tumulus-culture hamlet ground kit, c. 1400 BCE, Middle Bronze Age batch 1. It follows the bronze-bohemia-opus-v2 contract (`COMMON.md` + `RETURN.md`), kit spec 2.0.

**Added**

- 13 GLBs, with triangle counts:
  - `pit_conical_open` 455, `pit_conical_sealed` 386, `pit_conical_emptied` 466, `pit_conical_refuse` 505;
  - `pit_bowl_refuse` 424;
  - `firingpit_loaded` 1,106, `firingpit_burning` 522, `firingpit_fired` 1,000, `firingpit_failed` 967;
  - `hearth_outdoor_cauldron` 632, `oven_dome_small` 702;
  - `hamlet_layout_reference` 504, `ground_dressing_mba` 1,220.
  - Kit total: 8,889 triangles. All within budget.
- `models/layout.json`: the machine-readable layout frame, with plots, clusters, paths, pens, the label and the brook contract.
- Materials: one shared material (`MBASETTLE_kit`) with an embedded 1024² procedural atlas, plus an untextured emissive `MBASETTLE_ember` for embers and the hearth fire only. No extensions, no doubleSided, OPAQUE only.
- Anchors:
  - the 17 layout anchors from the brief;
  - per-model work anchors, documented in `asset.json` `anchor_semantics`: `rim_access`, `base_center`, `cover_spot`, `cover_rest`, `dump_spot`, `fuel_spot`, `pot_rest`, `stoke_spot`, `floor_stand`, `lift_spot`, `pot_seat`, `fire_bed`, `mouth`, `tend_spot`, `daub_heap_1..2`, `woodpile`.
- A terrain contract with one shared cut per state family, so a spot can swap state without re-cutting:
  - conical: cut R 0.80 m, apron 1.20 m;
  - firing + bowl: cut R 1.15 m, apron 1.60 m.
- A reproducible Blender generator, the native `.blend`, and independent GLB, Blender and Godot measurements, including:
  - ground contract, sections, path check, PERSON contact;
  - reopen and determinism.
- Godot 4.5.1 GPU previews:
  - six standard stills;
  - village ortho 25 / 16 / 40 and eye level;
  - wide maps;
  - sections with feet on the floors;
  - culling, contact, firing states;
  - the firing GIF / MP4;
  - the EBA vs MBA top-map comparison.
- A rebuild script, `source/build_all.sh`.

**Deviations from the brief**

- **House and ruin stand-ins.** MBA-HOUSE-001 is not on origin. Previews use HOUSE-001 r001 stretched to each plot as a labelled scale stand-in. The ruin stand-in is LAND-002 r001 `ruin_postframe_low` (unmerged branch, read-only), scaled to 25 × 8 m.
- **Person fixture.** MBA-ADORN-001 is not on origin, so PERSON r002 is the person fixture, using its existing clips only.
- **House fronts face SW.** Following the evidence, the house plots' long axes run NW–SE (MBA-S1 p. 94), so the front long wall faces SW, downslope. The research README's "entrance in a long wall facing SE" (R) cannot hold with NW–SE long axes.
- **Conical pit form.** The conical pits narrow downwards as the brief asks (MBA-S1 p. 126, "special conical shape"). Many Czech storage pits widen downwards instead.
- **Built-in lids.** Lids are built into the pit GLBs (R 0.70 m). The EBA-PIT-001 covers (R 0.65 m) are too small for the 1.2 m mouth with its lip.
- **Dressing frame.** `ground_dressing_mba` is authored in the layout frame: place it at the layout origin.
- **Pens.** Pens are outline markers only: there are no fences around the hamlet.
- **Hearth and oven.** Both sit on the ground with no terrain cut.
- **`dump_spot`.** It is a drop target, not a stand point. Contact tests use `rim_access` for the dumping worker.
- **EBA comparison.** EBA-SETTLE-001 is not merged. The comparison uses its r001 top map, read-only, and is labelled as an unmerged reference.
- **Economy batch 4 README.** `../work4` was unavailable, so the economy-batch4 README was read from origin via `git show`.
- **Old intake tool.** `tools/inspect_asset.py` was not used or edited. The checks are this return's own scripts (see CHECKS.md).
