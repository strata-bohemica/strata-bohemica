# HAL-IRON-001 r001 — provenance

Household metal and tool kit for the Hallstatt batch 1 chapter (Bylany culture, Kolín area, “around 650 BCE”).
Status `provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null`. Preview label:
**“Hallstatt-period household tools — types after Bohemian finds; shapes are a reconstruction”**. No historical
approval is implied.

For the museum's epoch-2 **South Bohemian Ha C** scene these Bylany / east Bohemian types are used as an **analogy (R)**: they are not a find from Březnice or South Bohemia. The licence is covered by the museum's `LICENSE-ASSETS.md` (CC BY 4.0; this asset is original project work, `incorporated_resources: []`, no CC BY-SA material).

## Evidence (E), reconstruction (R), fiction (F)

| Item | Label | Source / locator | How it is used |
|---|---|---|---|
| Iron knives of two kinds: short, up to 25 cm (tools); long, up to 50 cm (perhaps weapons) | E | HAL-S1 p. 52 | `knife_iron_short` total 0.232 m (≤ 0.25 m). No long knife modelled |
| Socketed and winged axes of bronze or iron | E | HAL-S1 p. 52 | `axe_socketed_iron`, `axe_winged_iron`, `axe_socketed_bronze_old` |
| Iron common in graves and settlements from Ha C; no clear evidence of smelting in Bohemia, no trade bars | E | HAL-S1 p. 41 | no blooms, bars or smithy items in the kit |
| Bronze casting in unenclosed lowland settlements; bronze still in use | E | HAL-S1 p. 42 | bronze heirloom axe, two bronze needles |
| Woodworking axes and chisels; bone and antler awls, blades, handles | E (national, partly late Hallstatt) | HAL-S1 p. 39 | `chisel_iron`, `awl_bone`, `awl_antler_handle` |
| Saddle querns: flat lower stone and a round or lens-shaped rubber, often a pebble; Greek-type push quern probably only from LT A; at Bylany sites querns as fragments, whetstones common | E | HAL-S1 pp. 35, 56–58 | `quern_saddle` (lens rubber child), `whetstone`; no rotary/Greek quern |
| Tanged iron knives among the most frequent tools; iron sickles relatively rare, almost only from settlement features and hoards | E, east Bohemian / Central European comparator | HAL-S6 p. 139 | tanged knife; `sickle_iron` flagged rare (one per scene, optional); `sickle_knife` is the default harvest prop |
| Iron knife from Nová Ves I-Ohrada (Kolín district) | E (local find) | HAL-S1 p. 55, fig. 18:6 | type reference only (no measurements taken) |
| Every adult carries a short knife in a sheath; each unit owns an iron axe; one bronze axe as an old piece; sickle or sickle-shaped knife; querns, whetstones, bone awls, antler handles | **R** (design note) | `content/research/hallstatt/README.md` §3.9 | kit composition |
| All shapes, haft forms (knee-shaped haft, split haft with thong), sizes (brief values), sheath, needle cushion, wall pegs, wear colouring | **R** | brief | all geometry |
| Hold poses, hanging on pegs, chop and harvest demos | **R/F** | — | previews only |

Sources (full references in `content/research/hallstatt/README.md`):

* **HAL-S1** Venclová, N. (ed.) et al. 2008: *Archeologie pravěkých Čech 6. Doba halštatská.* Praha: ARÚ AV ČR —
  cited only.
* **HAL-S6** Mangel, T. et al. 2025: A landscape without treasures? East Bohemia in the Hallstatt period from the
  perspective of hoards. *Přehled výzkumů* 66(1), 131–152 — cited only.

No photographs, drawings or third-party textures were used. The 512² atlas (`source/textures/hal_iron_atlas.png`) is
procedural original work (`source/gen_atlas.py`). Metal rule: iron dark grey-brown (54,49,44 → worn edge
132,125,115, the La Tène batch values for cross-chapter consistency), bronze warm golden-brown, the heirloom bronze
browner and duller — never green.

