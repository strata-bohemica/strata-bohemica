# HILL-HOUSE-001 r001 — PROVENANCE

Everything here is a **provisional_reconstruction** with `scale_basis = project_fit`, and `physical_dimensions_m` is **null**. No historical approval is implied. Every preview carries the label: *"Hillfort-age house, around AD 880 — reconstruction; no plan of such a house is known from the Kolín area."*

## The historical boundary in one sentence

The claim that village houses of the Middle Hillfort period (9th century) **stood above ground** is an **inference**, not a finding. It rests on **negative evidence** from Kolín-Štítary. In the grain-pit phase **no feature meets the criteria of a dwelling**, and "the spaces between the pits may evoke above-ground dwellings, but archaeological evidence is lacking" (**HILL-S2 pp. 376, 380, 382**). Comparators showing horizontal timber construction support it. The **block (log) technique, size, height, roof, door, window, oven, hearth and every interior fitting are R**. Who lives in which house is **F**. The hall is **R/F** in both size and function.

## Evidence used (E) and how it was accessed

I did **not** re-read the primary publications for this job. Every E statement below comes from the research document `content/research/hillfort-age/README.md` §3.2 and §3.3 and from the brief `art/briefs/hillfort-age-batch1/HILL-HOUSE-001.md`. The research document records its own access to the sources. The SHA-256 of both files is in `checks/input_hashes.json`. The locators are the ones those documents give.

| ID | Source (as cited in the research README) | Locator | What it bounds here |
|---|---|---|---|
| HILL-S2 | Malyková – Lutovský 2016, Kolín-Štítary settlement, *Archeologie ve středních Čechách* 20, 343–415 | **pp. 376, 380, 382** | Above-ground houses are **inferred**: no dwelling feature in the grain-pit phase; the spaces between pits "may evoke above-ground dwellings". This is the basis for the whole kit. |
| HILL-S2 | same | p. 375 | The bread oven with a stone-lined floor stood **outside** houses at Štítary. The **indoor** clay dome oven in this kit is the brief's R choice. It is **not** an E pattern. |
| HILL-S15 | Militký – Profantová – Videman 2013, Tismice, *Numismatický sborník* 2013(2) | p. 179 | One sunken house in the bailey, so sunken houses still occur. This kit does not replace them everywhere (see the research §3.2 "older/workshop house"). |
| HILL-S23 | Levá – Boháčová – Štaffl 2026, Stará Boleslav acropolis, *Archaeologia historica* 2026/1 | Crossref abstract | **Comparator, later (10th century):** negatives of above-ground buildings on an acropolis. Basis for an above-ground hall (R/F). |
| HILL-S8 | Mařík 2006, Libice fortification, *Archeologické rozhledy* 58 | p. 511 | **Comparator:** horizontal timber grids and chambers in walls (9th-century carpentry). Not a house. |
| HILL-S10 | Bartošková 2004, Budeč fortification, *Archeologické rozhledy* 56 | pp. 793–797 (German summary) | **Comparator:** grid and chamber wall bodies, plank rear walls. Not a house. |
| HILL-S13 | Koštová – Košta 2023, Libice grave 161N, *Archeologické rozhledy* 75(2) | pp. 154–156 | **Comparator:** a timber chamber and a plank box joined with wooden pegs. This shows the carpentry skill the log walls and plank door assume. |

**Absence (from the brief).** The sources read give no plan, size, wall technique, roof form or hearth for a 9th-century village house in the Kolín area. **None** of the dimensions below is bounded by E.

## Reconstruction (R) — editable design choices

- **Log house** (`loghouse_450x400`): outer wall lines are 4.0 m (X) × 4.5 m (Z), as the brief gives them (R). See CHANGELOG D1 for the orientation.
  - **Walls:** 9 courses of hexagonal-section logs, 0.20 m across corners, inside the brief's Ø 0.18–0.22 m. The eaves are at 1.8 m. Corners are saddle-notched with 0.28 m projecting ends. Clay/moss caulking strips run between the courses. The sill course rests on flat corner and mid-wall stones.
  - **Roof:** 45° gabled straw thatch, 0.25 m thick, 0.5 m overhang, with a ridge roll and vertical-board gables.
  - **Door and window:** a plank door 0.8 × 1.5 m with a 0.20 m raised threshold in the +Z gable, swinging inward. There is one small shuttered window opening in the +X long wall. It has a sliding board shutter and **no glass**.
  - **Interior:**
    - beaten-earth floor with a plank zone;
    - clay dome oven 1.1 m wide and 0.82 m high in the (−X, −Z) corner, with its mouth facing +Z;
    - a family sleeping platform along the rear wall, with straw and blankets;
    - a bench under the window;
    - a hearth patch with three stones;
    - a shelf and pegs.
