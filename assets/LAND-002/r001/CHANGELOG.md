# LAND-002 changelog

## r001 — 2026-11-07

First delivery for the brief `art/briefs/eba-batch1/LAND-002.md`, EBA batch 1. That batch is a proposal, not a frozen pack. The job follows the contract in `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`.

### Delivered

- **Seven GLBs** in `models/`: `ruin_postframe_low`, `ruin_mound_grassed`, `pit_sinking`, `field_fallow_weedy`, `field_scrub`, `regrowth_saplings` and `regrowth_young_wood`.
  - They share one atlas pair (opaque RGB 1024² and card RGBA 1024²) and two materials.
  - Every model has a `center` and a `label_anchor`.
- **Palette-indexed saplings.** There are 16 slot nodes named `slot_NN_pK`, plus six shared prototype meshes, so the host can set each chapter's species mix.
- **Counter-scalable elder nodes** in the grassed mound, so the mound can take non-uniform host footprint scaling.
- **Previews.** All are GPU renders from Godot 4.5.1 (Compatibility/OpenGL):
  - an interval GIF and MP4, 11 s;
  - stage stills at ortho size 25 and 16;
  - per-model village views;
  - host-scale and palette demos;
  - a repeated-instance demo;
  - culling and contact close-ups;
  - the six standard sheets.
- **Independent checks:**
  - GLB parse;
  - Blender re-import;
  - a byte-identical rebuild from source and from the `.blend`;
  - the Godot import log and import check;
  - shape and contact measurements.

### Deviations from the brief

- **No LAND-001 terrain in the GIF.** LAND-001 is not merged, so the interval GIF/MP4 uses a flat test plane. Supplementary stills on the unmerged LAND-001 r001 terrain are included as `godot_land001_*`, with the overlays tilted to the fitted plot plane.
- **No double-sided cards.** Vegetation cards use `doubleSided=false` with explicit back faces, the same as VEG-001, FIELD-001 and FIELD-002. No double-sided exceptions are needed.
- **Demo ruin scale.** In the demo, the ruins on HOUSE-001 plots are scaled to 0.42 × 0.82, which is the HOUSE-001 footprint × 1.6. Native 16 × 7 m views are also included.

### Iterations made after reviewing the Godot renders

- Fixed the rubble-ridge winding, which had been culled from above.
- Split the roof into three broken, closed slabs. A single tent-like mass read as an intact low roof.
- Made the thatch heaps lumpier.
- Rebuilt the mound as rounded-rectangle offset rings. This replaced a stepped grid outline.
- Muted the loam, turf and daub tones to sit with the village ground.
- Enlarged the weed cards and removed polka-dot litter cards from the young wood.
- Moved the demo pits off the mounds.
- Capped sapling tops at 4 m and tree crowns at 10 m.
