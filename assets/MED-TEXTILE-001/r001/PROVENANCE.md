# MED-TEXTILE-001 r001 — provenance

**Job.** Medieval batch 2 (proposal, not a frozen pack). Brief: `art/briefs/medieval-batch2/MED-TEXTILE-001.md` with `art/briefs/medieval-batch2/README.md`. Research: `content/research/medieval/people-crafts.md` §3, §4.5 (research B). Chapter: a Bohemian village around 1320. Spinning is the chapter's most frequent idle activity; flax is retted at the brook (zone A), then broken, scutched and hackled, and delivered in bundles as dues.

**Label (brief).** "Spinning flax and wool around 1320 — whorls are found in villages until the 16th century; flax and hemp were also paid to the lord."

No historical approval is implied. Technical completion and historical acceptance are separate manager decisions.

## Evidence used (E / R / F kept apart)

### E — bounded observations (as quoted in the brief and research B; the books were not re-read here)

| Statement | Source, locator | Used for |
|---|---|---|
| Spindle whorls (144) are the commonest textile tool in the 13th–15th-century catalogue; after 1300 they gradually disappear from towns but are known from deserted villages until the middle of the 16th century | MED-B6 p. 165 (via review of Březinová 2007) | The whorl and drop spindle as the anchor object; label |
| Mid-13th-century specialisation into cloth-making and linen weaving "did not much affect the countryside, where domestic textile production persisted" | MED-B6 p. 165 | Spinning at the house door and by the oven, not in a workshop |
| Whorls are frequent at Bohemian manors; spinning is taken as a usual task of their female inhabitants | MED-B5 p. 681 | Women spinners (who exactly spins is F) |
| The oldest direct evidence of a flax/hemp levy from villagers is a 1227 charter | MED-B7 p. 99 | Flax as dues |
| 14th-century urbaria levy flax and hemp per hide; the oldest, Roudnice 1338, records hemp sown on 4 *strychy* at Vetlá | MED-B7 p. 101 | Flax as dues |
| Deliveries were counted in **obláč** bundles (synonym *žemně*) and **pověsmo** (probably ten *obláče*) | MED-B7 p. 102 | `fibre_bundles`: three `oblac_*` and one `povesmo` node, plus `tow` |
| Image: Eve spinning with a long distaff and a drop spindle with a whorl (Velislav Bible attribution, c. 1340, L) | MA12 (below) | Drop spindle with a low whorl and a long distaff |

The game sizes of *obláč* and *pověsmo* are R; their real size is not known.

### R — reconstruction / game fit (editable, `source/tx_params.py`)

- **Tool forms.** All of them are R. The brief says no Bohemian village flax tool was inspected. This covers:
  - the flax brake on legs with its hinged beater;
  - the upright scutching board with foot block and back struts, plus the wooden scutching knife;
  - the hackle (board with 24 iron teeth on a post);
  - the long distaff with dressed fibre;
  - the drop spindle;
  - the skeins and the niddy-noddy.
- **Spindle and distaff sizes.**
  - Spindle: 0.25 m long.
  - Whorl: fired clay, biconical, Ø 30 mm × 20 mm high, set low ("low whorl", as drawn in MA12).
  - Yarn cop states: `Empty`, `Half`, `Full`.
  - Thread: 0.30 m from the spindle top to the pinch.
  - Distaff: 1.0 m. These follow the brief's "c." values.
- **Flax states.** Flax is pulled into small sheaves:
  - `Drying`: astride a post-and-rail fence section;
  - `Retting`: six bundles weighted with split logs and stones in a shallow opaque brook-edge pool;
  - `Retted`: stooks.
- **Season and place.** The retting place at the brook edge (zone A) and the seasonal timing are R.
- **Helper.** `bench_plank` is an extra R helper for `spin_sit`.
- **Motion.** All of this is R:
  - spindle dropped from a right-hand pinch and twirled;
  - distaff butt tucked under the girdle at the left hip;
  - brake, scutch and hackle strokes;
  - postures, grips, timings and loop lengths (the loop lengths are set by the brief).
- **Spin rate.** The spindle turns at 2.5 turns/s. This is slowed for readability; a real drop spindle turns faster.

**The distaff tuck does not follow MA12.** MA12 shows Eve **seated** with the long distaff **standing on the floor** beside her. The distaff tucked into the girdle in `spin_stand` / `spin_walk` follows the brief text ("distaff tucked in the girdle"). In `spin_sit` the same tuck is kept so that the prop contract stays the same.

### F — fiction

- The spinners are MED-PERSON-001 body b: gown and veil.
- Who spins, and where: at the farmhouse door and walking through the village.
- The placement of spinners, the fence, the retting pool and the props in the previews.

## Reference images

| ID | File (repository) | Source | Licence | Revision | SHA-256 | Use |
|---|---|---|---|---|---|---|
| MA12 | `content/research/medieval/references/MA12-velislav-spade-digging-spinning.jpg` | Wikimedia Commons, "Život středověkého rolníka.2.jpg" | Public domain (author unknown) | 1241534440 | `45eb41cbb9807888dd7621e6b38c37aaaac594e2c9532e6b5ab010806fc4ef5e` | Viewed for the spindle and distaff type only |

Commons ties MA12 to the Velislav Bible only by category; the folio was not verified (research A credits). No pixels, outlines or textures were traced or copied from it. The return incorporates no external images.

## Fixtures and inputs (read-only; hashes also in `asset.json` → `fixture_hashes`)

| Input | Origin | SHA-256 | Use |
|---|---|---|---|
| MED-PERSON-001 r001 `models/person_med_b.glb` | `origin/art/med-person-001-r001` @ `5beb904`, **unmerged PR #229** | `afa9d0b9…5c7a5366` (full in `asset.json`) | The rig, mesh, skin, palette and base clips of `person_spin.glb` are byte-identical (`checks/fixture_parity.json`). A copy is in `source/fixture_MED-PERSON-001/` |
| MED-PERSON-001 r001 `source/person_med_b.blend`, `gen_person_r002.py`, `glb_eval.py`, `palette_b.png` | same | in `asset.json` | Generator input (pose solver, palette) |
| PERSON-001 r002 `model.glb` | `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/` | `f2be7a0f…2ed84706` | 1.70 m scale figure in the previews; retarget target for `spin_walk` |
| WATER-001 r001 `bank.glb`, `water.glb` | `art/returns/bronze-bohemia-opus-v2/WATER-001/r001/models/` | in `asset.json` | Brook still staging only |
| MED-FARMHOUSE-001 r001 `farmhouse_small.glb` | `origin/art/med-farmhouse-001-r001` @ `b4675ac`, **unmerged PR #228** | `7120d996…42ed3a7` | Village still staging only. Not shipped |
| SLAV-TEXTILE-001 r001 | `origin/art/slav-textile-001-r001` @ `c082b38`, **unmerged PR #210** | — | Pattern only: placement contract, check and preview structure. No files copied |

SPIN-001 is not merged, so its motion conventions were not available. The placement pattern follows SLAV-TEXTILE-001 r001 instead.

## Original work

Every mesh, texture, clip and script in this return was generated by this job's scripts in `source/`. The only exceptions are the byte-identical MED-PERSON-001 fixture inputs listed above. The project's own-work licence is unselected (manager/owner decision).

Author: Opus 5.5 3D modeller (AI agent) for the project owner; model Claude Opus 5.5 (self-reported). Tools: Blender 5.2.3 LTS, Python 3 with NumPy and Pillow, Godot 4.5.1 stable, ffmpeg.
