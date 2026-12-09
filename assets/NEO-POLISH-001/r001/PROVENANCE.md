# NEO-POLISH-001 r001 — provenance

Brief: `art/briefs/neolithic-batch2/NEO-POLISH-001.md` (priority 10) with the shared rules in `art/briefs/neolithic-batch2/README.md`, `art/briefs/economy-batch4/README.md` (read from `origin/docs/economy-batch4-briefs`) and the contract `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` / `RETURN.md`. Research: `content/research/neolithic/people-crafts.md` §4.3 (source table §3). All source IDs below are defined there.

## E / R / F split

### E — bounded source observations (as quoted in the brief and research B)

| Statement used | Source ID and locator | Where it shows |
|---|---|---|
| LBK tool blanks were shaped by chipping at the Jizera Mountains quarries and finished by **grinding in common settlements**, shown by **sandstone grinders of various forms**; finishing is known from the earliest LBK (after Burgert 2022) | JIZ24 p. 62 | the whole kit: blanks → grinder slab / rubber → finished blade |
| **Hoards of semi-finished and/or finished tools** are known (after Vencl 1975) | JIZ24 p. 62 | `blank_hoard.glb` (stored blanks) |
| Cutting with a sandstone saw is recorded in Saxony and is sporadic in Bohemia | JIZ24 p. 62 | **not** modelled (boundary); no sawn groove on any blank |
| Metabasite is greenish-grey to dark greenish-black, fine-grained; weathered pieces carry a light-grey / whitish crust | JIZ24 pp. 48–49 (brief: p. 48) | atlas cells `met_fresh`, `met_ground`, `met_polish`, pale `met_crust` patches on the blanks |
| On-site processing of metabasite at Mažice (technological flakes), 170 km from the sources | VON18 p. 175 | context only (settlement-side finishing) |
| Shoe-last (*kopytovité*) wedges/adzes in South Bohemian LBK | VON18 p. 175 (via the NEO-ADZE-001 brief) | blade proportion (high back, D-section) |
| Narrow shoe-last adzes with a cutting edge of ~20 mm (Saxon comparator) | TEG12 pp. 1–2, 6 (via the NEO-ADZE-001 brief) | finished edge width 20 mm |
| Grooved sandstone abraders were used in making stone adzes, bone tools and ornaments (NW-European comparator) | HAM16 pp. 243, 255 | the two narrow grooves on the slab (comparator, not a Bohemian find) |
| Museum images (looked at only): LBK flat adzes with fine-sandstone "sanders" from Vochov; shoe-last "stone wedges"; Prague polished tools | NB07, NB08, NB09 (CC BY-SA 4.0, Zde; `content/research/neolithic/references/`, `CREDITS-B.md`) | general proportions and colours, not traced |

### R — reconstruction (game-fit, editable)

- Blank shapes: roughout facets, crust patch layout, sizes (chipped 0.215 × 0.031 × 0.044 m, part-ground 0.209 × 0.028 × 0.041 m, finished 0.203 × 0.025 × 0.038 m). The finished size matches the NEO-ADZE-001 r001 `adze_blade_shoelast` export bounds (PR #118, not merged; read from commit 6a0ea30 for dimensions only) and the NEO-ADZE-001.md proportions (~20 mm edge); the mesh is new. Exaggeration ×1.0.
- Grinder slab size (≈0.37 × 0.08 × 0.49 m), polished hollow (12 mm deep, 1.6 m lengthwise arc), two grooves, slab colours (buff to grey-red); rubber size (0.107 × 0.037 × 0.057 m).
- Water use: the small coarse bowl and the grey-green slurry patch.
- Postures and timing: kneeling at the slab with both hands across the blade (WORK-001 / NEO-QUERN-001 kneeling legs), 24° edge tilt, seated with legs forward for hand-held rubbing; stroke lengths (±45 mm, ±22 mm, ±22 mm), tempo (1.6 / 1.2 / 1.4 s loops) and therefore grinding time.
- Hoard container (opened bark wrap in a small pit with a spoil ring), five blanks.

### F — fictional

- The demo composition: one polisher under the eaves of the house, a second person rubbing nearby, the states row and the hoard pit; the people themselves.

## Original and third-party inputs

- All models, the atlas `source/textures/neopol_atlas.png` (procedural, seeded) and all animations are original project work made by the generators in `source/`. No third-party media is incorporated. Reference photos were looked at only; nothing is traced, projected or sampled.
- Base body: NEO-PERSON-001 r001 `person_neo_a.glb` (project material, origin branch `art/neo-person-001-r001` @ `fb789d6`, PR #100). Copied unmodified into `source/fixture_NEO-PERSON-001/`; the returned character keeps its mesh, skin, inverse bind matrices, bind pose, materials and palette byte-identical (`checks/glb_inspect.json` → `vs_base_body.ALL_IDENTICAL = true`). Its skeleton is the PERSON r002 skeleton, so the clips retarget to r002 by bone name.
- Preview-only fixtures (not returned as output): HOUSE-001 (`art/handoffs/bronze-bohemia-opus-v2/fixtures/HOUSE-001/model.glb`, Bronze Age, scale and eaves only, standing in for NEO-HOUSE-001 which is not merged); the standing 1.70 m figure is NEO-PERSON-001 `person_neo_a.glb`.
- Licence of the original work: unselected (manager/owner decision). No public licence is granted.

## Fixture hashes (SHA-256)

Recorded in full in `checks/input_hashes.json`:

| File | SHA-256 |
|---|---|
| NEO-PERSON-001 r001 `models/person_neo_a.glb` (copy = branch blob) | `211f4c20c280268a47802ea84b151d1dae29e6037665482d5fcbf8bb12299bfc` |
| HOUSE-001 `model.glb` | see `checks/input_hashes.json` → `repo_inputs` |
| PERSON r002 `model.glb` (rig reference) | see `checks/input_hashes.json` → `repo_inputs` |
| NEO-ADZE-001 r001 `adze_blade_shoelast.glb` @ 6a0ea30 (dimensions only) | `bce7debc44e6bdfdab2243cb00b213955e3dded5ce74c7b8fbf687b7c7065a4a` |

## Historical boundary kept

No metal of any kind; no drilling or shaft-hole tools; no sawing rig and no sawn groove; flat-face grinding on a sandstone slab and hand-held rubbing only. Blank and grinder sizes, posture, water use and grinding time are R. Technical completion here is not historical approval.

## Museum use

The project's CC BY 4.0 asset licence applies to these original models,
textures, and animations. The r001 note above predates that decision.
The museum uses the seated hand-rubbing clip with the authored blade
and rubber. It presents the earlier rig and props as a reconstruction
of a possible Eneolithic gesture and work setup.
