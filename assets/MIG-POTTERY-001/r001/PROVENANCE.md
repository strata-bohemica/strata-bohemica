# MIG-POTTERY-001 r001: provenance

**Source IDs.** The source IDs are defined in `content/research/migration-period/README.md`; §3.10 covers pottery. The brief is `art/briefs/migration-period-batch1/MIG-POTTERY-001.md`.

**Evidence classes.**

- **E** means evidence from the cited source.
- **R** means a reconstruction made inside the E ranges.
- **F** means a choice made for the game or project fit.

**No vessel dimensions were read at stage E.** Every size, wall thickness, motif layout and colour in this kit is therefore **R**, and `physical_dimensions_m` is `null` in asset.json.

## Technology

| Claim | Class | Source | Where it is used |
|---|---|---|---|
| Thuringian/Lombard pottery was made both on the wheel and by hand, and hand-built ware clearly dominates | E | MIG-S1 pp. 180–181 | 9 of the 10 vessel forms are hand-built: irregular silhouettes, rim Ø spread 3.1–6 %, rim wobble 4–5.7 mm. Only `bowl_thuringian_wheel` is wheel-made (clean, rotationally symmetric) |
| Jenštejn had probably a pottery kiln | E, comparator | MIG-S1 p. 158 | Not used at the farmstead. The wheel bowl is treated as obtained, and no wheel or kiln is shown. The yard hearth in the previews is KILN-001's open-hearth parts only |
| Klučov graves held hand-made and wheel-made vessels | E, local | MIG-S1 p. 159 | Hand-made and wheel-made wares are both in the kit, and the sherd clusters include a wheel-made grey cluster |
| Firing method of the hand-built ware | R | not described in the pages read | Not modelled here. The firing setup belongs to FIRING-001 / ROM-POTTERY-001 (unmerged) |

## Shapes and decoration

All sizes in this table are R design targets. The measured values are in CHECKS.md.

| Model | Basis | Class | Source |
|---|---|---|---|
| bowl_conical_inturned | Conical bowl with an inturned rim of very coarse clay; lumpy brown surface (0.20 × 0.10 m) | E form and fabric; R size, colour | MIG-S1 pp. 158, 180–181 |
| pot_barrel | Barrel-shaped pot with an inturned rim, coarse grey-brown, soot on the lower third (h 0.20 m) | E form; R size; soot is palette | MIG-S1 pp. 158, 180–181 |
| pot_suebian | "Suebian" pot: wide body, short neck, smoothed upper part, rough lower part (h 0.18 m) | E type name; R silhouette (no drawing was read) | MIG-S1 p. 181 |
| pot_sprofile | S-profile cooking pot with an angular belly, soot (h 0.24 m) | E (Březno comparator: pots sometimes with an angular belly); R size | MIG-S1 pp. 158, 180 |
| bowl_biconical_stamped | Hand-built biconical bowl, dark grey-brown, smoothed. Decoration: 3 grooves above the carination; below it, a row of 28 grid stamps over a row of 46 wedge impressions (Keilstich) | E decoration techniques; R layout and motifs | MIG-S1 pp. 158, 180–181; MI03–MI04 (silhouette only) |
| bowl_biconical_ribbed | Same shape, with 14 oblique ribs on the belly (geometry) | E (obliquely ribbed vessels); R count and placement | MIG-S1 p. 180 |
| beaker | Small plain beaker (h 0.10 m) | E type; R form | MIG-S1 p. 180 |
| bowl_thuringian_wheel | Wheel-made biconical bowl with a short conical neck and a rolled rim; even mid-grey, roughness 0.45. A burnished diagonal lattice on the lower body uses a darker, glossier strip (roughness 0.32). Size 0.16 × 0.12 m | E form, rolled rim and burnished decoration; R lattice and colour | MIG-S1 pp. 158, 181; MI03–MI04 (silhouette only) |
| jar_storage + lid | 0.40 m coarse storage jar with a wooden lid | R (storage vessel not described) | the brief |
| jar_water | Handleless carrying pot, h 0.28 m. `carry_grip` 0.23 m = POT-001 value | R form; F anchor | the brief |
| vessel_broken_coarse / _stamped / _wheel | 9-piece sherd clusters: coarse brown, stamped dark, wheel-made grey (with lattice sherds) | R composition | MIG-S1 p. 158 (a few wheel-made sherds at Březno) |
| whorl_clay | Biconical clay spindle whorl, Ø 36 mm, h 22 mm, hole 8 mm | E object; R size | MIG-S1 pp. 159, 180 |

