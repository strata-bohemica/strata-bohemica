# MBA-HOUSE-001 r001 — provenance

**Asset.** Foundation-trench house kit of the Tumulus culture after the Čáslav-Na Skále plans: younger houses 12 × 5 m and 8 × 6 m (default scene, grouped, NW–SE), older long house 25 × 8 m with a rounded west end and a central post row (optional earlier state and ruin), a ground-only plan set, roof-off and lime-coat variants. Middle Bronze Age batch 1, scene label "around 1400 BCE".

**Status.** `provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null`, `plan_footprint_m` = 25 × 8, 12 × 5, 8 × 6 m (E). No historical approval is implied.

**Author / tools.** GitHub Copilot agent (claude-opus-5.5, self-reported), detached run, in the 3D-modeller role. All geometry and the atlas were generated procedurally by scripts in `source/` (Blender 5.2.3 LTS bpy + numpy 1.26.4, Python 3.9.6); checks with an own glTF parser, numpy, Blender re-import and Godot 4.5.1 stable (Compatibility/OpenGL). Pillow 11.3.0 only composes the variant sheet and GIF from Godot captures. No external meshes, textures, photos or scans were used; no AI image generation.

## Sources used (cite only; no text or images copied)

| ID | Work | Locators used |
|---|---|---|
| MBA-S1 | Jiráň, L. (ed.) et al. 2008: *Archeologie pravěkých Čech 5. Doba bronzová.* Praha: Archeologický ústav AV ČR, ch. 3 | p. 81 (Čáslav-Na Skále settlement, ≥ 6 trench house plans, two phases), p. 93 (Radčice daub with white lime coat; Vochov post building with east porch), p. 94 (fig. 51: foundation trenches, older 25 × 8 m with rounded west wall and one central post row, mostly E–W, up to 60 m apart; younger 12 × 5 and 8 × 6 m, NW–SE, grouped; Meclov-Březí hearth 50 × 60 cm; Velim house 142) |

Read through the project research note `content/research/middle-bronze/README.md` §3.2 and the brief `art/briefs/middle-bronze-batch1/MBA-HOUSE-001.md`; the PDFs were not reopened. **MBA-S1 fig. 51 was not measured** (research note rule): all plan geometry comes from the printed sizes, not from the drawing. The rounded west end is modelled as a semicircle of radius 4 m (half the 8 m width) — the curve shape is R.

## E / R / F

**E:** foundation trenches; plan sizes 25 × 8, 12 × 5, 8 × 6 m; older long house with rounded west wall and one central row of load-bearing posts, mostly E–W, houses up to 60 m apart; younger houses smaller, NW–SE, grouped (MBA-S1 p. 94). Comparators: hearth 50 × 60 cm (Meclov-Březí, p. 94); white lime coat on daub (Radčice, p. 93).

**R (ours, editable in `source/gen_house.py`):**

- Trench 0.4 m wide, shown only in `trenchhouse_plan_set` as a slightly sunken strip; in the houses the uprights (0.17–0.20 m Ø, 0.59–0.72 m centres measured) and wall panels continue to y = −0.12 m.
- Wattle-and-daub panels between uprights (daub skin with patchy wattle showing at panel tops and bottoms); lime-coat patches on part of the panels in `_limewash`.
- Wall top 1.98 m, wall plates/ties to 2.14 m, eave underside c. 1.80 m, 41° pitch, thatch c. 0.31 m (normal), 0.5 m frame overhang (0.70 m to the outer thatch edge), ridge cap top 4.89 m (12 × 5), 5.32 m (8 × 6, wider span at the same pitch), 6.19 m (25 × 8).
- Small houses: ridge on two internal posts (0.25 m Ø; 4.0 / 3.2 m apart) plus king posts in both gables. Long house: six central posts 0.31 m Ø at 3.5 m (E: one central row; size and spacing R per brief) plus the east-gable king post; hipped thatch over the rounded west end.
- Door 0.9 × 1.7 m (clear) in the +Z wall towards the east end with a dark recess plane and an open plank leaf. Floor hearth 0.6 × 0.5 m (E comparator size): central in the small houses, in the east half of the long house.
- Oak timber (lowland default, research §3.8) is only a colour choice in the atlas.
- Ruin: collapsed thatch slabs, leaning/fallen posts (one leaning ridge post up to 2.65 m), daub wall stubs up to 1.45 m and heaps.
- Every anchor position and yaw.

**F:** households, furnishings, sleeping/storage/loom places; the demo village layout (group spacing c. 15–16 m, ruin 60 m from the group centroid).

**Not modelled (historical boundary):** sunken floor, stone footing, windows, chimney, upper storey, painted decoration, byre.

## Inputs and fixtures (read-only; SHA-256 in `checks/input_hashes.json` and `asset.json`)

- Brief and batch README; handoff `COMMON.md`, `RETURN.md`, `templates/kit-asset.json`; research notes.
- EBA-HOUSE-001 r001 source scripts (this kit's template) and `longhouse_21m.glb` (chapter-comparison still only), read from the **unmerged** branch `origin/art/eba-house-001-r001` via `git archive` into a scratch dir; nothing of it is embedded in the GLBs.
- Fixtures placed only in Godot previews (never exported): PERSON-001 r002 (`art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb`, 1.70 m scale stand-in — EBA-PERSON-001 and MBA-ADORN-001 are not merged), POT-001 and HOUSE-001 (`art/handoffs/bronze-bohemia-opus-v2/fixtures/`, HOUSE-001 labelled "LBA fixture, scale only").

## Licence

Own work; licence **unselected** (manager/owner decision). No incorporated third-party resources.

## Museum use (T0 import)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24 that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated (`incorporated_resources` is empty). Reference photographs listed above were viewed only.
- **Models copied:** only the house models one epoch village needs for its first, empty step; the other models of this asset stay in the studio.
