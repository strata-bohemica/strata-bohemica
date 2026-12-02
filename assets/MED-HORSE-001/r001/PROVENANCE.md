# PROVENANCE — MED-HORSE-001 r001

**Job.** Draught horses (mare, gelding, foal), collar harness, bridle/halter and a person for leading, harnessing, grooming and watering. Brief: `art/briefs/medieval-batch1/MED-HORSE-001.md` (High medieval batch 1 proposal, not a frozen pack), executed under `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`.

**Scene.** A planned green village of around 1320 in the Kolín – Kouřim lowland (zones A–C: green, farmstead yards, stable).

**Status.** `provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null`. No historical approval is implied.

**Label (brief).** “Farm horses — size and harness are reconstruction; mares and a foal are listed in a later village inventory”.

## Evidence (E), lead (L), reconstruction (R), fiction (F)

| Label | Statement | Source / locator |
|---|---|---|
| E (later comparator) | Březová Lhota 1606 probate inventory: 4 mares and a foal in the stable, with a wagon without a body, a plough and two harrows. Nearly 300 years after the scene, regional (Beroun). | MED-S3 rp. 3 (via `content/research/medieval/settlement-subsistence.md` §3.7, §3.8) |
| E (model) | Medium farmsteads with one team (*potah*), large ones with one or two. | MED-S3 rp. 12 |
| L | The hide (*lán*) first appears in 1228 as land one horse team can plough. | MED-L2 (cs.wikipedia “Lán”) |
| R (image) | Two pairs of horses in collars/breast harness with traces pulling a wheeled plough, a driver with a whip. Attributed on Commons to the Velislav Bible only by category (folio not verified). Used for: collar-type harness, rope traces, sturdy short-necked farm horses with heavy heads. No pixels copied. | MA11 (`references/MA11-velislav-wheeled-plough-horses.jpg`, public domain, CREDITS-A.md) |
| — | Not found in any source read: horse size, coat colours, Bohemian high-medieval horse bones, the harness form, the date horses replaced oxen. | settlement-subsistence.md §3.7 |
| R | Mare and gelding withers 1.40 m; foal 0.95 m (brief R values). Measured rest heights to the ear tips: adults 1.70 m, foal 1.16 m. | brief |
| R | Build: sturdy body, short thick neck, heavy head, light feathering suggested by dark lower legs, unshod. The gelding has a heavier crest and no udder. | brief |
| R | Coats in one 4-column atlas: bay (mare), chestnut (gelding), dun with dorsal stripe (foal), dark bay (spare). | brief “bay, dun, chestnut” |
| R | Padded collar (leather roll), wooden hames with iron fittings, backband and rope traces; breeching not modelled (optional in the brief). | brief, MA11 |
| R | Bridle: leather headstall, simple jointed iron snaffle, rope reins knotted under the throat; rope halter; two rigid lead-rope poses. | brief |
| R | Gaits and speeds: walk 0.9 m/s (= person lead speed), pull_walk 0.8 m/s, trot 3.0 m/s, foal walk 0.9 m/s, foal follow_trot 2.0 m/s. | — |
| R | Leading from the near (left) side at the head; harnessing and grooming from the near side. | — |
| F | Owners, names, which farmstead owns which horse. | — |

## Historical boundary

Not in the return: knightly or riding horses, saddles, stirrups, caparisons, bells, brasses, decorative horseshoes, plaited manes, breeching, wagons or ploughs (MED-PLOUGH-001 / MED-WAGON-001 reuse this mesh and `horse_harness_collar.glb`). The collar is shown put on the right way up over the lowered head; the practice of putting a closed collar on upside down and turning it on the neck is not shown (simplification).

## Original and adapted work

All models, textures and animations are original project work made by the generators in `source/`. Own-work licence: **unselected** (manager/owner decision).

**Adapted project code (not merged).**
- `source/gen_horse_med.py` adapts LT-HORSE-001 r001 `source/gen_horse_lt.py` (open PR #188, branch `art/lt-horse-001-r001` @ 2473f87), which itself adapts EBA-HORSE-001 r001 (open PR #159 @ 624c11f). Adapted: rig and bone names (ANIMAL-001 scheme), lofted-mesh builder, IK and floor correction, PNG writer, check structure. The horse shape table was rescaled and reshaped; no LT/EBA mesh or GLB is reused. The bone names and rig hierarchy stay compatible so clips can be retargeted.
- `source/inspect_glb.py`, `verify_reimport.py`, `person_parity.py`, `tack_clearance.py` adapt the LT-HORSE-001 r001 check scripts.

**Incorporated project asset (not merged).** `models/person_horse.glb` contains the unchanged MED-PERSON-001 r001 `person_med_a` mesh, skin, bind pose, palette, `carry_anchor` and attachment empties (open PR #229, branch `art/med-person-001-r001` @ 5beb904). Its rig is byte-identical to PERSON-001 r002 (`checks/person_parity_r002_rig.json`). The four person clips, `rope_grip`, `straw_wisp` and `collar_prop` are new. If MED-PERSON-001 changes before merge, regenerate `person_horse.glb` with `source/gen_person_horse.py`.

## Fixtures and inputs (read-only)

| Input | Use | Origin |
|---|---|---|
| PERSON-001 r002 `model.glb` | 1.70 m scale figure, rig parity | merged, `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/` |
| ANIMAL-001 r001 `cattle.glb` | size line-up | merged, `art/returns/bronze-bohemia-v3/ANIMAL-001/r001/` |
| LT-HORSE-001 r001 `horse_lt.glb`, `gen_horse_lt.py` | size line-up, code basis | open PR #188 @ 2473f87 |
| MED-PERSON-001 r001 `person_med_a.blend/.glb`, `palette_a.png`, `gen_person_r002.py` | person base | open PR #229 @ 5beb904 |
| MED-VILLAGE-001 r001 `village_green_pond.glb`, `village_layout_patch.glb` | village views | open PR #235 @ 050edd4 |
| MED-FARMSTEAD-001 r001 `gate_yard.glb`, `fence_wattle_5m.glb` | yard gate in the village views | open PR #234 @ 723e3b1 |
| MED-BARN-001 r001 `stable_leanto.glb`, `stable_leanto_roofoff.glb` | stall_1 / manger_1 fit | open PR #233 @ 022cd0d |

Unmerged inputs were fetched read-only from their origin branches into the scratch dir; every copy was verified byte-identical to `git show <commit>:<path>`. SHA-256 of every input: `checks/input_hashes.json`. None of these files is shipped in this return.

## Agent

GitHub Copilot CLI agent (3D modeller slot), Claude Opus 5.5 (`claude-opus-5.5`), detached run. Tools: Blender 5.2.3 LTS, Godot 4.5.1 (Compatibility / OpenGL 3, Apple M1 Pro), Python 3 + numpy + Pillow, ffmpeg.