**Outside the historical boundary (none of these appear):**

- a potter's wheel or kiln at the farmstead
- Roman sigillata or provincial ware
- glass vessels
- La Tène graphite ware
- Slavic Prague-type pots

The dark ware is grey-brown (atlas base about sRGB 0.235/0.205/0.175 at roughness 0.6), not glossy black like the ROM terrines. The comparison is in `previews/godot_wares_wheel_vs_rom_black_*.png` and `previews/godot_rom_comparison_*.png`.

## Original and third-party inputs

**Original work.** All geometry, the atlas and all scripts are original work for this job:

- The atlas `source/textures/migpot_atlas.png` is generated procedurally with numpy by `source/gen_set.py`.
- No third-party meshes, textures, fonts or photographs were used.
- Preview captions use Godot's built-in default font.

**Code derivation.** The pipeline is adapted from the project's own unmerged ROM-POTTERY-001 r001 return (origin branch `art/rom-pottery-001-r001`), read only:

- `gen_set.py`: helpers, lathe, irregularity and export
- `inspect_glb.py`
- `verify_reimport.py`
- `godot/check.gd`, `godot/run_godot.sh`, `godot/collect_check.py` and `godot/shot.gd`

That code itself derives from the accepted POTTERY-003 r001. `source/reopen_check.py` follows the POTTERY-003 r001 pattern.

## Fixtures (read-only; copied into a throwaway Godot project only)

| Path | SHA-256 | Use |
|---|---|---|
| art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb | f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706 | PERSON stand-in (appearance pending MIG-PERSON-001), 1.70 m scale, head-carry contact |
| art/returns/bronze-bohemia-v1/POT-001/r001/model.glb | 9ea20160b718577e8091c6e91134b32bbd9c6e2379285f50371b756fe35120a0 | line-up scale reference; carry_grip reference |
| art/returns/bronze-bohemia-v3/KILN-001/r001/models/hearth_base.glb | 2e12bf68e61480642433a85b1d4c949f23b7207032adbb00fcef2cbcef631de2 | yard hearth stand-in (`pot_rest`, `fire_center`) |
| art/returns/bronze-bohemia-v3/KILN-001/r001/models/hearth_open_top.glb | c13b6fe99d3921707dc4856dbad489f5118e84c7ace8690d7911324455467420 | yard hearth stand-in |
| art/returns/bronze-bohemia-v3/KILN-001/r001/models/fire_lit.glb | b84b389c7d9892fceeb69e89aeb3f1da228a062d42df79fb46e65a36053058bc | fire at `fire_center` |
| art/returns/bronze-bohemia-v3/KILN-001/r001/models/firewood_stack.glb | 125cc0121e0cf5214de30af9ee2fb79da3260258db553605e1a4aec3b58c09f5 | yard dressing |

**Comparator.** The comparator is ROM-POTTERY-001 r001, which is **not merged**. Its GLBs were taken from origin branch `art/rom-pottery-001-r001` with `git archive`. They are used only in the labelled comparison line-up and the ware close-ups. Their SHA-256 hashes are in asset.json `comparator_hashes`.

**MIG-HOUSE-001 r001 (unmerged fixture).** `hut_m_roofoff.glb` (SHA-256 `aac803a34b2a8ab8de285cc533e117f0b37625bb29c6d2218805a2c764c2b637`) was read with `git show` from origin branch `art/mig-house-001-r001` @ `c0ff96ef`, which was pushed during this run. Its `store_spot_1..3` anchors carry the store group in the village previews. The ground plane has a hole over its `Pit` mesh, so the sunken floor is visible. Re-check once MIG-HOUSE-001 is merged.

**MIG-PERSON-001.** No `art/mig-person-001-r001` branch was on origin when checked, so the PERSON r002 stand-in is used.
