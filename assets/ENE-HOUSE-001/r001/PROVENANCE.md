# ENE-HOUSE-001 r001 — PROVENANCE

All output is a **provisional_reconstruction** with `scale_basis = project_fit`. `physical_dimensions_m` is **null**. No historical approval is implied: technical completion and historical acceptance are separate manager decisions.

Preview label, as the brief requires: **"Řivnáč sunken house — reconstruction after Bohemian plans; not a Kolín-area plan"**. It appears in every Godot capture.

## Evidence used (E) and how it was accessed

I did **not** re-read the primary publication for this job. Every E statement below is taken from the brief `art/briefs/eneolithic-batch1/ENE-HOUSE-001.md` and the research summary `content/research/eneolithic/README.md` (§3.2 and the site table). Both record their own reading of ENE-S1 and give the locators. SHA-256 of both files are in `checks/input_hashes.json`. Locators are printed pages, following the research README's convention. No figure was measured off a drawing.

**ENE-S1:** Neustupný, E. (ed.) – Dobeš, M. – Turek, J. – Zápotocký, M. 2008. *Archeologie pravěkých Čech 4. Eneolit*. Praha: ARÚ AV ČR. Cite only.

| Locator | Statement (paraphrased in the brief) | Used for |
|---|---|---|
| ENE-S1 p. 105 | The standard Řivnáč dwelling is a small single-family **sunken house**; square or broadly rectangular plan; average floor **20–25 m²** | All plans. 4x4 = 4.0 × 4.0 m = 16 m² pit; 2room = 6.0 × 4.5 m = 27 m²; rock-cut ≈ 20 m² (irregular 5.0 × 4.5 m outline); pair = two ~4 × 4 m rooms in one 8.5 × 4.2 m pit |
| ENE-S1 p. 105 | Variant 1: **no post traces**; hearth sometimes absent | `sunken_rockcut`: no corner posts; the roof stands on two forked gable posts (R) |
| ENE-S1 p. 105 | Variant 2: **four corner posts**, square, wall **about 4 m**; oven and hearth, or hearth only, usually **in the middle**; some have **doubled or tripled rows of small stake holes along the inside of the walls** | `sunken_4x4`: four 0.2 m corner posts, 4.0 × 4.0 m pit, central hearth, two stake rows on the long sides |
| ENE-S1 p. 105 | **Pairs of sunken houses in one common pit**; **two-room** houses with a **narrower front room with an oven** and a **larger back room with a central hearth** | `sunken_pair`, `sunken_2room` |
| ENE-S1 p. 101 | Denemark older phase: **shallow sunken houses cut into the rock, with ovens and hearths** | `sunken_rockcut` (0.3 m into grey rock, oven present) |
| ENE-S1 p. 101 (comparator) | Čertovka largest sunken house 5 × 6 m; Denemark younger phase rock-cut up to 7 × 5 m, 2 m deep | Upper bound only. Not modelled. |
| ENE-S1 p. 65 (older comparator, authors' supposition) | Funnel Beaker sunken huts: shallow, **gabled roof**, **wattle walls daubed with clay** | Supports the R choice of a gabled roof and a daubed wattle rim wall. Not E for Řivnáč. |

The reference images EN01–EN14 were **not** used. No pixels or measurements come from any image.

## Reconstruction (R) — editable design choices

- **Pit depth.** Floor at y = −0.5 m. Rock-cut: −0.3 m with an uneven rock floor and five low outcrops.
- **Walls.** Near-vertical earth walls lined with upright stakes and wattle.
- **Rim wall.** Wattle-and-daub, 0.4 m high on the pit rim. Rock-cut: a rubble-and-earth rim.
- **Roof.** Gabled thatch. The eaves rest on the rim wall; the ridge is 2.8 m above the floor (4x4); pitch about 36.6°. The roof structure is ridge pole, rafters, laths and collar/tie beams.
- **Entrance.** A ramp with two earth steps (one in the rock-cut house) under a small gable porch. The door opening is 0.8 × 1.4 m.
- **Doors and openings.** The door leaf is open or absent. There are no windows, chimneys, lofts, plank floors, stone footings or painted decoration (historical boundary).
- **Two-room house.**
  - Front room 1.8 m deep on +Z, with a dome oven 1.0 m Ø × 0.7 m high in the front corner.
  - Low wattle partition with a 0.8 m opening.
  - Two posts at the partition.
- **Bed pads.** Raised earth/hide bed pads at the back wall (`sleep_spot_*`).
- **States.**
  - Abandoned: ridge sags by 0.38 m; door leaf gone; weeds.
  - Collapsed: roof fallen into the pit; posts leaning 12–24°; rim slumped.
  - Infilled: a 0.14 m hollow with darker fill, sherds, burnt stones and ash.
  - The decay sequence and its look are R.

## Fiction (F)

- **Household layout.** Sleeping, storage and work positions (`sleep_spot_*`, `store_spot_*`, `work_spot`), refuse and finds.
- **Layouts in the demo scenes.** The village pairing, the arc of six houses and the people placed in the previews.
- **No ritual items.** There are no idols, drums or human remains in any state.

## Original vs third-party inputs

- **Original project work** (this job):
  - all geometry (`source/ene_house_geom.py`);
  - the procedural atlas (`source/make_atlas.py` → `source/textures/ene_house_atlas.png`): no photographic or third-party pixels, fixed seeds;
  - all scripts.
- **Licence:** unselected; manager/owner decision.
- **Incorporated third-party resources:** none.
- **Fixtures** were used **only** for scale/contact checks and previews. They are not returned. Copies lived in a scratch folder; the source files are unchanged.

| Fixture (scratch name) | Source | SHA-256 |
|---|---|---|
| `person_r002.glb` | `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` | `f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706` |
| `person_ene_a.glb` | `origin/art/ene-person-001-r001` : `art/returns/eneolithic-batch1/ENE-PERSON-001/r001/models/person_ene_a.glb` (**unmerged** PR branch, fetched read-only) | `7137c3bf241c49600d42a28aaf49ba57137bd1decb2d0ff001cf0063103f199e` |
| `person_ene_seated_preview.glb` | Generated by `source/make_seated_preview.py` from `person_ene_a.glb` (`idle` frame 0, thighs/knees re-posed, baked static) — **preview only** | `0405b1188751e56eab9051da21ad8780c91fc0bd639ae12fb256d2ee321a0396` |
| `pot_r001.glb` | `art/returns/bronze-bohemia-v1/POT-001/r001/model.glb` | `9ea20160b718577e8091c6e91134b32bbd9c6e2379285f50371b756fe35120a0` |
| `house_r001.glb` | `art/handoffs/bronze-bohemia-opus-v2/fixtures/HOUSE-001/model.glb` (LBA house; labelled "LBA fixture, scale only" in previews) | `14be154b4c679230e9f8c997b8a249d04aad6646846425f4a08a44e795ccc88a` |

**Hashes.** The hashes of the brief, the batch README, COMMON.md, RETURN.md, the kit-asset template and the research README are in `checks/input_hashes.json`.
