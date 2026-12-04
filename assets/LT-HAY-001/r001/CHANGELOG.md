# LT-HAY-001 r001 — changelog

## r001 (first return)

Brief: `art/briefs/latene-batch1/LT-HAY-001.md` (La Tène batch 1 proposal, priority 12), shared rules `art/briefs/latene-batch1/README.md`, contract `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` + `RETURN.md`, character-motion rules as restated in the batch README.

Delivered:

- `models/meadow_tile.glb` — 20 × 20 m floodplain meadow, state nodes `Tall`, `Mown`, `Turned`, `Stubble`; anchors `mow_line_start/end`, `cock_spot_1..6`, `stack_spot`, `label_anchor`.
- `models/haycock.glb` (1.2 m), `models/haystack_pole.glb` (3.0 m stack, pole to 3.55 m, four stakes).
- `models/haybarn_oboroh.glb` — four 5 m oak posts, 3.5 × 3.5 m, pegs at three heights, sliding thatched roof `Roof_high/mid/low`, hay `Fill_full/half/empty`, raised pole floor; anchors `barn_fill_point`, `barn_roof_rest_high/mid/low`, `label_anchor`.
- `models/rake_wood.glb`, `models/fork_wood.glb` (two-tine).
- `models/person_hay.glb` — LT-PERSON-001 r001 `person_lt_a` (byte-identical body) with clips `mow` (1.6 s loop), `whet`, `rake`, `fork_pitch`, `carry_hay` and their enter/exit transitions; tools as nodes under `hand.R`/`hand.L`/`chest`, visibility by STEP scale tracks; grip anchors.
- Extra: `models/scythe_short.glb` and `models/whetstone.glb` (stand-ins until LT-IRONTOOL-001 merges).

Deviations from the brief (all recorded in `asset.json`):

- LT-PERSON-001 used from its unmerged PR branch (brief rule: use it once its PR exists); re-check if it changes before merge.
- LT-IRONTOOL-001 and CARRYLOAD-001 are not merged: own scythe/whetstone stand-ins and own carry convention (rope-tied bundle on the back, hands on the rope ends).
- Added transitions `*_enter` / `*_exit` so every loop starts from and returns to the LT idle t=0 pose; `whet` starts and ends on `mow` t=0 (inserted between mow loops). Tools in enter/exit appear only once clear of the ground (scythe, rake); fork and bundle are shown from the first frame.
- Meadow cards are single-sided MASK (outward 3-card prisms, as in VEG-001): no doubleSided exception.
- The brook in the ortho-25 view is a row of WATER-001 bank/water patches (the fixture is a 4 × 4 m pool patch).

Iterations during the job (from our own previews): scythe lie angle and peg position re-fitted to the rig's reach; whetting stance rebuilt three times (blade at the face → upright scythe, blade at shoulder height); rake and fork tool frames flipped (teeth down, tine curve up); hay bundle reshaped and moved onto the back; barn hay fill made lumpy; hay and thatch colours desaturated; open shells closed on rake teeth, fork tines, rope bands and the empty-fill layer; tool pop timing in transitions derived from a ground-clearance test.
