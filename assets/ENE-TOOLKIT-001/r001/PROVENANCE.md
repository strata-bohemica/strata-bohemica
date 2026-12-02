# ENE-TOOLKIT-001 r001 — provenance

The kit has 27 static GLB props for the Řivnáč (Eneolithic, c. 2900 BCE) hamlet. They are spilite adzes and axes, three production blanks, other stone tools, flint and rock-crystal pieces, three arrows and a bow, antler and bone tools, and **one** copper flat axe.

## Origin of the work

All geometry, texture paint, scripts and previews are original project work. They were created for this job by the GitHub Copilot autonomous modelling agent, which ran as a detached Copilot CLI job reporting the model *Claude Opus 5.5*. That model identity is self-reported and cannot be independently verified.

- **Geometry:** built procedurally in `source/tools.py` and `source/geom.py` with pure Python and numpy. The builders are lofted rings, convex stone forms, lashings and flat-shaded end caps.
- **Export:** `source/gen_kit.py` uses Blender 5.2.3 and the Khronos glTF I/O 5.2.41. It writes the GLBs and the native `source/ene_toolkit.blend`.
- **Texture:** `source/textures/ene_tool_atlas.png` is a single 512² atlas painted by `source/atlas.py` with a seeded RNG. It contains no photographs or third-party textures.
- **Third-party and project inputs:**
  - `source/glb_eval.py` is a project-internal helper copied from the PERSON-001 r002 return. It evaluates skinned PERSON vertices.
  - No other external assets were used.
  - Reference images EN12 and EN13 were used as comparators only. They are not traced or included.
- **Licence:** unselected original project work. This is a manager/owner decision.

## Evidence (E), reconstruction (R) and fixture or engine facts (F)

All E statements come from ENE-S1, using the locators cited in the brief, and from `content/research/eneolithic/README.md` §3.9–3.10.

| Topic | Status | Source / locator |
|---|---|---|
| Polished stone dominated by adzes and chisels; axes all thick-butted class C; sharply rectangular section; small/medium | E | ENE-S1 p. 107 |
| Spilite (crystal tuff), greenish with dark-to-black banding, 96 % at Denemark | E | ENE-S1 pp. 108–109 |
| One banded-flint axe (Krzemionki import) | E | ENE-S1 p. 107 |
| Fine-sandstone whetstones; two-part grooved shaft smoothers; hammerstones; oval maul with transverse groove | E | ENE-S1 p. 109 |
| Sickle blades, scrapers, triangular and heart-shaped arrowheads; local rock crystal | E | ENE-S1 p. 109 |
| Harvest knife: one long blade set obliquely in a simple wooden handle | E | ENE-S1 p. 23 |
| Antler hammer-axes with shaft holes; incised decorated hammer-mauls; antler "daggers"; bone awls, spatulas, chisels; bone arrowhead with conical point and square tang | E | ENE-S1 p. 109 |
| One short copper axe with slightly flared blade, probably Altheim type | E | ENE-S1 pp. 29, 110 |
| All sizes, every haft and binding, knee-shaft haft of the adze and copper axe (Iceman-type analogy), withy maul haft, antler sleeve of the chisel, the bow (no find inspected), fletching, incised motif, all colours | R | brief "R" list; agent decisions recorded in `source/tools.py` notes and `asset.json` per-model `evidence` |
| Rock crystal shown opaque milky (no transparency by kit rule) | R | — |
| `hand.R` offsets, 0.5 mm palm clearance, bar-grip orientation | F/R | solved in `source/hand_attach.py` against the fixtures below |

## Fixtures (read-only inputs, not modified, not included)

| Fixture | Path | SHA-256 | Status |
|---|---|---|---|
| PERSON-001 r002 | `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` | `f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706` | merged |
| ENE-PERSON-001 `person_ene_a` | `art/returns/eneolithic-batch1/ENE-PERSON-001/r001/models/person_ene_a.glb` | `7137c3bf241c49600d42a28aaf49ba57137bd1decb2d0ff001cf0063103f199e` | **unmerged**: branch `origin/art/ene-person-001-r001` @ `802aeedcbc60e306c6a75b08ae270e42463b0660` (PR #275) |
| TOOLRACK-001 `tool_rack_empty` | `art/returns/economy-batch10/TOOLRACK-001/r001/models/tool_rack_empty.glb` | `ae016472162c9978f6baf0ce6e4586a7f6daeff265787d7d92800cba01325923` | **unmerged**: branch `origin/art/toolrack-001-r001` @ `a00aeeb78ca35d7f1991783eccf7ccde9cff5696` (PR #88) |

The same hashes are recorded in `checks/fixture_hashes.json` and `asset.json` → `fixture_hashes`. The Godot runner re-hashes the fixtures on every run.

## Historical boundary kept

- There is no bronze in the kit.
- Exactly one metal object exists: `copper_flat_axe.glb`. It is the only file that uses the `ene_tool_copper` material, which `checks/cross_checks.json` → `historical_boundary` verifies.
- The kit has no metal sickles, daggers or awls. Its antler "dagger" is a pointed tine.
- The kit has no battle-axes and no LBK shoe-last adzes.
- Every preview carries the caption "Řivnáč tool kit — types after Denemark (ENE-S1 pp. 107–110); hafts reconstructed".
