# SLAV-POTTERY-002 — changelog

## r001 (first return)

Brief: `art/briefs/slavic-batch2/SLAV-POTTERY-002.md` (Early Slavic batch 2, proposal), repo commit f60593a.

**Delivered**

- `potting_board.glb` — board, husk underlay and the pot being built in four exclusive states (`Base`, `Coils_half`, `Coils_full`, `Smoothed`); `work_anchor`, `set_spot`. 880 tris for all states (≤ 900).
- `clay_lump_set.glb` — clay lump, three coils, temper heap, water bowl (placeholder `bowl_inturned`). 300 tris (≤ 400).
- `drying_row.glb` — five green pots under a branch lean-to with brushwood. 1,092 tris (≤ 1,200).
- `firing_hollow.glb` — shallow hollow with sherd bed and woodpile; `Stacked`, `Burning` (MASK fire and smoke cards), `Cooling`, `Opened` (six fired pots with clouds, one cracked); `fire_center`, `pot_slot_0…5`, `tend_anchor`, `lift_anchor`, `wood_input`, `wood_pick`, `pot_drop`. ≤ 1,365 tris per state (≤ 1,800).
- `person_potting.glb` — SLAV-PERSON-001 body a; `pot_kneel_enter`, `pot_coil_build` (5.0 s loop), `pot_smooth` (3.5 s loop), `pot_kneel_exit`; `coil_hold` (hand.L).
- `person_firing.glb` — SLAV-PERSON-001 body a; `fire_tend` (4.0 s loop), `fire_lift_pot` (3.6 s one-shot); `prop_stick`, `prop_wood`, `lift_pot_hold` (hand.R), `prop_stick_L` (hand.L).
- Extra props: `clay_coil.glb`, `fire_stick.glb`, `firewood_billet.glb`, `fired_pot.glb`.

**Deviations from the brief**

- SLAV-POTTERY-001 was not available: all pots and the bowl are labelled placeholders sized after the Libice values.
- Kneeling loops start/end on a shared kneeling pose; `pot_kneel_enter` / `pot_kneel_exit` connect it to the idle pose. `fire_tend` and `fire_lift_pot` start and end on idle directly.
- Five green pots in the drying row (brief: 4–6).
- Extra hand nodes (`coil_hold`, `prop_stick_L`, `prop_wood`, `lift_pot_hold`) and extra prop GLBs, needed to show the coil, the second stick, the billet and the carried pot.
- HOUSE-001 is used in previews as a scale stand-in only (batch-1 house not merged).
- Repository intake tool not used (unknown ID); independent measurements in `checks/`.

**Known limits:** see the end of `CHECKS.md` (shirt hem below ground when sitting on the heels, garment patches at deep hip flexion, static fire cards, coil and billet hidden at release).