- **Wattle variant** (`wattlehouse_450x400`): 9 earth-fast posts, wall plates and 0.14 m daubed wattle panels, one of them bare wattle. It has the same roof, door, window and interior. It is offered so that the kit does not imply one building tradition (research §3.2).
- **Hall** (`hall_800x600`, R/F):
  - **Shell:** a log house 6 m (X) × 8 m (Z) with 11 courses to 2.2 m eaves and a 1.0 × 1.7 m door.
  - **Interior:**
    - central hearth with a stone kerb;
    - two side benches with 8 feast seats;
    - a trestle table;
    - a raised plank dais with a high seat;
    - a plank partition with a doorway into a rear sleeping room;
    - loom and quern places.
  - **Roofs:** two alternatives, `RoofThatch` and `RoofShingle`. HI14 shows shingle roofs in a Moravian reconstruction, which is R and not evidence.
- **States** (`loghouse_states`): the construction order sill → walls → roofing is R. The decay sequence is also R: abandoned with a sagging roof and open door, then collapsed. The collapsed state shows only rotted, sunken log remains, scattered stones, oven debris and reddened hearth patches. This is the **archaeological lesson** of the research §3.2: such a house "leaves no trace except stones and a hearth patch".
- **Yard kit:** a woodpile, a chopping block with an axe, a wattle hen house 1.2 × 1.0 m, and a fenced garden bed 3 × 2 m with planted strips. All forms are R.
- **Not shown:**
  - HILL-PIT-001 grain pits (not merged);
  - SLAV-OVEN-001 parts (not merged; an own oven was built instead);
  - the loom and quern objects (anchors only).
- **Brief prohibitions observed:** no carved gables, horse heads, painted walls, glass windows, chimneys or stone walls. The oven has no flue, and the smoke escapes through the thatch and door.

## Fiction (F)

- Who lives in which house.
- The hall's owner and its use for feasts.
- The number of sleeping places: 3 per house, which is a game choice.

## Original and third-party inputs

- **All geometry and the texture are original work for this job.** `source/gen_house.py` builds the geometry procedurally with Blender bpy. `source/gen_atlas.py` paints the single 1024² atlas `HILLHOUSE_atlas` procedurally with numpy and Pillow. No photo, scan, external texture or third-party mesh is incorporated (`incorporated_resources: []`).
- **HI14** is Palickap's "Modrá, archeoskanzen.jpg" on Wikimedia Commons, revision 1292130695, CC BY 4.0. The repo copy is `content/research/hillfort-age/references/HI14-modra-archeoskanzen-reconstruction.jpg`, SHA-256 `7f46787e…0099`. I **viewed** it as an R reconstruction for the general timber look only. No pixels, shapes or measurements were copied. It is listed in `consulted_resources`.
- Own-work licence: *"Unselected original project work; manager/owner decision"*.

## Fixtures (used, not incorporated)

None of these is shipped in the return. They were loaded only in the Godot preview scene.

| Fixture | Path | SHA-256 | Use |
|---|---|---|---|
| PERSON-001 r002 | `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` | `f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706` | 1.70 m scale stand-in (front, side, back, top and isometric stills, contact shots, interiors). It stands in for HILL-PERSON-001, which is not merged. Seated previews rotate its bones in Godot (see CHECKS) and do **not** change the file. |
| HOUSE-001 handoff fixture | `art/handoffs/bronze-bohemia-opus-v2/fixtures/HOUSE-001/model.glb` | `14be154b4c679230e9f8c997b8a249d04aad6646846425f4a08a44e795ccc88a` | Scale comparison only (`previews/scale_vs_house001_ortho16_grid.png`). SLAV-HOUSE-001 is not merged. |
| SLAV-PERSON-001 r001 villager A | `origin/art/slav-person-001-r001:art/returns/slavic-batch2/SLAV-PERSON-001/r001/models/person_slav_a.glb` (open PR #198, **unmerged**, read with `git show`) | `c525090a4be054f4bb0e039594d206d45faa631a1fcb0620a2530a616cbcf9ee` | Villager in the village, hall and roof-off views. It is shown in a frame of its own `walk` clip while entering the door, or in its `idle` clip, and it sits on hall feast seats 6 and 8 in the same preview-only seated bone pose as r002. It has the same rig bone names as r002. |

The input hashes for the brief, the README, the contract files, the research document, the registry, CREDITS and HI14 are in `checks/input_hashes.json`.

## Museum use (T0 import)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24 that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated (`incorporated_resources` is empty). Reference photographs listed above were viewed only.
- **Models copied:** only the house models one epoch village needs for its first, empty step; the other models of this asset stay in the studio.
