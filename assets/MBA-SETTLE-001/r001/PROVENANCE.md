# MBA-SETTLE-001 r001 — provenance

**Job.** MBA-SETTLE-001 r001, “Grouped-hamlet layout, conical pits, firing pit, outdoor hearth”. Middle Bronze Age batch 1 (Tumulus culture, scene around 1400 BCE). Brief: `art/briefs/middle-bronze-batch1/MBA-SETTLE-001.md` + `README.md`. This is a proposal, not a frozen pack.

**Contract.** `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`, kit spec 2.0 (`templates/kit-asset.json`).

**Status.** `provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null`. The licence for this original project work is **not yet selected** (a manager/owner decision). Technical completion and historical acceptance are separate manager decisions.

**Label (from the brief).** “Tumulus-culture hamlet — grouping after Čáslav-Na Skále; layout is a design”. It is stored in `asset.json` `label`, in `models/layout.json` `label`, and at the `label_anchor` of `hamlet_layout_reference.glb`.

## Evidence used (E), with locators

All E statements come through the batch research note `content/research/middle-bronze/README.md` §3.1, §3.3 and §3.4, which cites MBA-S1. MBA-S1 is Jiráň, L. (ed.) et al. 2008, *Archeologie pravěkých Čech 5. Doba bronzová*, Praha: ARÚ AV ČR, ch. 3, and is **cite only**. I did not re-read MBA-S1 for this job. The claims below are taken as the research note and the brief quote them.

