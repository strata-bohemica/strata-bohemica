# ENE-WORKSHOP-001 r001 — provenance

Brief: `art/briefs/eneolithic-batch1/ENE-WORKSHOP-001.md` (r001) + `art/briefs/eneolithic-batch1/README.md`.
Research: `content/research/eneolithic/README.md` §3.9 (tools) and §3.13 (crafts); `references/ENEregistry.json` EN12, EN13;
`content/research/economy/crafts-exchange.md` §2.5 (branch `origin/docs/economy-research` @d8918fdf84c0).
Preview label, as the brief requires: **“Řivnáč workshop — after ENE-S1 pp. 108–109; furnishing reconstructed”**.

Labels: **E** = evidence in a cited source, **R** = reconstruction (our design choice within the evidence), **F** = fiction/game choice.

## Sources

| ID | Source | Used for |
|---|---|---|
| ENE-S1 | Neustupný, E. (ed.) – Dobeš, M. – Turek, J. – Zápotocký, M. 2008: *Archeologie pravěkých Čech 4. Eneolit.* Praha: ARÚ AV ČR (open PDF). Cited through the project research note; printed page locators | workshop houses, spilite working, whetstones, shaft smoothers, axe/adze form |
| EN12 | Zde, “Process of producing an Eneolithic stone axe, City of Prague Museum, 200315.jpg”, Wikimedia Commons rev. 959238074, CC BY-SA 4.0 (repo copy `content/research/eneolithic/references/EN12-stone-axe-production-stages.jpg`, viewed) | proportions and surface progression of the three blank stages (rough-out → flaked/pecked → ground → finished) |
| EN13 | Zde, “Cham culture pottery and tools, Museum of Western Bohemia, 187741.jpg”, Wikimedia Commons rev. 1119300967, CC BY-SA 4.0 (repo copy `.../EN13-cham-pottery-antler-tools.jpg`, viewed) | comparator only: antler beam/tine proportions and tone of worked antler (Cham culture, not Řivnáč; hafts are museum reconstructions) |
| ECON §2.5 | `content/research/economy/crafts-exchange.md` §2.5 (S-BA26 pp. 25–26, Polish LBA comparator) | supports the reading of simple awls as household-level work, hence “one workshop house, not a factory” |

No image, texture or mesh was copied from EN12/EN13 or any other source. They were only looked at.

## Element by element

| Element | Label | Basis / locator |
|---|---|---|
| A sunken house used as a bone/antler workshop with dozens of tools (mostly awls and points), splinters, blanks and waste | **E** | ENE-S1 p. 109 (Homolka, Praha-Zámka; Březno, Hradenín, Praha-Lysolaje); research §3.13 |
| Sewing reading: hide on a frame, sinew bundles, rolled hides | **R** | ENE-S1 p. 109 gives sewing of textiles/hides as the alternative function; the frame, rolls and sinew are our design |
| 30 small bone tools (16 awls + 14 points) on a hide | **E** for the tool types, **R** for the count/layout | ENE-S1 p. 109 (“awls and points from long-bone splinters”); research §3.9 |
| Basket of long-bone splinters, red-deer antler offcut pile, floor debris | **E** for blanks/waste, **R** for the form | ENE-S1 p. 109; antler tone and tine form after EN13 (comparator) |
| Work log by the door light, anvil stone, small grindstone, layout in the house | **R** | brief; placed in ENE-HOUSE-001 `sunken_4x4` (fixture) |
| Spilite worked on site at every stage (flaking, pecking, grinding, polishing); blanks and flakes of all sizes | **E** | ENE-S1 pp. 108–109 (Denemark acropolis and outer settlement); research §3.9, §3.13 |
| Spilite colour: green-grey with dark bands | **E** (description) / **R** (rendered tone) | ENE-S1 pp. 108–109 (“greenish with dark to black banding”); atlas cell `spilite` is our tone |
| Sandstone whetstone; two-part grooved shaft smoother; hammerstone/rubber | **E** for the object types, **R** for shapes | ENE-S1 p. 109 |
| Blank stages and finished adze (thick butt, rectangular section, small/medium) | **E** for form class, **R** for the meshes (stand-ins until ENE-TOOLKIT-001) | ENE-S1 p. 107 (class C thick-butted, rectangular cross-section); stage look after EN12 (culture/rock not stated there) |
| Grinding slab with water bowl | **R** (bowl is a stand-in until ENE-POTTERY-001) | brief; ENE-S1 p. 109 (grinding/polishing on site) |
| Idle state: hides draped over the tools, finished pieces bundled | **R** | game-state design |
| Who works there, posture, number of workers | **F** / **R** | brief (“F: who works there”) |
| Not depicted: metalworking, crucibles, moulds, a specialised “factory” | boundary | brief historical boundary; ENE-S1 p. 110 (no evidence of metal casting); one workshop house per hamlet |

## Inputs

All geometry and the 512² atlas are original procedural work in `source/` (Blender 5.2.3 bpy + numpy/Pillow). There are no third-party
textures or meshes in the shipped GLBs. Fixtures were used only for scale, placement and contact checks and are **not** inside any
shipped GLB. Their sha256 hashes are in `checks/input_hashes.json` and `asset.json` (`fixture_hashes`):

| Fixture | sha256 | Origin (read-only, unmerged sibling branches) |
|---|---|---|
| `sunken_4x4_roofoff.glb` | `1087f7f4af9e844f411b529ba8454622e8236c99854f6fcfebeefdb9f08f6341` | ENE-HOUSE-001 r001, `origin/art/ene-house-001-r001` @c9d20efbf23f |
| `person_ene_a.glb` | `7137c3bf241c49600d42a28aaf49ba57137bd1decb2d0ff001cf0063103f199e` | ENE-PERSON-001 r001, `origin/art/ene-person-001-r001` @802aeedcbc60 |
| `ene_person_asset.json` | `960d30aabfe9a786138503f5c3b5efe9e8fb92e37769490b02c1ceb051bf57bb` | same branch |
| `person_ene_seated_preview.glb` | `f7d7af6ad472f2f991f5790f864fdf34a0b8f79bc39b955287e4b8d123d15f39` | derived here (`source/make_seated_preview.py`); copy in `checks/` |
| `person_ene_seated_preview.json` | `222e56996e0269d3a304b0732a3d3bca0081b7510071ecf9128cee04ac11d45a` | derived here; copy in `checks/` |
| `neo_polish_person_polishing.glb` | `77faa9c38ed0d278a0f5631df12480294ad996741fdf59f7aaea6627ab6e48e0` | NEO-POLISH-001 r001, `origin/art/neo-polish-001-r001` @c4471a04982a (bonus check only) |
| `neo_polish_adze_finished.glb` | `e04e7fe88e103b4235b0bbce9cefbe7e060e6032b6ea500c959d024b61796a6e` | same branch |
| `neo_polish_asset.json` | `8fbc1ad95ffb5da9e33827744818ac84c2bb1bf8b7920b0f0dcb78ec2e04ae32` | same branch |

The repo work clone was at HEAD 518779ff52d8 when this was built. Licence of our own work: see `asset.json` `own_work_license`.
