# ENE-TOOLKIT-001 — changelog

## r001 (first return)

- **Brief:** `art/briefs/eneolithic-batch1/ENE-TOOLKIT-001.md` (priority 9). Contract: `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` + `RETURN.md`, kit spec 2.0.
- **New:** 27 static GLBs in `models/`, totalling 3,902 tris.
  - Every GLB is self-contained, with one embedded 512² atlas, single-sided, opaque, with no extensions and no animations.
  - Only `copper_flat_axe` has a second material (`ene_tool_copper`).
- **New:** `hand.R` attachment offsets for the 8 hafted tools on PERSON-001 r002. They were also verified on the unmerged ENE-PERSON-001 `person_ene_a`. The hand-to-handle gap is 0.5 mm on all `work` and `idle` frames.
- **New:** a reproducible generator, the native `.blend`, independent checkers, the Godot 4.5.1 check/preview project and 22 GPU previews.

### Deviations from the brief

- **Extra anchors.**
  - Hafted tools have `butt_end` and `ground_rest`; the antler hammer tools also have `hammer_face`.
  - Small tools have `ground_rest` plus `tip`, `edge_center`, `strike_point`, `platform` or `groove_a/b` where meaningful.
  - Arrows also have `grip` and `ground_rest`.
- **TOOLRACK dressing.** TOOLRACK-001 is not merged. The "dressed rack" preview uses the unmerged PR #88 file and is labelled as such.
- **Colour at ortho 16.** It cannot be judged at that zoom because blades are 2–4 px, so the colour acceptance is evidenced by a GPU close-up with pixel samples. See CHECKS rows 21–22.
- **Rock crystal** is opaque milky, because the kit is OPAQUE only.

## r001 coordinator fix
- Renamed the six standard stills from previews/still_<view>.png to the required previews/<view>.png and updated references (contract naming). No content change.
