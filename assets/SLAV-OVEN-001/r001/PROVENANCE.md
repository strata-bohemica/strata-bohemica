# SLAV-OVEN-001 r001 — provenance

**Brief:** `art/briefs/slavic-batch1/SLAV-OVEN-001.md` with `art/briefs/slavic-batch1/README.md` (Early Slavic batch 1 proposal, priority 2). Research: `content/research/slavic/settlement-subsistence.md` §3.3 (and §3.1–3.4 for the house context). Contract: `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md` (kit spec 2.0).

**Scene label (as briefed):** “Stone corner oven — after Roztoky, Kolín-Štítary and Skramníky; height and vault are reconstruction”. Clay oven: “secondary; about five known at Roztoky”.

All output is `provisional_reconstruction`, `scale_basis = project_fit`. No historical approval is implied. Original-project licence: **unselected**.

## Evidence used (E), with locators

| Claim used in the model | Source (from the research note §3.3) | Label | Where it shows |
|---|---|---|---|
| Oven always in a corner, usually filling the corner | SLAV-S1 p. 420 | E | origin at the inner pit corner; `oven_stone_nw`, `oven_stone_ne_step` |
| Plan approximately square, sides 100–150 cm | SLAV-S1 p. 421 | E | plan 1.20 × 1.20 m (inside the range; exact size R) |
| Firebox rectangular, internal 60 × 40 cm | SLAV-S1 p. 421 | E | measured in the export: 0.399–0.401 m wide × 0.604 m deep (Blender ray casts, `checks/blender_reimport.json`); which side is the depth is R |
| 300–500 kg of stone, blocks up to 100 kg | SLAV-S1 p. 421 | E | large blocks; not computed as mass (R) |
| Core of flat blocks on their thinner side lining the firebox; horizontal lintel across the front; vaulted behind | SLAV-S1 p. 421 | E (construction) | nodes `Slabs`, `Lintel`, `Vault` |
| Mainly for heating, less for cooking | SLAV-S1 p. 421 | R (authors' view) | not modelled |
| NW corner, open to the south; upright stones; strongly burnt firebox; stone area about 1.3 × 1.1 m; small pit Ø about 0.30 m in front of the mouth; lower part of a vessel sunk right of the mouth | SLAV-S3 p. 373 (Štítary 520) | E | `oven_stone_nw` default, mouth +Z (south); `Firebox_floor`; `oven_front` `Pit_*` Ø 0.30 m, `Sunk_pot` east of the mouth |
| NE corner on a slight step, open to the south; local Kouřim orthogneiss rich in mica; firebox 60 × 60 cm; postholes behind and 0.30 m in front | SLAV-S2 pp. 339, 343 (Skramníky 6) | E | `oven_stone_ne_step` + `Step` (0.10 m high, height R); grey mica-glint stone in the atlas |
| Orthogneiss on the Kouřim plateau | SLAV-S11 p. 558 | E | stone look |
| Oven positions at Roztoky 80 % NW, 15 % SW, about 5 % NE | SLAV-S1 p. 423 | E | NW default, NE variant |
| Domed clay ovens as secondary devices next to the stone oven, about five at Roztoky | SLAV-S1 p. 421 | E (count) / R (use, form) | `oven_clay_bread` (form R) |
| Pair of posts about 1 m apart in front of the oven, read as drying equipment | SLAV-S1 p. 422 | E (pattern) / R (function) | `drying_rack` posts 1.00 m apart |
| Charcoal layer swept from the firebox in front of ovens; phosphates in front; fuel mostly oak | SLAV-S1 p. 424 | E | `Charcoal_patch`, swept charcoal in the pit; oak-bark logs |
| Stones often removed after abandonment; burnt floor and stone imprints remain; Skramníky 6 only a few stones in place | SLAV-S1 p. 421; SLAV-S2 p. 343 | E (observation) / R (dismantling) | `oven_dismantled` |
| The 300–500 kg / 100 kg block sizes, corner, lintel/vault | as above | E | — |

## Reconstruction (R)

Oven height (about 0.70 m above the floor), vault profile (two corbel courses + capstones), clay mantle and its smear, the soot films, smoke exit (none; `smoke_origin` above the mouth for host particles), the exact plan size (1.20 m), the earth-step height (0.10 m), the rack form (forked posts 1.12 m, upper pole in the forks, middle pole on pegs, hurdle shelf), the rack states, the clay-oven form (0.70 m × 0.50 m dome, three-segment mouth, stone door slab), its states, the sunk pot form (plain hand-made jar rim; SLAV-POTTERY-001 not merged), the front-pit fill, the fire states, the prop shapes (oak billet 0.62 m, short twig besom about 0.8 m, wooden peel 0.96 m, flat loaf 0.20 m, ear bundle), every posture, grip and timing.

## Fiction (F)

Who tends the oven and when; the kneeling pose order (stoke, sweep, blow), bread-loading at the clay oven, hanging ears on the rack.

## Not included (historical boundary)

No chimney, no iron oven door, no glazed tiles, no iron peel (the peel is wood). No visible metal anywhere in the kit. The miniature ritual oven (Roztoky house 1206) is not part of this kit.

## Inputs and fixtures

| Input | Use | SHA-256 |
|---|---|---|
| SLAV-PERSON-001 r001 `models/person_slav_a.glb` (origin/art/slav-person-001-r001 @ 0ea85e5, not merged) | base of `person_oven.glb` (mesh, skin, bind pose, palette, attachment nodes, idle — byte-identical, `checks/parity_slav_person.json`); 1.70 m reference in the previews | c525090a4be054f4bb0e039594d206d45faa631a1fcb0620a2530a616cbcf9ee |
| SLAV-PERSON-001 r001 `source/person_slav_a.blend`, `palette_a.png`, `gen_person_r002.py` | frozen copies in `source/fixture_SLAV-PERSON-001/` (opened, never re-exported as output) | see `checks/input_hashes.json` |
| SLAV-PERSON-001 r001 `models/person_slav_b.glb` | copied into the preview project only (not rendered in the final shot list) | 5f1b636fefbd0a54bfe6910b1e16de2301b1f2036354b80a9f70917009e79481 |
| PERSON-001 r002 `model.glb` | rig reference (identical skeleton); copied into the preview project, not rendered | f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706 |
| Reference photos SA05 (Iliašovce excavated corner oven), SA06 (Prague-culture clay “loaves”) | viewed as comparators only; no pixels copied | `checks/input_hashes.json` |

SLAV-PERSON-001 r001 was read from its PR branch with `git fetch origin art/slav-person-001-r001:refs/remotes/origin/art/slav-person-001-r001` and `git archive` into the scratch directory (no checkout, no other git state change), as instructed by the dispatch. SLAV-HOUSE-001 is not available; the demos use a labelled preview pit box 3.12 × 2.98 × 0.60 m (Skramníky house 6 plan size) with a preview main post at the middle of the south wall.

## Original work

All geometry, the atlas (procedural NumPy/Pillow painting), the clips and every script are original project work written for this job. Generator patterns (glTF post-process for prop visibility, Godot shot runner, GLB inspector skeleton, kneeling-leg set-up) are adapted from earlier returns of this project (LT-HAY-001 r001 on its PR branch, WORK-001 r001 in this repository) — same project, no third-party code. No third-party media are incorporated (`incorporated_resources: []`).

## Museum use (SB-142)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24, SB-097, that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated. Material listed above as taken from other studio branches is the project's own work from the same project, not a third-party resource.
