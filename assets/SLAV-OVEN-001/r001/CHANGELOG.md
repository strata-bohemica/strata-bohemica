# SLAV-OVEN-001 r001 — changelog

**Brief:** `art/briefs/slavic-batch1/SLAV-OVEN-001.md` (Early Slavic batch 1 proposal, priority 2), shared rules `art/briefs/slavic-batch1/README.md`, research `content/research/slavic/settlement-subsistence.md` §3.3, contract `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` / `RETURN.md` (kit spec 2.0).

**Revision:** r001 (first return).

## Delivered

- `models/oven_stone_nw.glb` (1 019 tris), `oven_stone_ne_step.glb` (1 029), `oven_fire_states.glb` (246 / 198 / 178 per state), `oven_front.glb` (518), `drying_rack.glb` (690), `oven_clay_bread.glb` (636), `oven_dismantled.glb` (234), `person_oven.glb` (SLAV-PERSON-001 r001 person_slav_a + seven clips + four props).
- One shared 512² atlas and two materials (OVEN_kit opaque, OVEN_glow opaque + emissive); no glTF extensions, no doubleSided, no alpha.
- Editable sources (`source/blend/*.blend`, `source/person_oven.blend`), deterministic generators, independent checks, Godot GPU previews, GIF/MP4 for every clip.

## Design iterations (viewed or measured, then changed)

1. **Stone texture.** The first atlas used strong horizontal streaks; the stones read as planks. Replaced by blotchy grey orthogneiss with faint foliation and sparse mica glints; block UVs now keep a square texel aspect; each stone samples its own part of the cell.
2. **Clay mantle.** A boxy skirt read as cardboard. The mantle is now a rounded heightfield (low skirt, wide rounding, hand-smoothed noise, smooth shading) that rises around the vault so the first corbel course is daubed in.
3. **Soot.** Flat black decals read as signs. Soot is now a gradient cell (stone/clay fading into soot) on a domed film over the lintel and on the lining near the mouth; the clay-oven mouth has the same gradient on one band only.
4. **Kneeling reach.** The first lean distribution could not bring the hands to the floor (shoulders stayed at about 0.6 m). The lean now pivots more at the hips and the pelvis sits back toward the heels as the lean deepens; floor pick-ups moved in front of the right knee.
5. **Grips.** Fingers wrapped under rods lying on the floor and went 2–5 cm into the floor. All grips are now overhand (palm on top of the rod), and the finger curl is reduced while a prop still touches the floor.
6. **Log and broom paths.** BVH and vertex checks showed the log tip and broom head brushing the front-right jamb stone while swinging toward the mouth. The swing now happens with the grip pulled back and raised; the tip enters straight through the mouth (≥ 99 mm clear of the slabs).
7. **Clay-oven mouth.** The 2-segment mouth was narrower than the peel blade at the inner shell (0.22 m); the dome now has a 3-segment mouth centred on +Z (0.39 m outside), a closed wall solid (no threshold face), and the blade is 0.22 m wide.
8. **Rack placement.** A kneeling stoker sitting back came within a few centimetres of the hurdle shelf; the rack moved to 1.16 m in front of the mouth and the hanger stands on the oven side of it. The hand now retreats up and back before the arm returns to idle (it had swept through the upper pole).
9. **Palms.** Blow palms were 17 mm into the floor; the palm plant height was raised (now +3.3 mm) and the palms moved back beside the front pit.
10. **Previews.** Front/side stills in the pit box showed only pit walls; the six standard stills now use the kit on open ground; the pit box was rebuilt without coplanar faces.

## Deviations from the brief and why

- **Kneel family.** `oven_sweep_out`, `oven_blow` and `bread_load` start and end on K0 (kneeling rest), and two transitions `oven_kneel_enter` / `oven_kneel_exit` connect K0 with the SLAV-PERSON idle. Sweeping embers and blowing are done kneeling at the oven mouth; standing versions would need a deep squat the r002 rig does not do cleanly.
- **bread_load** is kneeling at a new anchor `clay_oven_work_spot` (0.86 m in front of the clay-oven mouth); the peel is wooden (no iron).
- **rack_hang** takes the ear bundle from the rack's hurdle shelf (not from the floor) and lays it over the upper pole; the bundle is hidden at release and the host switches the rack to `Rack_grain`.
- **Extra anchors**: `front_set`, `firebox_center`, `clay_oven_base`, `clay_oven_work_spot`, `warm_zone_edge` (radius 1.6 m), prop grip anchors; **extra nodes**: `Step` (NE), `Clay_loaf`, `Pit_filled`/`Pit_open`, `Pole_upper`, `Pole_middle`, `Hurdle_shelf`, `Rack_frame`.
- **Front pit**: two exclusive states, because a solid host floor would hide a true 0.15 m bowl below y = 0.
- **NE variant**: `front_set` sits on the floor at the step edge (z 1.27) so the front pit and the sunk pot stay on the floor; the sunk pot stays east (right) of the mouth; `fuel_spot` is on the open west side.
- **oven_dismantled** is authored in NW kit space only (leftover stones on the east side as at Skramníky 6).
- **House demo**: SLAV-HOUSE-001 is not merged; a labelled preview pit box 3.12 × 2.98 × 0.60 m with a preview main post is used.
- **Character**: SLAV-PERSON-001 r001 (unmerged PR branch, @ 0ea85e5) is used instead of PERSON r002, as preferred by the dispatch; parity proved field by field.
- **Intake tool**: `tools/inspect_asset.py` was not edited; independent checks replace it.
