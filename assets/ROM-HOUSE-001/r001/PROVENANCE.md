# ROM-HOUSE-001 r001 — provenance

**Asset.** Six-post sunken-hut kit (type B1) for the Roman-period chapter, batch 1. It has three plan sizes, roof-off variants, plank, loom and oven variants, and a four-state life cycle.
Label: "Six-post sunken hut — reconstruction after Bohemian Early Roman plans (type B1)".

**Status.** `provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null`. The licence for this original project work is **unselected** (manager/owner decision). No historical approval is implied.

**Author.** GitHub Copilot CLI, an autonomous AI modelling agent dispatched as the requested Opus 5.5 modeller. The harness states the model as Claude Opus 5.5 (`claude-opus-5.5`). All geometry, the procedural atlas and every script in `source/` are original project work. The generator and check structure are adapted from the sibling project job LT-HOUSE-001 r001 (original project code on the unmerged branch `art/lt-house-001-r001`, PR #169, read-only); file headers say so.

## Inputs read (SHA-256 in `checks/input_hashes.json`, clone HEAD `518779f`)

- Brief `art/briefs/roman-period-batch1/ROM-HOUSE-001.md` and `art/briefs/roman-period-batch1/README.md`; contract `art/handoffs/bronze-bohemia-opus-v2/COMMON.md`, `RETURN.md`, `templates/kit-asset.json`.
- Research `content/research/roman-period/README.md` §3.2 (sunken huts); `references/CREDITS.md`, `ROMregistry.json`.
- Reference images, viewed as **comparators only (R)**: **RO01** (Elsarn, reconstructed low-walled hut) and **RO02** (Elsarn hut interior with loom). Both are by Karl Gruber, CC BY-SA 3.0 AT (see `content/research/roman-period/references/CREDITS.md`). No pixels were copied; the atlas is procedural (`source/gen_atlas.py`).

## Evidence split

**E — source observations (as summarised in the brief and research §3.2).**

| Item | Source / locator | Use here |
|---|---|---|
| From stage B1, six-post huts with a broad-rectangular plan prevail: gable posts mid short walls, two posts per long wall at roughly the thirds | ROM-S1 p. 42 | `Posts_gable`, `Posts_long` at 1/3 and 2/3 of L (measured, `checks/measure.json`) |
| Type B1 (Droberjar 1997a) typical for Bohemia: six posts, no entrance projection | ROM-S1 p. 48 | no entrance projection; door in the gable, reached by steps cut inside the pit |
| Long axis E–W or NW–SE | ROM-S1 p. 42 | long axis on X (W–E) |
| Mlékojedy size classes: 10 × 7–10 m², 21 × 10–20 m², 8 larger, max 29 m² | ROM-S1 p. 42 | plan sizes 8.4 / 14.28 / 25.76 m² |
| Saddle roof; wattle and daub, or plank/log walls; trampled-earth floor (Hoštice) | ROM-S1 pp. 45–46 | thatched saddle roof; daub and plank linings; earth floor |
| Tuchlovice timber: worked beams, split logs, boards, pegs; pine then oak; part of an oak ladder | ROM-S1 p. 46 | split-pine plank lining (grey-brown), `Ladder` prop on the large hut |
| Hearths rare: daub slabs with river pebbles (Lužice); Mlékojedy 87 oven c. 20 % of the hut | ROM-S1 pp. 46–47 | `Hearth` (m only), `hut_l_oven` (19.3 % dome footprint) |
| Looms relatively frequent in sunken huts | ROM-S1 p. 48 | `hut_m_loom` (placeholder loom), `loom_spot` in every size |
| Plaňany "U silnice": much daub in pits, read as demolished building debris | ROM-S2 pp. 64–65, 79 | `State_Abandoned` slumped daub; `State_Hollow` daub lumps |

ROM-S1 = Salač (ed.) 2008, *Archeologie pravěkých Čech 8*; ROM-S2 = Volf 2019 (Plaňany thesis), as registered in the research README.

**R — reconstruction (every item a project decision).** Depths 0.50 / 0.60 / 0.70 m. Lining 0.07 m, rising 0.30 m above the ground as a kerb carrying the wall plates. Ridge c. 2.5 m (2.65 m on the large hut). Straw thatch 0.20 m in 4 courses, down to the ground. Posts Ø 0.20 m; rafters every 0.60 m. Door gap in the east gable just south of the gable post, low (stoop entry), with a hide curtain or open plank leaf. Two earth steps; hearth and oven forms; ladder; knee props; loom placeholder. All anchors and all state contents.

**F — fiction.** Who uses which hut; dwelling vs workshop vs store; preview layouts (village row, farmstead).

**Physical dimensions.** `null`. The plan sizes sit inside the measured Mlékojedy classes (7–10 m², 10–20 m², ≤ 29 m²), but no single excavated hut is reproduced. Original depths are rarely known; tens of centimetres is usual, up to 2 m at Hoštice (ROM-S1 p. 42).

## Fixtures (read from the clone's working tree; previews and checks only, never re-exported)

| Fixture | SHA-256 | Note |
|---|---|---|
| `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` | `f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706` | labelled stand-in: ROM-PERSON-001 has no PR or branch on origin |
| `art/handoffs/bronze-bohemia-opus-v2/fixtures/POT-001/model.glb` | `9ea20160b718577e8091c6e91134b32bbd9c6e2379285f50371b756fe35120a0` | jar at `store_spot_*` |

Not used, because they are not merged: LT-HOUSE-001 (PR #169), LOOM-001 (PR #41), ROM-TEXTILE-001, ROM-PIT-001. The loom is a labelled placeholder and the farmstead pits are Godot box helpers.

## Third-party material in outputs

None. The atlas is procedural. No external meshes, textures, fonts or code are incorporated (`incorporated_resources = []`).

## Museum use (T0 import)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24 that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated (`incorporated_resources` is empty). Reference photographs listed above were viewed only.
- **Models copied:** only the house models one epoch village needs for its first, empty step; the other models of this asset stay in the studio.
