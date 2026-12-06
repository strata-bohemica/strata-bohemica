# SLAV-BUILD-001 r001 — provenance

**Brief:** `art/briefs/slavic-batch1/SLAV-BUILD-001.md` (house-building motions and prop kit), with the batch `README.md` (character rules) and research `content/research/slavic/settlement-subsistence.md` §3.2 and §3.4. The contract is `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`, with the kit template spec 2.0.

**Label:** “Building a sunken house — sequence after the Roztoky evidence; tools and motions are reconstruction”.

**Author:** Claude Opus 5.5 (GitHub Copilot CLI agent, detached run). All geometry, textures, clips and scripts are original procedural work, made with Blender 5.2.3, Python/NumPy and Godot 4.5.1. No third-party models, textures or motion capture were used. The licence is not selected; that is a manager/owner decision.

## Evidence (E), reconstruction (R), fiction (F)

| Item | Label | Source / locator |
|---|---|---|
| The light levelling layer C in abandoned houses was probably dug from a new house nearby. This motivates spoil carried from the new pit into the old one (`basket_tip` at SLAV-HOUSE-002 `spoil_drop`). | E (layer) / R (formation) | SLAV-S1 p. 425 |
| Pit depth 10–100 cm as preserved. The digging depth of 0.35 m in `dig_in_pit` matches SLAV-HOUSE-002 `house_state_dig`. | E (range) / R (value) | SLAV-S1 p. 419 |
| Walls lined with vertical planks held by corner posts or a frame (`plank_set` against the pit wall) | E traces / R form | SLAV-S1 p. 420 |
| Halved trunks as roof supports (`Post_half` variant) | E | SLAV-S1 p. 420 |
| Main post in the middle of a wall. Posthole at Skramníky 6 is Ø 14 cm and 25 cm deep; the `post_hole` anchor is 0.25 m below the floor. | E | SLAV-S2 p. 339 |
| Building timber mainly fir (plank, post and log use the fir atlas cells) | E (preliminary) | SLAV-S1 p. 420 |
| Metal is scarce, so every tool is wooden: no iron spade shoe, saw or nails | E (scarcity) / R (tools) | SLAV-S2 p. 347 |
| Narrow-bladed wooden spade, wicker spoil basket, wooden rammer, maul and three wooden wedges | R | brief |
| Split fir plank 2.0 × 0.25 × 0.04 m, main post Ø 0.20 × 2.8 m | R (sizes per brief) | brief |
| Postures, rhythms (2.4 s dig cycle, two rammer blows per 2 s, maul blows), basket on the shoulder, plank on the shoulder, kneeling wedge work | R | brief; kneel pose after SLAV-OVEN-001 |
| Post raising by two people: B walks the post up hand over hand while A takes the foot into the hole | R | brief |
| Work-party size and who helps whom | R / F | brief |

## Inputs and fixtures (read-only)

| Input | Use | sha256 |
|---|---|---|
| SLAV-PERSON-001 r001 `models/person_slav_a.glb` (branch `art/slav-person-001-r001` @0ea85e5) | base rig, body, garment, idle and attachment nodes; parity verified | c525090a4be054f4bb0e039594d206d45faa631a1fcb0620a2530a616cbcf9ee |
| SLAV-PERSON-001 r001 `source/person_slav_a.blend`, `palette_a.png`, `gen_person_r002.py` (copied unchanged into `source/fixture_SLAV-PERSON-001/` so the build is self-contained) | generator input | c2f746ba…a1ab5 / 3cc93390…684ce / 61b95fd8…2d32928 |
| SLAV-HOUSE-002 r001 `house_state_dig/levelled/frame/abandoned.glb` (branch `art/slav-house-002-r001` @cd7bddb) | demo and contact scenes, `spoil_drop` anchor | listed in asset.json `fixture_hashes` |
| bronze-bohemia-opus-v2 PERSON-001 r002 `model.glb` | 1.70 m scale fixture in the village shots | f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706 |
| bronze-bohemia-opus-v2 fixtures POT-001 `model.glb` | copied into the Godot check project only (not shown) | 9ea20160b718577e8091c6e91134b32bbd9c6e2379285f50371b756fe35120a0 |
| SLAV-OVEN-001 r001 `inspect_glb.py`/`glb_core.py` (branch @284228c) | starting point of the independent GLB inspector, extended here | — |

Full hashes are in `asset.json` → `fixture_hashes`.

## Reproduction

All paths are relative to this folder. Blender 5.2.3 and Godot 4.5.1 were used.

```
python3 source/make_atlas.py                                            # source/textures/build_atlas.png
blender -b --factory-startup --python source/gen_props.py               # models/build_props.glb, source/build_props.blend
blender -b --factory-startup --python source/gen_person_build.py        # models/person_build_*.glb, source/blend/*.blend
python3 source/inspect_glb.py <SLAV-PERSON-001>/models/person_slav_a.glb checks
python3 source/measure_props.py
blender -b --factory-startup --python source/verify_reimport.py -- checks/blender_reimport.json
python3 source/godot/make_project.py <PROJECT_DIR> <REPO_ROOT> <SLAV-PERSON-001 r001> <SLAV-HOUSE-002 r001>
godot --headless --path <PROJECT_DIR> --import ; python3 source/godot/make_project.py patch <PROJECT_DIR> recommended ; godot --headless --path <PROJECT_DIR> --import
godot --headless --path <PROJECT_DIR> --script res://check.gd -- checks/godot_check_recommended.json
python3 source/make_shots.py <SLAV-HOUSE-002 r001> shots.json
godot --path <PROJECT_DIR> --rendering-driver opengl3 --resolution 1280x800 --script res://shots.gd -- shots.json <CAPTURE_DIR>
python3 source/compose_previews.py <CAPTURE_DIR>                       # previews/ (needs ffmpeg, Pillow)
python3 source/make_asset_json.py                                       # asset.json from checks/
```

A rebuild gives byte-identical person GLBs, and consecutive prop builds are byte-identical. Generator self-reports are in `source/person_report_*.json` and `source/props_report.json`.

## Museum use (SB-142)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24, SB-097, that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated. Material listed above as taken from other studio branches is the project's own work from the same project, not a third-party resource.
