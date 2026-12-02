# MED-HARVEST-001 — changelog

## r001

Brief: `art/briefs/medieval-batch1/MED-HARVEST-001.md` (High medieval batch 1, priority 9; supersedes HARVEST-001 and THRESH-001 in this chapter). Contract: `art/handoffs/bronze-bohemia-opus-v2/COMMON.md`, `RETURN.md`; kit template spec 2.0.

### Delivered

- `models/sheaves.glb`: `sheaf_rye`, `sheaf_oats`, `sheaf_lying` (252 tris each).
- `models/shocks.glb`: `shock_rye` (14 sheaves + cap, 1 344 tris) and `shock_oats` (10 + cap, 1 008 tris).
- `models/threshing_floor_props.glb`: straw spread, grain heap, chaff heap, wooden shovel, rake, fork (894 tris).
- `models/tools_harvest_standin.glb`: sickle, flail (1.4 m + 0.8 m, rawhide link), fork and rake stand-ins labelled “pending batch2” (656 tris).
- `models/person_harvest.glb`: MED-PERSON-001 r001 `person_med_a`, byte-identical body, with 22 in-place clips:
  - the brief's 9: reap_sickle, gather_armful, bind_sheaf, carry_sheaf, set_shock, pitch_sheaf, thresh_flail, shovel_grain, glean;
  - idle;
  - 12 enter/exit transitions.

  Held tools and harvest props sit under hold nodes and are switched per clip by STEP scale tracks.
- Shared 512² atlas `harvest_atlas`. No extensions, no doubleSided, all OPAQUE.
- Independent checks: parser, skinning evaluator, Blender re-import, reopen, determinism, Godot 4.5.1 import in two configurations.
- Godot GPU previews: six stills, village ortho 25/16 plus a clean render, barn with three threshers (3 loops), close-ups, culling pairs, MP4 and GIF for every clip.
- Rebuild scripts and `source/build_all.sh`.

### Deviations from the brief

1. **Barn thresher facing (handoff to MED-BARN-001).** MED-BARN-001 r001 `threshing_1..4` sit at (±1, 0.06, ±2.9) and are rotated ±90°, so the two threshers of a pair face each other 2 m apart. With a 1.4 m handle and 0.8 m swingle, the swingle lands about 2.3 m in front of the feet, i.e. behind the opposite thresher. The previews keep the anchor **positions** but turn the threshers along the floor (threshing_1/2 facing −Z, threshing_3 facing +Z), so the strikes land between them at z ≈ ±0.6 m. Evidence of the conflict: `previews/godot_barn_anchor_facing_conflict.png`. Suggested fix in MED-BARN-001: rotate the anchors to face along the floor's long axis, or space facing pairs ≥ 4.6 m apart.
2. **Extra clips.** Enter/exit transitions for the six looping activities, and a copy of `idle`, so hosts can blend into and out of every loop from the MED-PERSON-001 idle pose.
3. **glean on the adult body.** PERSON-VAR-001 (child) is not merged.
4. **Stand-in tools.** Batch2 (MED-IRONKIT / tools) is not merged. The sickle, flail, fork and rake are stand-ins labelled “pending batch2”. Threshing-floor wooden tools are separate props in `threshing_floor_props.glb`.
5. **Built on unmerged fixtures.** MED-PERSON-001, MED-FIELD-001, MED-BARN-001 and MED-HOUSEWARE-001 were fetched read-only from their unmerged `art/*-r001` branches (commits in PROVENANCE). Re-check parity and previews if they change before merge.

### Known limits

See `CHECKS.md` → “Known limits”:
- ground props reset at clip restart;
- the left hand joins the shaft during transitions;
- treadmill carry;
- glean fingertips 28 mm into the stubble;
- planted sheaf 12 mm into the ground;
- flail stand-in link loop 6.5 mm below its base plane;
- default Godot optimizer grip drift of 5 mm.
