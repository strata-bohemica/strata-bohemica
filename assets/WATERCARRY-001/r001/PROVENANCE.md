# WATERCARRY-001 r001 — provenance

## Brief and contract

- Brief: `art/briefs/economy-batch6/WATERCARRY-001.md` and `README.md` (economy batch 6, a proposal and not a frozen pack). Shared rules, including the character-motion rules: `art/briefs/economy-batch4/README.md`. Contract: `art/handoffs/bronze-bohemia-opus-v2/COMMON.md`, `RETURN.md` and `templates/kit-asset.json` (spec 2.0).
- Brief evidence line: "water access via WATER-001 bank (R); vessels reuse POT-001; filling posture R."

## E / R / F

| Item | Class | Source / locator | Note |
|---|---|---|---|
| Settlement above stream valleys (Židova strouha, Blatecký potok) | **E** | S22 = Šálková et al. 2022, *Sci. Rep.* 12:20323, p. 3, as summarised in `content/research/economy/subsistence.md` §2.10 (branch `docs/economy-research`) | Only a landscape fact. It is not evidence for a collection point, a vessel, a carrying method or a filling posture. |
| Wet woodland and stream-edge habitats within a quarter-hour walk | **E** | S22 p. 10, via `subsistence.md` §2.10 | Context only. |
| No ancient water point, water use or filling technique found | — | `subsistence.md` §2.10: "No inspected source gives water use for animals or cooking, or an ancient water point." | So everything below is R or F. |
| Bank, water surface and collection point | **R** | WATER-001 r001 (read-only), `asset.json` and anchors | Used unchanged. |
| Vessel | **R/F** | POT-001 r001 fixture (read-only) | Its use as a water jar is a game role. No water mesh is returned because the brief says "pottery only". |
| Kneeling on both knees with tucked toes, bowing over the water | **R** | — | Game-fit posture chosen for readability next to the 1.70 m PERSON. |
| Tipping the pot 135° mouth-first so that only the neck and lip go under | **R** | — | Readable filling action. The 2–3 cm dip depth is a design value for WATER-001's shallow edge. |
| Head-carry, the roll of the pot over the crown, and the hand grips | **R** | — | These continue the r002 `carry_walk` head-carry, which is itself R. They are integration choices, not evidence of technique. |
| People, identity and roles; placement at the bank | **F** | — | Fictional population and preview placement. |

Nothing in this return is historical approval. `physical_dimensions_m` is null and `scale_basis` is project_fit.

## Inputs (read-only) and hashes

The full SHA-256 values are in `checks/input_hashes.json` and `asset.json` → `fixture_hashes`.

| File | SHA-256 (prefix) | Use |
|---|---|---|
| `returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` | f2be7a0f948e5549 | Byte-parity reference, seam reference and standing 1.70 m figure in previews. Its r002 clips are used in the host-blend demo. |
| `…/PERSON-001/r002/source/person_001.blend` | b2138f9094984ac0 | Copied byte-identical to `source/fixture_PERSON-001_r002/source/`. It is the base of the generator. |
| `…/PERSON-001/r002/source/gen_person.py` | 61b95fd808f6ed48 | Copied byte-identical. Its pose solver is executed unchanged and not edited. |
| `…/PERSON-001/r002/source/person_palette.png` | 9f2b4fc161398577 | Copied byte-identical and embedded unchanged. |
| `handoffs/bronze-bohemia-opus-v2/fixtures/POT-001/model.glb` | 9ea20160b718577e | Contact, dip and preview vessel. The generator uses its measured lip radius of 0.157 m as the dip target. It is **not** incorporated in the returned GLB. |
| `handoffs/bronze-bohemia-opus-v2/fixtures/HOUSE-001/model.glb` | 14be154b4c679230 | Village-angle context only. |
| `returns/bronze-bohemia-opus-v2/WATER-001/r001/models/bank.glb` | 1511aad7d2659094 | Demo ground and terrain contact. Unchanged. |
| `returns/bronze-bohemia-opus-v2/WATER-001/r001/models/water.glb` | 2779163477eee591 | Water surface at y = −0.08, used for the dip check and previews. Unchanged. |

The accepted returns VEG-001, FIELD-001/002, WORK-001, KILN-001, POTTERY-003 and ANIMAL-001 were consulted only for the look. The WORK-001 and GATHER-001 returns were consulted for how a `person_<activity>.glb` is shipped. No geometry was taken from them.

## Original and third-party content

- `models/person_water.glb` combines two parts:
  - the PERSON-001 r002 mesh, skin, bind pose, materials and palette, byte-identical (project material);
  - new original animation keys and three new empty nodes made by `source/gen_watercarry.py`.
- No third-party media, meshes, scans, photos or textures were incorporated. No reference image is cited by the brief, so none was used.
- Own-work licence: unselected. This is a manager/owner decision; no public licence is granted.

## Tools

Blender 5.2.3 LTS (bpy and glTF I/O), Godot 4.5.1 stable (Compatibility/OpenGL, Apple M1 Pro), Python 3 with NumPy and Pillow, and ffmpeg. The exact version strings are in `checks/godot_check.json`, `checks/godot_shot_log_*.json` and `checks/blender_reimport.json`.
