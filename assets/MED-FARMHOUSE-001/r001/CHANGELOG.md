# MED-FARMHOUSE-001 — Changelog

## r001 (draft)

Brief: `art/briefs/medieval-batch1/MED-FARMHOUSE-001.md` r001 (High medieval batch 1, proposal). Contract: `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` + `RETURN.md`, kit spec 2.0.

First delivery. Seven GLBs in `models/`: `farmhouse_three_part`, `farmhouse_three_part_limewashed`, `farmhouse_three_part_roofoff`, `farmhouse_half_hip`, `farmhouse_small`, `farmhouse_small_roofoff`, `oven_clay`. One shared 1024² atlas, materials `MEDFH_atlas` (all) + `MEDFH_ember` (oven_lit only). No animations. All brief node names and anchors exported (roof-off/cottage exceptions below).

Work history: the job was resumed after an interrupted first session. The generator from that session was kept unchanged. A clean rebuild gave GLBs byte-identical to the earlier exports. The Godot preview script had a parse error, which was fixed. Five previews were reframed (section, door hinge, two contact views, roof-off labels). Blender re-import/contact, reopen and asset writers were added, and every check was re-run.

### Deviations from the brief

- **D1** Roof-off models also drop `Ridge` besides `Roof`, `Couples`, `RoofSpace`; wall plates / top logs kept. `roof_ladder_top`, `roof_repair_point`, `smoke_gap` are not exported in roof-off models.
- **D2** Extra node `Store_props_placeholder` (grey barrels/chests/sacks, 176 tris) in the three-part models until batch2 props merge.
- **D3** Village views: single-house ortho 16 reframed to target (0, 2, −1.5). The two-house demo at ortho 25 crops the outer house ends, and its ortho 16 view is reframed on the east house. An extra ortho 40 overview shows the full layout.
- **D4** The repeat-demo preview uses compressed spacing (14 m columns, rows 30 m apart, opposite row host-mirrored). Triangle totals come from the Godot probe.
- **D5** PERSON r002 stand-in (MED-PERSON-001 not merged). The `oven_mouth` figure is idle, not kneeling (COOK-002 not merged). The step figure uses the flat walk clip, so its other foot intersects the next tread.
- **D6** The optional garden door (−X) is included, closed. `garden_door` stands on bare terrain outside.
- **D7** The store room floor (−0.60) and slab (−0.70) lie below terrain. The host must cut terrain under the store room, as the previews do.
- `farmhouse_small` / `_small_roofoff` have no store room, so they have no `Floor_store_sunk`, `Steps_store`, `Door_store` or `store_spot_*`.
- Oven size: the 1.2 × 1.6 m plinth/dome matches the brief. A 0.4 m hearth ledge in front makes the Oven node 1.2 × 2.0 m.