## Code lineage

The mesh helpers, GLB inspector, Blender re-import, Godot check/shot scripts, preview composer, asset.json writer and
build script are adapted from the project's own **LT-IRONTOOL-001 r001** pipeline (branch
`art/lt-irontool-001-r001`, commit 7d3eb32; original project work, same project). Each adapted file says so in
its header.

## Read-only fixtures (never re-exported)

| Fixture | Ref | Status | Use |
|---|---|---|---|
| HAL-PERSON-001 r001 `person_hal_a.glb` | c3effde (`origin/art/hal-person-001-r001`, PR #256) | **UNMERGED / OPEN** at job time | the character for hold, sheath, chop, quern scale and village shots; labelled “UNMERGED PR #256” in every caption |
| BRONZE-001 r001 `person_chopping.glb`, `axe_winged_hafted.glb`, `knife_bronze.glb` | 9ce2dc1 | sibling branch | `chop` clip (retargeted onto person_hal_a by bone name; rest deviation 0.0 m), LBA scale fixtures on the tool sheet |
| HARVEST-001 r001 `person_harvesting.glb`, `sickle_hafted.glb`, `props_report.json` | a52fbb9 | sibling branch | reap clips; `sickle_knife` swap; HARVEST sickle as reference metric |
| TOOLRACK-001 r001 `tool_rack_empty.glb` | a00aeeb | sibling branch | slot spacing read (0.32 m); no rack-fit demo (see deviations) |
| TOOL-001 r001 `model.glb` | 518779f (main) | merged | tool sheet: “LBA fixture, scale only (exported normalised to 1.0 m, not true size)” |
| HAL-SETTLE-001 r001 `chopping_block.glb` | 2d064c9 (`origin/art/hal-settle-001-r001`, PR #262) | **UNMERGED / OPEN** at job time | the chopping block in the village and chop shots, placed by its `work_spot` |

Sibling branches were fetched read-only (`git fetch origin art/<id>-r001:refs/remotes/origin/art/<id>-r001`); the files
were copied byte-exact with `git show` into the scratch dir. Hashes:

| Input | Rev | SHA-256 |
|---|---|---|
| `art/briefs/hallstatt-batch1/HAL-IRON-001.md` | 518779f | 1a93089d94980b04abc68de5b1e5c139f3b07d8acb21a056852f7e678bbc7ef6 |
| `art/briefs/hallstatt-batch1/README.md` | 518779f | f18586d9a6f5c3c5a19bf81f5556fbf9e85e07481e230611b571578507569fa1 |
| `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` | 518779f | 8e22c54cbacf2f03ea29e78f1e88d5c99ebe42d0a8336be34c7bf7c1ae0560b2 |
| `art/handoffs/bronze-bohemia-opus-v2/RETURN.md` | 518779f | 5a54eec9cd6be17861abc30d78970b36e35f08c2bafe615d3ed02a40f8165876 |
| `art/handoffs/bronze-bohemia-opus-v2/templates/kit-asset.json` | 518779f | 2e49186cb1bd1f135da6a6e94867d8e7d223ff37df3acb3f50becfc0c982211c |
| `content/research/hallstatt/README.md` | 518779f | 449bf843c270a505b7f52227e74e88b1eebd5ad85536e5837721b0d617bdf2c1 |
| `content/research/epochs/README.md` | 518779f | 4a0b0da2defbf0c9eda87979ef50b024db97ee07d0322bf8360a1fd8778be83b |
| `art/returns/bronze-bohemia-v1/TOOL-001/r001/model.glb` | 518779f | 3ead3d1b92a7e585f7ab73f115b805aea41068ffb937d9d50d0b9a62f1398709 |
| `art/returns/hallstatt-batch1/HAL-PERSON-001/r001/models/person_hal_a.glb` | c3effde | dd991fc036e582d61cddbee3e84f4363d4176d34e4e73694c7416ef691dfd8f9 |
| `art/returns/hallstatt-batch1/HAL-PERSON-001/r001/source/person_hal_a.blend` | c3effde | ac7c1a1c7f9973d715a508872f17325c7d1d83bc8f03d7fcf9d4d81adb2945f1 |
| `art/returns/hallstatt-batch1/HAL-PERSON-001/r001/source/gen_person_r002.py` | c3effde | 61b95fd808f6ed48f1beab43299ac00b6d71985a3bb9bf1496cabef5a1d32928 |
| `art/returns/economy-batch4/BRONZE-001/r001/models/person_chopping.glb` | 9ce2dc1 | 13e2976d216b67bf6ccd52ea50679e008e2905266c02fcf9b7bff0c061eb3ada |
| `art/returns/economy-batch4/BRONZE-001/r001/models/axe_winged_hafted.glb` | 9ce2dc1 | 0605157aa12c3b9980db87f82a90bbb8ffd87412e04f6873499599093ee5d378 |
| `art/returns/economy-batch4/BRONZE-001/r001/models/knife_bronze.glb` | 9ce2dc1 | 96fe39120eceb3b4bd8ff99317c6253ae1775dd54e171411fc8b83deb3cf9ede |
| `art/returns/economy-batch6/HARVEST-001/r001/models/person_harvesting.glb` | a52fbb9 | f6daa51a5c183ff338c32edea54a36415a6649f538f5c4e34465165ac9be12d9 |
| `art/returns/economy-batch6/HARVEST-001/r001/models/sickle_hafted.glb` | a52fbb9 | c31db5dc428fd6e79a5dbcee8cce7c1f4e70e3a8510f3bbf662c827ce8e07da5 |
| `art/returns/economy-batch6/HARVEST-001/r001/source/props_report.json` | a52fbb9 | 5732fb157981be767b7e3791ca4f3fa04f62c5cb3b143e26e3245785517bde40 |
| `art/returns/economy-batch10/TOOLRACK-001/r001/models/tool_rack_empty.glb` | a00aeeb | ae016472162c9978f6baf0ce6e4586a7f6daeff265787d7d92800cba01325923 |
| `art/returns/latene-batch1/LT-IRONTOOL-001/r001/source/gen_tools.py` | 7d3eb32 | 87e062a593efb2907acb292f81b9faf1d79402d9d591c3d41361b1302be8165c |
| `art/returns/latene-batch1/LT-IRONTOOL-001/r001/source/pose_fit.py` | 7d3eb32 | f74c04a26b07945bf19d21bf3de24ecf1919343c362510a8e30b1e0936546b47 |
| `art/returns/latene-batch1/LT-IRONTOOL-001/r001/source/godot/shot.gd` | 7d3eb32 | bd069d4ee3bec1afecc27ce8bee2fa207d74bce7201089fa9b827136a68e3a6d |
| `art/returns/hallstatt-batch1/HAL-SETTLE-001/r001/models/chopping_block.glb` | 2d064c9 | dbf10f23c13ac0b3c42f97d827bc3933e33139a4b17a4fe622554fb8c5c95ea1 |

Full list with byte sizes: `checks/input_hashes.json`.

## Known overlaps and limits recorded for review

* The HAL-PERSON-001 garment already models a knife at the right hip. `knife_sheath` on `belt_side.R` overlaps the
  pelvis mesh (12 polygons); use the garment knife **or** the sheath, not both.
* The fixture hand is a fixed fist; it sinks up to 12 mm into the 32 mm axe hafts and 0.7 mm into the knife grip.
* The BRONZE-001 `chop` clip grazes thigh.R (3 polygons) and pelvis (2) over the clip (fixture motion, not the tool).
* The fixture has no kneel/grind clip; `quern_kneel_scale.png` shows a standing person at `kneel_spot` for scale only.

## Licence

Own work: CC BY 4.0 under the museum `LICENSE-ASSETS.md` (original project work; the studio 'unselected' note is superseded). Incorporated third-party resources: none.

