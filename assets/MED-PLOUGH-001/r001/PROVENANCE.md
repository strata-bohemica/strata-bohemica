# MED-PLOUGH-001 r001 — provenance

**Brief.** `art/briefs/medieval-batch1/MED-PLOUGH-001.md` with `README.md` (high medieval batch 1, planned green village around 1320; a proposal, not a frozen pack).
- Research: `content/research/medieval/settlement-subsistence.md` §3.7, plus the evidence table near line 259 and open question §9 q. 4.
- Contract: `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md` (kit spec 2.0).
- Character-motion rules: `art/briefs/economy-batch4/README.md`.

**Status.** `provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null`. The brief states that every form is **R**. No historical approval is implied.

## Evidence (E), reconstruction (R), fiction (F), lead (L)

| Element | Label | Source / locator | How it is used here |
|---|---|---|---|
| A 1606 probate inventory at Březová Lhota lists "a wagon without a body, a plough (*pluh*) and two harrows (*brány*)" and four mares with a foal | E, **later comparator** (Beroun region, 286 years after the scene) | MED-S3 rp. 3 (Šulista – Preusz 2022, author version, repository pages) | A plough and a harrow belong to a farmstead. Nothing about their form is taken from it. |
| Medium farmsteads with one team (*potah*), large ones with one or two | E (model after Smetánka 1988; Klír – Beránek 2012) | MED-S3 rp. 12 | One team per job; there is no four-pair team. |
| The hide (*lán*) appears in 1228 as land that one horse team can plough | L | MED-L2 (cs.wikipedia "Lán (jednotka)" rev. 25561126) | Context for offering a horse team besides the ox team. |
| A drawing attributed on Commons to the Velislav Bible: wheeled plough with forecarriage, ploughman, two pairs of horses, a driver with a whip | R comparator (attribution unverified; public domain) | MA11 (`content/research/medieval/references/MA11-velislav-wheeled-plough-horses.jpg`, CREDITS-A) | General layout only: two handles, forecarriage with two wheels, driver at the leaders' heads. Only **two** horses are modelled (the brief's "no four-pair teams by default"). No pixels copied. |
| Rochester Bestiary (England, 1225–1250): a plough drawn by a yoked pair of oxen, ploughman with a goad | R comparator (English; public domain) | MA14 (`references/MA14-rochester-bestiary-oxen-ploughing.jpg`) | A yoked pair of oxen and a goad for the driver. No pixels copied. |
| Wheeled plough: beam 2.61 m, coulter through the beam with its tip 0.11 m ahead of the share tip, asymmetric iron share on a wooden sole, board mouldboard on the **right**, two handles of 1.18 m path length, wooden plough staff (*otka*) hanging on the right handle, forecarriage with two 6-spoke wheels Ø 0.55 m and an axle pillow | R | Brief "Design (R)"; no find or source read | All wooden and iron parts. Iron is used only for the share, coulter, axle and linch pins, rings and fittings; the staff, including its spade end, is wood. |
| Harrow: wooden frame 1.2 × 1.4 m with 20 wooden tines (no iron tines) and a withy bridle to an iron ring, drawn by traces | R | Brief | — |
| Ox withers yoke: beam 1.72 m with two bent-wood bows, a neutral form that is **not** the La Tène horn yoke, and a draught ring with a chain to the forecarriage hitch | R | Brief | Fitted to the stand-in cattle necks; clearances are in `checks/`. In the headland turns the chain bends round the inner ox (a solved bend point, not a chain simulation). |
| Horse harness: padded collar with hames, traces to a whippletree and a doubletree at the forecarriage, simple bridle, a coupling rein between the horses and a short slack lead rein on the near horse (no driving reins: the driver walks at the head) | R | Brief | Fitted to the `horse_lt_tall` stand-in; the collar is a little chunky (see CHECKS). |
| Speed 1.0079 m/s; a 2 s loop for one gait cycle per second; headland turn of 18 s (ox) or 16 s (horse) with the plough lifted; furrow offset 2.95 m | R | Brief ("≈ 1.0 m per second") | Design values. |
| Who works: a ploughman at the handles and a driver with a goad at the near leader's head; ploughman and driver are generic villagers | F | MA11 and MA14 for the roles only | Fictional placement. |

**Not modelled** (historical boundary): no iron-framed plough, no turnwrest or reversible plough, no seed drill, no horseshoes as décor (the hooves are bare stand-in hooves) and no four-pair team.

