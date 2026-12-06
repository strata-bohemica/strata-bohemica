# SLAV-FIELD-001 — changelog

## r001 (first return)

**Brief:** `art/briefs/slavic-batch1/SLAV-FIELD-001.md` r001 — small irregular plots: naked-wheat-led mix, spelt, rye and oats strips, weedy long fallow (Early Slavic batch 1, proposal).

### Delivered

- 13 self-contained GLBs in `models/`: `spelt_{growing,mature,harvested}`, `rye_{growing,mature,harvested}`, `oats_{growing,mature,harvested}`, `mixed_plot_mature`, `fallow_long_{young,old}`, `plot_edge_kit`.
- One shared kit atlas pair (plant cut-out PNG RGBA, ground/bark/stone JPEG) and two materials across the whole kit.
- Anchors `work_row_1..3`, `sheaf_drop`, `edge_1..4`, `label_anchor` (+ `base_center`) on every patch; edge kit has `base_center`, `stone_pile_top`, `edge_1/2`, `label_anchor`.
- Plant meshes split into `plants_band_1..3` (west / centre / east) matching the three work rows, so a host can hide a band as it is reaped.
- Reproducible generator (`source/build_all.sh`) incl. independent checks, Godot GPU previews, sheets and GIF; native `.blend`.

### Deviations from the brief

- Scale figure: SLAV-PERSON-001 r001 (`person_slav_a`, PR #198 branch) instead of PERSON r002 — same body and rig; the batch README prefers SLAV-PERSON-001 once its PR exists.
- Oats mature visible height 0.87 m instead of "about 1.0 m", so the required order rye > spelt > wheat > barley > oats > millet holds against FIELD-001 barley (0.92 m).
- Rye (≈9.9 × 3.3 m strip) and oats (≈6.7 × 6.0 m patch) are smaller than the 10 × 10 m frame, following "narrow edge strips" / "small patch".
- `plot_edge_kit` is a ~6.6 m edge stretch, not a 10 × 10 m patch, so it has no work-row anchors.
- Six standard stills are Godot GPU renders (batch README rule), not Blender renders.

### Not changed

No fixtures, existing returns, briefs or tools were modified. No git state was changed.
