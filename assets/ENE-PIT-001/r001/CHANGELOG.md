# ENE-PIT-001 — changelog

## r001 (2026-11-07)

First return for brief `art/briefs/eneolithic-batch1/ENE-PIT-001.md` (Eneolithic batch 1, Řivnáč). Contract: bronze-bohemia-opus-v2 `COMMON.md` + `RETURN.md`, kit spec 2.0.

**Added**

- The twelve required GLBs (triangles):

  | Family | Model | Tris |
  |---|---|---|
  | Silo | `silo_open` | 685 |
  | | `silo_sealed` | 456 |
  | | `silo_emptied` | 885 |
  | | `silo_refuse` | 675 |
  | Rock-cut silo | `silo_rock_sealed` | 476 |
  | | `silo_rock_open` | 565 |
  | Clay pit | `claypit_fresh` | 611 |
  | | `claypit_old` | 724 |
  | Dome oven | `oven_dome_use` | 888 |
  | | `oven_dome_cold` | 742 |
  | | `oven_dome_collapsed` | 717 |
  | Spill | `oven_firing_spill` | 500 |

- One embedded 1024² procedural atlas, shared by all models.
  - Material `ENEPIT_kit` is on every model.
  - Material `ENEPIT_glow` is on the ember bed only.
  - No extensions, no doubleSided, OPAQUE only, no animations.
- The brief's anchors, plus documented extras: `pit_center`, `oven_center`, `oven_origin`, `base_center`, `lid_rest`, `marker_spot`, `dump_spot`, `spill_start`, `spill_end`.
- A terrain contract with one cut per family, so states can swap at a spot.
- A reproducible Blender generator and the native `.blend`.
- Independent GLB, Blender and Godot measurements.
- GPU previews:
  - standard stills;
  - village views at ortho 25 and 16;
  - a silo section with a 0.5 m grid;
  - culling frames;
  - contact for the lid, ladder, kneeling, stoker and clay pit;
  - state sheets and GIF/MP4;
  - a repeated demo with 10 silos and 3 ovens.
- A one-command rebuild script.

**Deviations from the brief**

- **House stand-in.** ENE-HOUSE-001 has no model yet, so HOUSE-001 r001 is the labelled scale stand-in.
- **Person.** The brief names PERSON r002. The ENE-PERSON-001 r001 fixture (unmerged, PR open) is used instead, as the Eneolithic notes prefer.
  - It has no kneeling clip, so WORK-001 r001's `grind` clip is retargeted onto it (same rig).
  - The kneel is shown without a quern.
  - The same kneel is reused for the oven stoker.
  - No new clip was authored.
- **Clay pit width.** The opening is 3.00 × 1.89 m at 3 cm below ground, on a nominal 3.0 × 2.0 m outline.
- **Oven mouth.** The clear width between the inner jambs is 0.315 m; the outer face is 0.37 m. The brief asks for 0.35 m.
- **Contact tolerance.** Two standing cases on sloping spoil exceed 2 mm:
  - `silo_open` `ladder_top`: 4.4 mm;
  - `claypit_old` `dig_spot`: 2.5 mm.
- **`silo_refuse`** has no `base_center`, because the floor is buried. `dump_spot` marks the fill surface instead.
