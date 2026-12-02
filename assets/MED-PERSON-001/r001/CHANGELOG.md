# MED-PERSON-001 r001 — changelog

Brief: `art/briefs/medieval-batch2/MED-PERSON-001.md` (high medieval batch 2 proposal, around 1320), contract `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` + `RETURN.md`, metadata `templates/person-asset.json` spec 1.0. Revision r001 (first return).

## Content

- New high medieval appearance on the **byte-identical PERSON r002 rig and clips** (parity table: no unintended differences).
- `model.glb` = `models/person_med_a.glb` (tunic and hose); `person_med_b.glb` (gown and veil, delivered as a **second model sharing the rig**); `person_med_c/d.glb` = a/b meshes with palettes c/d.
- Shape keys: `hem_hitched` (a, b), `veil_off` with two long braids (b).
- Six empty attachment nodes: `head_wear`, `belt_front`, `belt_side.L/R`, `waist_tuck`, `shoulder_cape`.

## Process notes

- A first agent run was interrupted by a runtime restart; this run reused its generator and scripts, then rebuilt everything from scratch and re-measured.
- Fixed `godot_check.gd`: under `--headless` Godot's dummy RenderingServer returns no blend-shape arrays, the script errored and hung. It now runs windowed on OpenGL, guards the read, and has a watchdog quit.
- Extended the ortho-16 comparison from r002 + SLAV to r002 + NEO, EBA, LT and SLAV-PERSON-001 a/b (read-only from unmerged PR branches).

## Deviations

- Metadata is person spec 1.0 (as the brief requires) with an added kit-style `models` list.
- `rest` (inherited r002 clip): forearms cross the pouched fold of a by 23 mm, and the hitched skirt by 29–33 mm with `hem_hitched`. The brief sets no limit for rest. Clips cannot change (byte-identity), and a smaller pouch would weaken the MB01 silhouette.
- Godot's default keyframe optimizer gives rest −1.2 mm (same as r002). The documented recommended setting disables it.
- MED-FARMHOUSE-001 and MED-POTTERY-001 are not merged: HOUSE-001 is used for scale only, and pitcher contact is untested.
- The repository intake tool was not used (it does not know this ID). Independent checks are in `checks/`.
- The fit of hood/hat items on `head_wear` is left to MED-DRESSACC-001. Previews use labelled placeholders only.
