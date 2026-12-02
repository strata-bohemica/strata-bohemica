# ENE-HUNT-001 r001 — changelog

## Brief and revision

- **Brief:** `art/briefs/eneolithic-batch1/ENE-HUNT-001.md`, priority 11.
- **Revision:** r001, the first return.
- **Contract:** `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`.

## Delivered

- **Seven props:**
  - `deer_carcass_pole`, `boar_carcass`, `butcher_spot_fresh`, `butcher_spot_done`, `antler_stock` and `meat_rack`;
  - plus `flint_blade`.

  Every brief-named anchor is present.
- **Two motion GLBs on the unchanged ENE-PERSON-001 `person_ene_a` mesh, skin and palette:**
  - `person_pole_carry`: `pole_carry_enter`, `pole_carry_walk` (loop) and `pole_carry_exit`, plus `pole_carry_enter_b` and `pole_carry_exit_b`;
  - `person_butcher`: `butcher_kneel_enter`, `butcher_cut` (loop) and `butcher_exit`.
- **Independent checks:** GLB parser and parity, NumPy contact, Blender re-import, Godot import and pose comparison.
- **Godot 4.5.1 GPU previews:** standard views, ortho 25 and 16 village views through the ENE-PALISADE-001 gate, GIF/MP4 of both motions, 16-frame sheets, state strip, contact and culling close-ups.
- **Rebuild:** a single reproducible `source/build_all.sh`. The generators are deterministic.

## Deviations from the brief

1. **Extra clips.** `pole_carry_enter_b` and `pole_carry_exit_b` are added so the back carrier can start and stop half a cycle (0.6 s) out of phase with the front carrier, without a foot slide.
2. **Extra nodes and model.**
   - `pole_contact` (person_pole_carry) and `blade_hold` (person_butcher, under `hand.R`);
   - `carcass_spot` and `base_center` on the props, `grip` on the blade, and `work_front`/`work_back` on the rack;
   - `flint_blade.glb` itself (the brief allows a plain flint blade).
3. **Missing siblings.**
   - ENE-TOOLKIT-001 and ENE-WORKSHOP-001 do not exist, so the kit uses its own plain blade.
   - The state strip shows the antler stock beside `person_ene_a`.
4. **Unmerged siblings.**
   - ENE-PERSON-001 r001 (PR #275, @ 802aeedc) and ENE-PALISADE-001 r001 (PR #286, @ 0be594fe) are unmerged. They were used from their origin branches; their hashes are in PROVENANCE.md.
   - The palisade gate leaf is rotated open (−92°) in the preview scene only.
5. **Start poses.** The pole is on the shoulders from frame 0 of `pole_carry_enter`, and the blade is in the hand from frame 0 of `butcher_kneel_enter`. The pick-up and put-down of the pole are not animated.
6. **Butcher position.** `worker_knee` is at z 0.52 so that the kneeling tunic hem clears the boar's back.
7. **Ground props.** These sink slightly into the soil: antler_stock −12 mm, butcher_spot_done −4.6 mm, meat_rack −0.8 mm.
8. **Node names.** The fixture's dotted node names (`belt_side.L` …) are kept, and Godot renames them to `belt_side_L` ….
9. **Content not modelled.** The optional aurochs horn core was not added. There are no frogs, blood, wounds or dogs.
