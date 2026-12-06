# SLAV-INTERIOR-001 — changelog

## r001 (first return)

Brief: `art/briefs/slavic-batch1/SLAV-INTERIOR-001.md` (Early Slavic batch 1, proposal; priority 5).

- Five kit GLBs in SLAV-HOUSE-001 `house_312x298` space: `interior_bench_dressing` (straw bed with kerb and pegs,
  east straw pad with board, straw tufts), `interior_sunk_pot` (`Pot_rim`, `Lid`, `Hole_only`), `interior_floor`
  (`Floor_swept`, `Floor_littered` with straw, chaff and a dropped whorl), `interior_textile_corner` (2 × 4 sockets,
  2 stakes, leaning frame), `interior_props` (mortar + millet, pestle, herbs, log seat). 1 652 triangles all nodes.
- One shared 1024² procedural atlas and one opaque single-sided material; no glTF extensions.
- 17 anchors: sleep_1..3, sit_1..2, store_spot_1..3, water_pot, sunk_pot, lid_seat, loom_spot, spin_spot,
  mortar_spot, herbs_hook, frame_lean, label_anchor.
- Godot 4.5.1 GPU previews: six stills, village views at ortho 25 / 16 (+ clean), close isometric with SLAV-OVEN-001,
  SLAV-POTTERY-001 pots, labelled SLAV-HOUSEWARE-001 placeholders and SLAV-PERSON-001 figures (seated at sit_1,
  side-lying at sleep_1), floor and sunk-pot state GIFs, contact section, culling, repeat demo, per-model shots.

### Deviations

- Anchors are split over the five GLBs (each anchor once). sleep / sit anchors refine SLAV-HOUSE-001 `bench_1/2`.
- The seated figure perches on the front-board edge (0.70 m step); figures are preview-only static poses on a copy of
  SLAV-PERSON-001 r001 (no sit / lie clip exists) and are not returned.
- The floor decal has holes for the sunk pot, the oven front pit and the firebox floor; the host hides the house
  `Floor` quad to show openings.
- The textile frame is not a loom (SLAV-TEXTILE-001); loom_spot is reserved.
- SLAV-HOUSEWARE-001 not available: placeholders. SLAV-OVEN-001 / SLAV-POTTERY-001 used from unmerged branches.
