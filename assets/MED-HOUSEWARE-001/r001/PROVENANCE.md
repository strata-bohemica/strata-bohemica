# MED-HOUSEWARE-001 r001 — Provenance

**Label:** “Household goods around 1320 — reconstruction; cast metal cauldrons were rare and belonged to wealthier homes.”

Status: `provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null`. Original-project licence: unselected (manager/owner decision). This return implies no historical approval.

## Origin of the work

- All 13 GLBs come from one procedural Blender generator written for this job (`source/gen_houseware.py`, Blender 5.2.3 LTS, bundled Khronos glTF I/O). No third-party models, scans, textures or images were used, and nothing was traced from a photograph.
- The texture is `source/textures/houseware_atlas.png` (512²), painted procedurally by `source/make_atlas.py` (Pillow/NumPy, fixed seeds). The regions are listed in `source/atlas_regions.py`.
- No reference image (MB01–MB08) was copied or sampled.

## Evidence (E / R / F)

| Item | Class | Source | Used for |
|---|---|---|---|
| Massive faceted copper-alloy foot/handle, 606 g, Suchomasty; probably from a large cast three-legged cauldron or pan; such vessels served “in the earlier period in a higher social environment”; few Czech medieval finds | **E** | MED-B3 p. 115 | `cauldron_cast_tripod` is a **gated** variant only (`gated: better_off_household`, “better-off household / priest's house”). The faceted legs follow the find type; the vessel form and size are R. |
| Wooden barrel lid among 14th-century finds in a town pit (České Budějovice) | **E** | MED-B2 p. 630 | Supports a headed wooden barrel (`barrel_small`). Form, size and hoop count are R. |
| Graphite storage jars and bell-shaped lids around 1300 | **E** | MED-B2 p. 628 | Belong to MED-POTTERY-001; **not** modelled here. |
| Research A requests: a winnowing basket for MED-HARVEST-001; a medieval vessel for WATERCARRY-001 | **E** (request) | A §3.4, batch-1 README | `winnowing_basket`, `bucket_coopered` (`Full`, head carry). |
| Every form, size, stave and hoop count, wicker pattern and colour; the trough trestle; the lamp; the yoke and pails; the pot-hook rod length; how many of each a household owns | **R** | — | All models |
| Ownership and placement in the house | **F** | — | Interior stills |

There are no measured dimensions to report: no Bohemian village wooden vessel or basket was inspected (brief open point), so `physical_dimensions_m` stays null. The export sizes in `asset.json` (`export_bounds_m`) were measured from the GLBs.

## Historical boundary

None of the following was modelled: glass vessels, pewter, tin-glazed or glazed wares, brass candlesticks, or furniture with carved Gothic tracery. Iron appears only as practical ironwork: chest straps and hasp, the pot hook and the trivet (buckets, tub, barrel and pails have wooden hoops). Copper alloy (warm brass colour, no green patina) is used only on the gated cauldron.

## Fixtures and sibling work (read-only)

- **PERSON-001 r002** (`art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb`) is the rig and scale stand-in for MED-PERSON-001, which was unmerged (PR #229) when this job ran: “appearance pending MED-PERSON-001”. A copy was imported into the temporary Godot project with `loop_mode = 1` and the mesh optimizer off (`checks/godot_person_r002_copy.glb.import.txt`). The fixture itself was not changed or re-exported.
- **MED-FARMHOUSE-001** (unmerged PR #228, `origin/art/med-farmhouse-001-r001` @ b4675ac): a read-only copy of `farmhouse_three_part_roofoff.glb` is used **only** in the extra preview stills `godot_farmhouse_unmerged_*`. Its placeholder store-room props were hidden in that preview (`farmhouse_store_props_placeholder_hidden` in `checks/godot_shot_log.json`). The required interior still uses a labelled floor patch with preview walls, a bench and a hearth block, because the farmhouse is not merged.
- **MED-POTTERY-001** (unmerged PR #230, `origin/art/med-pottery-001-r001` @ 562110e): a read-only copy of `shelf_set_med.glb` is used only in `godot_interior_with_unmerged_shelf.png`.
- Neither sibling file is shipped in this return. Their sha256 values are listed in `asset.json` → `fixture_hashes`.
- **Code reused:**
  - `source/glb_eval_r002.py` is a verbatim copy of the PERSON r002 evaluator. It is used by `source/contact.py` to pose the r002 skin.
  - `source/godot/collect_check.py` and the Godot run-script and shot-helper pattern are adapted from MED-POTTERY-001 r001 (PR #230), with attribution in the file headers.

## Adapters (R decisions, documented as deviations)

- **Bucket on the head** (`carry_walk`): `bucket.transform` under PERSON `carry_anchor` = T(0, 0.02, 0) × inverse(`carry_point`), with `carry_point` = (0.073, 0, 0). This keeps the bucket over the head while the raised right hand grips the stave.
  - `carry_anchor` is unchanged. This rule follows the POT-001 r002 carry rule.
- **Back basket.** r002 has no back node, so the basket hangs from `BoneAttachment3D(chest)` → `back_carry` = inverse(chest rest, person space) × T(0, 0.83, −0.275) → `basket_back`.
- **Yoke.** The `Carried` state is placed at identity on the wearer's floor point. The r002 rest pose gets two-bone IK arm rotations (`checks/yoke_pose_r002.json`), and the wrists land exactly on `grip_L`/`grip_R` + (0, 0.0695, 0). There is no yoke clip.

## Tools

Blender 5.2.3 LTS; Godot 4.5.1-stable (official), Compatibility renderer over OpenGL 3 (OpenGL 4.1 Metal, Apple M1 Pro); Python 3 with NumPy and Pillow; FFmpeg. The agent was GitHub Copilot CLI, which reports the model claude-opus-5.5; this cannot be independently verified from inside the session.
