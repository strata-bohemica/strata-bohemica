# SLAV-IRONKIT-001 — changelog

## r001 (2026-11-08)

First return for `art/briefs/slavic-batch2/SLAV-IRONKIT-001.md` (Early Slavic batch 2, priority 4). Contract: `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`, kit spec 2.0.

**Delivered.** Nine GLBs in `models/`, all within budget: 1,406 triangles for the whole kit (budget 2,000). One shared 256² atlas; two materials (iron, matte).

| Model | Triangles | Budget |
|---|---|---|
| `knife_convex` (states `Bare` / `Sheathed`) | 158 | 200 |
| `knife_small` | 100 | 150 |
| `axe_shafthole` | 136 | 300 |
| `adze_iron` | 136 | 300 |
| `awl_bone_handle` | 70 | 100 |
| `ring_wire_set` | 144 | 150 |
| `whetstone` | 76 | 150 |
| `pounder_stone` | 100 | 120 |
| `toolrack_slav` | 486 | 600 |

**Anchors.**
- `grip` and `belt_hook` on both knives.
- `hang` on the axe and the adze.
- `work_face` on the whetstone.
- Extra: `grip` on the axe, adze, awl and pounder; `strike_face` on the pounder; `hang_knife`, `hang_axe` and `hang_adze` on the rack.

**Demos.** All captures are Godot GPU renders (Compatibility / OpenGL):
- product sheet with 0.1 m bars;
- the knife in `hand.R` during SLAV-PERSON-001 `work`, and the sheathed knife at `belt_side.R` during all clips (GIF/MP4);
- the rack inside HOUSE-001, cut away, at village angle ortho 16;
- the village at ortho 25 and 16.

### Design decisions and deviations

- **D1 — Belt adapter.** The knife hangs from an adapter node `sheath_hold` under `belt_side.R`:
  - It sits 36 mm inwards and 75 mm backwards on the rear belt facet, 4 mm outside the belt. The tip swings 10° back and 8° out.
  - Directly at `belt_side.R`, the sheath crossed the hanging right sleeve and the skirt flare (up to 51 mm, `checks/belt_adapter_search.log`).
  - The adapter was found by grid search (`source/belt_adapter_search.py`) and verified at 60 Hz on person_slav_b, person_slav_a and PERSON r002.
- **D2 — Hand adapter.** The knife in the hand uses an adapter node `knife_hold` under `hand.R`:
  - The handle lies diagonally across the palm and the blade leaves on the thumb side, pointing down and inwards.
  - It also came from a grid search: no crossings over `work` at 60 Hz, handle 0.48–0.72 mm off the palm.
  - The shared rig's mitten fingers do not wrap the handle.
- **D3 — Rack knife without blade.** `toolrack_slav` carries the knife as handle + sheath. The blade would be hidden inside the sheath, so dropping it saves 48 triangles.
- **D4 — Knife hangs straight.** The knife's `belt_hook` hangs it straight. A tilt baked into the hook would also tilt the strap slot on the rack pin, so the tilt lives in the wearer adapter instead.
- **D5 — Slotted strap.** The sheath strap has a real slot (a rectangular frame) so that a pin passes through it without penetration. At the belt, the slot's top edge rests on `belt_side.R`.
- **D6 — Straight pegs.** The axe and adze pegs are straight 6-sided pegs with a level flat top. The axe neck underside is flat between the eye and the blade, so the head sits on the peg with 0 mm gap and 0 mm penetration. The adze crook rests 0.85 mm above its peg (the 20° foot underside against a 6-sided peg).
- **D7 — Knife rest pose.** The knives lie with the strap side up (spine +Z, edge −Z). The union of both `knife_convex` nodes sits on the floor; in state `Bare` the knife alone floats 4.2 mm (the sheath mouth is the lowest point).
- **D8 — House stand-in.** HOUSE-001 is a scale stand-in for the batch-1 Early Slavic sunken house, which was not merged. A preview-only cut-away shader removes its +X/+Z walls and roof for the interior still.
- **D9 — Person fixture.** SLAV-PERSON-001 r001 was taken from `origin/art/slav-person-001-r001` @ `0ea85e59`, read-only. PERSON r002 is shown as the 1.70 m scale fixture.

### Iterations during the job

**Rack.**
- First version: tilted belt hook, tapered pegs, axe and adze pegs at ±30°.
- That gave a poor rack layout, the axe haft crossed the knife pin, and the tilted strap slot clipped its pin.
- Changes: knife pin moved lower, pegs at ±45°, slot enlarged to 11 × 11.6 mm, pin 8.4 mm, no hook tilt.

**Knife and eyelet shape.**
- The knife back was made more convex.
- Blade height was set to measure 14.3 mm (Senica 14 mm).
- The eyelet centreline was widened for the polygon chord. It now measures 38.9 × 31.9 mm with a 6 mm wire.

**Colours.** Iron was lightened and the ground edge made lighter. The sheath leather was darkened to separate it from the handle wood.
