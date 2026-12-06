# MBA-HOUSE-002 r001 — provenance

**Asset.** A small post-built hut, about 6.0 × 4.0 m on the post centre lines and slightly trapezoidal (3.6 m at the west gable, 4.0 m at the east gable). It has wattle-and-daub walls between bark-on oak posts, a gabled thatch roof, an east door under a two-post porch, a central stepped floor hearth and three hearth posts carrying a drying rack. Variants: roof-off, no-porch, a ground-only plan overlay and an abandoned (decay) state. Middle Bronze Age batch 2. It is the second building type at the edge of the MBA-HOUSE-001 trench-house group.

**Status.** `provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null`. `plan_footprint_m` is about 4 × 6 m, an E comparator from West Bohemia; it is not a local plan. No historical approval is implied.

**Author and tools.**

- Made by the GitHub Copilot agent (claude-opus-5.5, self-reported) in a detached run, in the 3D-modeller role.
- All geometry and the atlas were generated procedurally by the scripts in `source/`: Blender 5.2.3 LTS bpy + numpy 1.26.4, Python 3.9.6.
- Checks used:
  - an independent glTF parser and numpy contact checks;
  - a Blender re-import;
  - a reopen/re-export of the `.blend`;
  - Godot 4.5.1 stable (Compatibility/OpenGL, GPU captures on an Apple M1 Pro).
- Pillow 11.3.0 only composes the variant sheet and the GIF from the Godot captures.
- No external meshes, textures, photos or scans were used, and no AI image generation.

## Sources used (cite only; no text or images copied)

| ID | Work | Locators used |
|---|---|---|
| MBA-S1 | Jiráň, L. (ed.) et al. 2008: *Archeologie pravěkých Čech 5. Doba bronzová.* Praha: Archeologický ústav AV ČR, ch. 3 | p. 93 (post-built house as the basic dwelling type; few dwellings known); pp. 93–94 (Vochov post building about 4 × 6 m with an east porch; Meclov-Březí: four post huts of stage B B, about 4 × 6 m, rather trapezoidal, central hearths, one hearth 50 × 60 cm with 2–3 burnt layers and three post-holes around it, fir timber with bark); p. 94 (shallow foundations missed by excavation) |
| EBA-S8 | (reused from the batch research) | pp. 341–342: lowland charcoal oak-dominated, so oak and mixed lowland poles; fir excluded from the Kolín lowland |

The sources were read through the project research note `content/research/middle-bronze/README.md` (§3.1, §3.2, §3.8, §8) and the brief `art/briefs/middle-bronze-batch2/MBA-HOUSE-002.md`. The PDFs were not reopened, and no plan drawing was measured: all sizes come from the printed values in the brief and research.

## E / R / F

**E (West Bohemian comparators, MBA-S1 pp. 93–94):**

- the post-built house as the basic type (authors' reading);
- a size of about 4 × 6 m;
- a "rather trapezoidal" plan;
- a central hearth of about 0.5 × 0.6 m with three post-holes around it (Meclov-Březí, stage B B; our scene is B C, so the comparator is used for type and size, not date);
- an east porch (Vochov).

**R (ours, editable in `source/gen_posthut.py`):**

- **Plan.** The trapezoid is 6.0 m long, narrowing from 4.0 m (east) to 3.6 m (west). There are 20 wall posts (Ø 0.11–0.13 m, 0.85–1.00 m nearest-neighbour centres) plus 2 gable ridge posts, set in post-holes; there is no trench.
- **Walls.** Wattle panels with a daub band on the lower wall, ragged top at 1.0–1.25 m. Bark-on oak/alder poles; this is a colour and texture choice in the atlas only, with fir-only timber excluded.
- **Roof and frame.**
  - Wall top 1.64 m; wall plates and ties to 1.76 m; eave 1.6 m.
  - Constant 35.2° pitch, so the ridge rises from 3.43 m (west) to 3.62 m (east) on the trapezoid.
  - Thatch 0.25 m, overhang 0.4 m, ridge beam on the two gable posts.
- **Porch.** 1.2 m deep on two posts, with a beaten-earth porch floor.
- **Door.** 0.80 × 1.62 m clear, in the east gable, so a 1.70 m person stoops. It has a dark recess plane and an inward-swung leaf. The no-porch variant has the door in the +Z wall at x 1.50–2.44 m.
- **Hearth.** A stepped floor hearth: 0.6 × 0.5 m with three low rims for 2–3 burnt layers (depiction).
- **Rack.** Three hearth posts at r 0.55 m (Ø 0.10 m, top 1.55 m) carry a light drying rack at 1.45–1.57 m.
- **Abandoned state.**
  - The roof sags, with three thatch cells stripped and three rafters missing; the ridge beam is broken into three segments.
  - The east gable infill has fallen out.
  - Two south wall posts lean out over a broken wall run, and the daub is lowered and ragged, with four heaps.
  - The north porch post leans.
  - The rack, the door leaf and one hearth post lie on the floor, and the hearth is cold.
- Every anchor position and yaw is R.

**F:** the hut's use (work hut or small household) and its users; interior spots (store, sleep, work).

**Not modelled (historical boundary, research §8):** sunken floor (Tuchlovice), fir-dominated or fir-only timber in this lowland, stone footings, windows, chimney, byre, second storey.

## Inputs and fixtures (read-only; SHA-256 in `checks/input_hashes.json` and `asset.json`)

- **Repository files.** The brief and batch README; the handoff `COMMON.md`, `RETURN.md` and `templates/kit-asset.json`; the research note.
- **MBA-HOUSE-001 r001 (unmerged branch `origin/art/mba-house-001-r001` @ f31f6d1e).**
  - Its generator, atlas, roof and check scripts were the template for this kit's architecture. The geometry here is new.
  - Its `trenchhouse_12x5.glb` appears in the village, compare and repeat previews only.
- **Other unmerged branches** (previews only):
  - MBA-POTTERY-001 r001 `storage_jar_cordon_lugs.glb` (@ 8d2e9dd8): the jar at `store_spot_1`.
  - LAND-002 r001 `ruin_postframe_low.glb` and `ruin_mound_grassed.glb` (@ 1dfc77d8): the GIF decay frames, labelled as EBA longhouse decay at a different scale.
- **Merged fixtures** (previews only, never exported):
  - PERSON-001 r002 (`art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb`) as the 1.70 m scale stand-in, since there is no merged MBA body;
  - POT-001 and HOUSE-001 (`art/handoffs/bronze-bohemia-opus-v2/fixtures/`). HOUSE-001 is labelled "LBA fixture, scale only".
- Unmerged files are hashed from the git objects of the fetched refs. Nothing from any input is embedded in the GLBs.

## Licence

Own work; licence **unselected** (manager/owner decision). No incorporated third-party resources.

## Museum use (T0 import)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24 that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated (`incorporated_resources` is empty). Reference photographs listed above were viewed only.
- **Models copied:** only the house models one epoch village needs for its first, empty step; the other models of this asset stay in the studio.
