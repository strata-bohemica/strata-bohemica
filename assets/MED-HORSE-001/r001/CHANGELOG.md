# CHANGELOG — MED-HORSE-001

## r001 (first return)

**Brief.** `art/briefs/medieval-batch1/MED-HORSE-001.md` r001 (High medieval batch 1, draught horses), under the COMMON/RETURN contract. `asset.json` follows kit spec 2.0 (`example_only=false`).

### Delivered

| File | Content |
|---|---|
| `models/horse_mare.glb` | 2 650 triangles (budget 4 500), 1 material `HORSE_MED_kit`, bay coat (atlas column 0). Withers 1.40 m. 10 clips: `idle`, `walk`, `trot`, `graze_loop`, `drink`, `eat_manger`, `stand_rest`, `tail_swish`, `harness_stand`, `pull_walk`. Anchors: `ground_center`, `label_anchor`, `bridle`, `lead_rope_end`, `mouth`, `collar`, `trace_L`, `trace_R`, `stall_root`, `team_pair_offset`. |
| `models/horse_gelding.glb` | Same mesh, rig, clips and anchors as the mare; chestnut coat (column 1). |
| `models/horse_foal.glb` | 2 590 triangles (budget 3 000), dun with dorsal stripe (column 2). Withers 0.95 m. Clips: `idle`, `walk`, `follow_trot`, `graze_loop`, `suckle`. Anchors: `ground_center`, `label_anchor`, `mouth`, `mare_root_suckle`. |
| `models/horse_harness_collar.glb` | 820 triangles (budget 900): `collar_roll`, `hames`, `traces`, `backband`. Skinned to the horse skeleton (joint names match). |
| `models/horse_harness_bridle.glb` | 446 triangles (budget 500), 2 materials: `headstall`, `bit_rings`, `bit_mouthpiece`, `reins_rope`, `halter`, `lead_rope_walk`, `lead_rope_water`. Anchors `bridle`, `lead_rope_end`, `lead_rope_end_water`. |
| `models/person_horse.glb` | 2 876 triangles. MED-PERSON-001 r001 `person_med_a` body on the PERSON r002 rig, plus `collar_prop` and `straw_wisp`. Clips: `lead_horse`, `water_horse`, `groom`, `harness_collar`. Anchors `rope_grip`, `carry_anchor`. |

The whole kit is 12 032 triangles; a mare with collar and bridle is 3 916. Every material is OPAQUE with `doubleSided=false`. A fourth coat (dark bay, column 3) is a spare in the atlas.

The return also contains the source generators and checks (`source/`, rebuilt by `source/build_all.sh`), measured checks (`checks/`), Godot 4.5.1 GPU previews (`previews/`: six standard stills, village ortho 25/16 with a 1 m grid and the PERSON r002 fixture, close-ups, GIF/MP4) and `asset.json`.

### Deviations and decisions

- **MED-PERSON-001 r001 is not merged** (open PR #229). `person_horse` uses its `person_med_a`. The rig is byte-identical to PERSON r002 (`checks/person_parity_r002_rig.json`), and the mesh and palette match the MED-PERSON reference (`checks/person_parity_med_person_a.json`).
- **The village and farm fixtures are not merged** (MED-VILLAGE-001, MED-FARMSTEAD-001, MED-BARN-001 r001). They are used only in the previews, read from their PR branches. **LT-HORSE-001 is not merged either** (PR #188); it is used only for the size line-up and as the base for adapted generator code.
- **One body, three coats.** The mare and gelding share the mesh and rig and differ only in atlas column. A host can switch the coat with a UV offset (k × 0.25).
- **Tack.** The collar is a skinned mesh driven by the horse's skeleton. The bridle hangs rigidly from the `bridle` anchor. Lead ropes are rigid, with one pose per paired clip; hosts hide the unused one.
- **Suckle pairing.** The foal's `mare_root_suckle` anchor gives the mare's root in foal space. Solved against the exported mare, the foal stands at (0.740, 0, 0.142) in the mare's frame, yaw 170°. No foal vertex is inside the mare (Godot minimum signed gap +0.6 mm).
- **Clip name.** Godot's importer renames `graze_loop` to `graze`; the GLB keeps the brief's name.
- **Person loops.** `harness_stand`, `groom` and `harness_collar` are one-shots (loop NONE); the others loop.

### Known limits

L1 throat straps inside the neck overlap; L2 collar dips in head-down clips; L3 rigid lead ropes; L4 trot hoof contact within 12 mm; L5 suckle mouth node 5–6 cm from the udder point; L6 simplified collar harnessing; L7 unmerged inputs; L8 foal rebuild dependency on the mare. Details are in `CHECKS.md` § Limits.
