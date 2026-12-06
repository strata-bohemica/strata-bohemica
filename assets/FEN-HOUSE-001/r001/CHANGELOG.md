# FEN-HOUSE-001 r001 — CHANGELOG

## r001 (first return)

- 19 GLBs: House A (shallow posts) and House B (log) in built / lived / roofoff; construction; abandoned ×2; collapsed ×2; shared trace; round flat pit open / half / filled; pit complex fresh / weathered / filled; farmstead yard props.
- One 1024² procedural atlas (`fen_house_atlas`), one opaque single-sided material; no extensions, no animations.
- Pit walls use a dedicated "strata" atlas strip (v = depth below ground: 0.19 m topsoil over loess) so cut faces read as dug earth.
- Spoil heaps (round ring and complex heap) have a flat crest so a person at `spoil_drop` stands with both feet on the heap (0–2.3 mm).
- Extra anchors beyond the brief (D1): `door_inside`, `hearth_spot`, `daub_heap`, `clay_heap`, `seat_spot`, `dryrack_slot`, `fence_slot`, `quern_slot`. Reduced anchor sets in states where the furnishing is gone (D2) and in filled pits (D3).
- Anchors are snapped onto the walk surface below them (`asset.json` `anchor_snap_mm`).
- Contact, support, headroom, doorway and culling evidence in `checks/`; previews from Blender Workbench and Godot 4.5.1 GPU captures.
- PERSON r002 used as a labelled stand-in because FEN-PERSON-001 was not available.
