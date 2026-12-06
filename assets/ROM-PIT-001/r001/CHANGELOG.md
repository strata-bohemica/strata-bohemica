# ROM-PIT-001 — changelog

## r001 (first return)

Brief: `art/briefs/roman-period-batch1/ROM-PIT-001.md` (r001), Roman-period batch 1.

**Kit** (`models/`): one material `ROMPIT_kit` and one procedural 2048² atlas.
- `pit_storage_s.glb` (Ø 1.2 × 0.8 m) and `pit_storage_l.glb` (Ø 1.9 × 1.1 m): a cylindrical, steep, slightly curved profile with a flat base. Each has 8 mutually exclusive state nodes: `Dig`, `Lined`, `Full_Sealed`, `Open_InUse`, `Empty`, `Filled_Refuse`, `Filled_Daub`, `Grassed`. All states share one terrain cut and apron.
- `pit_lid.glb`: `lid_wicker` (disc on two sticks, for S) and `lid_plank` (for L), each with `lift_grip`.
- `loampit_small.glb`: 1.2 × 0.9 × 0.5 m, loess-yellow, with states `Fresh` and `Slumped`.
- `grain_basket.glb` with `carry_grip`.
- `scoop_jar.glb` with `jar_grip` (extra prop for the scoop clip).

**Motions.** The ROM-PERSON-001 man (cloak laid aside) on the PERSON r002 rig:
- `person_pit_fill.glb`: `pit_fill`, 3.0 s one-shot.
- `person_pit_scoop.glb`: `pit_scoop`, 3.5 s loop.
- `person_pit_seal.glb`: `pit_seal`, 4.0 s one-shot. It hands the S pit over from `Open_InUse` to `Full_Sealed` at 1.95 s.

**Anchors.**
- Brief set: `rim_front`, `scoop_spot`, `lid_spot`, `basket_drop_spot`, `spoil_spot`, `label_anchor`.
- Extras: `jar_spot`, `lid_aside_spot`, `floor_center`, `dig_spot`.
- Hold nodes: `basket_hold`, `jar_hold` and `lid_hold`, bone-attached in the person GLBs.

**Previews, checks and source.**
- Previews: the six stills, village views at ortho 25 and 16, section views with a 0.1 m grid, state sheets, contact and culling close-ups, and GIF/MP4 for the clips. All are Godot 4.5.1 GPU captures of the exported GLBs.
- Checks and generators: independent checks in `checks/`; reproducible generators and `source/build_all.sh`.

### Deviations

- **ROM-PERSON-001.** Its appearance comes from **unmerged PR #320** (`39f4b2b`), with the cloak removed. The rig is exactly PERSON r002.
- **ROM-HOUSE-002.** It is not merged, so the village view uses the **HOUSE-001** fixture as a labelled stand-in.
- **`pit_seal`.** Authored for the S wicker lid only; the L plank lid has no clip.
- **Extras.** `scoop_jar.glb` and the extra anchors listed above.
- **Contact tolerances.** These are documented in CHECKS.md: grain dips, a forearm grazing the rim lip, and fingers into the basket grain and the lid edge.