| Claim | Source / locator | How it is used |
|---|---|---|
| Čáslav-Na Skále: the older houses stand up to 60 m apart. The younger houses (12 × 5 and 8 × 6 m) are concentrated in a group with NW–SE axes. | MBA-S1 p. 94 | Three house plots (12 × 5, 12 × 5, 8 × 6 m), yaw −42…−48° (NW–SE), with centres 18.6–22.6 m apart (within the brief's ~40 m). A 25 × 8 m `ruin_plot` (E-W, older type) lies 62 m west of the layout origin: 65 m from the group centre and 53 m from the nearest plot. |
| The site lies on a terrace above a stream. | MBA-S1 p. 81 | The layout frame slopes down to +Z (south). The `to_brook` path runs downslope. |
| Settlements lie within 300 m of a water source and prefer S and SE slopes. This is a general statement from West Bohemian data. | MBA-S1 p. 91 | Brook contract: the `to_brook` stub ends 62 m from the layout origin, which leaves ≤ 238 m for the host (`checks/path_check.json`). |
| Settlement features are scattered at greater distances. Settlement is sparse around Velim. | MBA-S1 pp. 89, 93 | A small hamlet with open space between the clusters. No dense village. |
| Most features are bowl-shaped pits of circular or oval plan. A conical pit at Radčice is read as storage. Grain was stored in pits “often of special conical shape”. | MBA-S1 pp. 94, 126 | `pit_conical_*` (conical profile) and `pit_bowl_refuse`. |
| Firing pits hold large sherds and whole vessels exposed to high heat, plus ordinary refuse. They occur at Poděbrady and Čáslav-Na Skále, among others. Pottery was fired in unfilled refuse pits. A failed batch was left in place, and the pit then continued as a refuse pit. The last two points are the authors' reading (R). | MBA-S1 pp. 96–97, 125–126 | `firingpit_*` states, and the swap `firingpit_failed` → `pit_bowl_refuse` in the same cut. |
| Kutná Hora: daub with a decorative painted coat, read as a cauldron-shaped hearth with a lobed ledge, very probably in the open air (citing Beneš 1981). Písek-north has two outdoor hearths. | MBA-S1 pp. 94, 108 | One `hearth_outdoor_cauldron`, used once in the demo. |
| Meclov-Březí (a West Bohemian comparator): a daub-domed oven with a heap of charred barley. | MBA-S1 pp. 94, 96 | `oven_dome_small`, with a charred-barley heap at the mouth. It is flagged as a comparator. |
| Wells and cisterns are not proven in Bohemia. | MBA-S1 p. 93 | No well. |

No reference image in `content/research/middle-bronze/references/` (MB01–MB16) shows a settlement feature. None was copied or measured.

## Reconstruction choices (R)

- **Conical pit.** Mouth Ø 1.2 m, base Ø ~0.5 m, depth 1.2 m (brief values). The measured section is in `checks/section_profile.json`. The lid is a round wicker/plank lid of R 0.70 m. The sealed state has a clay smear over the lid. The emptied state has soot-darkened walls, and its lid leans on a stake. The refuse fill sits ~0.4 m below the rim. The spoil crescent lies on the north side.
- **Firing pit.** A reused pit, Ø 1.8 × 0.6 m.
  - Loaded: 7 + 2 green pots stacked mouth-down on brushwood.
  - Burning: a smoke-cap mound of turf, earth and sherds over the fuel, with a vent to the east. A small emissive ember material (`MBASETTLE_ember`) is used; there is no flame card.
  - Fired: an ash bed, one pot on a lifting pole, three in the pit and four on the rim.
  - Failed: cracked, blackened vessels and sherds.
- **Hearth.**
  - Raised daub rim, 0.22 m high, with 5 lobes rising 0.13 m higher.
  - Basin on the ground surface.
  - Faded red/white painted band on the outer face, in R colours.
  - Small fire bed and one cauldron-type pot on the lobes.
- **Oven.** R 0.62 m, 0.68 m high, wall 0.08 m, mouth 0.30 m high. The mouth faces the yard.
- **Layout.**
  - All distances, path routes and widths (0.9–1.6 m) are R.
  - Plot positions and the pen outlines (6 × 5 and 5 × 4 m) are R/F.
  - The pens are outline markers only, because the hamlet has no fences.
- **Dressing.** Trodden patches at the work spots and doors, two daub heaps, a sherd scatter around the firing spot (1.35–3.0 m), and a woodpile.
- **Colours and atlas.** Procedural 1024² atlas (`source/gen_atlas.py`). Loess and topsoil tones are generic R choices.

## Fiction (F)

Who lives where, which plot is which household, and the exact demo pit placements per cluster.

## Original and third-party inputs

- **All geometry and the atlas are original procedural work** by `source/gen_kit.py` and `source/gen_atlas.py`. No third-party meshes, textures or scans are included.
- **Fixtures, read-only, used only in previews and checks** (not in the GLBs):
  - PERSON-001 r002 `model.glb` (persons and contact).
  - HOUSE-001 r001 `model.glb` (house stand-ins, stretched to each plot).
  - LAND-002 r001 `ruin_postframe_low.glb`, read from the unmerged branch `origin/art/land-002-r001` (ruin stand-in, scaled to 25 × 8 m).
  - EBA-SETTLE-001 r001 `previews/godot_topmap_core.png`, read from the unmerged branch `origin/art/eba-settle-001-r001`. It is used as the left half of `previews/godot_compare_eba_mba_topmap.png`, unmodified except for placement.
- **Method reused.** The EBA-PIT-001 r001 pipeline (unmerged branch `origin/art/eba-pit-001-r001`): check scripts and the Godot capture approach, adapted and re-written for this kit.
- **Sibling returns not available.** MBA-HOUSE-001 and MBA-ADORN-001 were not on origin at build time (`git ls-remote` showed no `art/mba-*` branches), so I used stand-ins. `../work4` does not exist in this checkout. The economy-batch4 README was read with `git show origin/docs/economy-batch4-briefs:art/briefs/economy-batch4/README.md`.
- **Hashes.** SHA-256 of every input, the branch commits and the tool versions are in `checks/input_hashes.json`. The fixture hashes are also in `asset.json` `fixture_hashes`.

## Historical boundary kept

- There are no wells, no fences around the hamlet, no sunken huts as dwellings, and no pottery dome kiln. Firing is open firing in a shallow pit.
- The painted hearth appears once and is modest.
- There are no human remains. Pit fills show only sherds, animal-bone fragments, daub and ash.
