# MIG-HOUSE-001 r001 — provenance

**Asset.** A small sunken-hut kit of the Březno type for the Migration-period chapter, batch 1. It has:

- a corner-post plan and a three-post-gable plan in three sizes, with a south door;
- roof-off variants, a hearth / no-hearth option and a loom variant;
- a four-state life cycle.

Label: "Sunken hut — reconstruction after Březno plans (comparator)".

**Status.** `provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null`. The licence for this original project work is **unselected** (manager/owner decision). No historical approval is implied.

**Author.** GitHub Copilot CLI, an autonomous AI modelling agent in a detached run. The harness states the model as Claude Opus 5.5 (`claude-opus-5.5`).

All geometry, the procedural atlas and every script in `source/` are original project work. The generator and check pipeline are adapted from the sibling project job ROM-HOUSE-001 r001: original project code on the unmerged branch `art/rom-house-001-r001`, read-only, itself adapted from LT-HOUSE-001 r001. File headers say so. The plan, posts, door and hood, fittings, anchors and states were rewritten for this brief.

## Evidence scope

The plan types, size range, W–E orientation, presumed southern entrance and hearth frequency follow **comparators from Březno** (MIG-S1 pp. 158, 171, 178). They do **not** come from the Kolín area, where no hut plan was read.

## Inputs read (SHA-256 in `checks/input_hashes.json`, clone HEAD `472ce07`)

- **Brief and contract:**
  - brief `art/briefs/migration-period-batch1/MIG-HOUSE-001.md` and `art/briefs/migration-period-batch1/README.md`;
  - contract `art/handoffs/bronze-bohemia-opus-v2/COMMON.md`, `RETURN.md` and `templates/kit-asset.json`.
- **Research:** `content/research/migration-period/README.md` §3.2, `references/CREDITS.md` and `MIGregistry.json`.
- **Reference images, viewed as comparators only (R):**
  - **MI01**: Březno open-air reconstruction, Gortyna, CC BY-SA 4.0;
  - **MI02**: Bärnau-Tachov Grubenhaus, Babru, CC BY-SA 3.0.

  They are not measurements. No pixels were copied; the atlas is procedural (`source/gen_atlas.py`).

## Evidence split

**E — source observations (as summarised in the brief and research §3.2).**

| Item | Source / locator | Use here |
|---|---|---|
| Rectangular sunken huts with posts in the corners or a trio of posts in the opposite short sides | MIG-S1 p. 178 (Březno, comparator) | `hut_s_corner_320x280` has 4 corner posts. The m and l huts have 2 corners + 1 middle post per short wall (measured: `checks/measure.json` `plan_type_measured`) |
| Trio of opposed posts in the short walls, early horizon | MIG-S1 p. 171 (Jenišův Újezd, comparator) | supports the three-post-gable plan |
| Long axis roughly W–E; entrances presumed to the south | MIG-S1 p. 178 | long axis on X; door in the south long wall (+Z) |
| Hearth remains in a third of the huts | MIG-S1 p. 178 | `Hearth` in the medium hut only; `hut_m_nohearth` for the other two thirds |
| Dwelling huts usually 8.5–12 m², the largest almost 17 m² | MIG-S1 p. 178 | pit cuts 8.96 / 11.40 / 16.56 m² |
| 21 sunken huts; a whole cat skeleton in hut 17 | MIG-S1 p. 158 (Březno) | `cat_spot` anchor in the medium hut (no cat model) |
| Wood presumably used for furniture (stools, tables, chests) | MIG-S1 p. 189 (author) | small plank `Chest` in the large hut |

MIG-S1 is the handbook registered in the research README.

**R — reconstruction (every item a project decision).**

- Reading "trio of posts" as two corners + a taller middle ridge post. In the corner-post hut, crossed gable forks carry the ridge.
- Depths 0.50 / 0.55 / 0.60 m.
- Linings:
  - wattle (planks in the large hut), 0.07 / 0.05 m thick;
  - they rise 0.25 m above ground, with wall plates on the corner posts.
- Roof and frame:
  - rafter apex 2.40 / 2.40 / 2.50 m;
  - straw thatch 0.20 m thick in 4 courses down to the ground;
  - posts Ø 0.18 m; rafters every 0.60 m.
- Door:
  - door at x = +0.30, clear width 0.66 / 0.70 / 0.72 m;
  - lintel 1.28 m above ground (stoop entry);
  - thatched hood cut into the south slope;
  - hide curtain drawn aside.
- Two cut earth steps, the clay-and-stone hearth form, bench and chest forms, and the loom placeholder.
- All anchors and all state contents.

**F — fiction.** Which hut is the dwelling and which the workroom; who uses which spot; preview layouts (village row, farmstead).

**Physical dimensions.** `null`. The sizes sit inside the Březno comparator range, but no single excavated hut is reproduced, and depths and heights are not recorded in the read sources.

## Fixtures (read from the clone's working tree; previews and checks only, never re-exported)

| Fixture | SHA-256 | Note |
|---|---|---|
| `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` | `f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706` | labelled stand-in: MIG-PERSON-001 is not merged (only its brief is tracked) |
| `art/handoffs/bronze-bohemia-opus-v2/fixtures/POT-001/model.glb` | `9ea20160b718577e8091c6e91134b32bbd9c6e2379285f50371b756fe35120a0` | jar at `store_spot_*` |

Not used, because they are not merged; they exist only as origin branches:

| Asset | Shown instead |
|---|---|
| ROM-HOUSE-001 | labelled placeholder in the village views |
| ROM-PIT-001 | labelled box helpers in the farmstead |
| LOOM-001, ROM-TEXTILE-001 | labelled loom placeholder |

## Third-party material in outputs

None. The atlas is procedural. No external meshes or textures are incorporated (`incorporated_resources = []`).

`compose_previews.py` draws its labels with the system font "Arial Unicode" at build time. The font is not shipped, and the default PIL font cannot render "ř".

## Museum use (T0 import)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24 that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated (`incorporated_resources` is empty). Reference photographs listed above were viewed only.
- **Models copied:** only the house models one epoch village needs for its first, empty step; the other models of this asset stay in the studio.