**Label.** "Ploughing with a team — plough and harness are reconstruction; ploughs and harrows are listed in later village inventories". This text is in `asset.json` and is shown at `label_anchor` in the village previews.

## Stand-ins (labelled)

- **Oxen.** ANIMAL-001 r001 cattle (Bronze Age kit), **appearance pending LT-CATTLE-001**.
  - LT-CATTLE-001 r001 exists only as an unmerged return branch.
  - The generator `gen_animals.py` is executed unchanged as a library.
- **Horses.** LT-HORSE-001 r001 `horse_lt_tall`, **appearance pending MED-HORSE-001** (MED-HORSE-001 was not returned when this job started).
  - The generator `gen_horse_lt.py` is executed unchanged as a library.
- **People.** MED-PERSON-001 r001 `person_med_a` (the brief allows PERSON r002 *or* MED-PERSON-001).
  - It was read from the unmerged branch `origin/art/med-person-001-r001`.
  - `person_med_a.blend` and its pose solver `gen_person_r002.py` are byte-identical copies.
  - The mesh, skin, bind pose, palette, materials, empties and the five actions are unchanged in `person_plough.glb`. Parity evidence is in `checks/`.
- **Field.** MED-FIELD-001 `fallow_ploughed` and `rye_sown` were not available. The previews use flat helper planes labelled as stand-ins.

## Inputs and third-party material

**Original work.** All plough, harrow, yoke and harness models, the procedural atlas `source/textures/med_plough_atlas.png`, all team and person animations, and all scripts were made for this job. Own-work licence: **unselected** (manager/owner decision).

**Incorporated project material** (private, no public sublicence). Copies are in `source/fixtures/`:

| Input | Origin | SHA-256 |
|---|---|---|
| `ANIMAL-001/gen_animals.py` | `art/returns/bronze-bohemia-v3/ANIMAL-001/r001/source/` (via LT-PLOUGH-001 fixture copy) | `b5f6b5f236cdb6c40b25b3475be0645cffa6a743896c69121abfe910a82f6d84` |
| `LT-HORSE-001/gen_horse_lt.py` | `origin/art/lt-horse-001-r001`, `art/returns/latene-batch1/LT-HORSE-001/r001/source/` | `03781338c45b75aa408bc31c6d0c1c08b6a0f3e202bd7629567f676ac9237837` |
| `MED-PERSON-001/person_med_a.blend` | `origin/art/med-person-001-r001`, `art/returns/medieval-batch2/MED-PERSON-001/r001/source/` | `fab6ad689de11cb53b35c70e20370d99cb3b3da74525143ae3291399719dc916` |
| `MED-PERSON-001/gen_person_r002.py` | the same return (the PERSON r002 pose solver as shipped with MED-PERSON-001) | `61b95fd808f6ed48f1beab43299ac00b6d71985a3bb9bf1496cabef5a1d32928` |
| `MED-PERSON-001/palette_a.png` | the same return; `person_med_a.blend` references it externally (`//palette_a.png`, not packed) | `3c4e8015e9c8d3063dc8380c065702f4a6976b58d55f738c0e38aa72b59a71ee` |

**Read-only references** (never re-exported):

| Reference | Used for | SHA-256 |
|---|---|---|
| MED-PERSON-001 `person_med_a.glb` | Parity target | `656bfb05e5eade2aa90c0099605f36dd186b2b6f723dd98e3b4acefd10ce4072` |
| PERSON-001 r002 `model.glb` | 1.70 m size reference | `f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706` |
| ANIMAL-001 `cattle.glb` | Size check | `f4e8ea48ec44c823f0cc7130f4cbea6737814505df61ba0adb3b72feca63f67c` |
| LT-HORSE-001 `horse_lt_tall.glb` | Comparison | `27e77004322ce174e9535e43e3ff1b39891c73f23b2e1496825aa71e27a52687` |

The full input hash list is in `checks/input_hashes.json`.

## Sources

- MED-S3: Šulista, V. – Preusz, M. 2022, *Archaeologia historica* 47(1), 247–262. CC BY-NC-ND 4.0, cite only.
- MED-L2: Wikipedia leads (revisions listed in the research table).
- MA11 and MA14: Wikimedia Commons, public domain (`content/research/medieval/references/CREDITS-A.md`).

Full references are in `content/research/medieval/settlement-subsistence.md`.
