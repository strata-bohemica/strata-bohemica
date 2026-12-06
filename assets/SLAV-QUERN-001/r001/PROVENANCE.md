# SLAV-QUERN-001 r001 — provenance

**Job.** Rotary hand quern in the house; worn, broken and pit-deposited states (Early Slavic batch 1 proposal, priority 9). Brief `art/briefs/slavic-batch1/SLAV-QUERN-001.md` + `art/briefs/slavic-batch1/README.md`; contract `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`; character-motion rules restated in the batch README and in economy-batch4 README.

**Label (learning panel).** “Rotary quern — after finds at Roztoky and Kolín-Štítary; size and setting are reconstruction”.

Status: `provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null`. No historical approval is implied.

## Evidence used (E / R / F)

| Claim in the models | Source / locator | Label |
|---|---|---|
| Rotary querns (*žernovy*) existed in the Early Slavic settlement context: Roztoky photograph captioned “early medieval pit with a pair of millstones” | SLAV-S10 (Archeologický atlas Čech, Roztoky u Prahy), p. 9, caption | **E** (caption) |
| Querns end their lives in pits: Kolín-Štítary, millstones in five pits — at the bottom, leaning on the wall or in the lowest layer; broken and apparently intact; pit 598 with two millstones over an archaic vessel; possible ritual deposition discussed (Kuna – Profantová 2005, 127); most of these pits are later than the Prague-type phase | SLAV-S3 (Malyková – Lutovský 2016), p. 375 | **E** / **R** (ritual reading not depicted) |
| Grain was ground or dehusked (crops) | SLAV-S5 p. 471 | **R** use |
| Metal is rare: no metal on the quern (wooden spindle and handle) | SLAV-S2 pp. 341, 347; batch README metal rule | **E** (rarity) → **R** (wooden fittings) |
| One rotary quern per hamlet, kept in a house; worn/broken stones end in pits | `content/research/slavic/settlement-subsistence.md` §3.11 design note | **R** |
| Silhouette comparator: round runner with a central feed hole and a side peg handle | SA19 `Żarna.jpg` (Lestat, Wikimedia Commons, CC BY-SA 3.0), ethnographic, much later | comparator only; no pixels used |

Reconstruction (**R**) in this return: diameter about 0.40 m (brief value), thicknesses (lower stone 0.116 m with a convex grinding face, runner 0.081 m, worn runner 0.045 m), plain grey granular local stone (no phonolite speckle; the stone types of Roztoky/Kouřim querns are not stated in the sources read), central eye with a wooden spindle, vertical wooden handle in a socket near the rim, 30 rpm, the floor setting (cattle hide, carved flour trough, grain pot), its place at the east wall of the sunken house, the kneeling posture, one-handed turning, left-hand feeding with a scoop, sweeping with a twig whisk, the worn/cracked and broken states and the two-stone pit arrangement under a dark fill lens.

Fiction (**F**): who grinds. The SLAV-PERSON-001 variant `a` is used as rig and appearance (the `c` variant shares the mesh and can be swapped by palette).

**Historical boundary kept.** No saddle quern, no water mill, no geared mill, no medieval dressing pattern on the grinding faces. The pit pair is a pit state (stones under fill), not a ritual scene. No visible metal. No fantasy décor.

## Inputs and fixtures (hashes in `checks/input_hashes.json`)

| Input | Source | Use |
|---|---|---|
| SLAV-PERSON-001 r001 `person_slav_a.blend`, `palette_a.png`, `gen_person_r002.py` | `origin/art/slav-person-001-r001` @ 0ea85e5 (PR #198, unmerged; fetched read-only) | frozen copies in `source/fixture_SLAV-PERSON-001/`; mesh, skin, bind pose, palette, attachments and `idle` byte-identical in `person_grind_floor.glb` (`checks/parity_slav_person.json`) |
| SLAV-PERSON-001 r001 `models/person_slav_a.glb` | same branch | parity reference; 1.70 m scale figure in previews |
| SLAV-POTTERY-001 r001 `models/pot_wide_s.glb` | `origin/art/slav-pottery-001-r001` @ c287c0e (unmerged) | frozen copy in `source/fixture_SLAV-POTTERY-001/`; its vertex positions and triangles are the grain pot of `quern_floor_set` (re-UV'd to the kit atlas, rotated 25°) |
| SLAV-HOUSE-001 r001 `house_312x298_roofoff.glb` | `origin/art/slav-house-001-r001` @ a669c49 (unmerged) | preview fixture only (demo house, east-lining position x = 1.52 measured from the GLB) |
| SLAV-OVEN-001 r001 `oven_stone_nw.glb`, `oven_fire_states.glb`, `oven_front.glb` | `origin/art/slav-oven-001-r001` @ 284228c (unmerged) | preview fixtures only (demo house) |
| SLAV-OVEN-001 r001 `source/` scripts | same branch | code patterns adapted (kneeling stance, lean assist, STEP visibility post-process, GLB/skinning/parity core of the inspector, `shots.gd`, compose); credited in each file header |
| PERSON r002 `model.glb`, `source/gen_person.py` | `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/` | rig origin (identical skeleton); `gen_person_r002.py` above is byte-identical to r002 `gen_person.py` |
| LT-QUERN-001 | not merged; no branch or return found | brief fallback taken: `quern_rotary_slav.glb` and the grinding clips built new with the brief's node layout (`Base`, `Runner` rotating about Y, `Handle`) |

Fixtures are never re-exported as new output; the Godot preview project copies them into an isolated scratch project outside the repository.

## Original work

All kit geometry (`quern_geom.py`, `gen_kit.py`), the atlas (`make_atlas.py`, procedural, seeded), the five clips and the props (`gen_person_grind.py`), the checks and previews are original project work made for this job. No third-party media or photo pixels are incorporated. Original-project licence: **unselected** (owner decision). Fixtures and sibling returns are private project material; no public sublicence is granted.

## Tools

Blender 5.2.3 LTS, Godot 4.5.1-stable (Compatibility / OpenGL 4.1 Metal, Apple M1 Pro), Python 3.9.6 + NumPy 1.26.4 + Pillow 11.3.0, FFmpeg. Author: GitHub Copilot (autonomous AI agent dispatched as the requested Opus 5.5 modeller; model identity as stated by the harness, not independently verifiable).

## Museum use (SB-142)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24, SB-097, that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated. Material listed above as taken from other studio branches is the project's own work from the same project, not a third-party resource.
