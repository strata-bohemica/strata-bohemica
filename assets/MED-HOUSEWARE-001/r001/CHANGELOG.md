# MED-HOUSEWARE-001 — Changelog

## r001 (first return)

- 13 GLBs from `source/gen_houseware.py`: bucket_coopered (Empty/Full), tub_coopered, barrel_small, bowl_wood_set, trough_kneading (Default/Empty), chest_plank (Closed/Open), basket_round, basket_back, winnowing_basket, pothook_trivet, lamp_clay, cauldron_cast_tripod (gated: better_off_household), yoke_pails (Carried/Resting).
- One shared procedural 512² atlas and three materials (HW_organic, HW_metal, HW_wet). All OPAQUE, single-sided, no glTF extensions.
- Adapters for PERSON r002: bucket head carry on `carry_walk`; back basket on the chest bone; yoke still with two-bone arm IK.
- Checks:
  - independent glTF inspection
  - Blender re-import
  - deterministic rebuild
  - contact/IK
  - Godot 4.5.1 import probes
- 90 Godot GPU frames, 49 stills and 3 GIF/MP4 sequences in `previews/`.
- Fixes made during this revision, before delivery:
  - closed two non-manifold chest edges
  - flipped liquid discs to face up
  - moved the bucket carry point for head clearance
  - reshaped the yoke neck curve and narrowed the yoke so the r002 arms reach the ropes
  - lowered the back basket off the pelvis
  - renamed `grip.L/.R` to `grip_L/_R` for Godot
