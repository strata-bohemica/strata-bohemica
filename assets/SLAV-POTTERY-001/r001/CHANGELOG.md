# SLAV-POTTERY-001 — changelog

## r001 (2026-11-07)

Brief: `art/briefs/slavic-batch2/SLAV-POTTERY-001.md` (Early Slavic batch 2, proposal) with `art/briefs/slavic-batch2/README.md`; contract `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` + `RETURN.md`, kit spec 2.0.

### Delivered

- 12 GLBs in `models/`: `pot_vase_l` (Clean / Sooted), `pot_vase_m` (Clean / Sooted, carry_grip), `pot_wide_s`, `pot_squat_s`, `cup_small`, `bowl_inturned`, `plate_flat`, `tray_roasting` (Empty / Grain), `pot_sunk_floor` (floor_level), `pot_vase_urn` (stone lid, lid_seat), `sherd_scatter`, `pot_burnt_deformed`.
- One material (`SLAVPOT_clay`) and one shared 1024² procedural atlas; no extensions; doubleSided and alphaMode omitted everywhere.
- Reproducible Blender generator and editable `.blend`; independent parser, Blender re-import and Godot import checks; 88 Godot 4.5.1 GPU captures; product sheets, village views, close-ups, carry GIF/MP4 and state GIF.

### Iterations during the job

1. Atlas tuning: the first atlas had strong grit and mica, a dark body and saturated slip; lightened the body, reduced grit, softened slip.
2. Smoothing smudges were dense, short and stripy (risk of a wheel-rilled read). Made them fewer, longer and wider, mostly horizontal with breaks and only faint papillary ripple.
3. In the Godot close-ups and ortho-16 crop the firing clouds were too small to register; added a layer of large soft clouds restricted to the body (not the rim / interior).
4. Burnt pot read like a clean pot with a crack; strengthened the blackening.
5. Rim-asymmetry measurement first grouped vertices about the vessel axis and mixed lip and inner-lip sections of the leaning rim; rewritten to cluster rim-top vertices by azimuth about the rim centre. The model rim amplitude was then trimmed (vase_l, cup) to keep rim Ø within ± 5 mm of the Libice/Senica values while keeping ± 3–5 mm asymmetry.
6. Sunk-pot collar first met the wall ~6 mm outside it (measured in the Blender re-import; an open seam); now its inner edge is built from the pot's own lip vertices, 1.2 mm inside the wall.
7. Product-sheet front/side views showed mostly empty sky; cropped. Special sheet re-framed so the sunk pot below the floor line is visible.

### Deviations

- People: SLAV-PERSON-001 r001 from its open PR branch (not merged) — person_slav_a / person_slav_b, unchanged copies. PERSON r002 was not needed.
- Oven: KILN-001 hearth parts as a labelled stand-in for the batch-1 corner stone oven (not merged); preview-only floor patch, no house.
- Carry adapter: POT-001's fixed 0.25 m lift generalised to carry_grip.y + 0.02 (pot_vase_m sits 8 mm above the head-cloth). The raised hand stays 0.142 m from this smaller pot.
- Extra anchor `grain_surface` (tray); `lid_seat` carries the lid plane's 0.5° rotation.
- `pot_sunk_floor` collar is an open, up-facing floor surface (listed in asset.json `open_surface_exceptions`); the game floor needs a hole (r ≤ 0.15 m).
- Rim asymmetry, lumps and fingertip smoothing are not resolvable at ortho 16 (true-scale limit); marked failed in CHECKS. Large firing clouds and the soot band do read.
- `tools/inspect_asset.py` not run or edited (unknown ID).
- The dispatch's `econ/…/economy` and `work4/…/economy-batch4/README.md` paths do not exist here; the economy research was read from `origin/docs/economy-research`.
