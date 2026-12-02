# MED-FARMSTEAD-001 r001 — PROVENANCE

All output is **provisional_reconstruction** with `scale_basis = project_fit`. `physical_dimensions_m` records **only** the well's outer diameter, 1.8 m (E). No historical approval is implied.

Label: “Yard of a farmstead — wells and water tanks after Březová Lhota and Horní Lhotka; forms are reconstruction”.

## Evidence used (E) and how it was accessed

I did **not** re-read the primary publications. Every E statement comes from the brief `art/briefs/medieval-batch1/MED-FARMSTEAD-001.md` and from the research document `content/research/medieval/settlement-subsistence.md` (§3.1, §3.3–§3.5; source table lines 39–42). The research document records its own access. The locators below are the ones those documents give.

Hashes of the inputs read:

| File | SHA-256 |
|---|---|
| `art/briefs/medieval-batch1/MED-FARMSTEAD-001.md` | `8811085b…f8bc` |
| `art/briefs/medieval-batch1/README.md` | `97feec40…78bf` |
| `content/research/medieval/settlement-subsistence.md` | `b58cffd2…d135` |

| ID | Source (as cited in settlement-subsistence.md) | Licence (as recorded there) | Locator | What it bounds here |
|---|---|---|---|---|
| MED-S1 | Klír – Kypta – Marounek 2022, *Zaniklá středověká ves Horní Lhotka u Kouřimi*, Památky středních Čech 36(2):1–12, doi 10.56112/psc.2022.2.01 | CC BY-NC-SA 4.0, cite only | pp. 4–5, 8; p. 5 | Seasonally wet hollows read as **yard water tanks** placed centrally on plots (at least four in the south row, one dam up to 1.2 m). Plot–tank link. **No enclosure relics** (p. 5). |
| MED-S3 | Šulista – Preusz 2022, *Zaniklá ves Březová Lhota u Berouna*, Archaeologia historica 47(1):247–262, doi 10.5817/ah2022-1-11 (author version, repository pages “rp.”) | CC BY-NC-ND 4.0, cite only | rp. 10, 11, 12 | **Wells**: circular, dry-laid stone lining, **Ø 1.8 m**, one exposed to ~7 m, next to houses (rp. 10; phase uncertain). **Dung heap**: convex yard object, “possibly” *hnojiště* (rp. 11, E/R). **Cellars**: slightly sunk oval objects compared with flat-roofed cellars (rp. 11, E/R). **Garden/orchard** behind the row (rp. 12). |
| MED-S4 | Horák – Klír 2017, IANSA 8(1):43–57, doi 10.24916/iansa.2017.1.4 | not stated, cite only | pp. 54–55 | Manure carried to fields next to the built-up area. This motivates `heap_cart_spot` and the `heap_carted` state. |

The only dimension taken from E is the **well outer diameter, 1.8 m**. `CURB_R = 0.90` in `gen_parts_a.py` is used for both well heads. Everything else is a brief design value (R).

## Reconstruction (R): editable design choices

- **Fence:** wattle on stakes, 1.2 m high, 5 m tiles. The fence type and height are R. Horní Lhotka has no enclosure relics. The brief excludes stone walls and picket fences.
- **Gates:** the board yard gate (3.2 m clear, two leaves) and the board wicket. Ledges, brace, iron strap hinges and latch are R. Swing angles (95° and 100°) and durations are from the brief (1.5 s gate) or are R (1.0 s wicket).
- **Well:** shaft lining wall 0.35 m, curb 0.6 m (brief), and the stone cap course. The trampled apron, the windlass frame, the axle with crank, the rope, and the wooden bucket with iron bail are R. The well sweep geometry is R: post, pivot height 3.2 m, arms 3.6 / 2.45 m, ±25° travel and stone counterweight. Water at y = −2.2 is R; the shaft depth deviation is D1 in the CHANGELOG. The brief excludes a roofed well house and a pump.
- **Yard tank:** an oval hollow 10 × 6 × 1.0 m (brief) with an earth dam on the +Z side. Water levels and the cracked-mud texture are R.
- **Dung heap:** 4 × 3 m with a plank kerb and a 1.0 m peak (brief). The low, high and carted forms are R.
- **Cellar:** 2.5 × 3 m, 1.2 m deep (brief). The timber flat roof with earth mound, the board hatch, the plank lining, the steps and the stored barrels are R.
- **Garden:** four raised beds 1.2 × 8 m and a flax/hemp patch (brief). Crops (cabbage, peas on sticks, onions, greens), two young fruit trees (apple, plum) and the seasonal looks are R.
- **Props:** wood stack, chopping block, all-wooden manure fork, hand barrow (*nosítka*) and bucket. Their forms are R. Iron appears only on the bucket bail and on gate hinges and latches (brief).
- **Anchors:** all positions and yaws are R.

## Fiction (F)

These are preview staging only and are not shipped:

- the plot layout;
- the placement of the sibling farmhouse in the plot, and the grey placeholder barn (labelled on screen; batch 1 has no barn job);
- the 9-plot repeat layout;
- the positions of persons;
- tree seasonal colours as shown;
- the ground grid.

## Preview fixtures (sibling returns, not shipped)

These sibling returns were not merged when this job ran. I read them from their branches with a read-only `git fetch` and `git archive` into scratch, then copied them into the throwaway Godot project. They were never modified, and none of them is part of this return.

| Fixture | Branch @ commit (PR) | SHA-256 | Use |
|---|---|---|---|
| `art/returns/medieval-batch2/MED-PERSON-001/r001/models/person_med_a.glb` | `art/med-person-001-r001` @ `5beb904` (#229) | `656bfb05e5eade2aa90c0099605f36dd186b2b6f723dd98e3b4acefd10ce4072` | 1.70 m villager (tunic), clips `work` / `idle` / `walk` |
| `art/returns/medieval-batch2/MED-PERSON-001/r001/models/person_med_b.glb` | same | `afa9d0b9190995fd9cd3e719ea914a87998468239c018b4b49851caa0f7c5366` | 1.70 m villager (gown), alternates with a |
| `art/returns/medieval-batch1/MED-FARMHOUSE-001/r001/models/farmhouse_three_part.glb` | `art/med-farmhouse-001-r001` @ `b4675ac` (#228) | `7b3727a2b1cedfacfd9f21b0c5bf1dbd373c28042b4bb95f48eab27afc1bfbf8` | house in the plot views at (−13, 0, 16.6) |

No new person clips were authored. If either sibling changes before merge, re-run `source/build_all.sh` to refresh the previews; the kit GLBs do not depend on the fixtures.

## Third-party media

None. No external images, textures, models, scans or reference pixels were used, and `incorporated_resources` is empty. The atlas (`source/textures/mfs_atlas.png`, embedded in every GLB) is procedurally generated by `source/mfs_lib.py`.

## Original project work

All files in `source/`, all GLBs in `models/`, the atlas, and all previews (Godot 4.5.1 GPU captures of the exported GLBs) were written or generated for this job. Licence: “Unselected original project work; manager/owner decision”.
