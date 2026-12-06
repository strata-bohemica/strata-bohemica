# SLAV-POTTERY-002 r001 — provenance

**Job.** Hand-building, finger-smoothing and open firing in a hollow + motions (Early Slavic batch 2, Prague-type hamlet, scene label "around AD 600"). Brief `art/briefs/slavic-batch2/SLAV-POTTERY-002.md` with the batch README (repo commit f60593a). Contract: `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`.

**Label (brief).** "Hand-made pots fired at low temperature — the firing place is a reconstruction."

## Evidence used (E) — exact locators as given in the brief and research note

Sources are cited from `content/research/slavic/people-crafts.md` (research B, §4.3, §5, §6 function 1). They were not re-read for this job; the locators are the research note's.

| What the kit shows | Label | Source and locator |
|---|---|---|
| Pots are hand-made, no potter's wheel | E | Libice: hand-made (SLAV-B2 p. 181); Roztoky: "no use of the potter's wheel could be shown" (SLAV-B3 p. 162) |
| Local clay | E | 6th–7th-century clay body at Roztoky matches the sherds (SLAV-B8 abstract) |
| Coarse sandy fabric with small stones and mica (atlas grit and glints) | E | SLAV-B2 pp. 165, 172 |
| Fingertip smoothing stripes (atlas finger stripes, `pot_smooth` strokes) | E (Slovak comparator) | Senica: stripes made with fingertips with blurred papillary lines (SLAV-B7 pp. 392–393) |
| Chaff/millet underlay on the board | E (comparators) | Chaff impressions concentrated on bases, perhaps from an underlay; surfaces wetted and smoothed (SLAV-B6 p. 428, Moravian); millet underlays on bases (SLAV-B13 abstract, Ukrainian) |
| Wetting the fingers in water while smoothing | E (comparator) for "surfaces wetted"; gesture R | SLAV-B6 p. 428 |
| Fired ware grey-brown with dark clouds; poorly fired | E | 550–850 °C (SLAV-B8 abstract); "relatively poorly fired, crumbly, mostly black in the break" (SLAV-B6 p. 428) |
| A fingerprint inside a base | E (not modelled as geometry) | Kolín (SLAV-B1 p. 162) |
| Vessel sizes of the placeholder pots | E (measured) | Libice house 17 pot 2: H 19.6–20.1, rim c. 15.3, base 10–10.5 cm; pot 3: H 14.9–15.3, rim 13.7–14.8, base 8.1–8.3 cm; feature 128: H 11.1–11.4, rim c. 13, base 8.2–8.5 cm (SLAV-B2 pp. 165, 172); Senica cup H 7.9, rim 8.5 cm (SLAV-B7 p. 393). Model values: vase M H 0.198 / rim d 0.153 / base d 0.102 m; wide S 0.151 / 0.142 / 0.082; squat S 0.112 / 0.130 / 0.084; cup 0.079 / 0.085 (+ ±3 % hand-made irregularity). |
| **Not found:** a Prague-type pottery kiln or firing structure | — | research note §4.3: none in the inspected sources |

`physical_dimensions_m` is null for this composite kit; the measured pot values are recorded here only.

## Reconstruction (R)

- **Open/pit firing in a shallow hollow is R.** The sources give only the 550–850 °C range and the absence of a found kiln; low temperatures are consistent with open firing but do not prove it.
- Coil-building method, the board and husk mat, the coil sizes (17 mm), the building stages, drying under a branch lean-to (time and shelter), the hollow's size (floor d 1.12 m, spoil bank to d 1.64 m, depth shown by a 7.5 cm bank), sherd bed, fuel (split wood), batch size (six pots), the pot set mouth-up on the bed, smoke and flame look, the woodpile, the cracked pot, the two-stick lift, and every posture, grip and timing.
- The water bowl with inturned rim and all firing / drying pots are this kit's placeholders for SLAV-POTTERY-001 (`bowl_inturned`, `pot_vase_m`, `pot_wide_s`, `pot_squat_s`, `cup_small`).
- Placement at the hamlet edge 8–10 m from the nearest house is the brief's R safety distance (layout of the previews only).

## Fiction (F)

The potter, the fire tender, the schedule and the household. The demo village layout.

## Reference images

Viewed for silhouette and surface only (comparators, never measurements; no pixels copied): SB01 (Radim urn, caption L), SB02 (squat pot, Praha-Dejvice), SB03 (pot with firing clouds, Praha-Bohnice), SB05 (tall pot, Kraków comparator) from `content/research/slavic/references/` (CC BY-SA 4.0, see `CREDITS-B.md`). Museum stands and labels were not modelled.

## Original work and third-party inputs

- All models, the atlas and the animations are original procedural project work made for this job (licence unselected; owner decision).
- No third-party media are incorporated. The atlas is generated from noise in `source/gen_atlas.py`.
- The mesh helper code in `gen_props.py`, `glbio.py`, the parity part of `inspect_glb.py` and the structure of the Godot scripts are adapted from this project's NEO-POTTERY-002 r001 return (unmerged branch `art/neo-pottery-002-r001`, read with `gh api`, read-only).

## Fixtures (read-only; hashes SHA-256)

| Fixture | Use | SHA-256 |
|---|---|---|
| SLAV-PERSON-001 r001 `models/person_slav_a.glb` (`origin/art/slav-person-001-r001` @ 0ea85e5, read with `git archive` into the scratch folder) | Body a for both people (byte-identical mesh, skin, bind pose, palette, attachment nodes); 1.70 m standing reference in previews | c525090a4be054f4bb0e039594d206d45faa631a1fcb0620a2530a616cbcf9ee |
| SLAV-PERSON-001 r001 `source/person_slav_a.blend` | Copy opened by `gen_motion.py` | c2f746ba6749ed8b39ff96db19e426bf184caa0e3e512ff77ec16b702e1a1ab5 |
| SLAV-PERSON-001 r001 `source/gen_person_r002.py` (= PERSON r002 `source/gen_person.py`) | Unchanged pose solver | 61b95fd808f6ed48f1beab43299ac00b6d71985a3bb9bf1496cabef5a1d32928 |
| SLAV-PERSON-001 r001 `source/gen_slav_person.py` | Exporter options (reference copy) | d7ebc3ba8ae8e88d8c2195d0ac42419f19db90df89693656652dffd1e97e5b66 |
| SLAV-PERSON-001 r001 `source/palette_a.png` | Palette referenced by the `.blend` | 3cc93390e968c6d1bbe85e77bd2509e3c8762f0444b4bfd3109300155e9684ce |
| HOUSE-001 `art/handoffs/bronze-bohemia-opus-v2/fixtures/HOUSE-001/model.glb` | **Scale stand-in only** in previews (not shipped). It is not an Early Slavic house; the batch-1 sunken house was not merged. | 14be154b4c679230e9f8c997b8a249d04aad6646846425f4a08a44e795ccc88a |

PERSON r002 (`art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb`, SHA-256 f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706) was not needed: SLAV-PERSON-001 r001 was available and is built on the identical r002 rig.

The economy-batch4 README path named in the assignment (`work4/…/economy-batch4/README.md`) was not present in this workspace; the motion rules restated in `art/briefs/slavic-batch2/README.md` were followed instead.

## Historical status

`provisional_reconstruction`, `scale_basis = project_fit`. Technical completion and historical acceptance are separate manager decisions. This kit supersedes FIRING-001 in this chapter only once merged.

## Museum use (SB-142)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24, SB-097, that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated. Material listed above as taken from other studio branches is the project's own work from the same project, not a third-party resource.
