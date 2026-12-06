# SLAV-INTERIOR-001 r001 — provenance

**Brief:** `art/briefs/slavic-batch1/SLAV-INTERIOR-001.md` with the batch README and the shared contract
(`art/handoffs/bronze-bohemia-opus-v2/COMMON.md`, `RETURN.md`, `templates/kit-asset.json`). Research:
`content/research/slavic/settlement-subsistence.md` §3.2–§3.3 (source table §1), `content/research/epochs/README.md`.
All models, textures and scripts are original project work, made procedurally (no third-party media, no reference
pixels). Licence: unselected (manager/owner decision).

## Evidence classes

| Element | Class | Source / locator (as quoted in the brief and research note) |
|---|---|---|
| A raised bench at ground level for sleeping or storage (second ridge post outside the pit) | E for the missing post, **R** for the bench | SLAV-S1 p. 419; SLAV-S2 pp. 341–343. The bench body is SLAV-HOUSE-001's; this kit only dresses it |
| A “bench” around the north-east of a central burnt area (Skramníky house 9) | E (comparator) | SLAV-S2 p. 341 |
| Hearthside vessel sunk into the floor near the oven; sometimes only an empty hole | E | SLAV-S1 p. 421 → `interior_sunk_pot` `Pot_rim` and `Hole_only` |
| Vessel sunk right of the oven mouth (Štítary 520) | E | SLAV-S3 p. 373 → position east of the mouth, same point as SLAV-OVEN-001 `sunk_pot` |
| Pot form | E dimensions (via batch 2) / R depth, lid, collar | SLAV-POTTERY-001 r001 `pot_vase_l` profile: Libice house 17 pot 1, H 25.8–25.9, rim c. 13.7, base 9.6–10 cm (SLAV-B2 p. 172) |
| Small postholes with compacted walls for movable equipment; 2–3 parallel rows of 4–5 holes in the NE sector of Roztoky house 926 | E traces / **R** function (spinning, weaving) | SLAV-S1 pp. 422–423 → 2 × 4 sockets in the east half; spacing 0.30 × 0.25 m is R |
| Floors swept, probably not covered with mats or planks; phosphates in front of the oven; charcoal layer swept from the firebox | E | SLAV-S1 p. 424 → `interior_floor` painting (patch shapes and colours R) |
| Spindle whorl dropped on the littered floor | E dimensions (comparator) / R placement | Senica biconical whorl Ø 29 mm, H 22 mm, top/bottom Ø 16/19 mm, hole 8 mm (SLAV-B7 p. 394, quoted in the SLAV-TEXTILE-001 brief) |
| Straw bedding, kerb plank and pegs, east straw pad and board | R | — |
| Two stakes, the low leaning frame | R (deliberately not a loom: SLAV-TEXTILE-001 shows no loom until reviewed) | — |
| Wooden mortar and pestle (millet dehusking), herb bunches from the ridge pole, log seat | R | Silhouettes compared with SA04 (Kraków museum display: troughs, baskets, wooden mortar, pots) — comparator only; its open hearth is not the Bohemian pattern |
| Millet in the mortar | R (millet is the most numerous crop find at Roztoky, SLAV-S4 p. 59) | — |
| Who sleeps where; a child at `sleep_3`; one textile worker at a time | F | — |

Not included (historical boundary): tables, chairs, beds with legs, chests with metal fittings, plank floors, wall
hangings, icons, any metal. Containers, hides, sacks, bowls and the birch-bark box are SLAV-HOUSEWARE-001's (batch 2).
`physical_dimensions_m` = null (no measured interior fitting); `scale_basis = project_fit`;
`historical_status = provisional_reconstruction`. Label: “Inside a sunken house — bench and sunk pot after Roztoky;
furnishings are reconstruction”.

## Fixtures and inputs (read-only; none re-exported as output)

| Input | Origin | sha256 |
|---|---|---|
| SLAV-HOUSE-001 r001 `house_312x298_roofoff.glb` | `origin/art/slav-house-001-r001` @a669c49 | 21a225c3637a83fae0d2490a2357900ed72d2c2f42ee26d9c7c68f8e4726a8d7 |
| SLAV-HOUSE-001 r001 `house_312x298.glb` | same | 82dd9b4464756ce61ca479f56f0aeca0dbd8bf8e057504b8c1e97a50a398136a |
| SLAV-PERSON-001 r001 `model.glb` (Early Slavic appearance on the exact PERSON r002 rig) | `origin/art/slav-person-001-r001` @0ea85e5 (PR #198) | c525090a4be054f4bb0e039594d206d45faa631a1fcb0620a2530a616cbcf9ee |
| SLAV-OVEN-001 r001 `oven_stone_nw.glb` | shared-clone working copy; byte-identical to `origin/art/slav-oven-001-r001` @284228c | 708edac00599d3554f6daaa1547155775c546042134ff32a18d67d0f799b8d0a |
| SLAV-OVEN-001 r001 `oven_front.glb` | same | aa13c815b95736bad63926a0a06372a68b0b1e682920390c5e557eeda63f9e7d |
| SLAV-OVEN-001 r001 `oven_fire_states.glb` | same | 0b438ad10a7e06af3936e57dbc463379fa1dacf75ce51ee02de043951121d94c |
| SLAV-OVEN-001 r001 `drying_rack.glb` | same | 7e71b6448aa3be0959f37c174d6f17657d7e5575d405db3dc84463b4bfb34903 |
| SLAV-POTTERY-001 r001 `pot_vase_l.glb` | `origin/art/slav-pottery-001-r001` @c287c0e | 1f89bf1d33999c77cc85d9bfce20f5f0c05c75eb93a8e00f916904d63c3bbcf8 |
| SLAV-POTTERY-001 r001 `pot_vase_m.glb` | same | 47499d632b2d360ed7b5e4a911e7d2f819ee17cb872a7be260d39fa997046aa4 |
| PERSON r002 `model.glb` (rig reference; not rendered — SLAV-PERSON-001 uses the identical rig) | `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002` | f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706 |

SLAV-HOUSEWARE-001 does not exist yet: the demo uses grey placeholder boxes labelled “HOUSEWARE-001 placeholder”.
The posed seated and lying figures are preview-only static meshes made from a copy of SLAV-PERSON-001 r001 by
`source/pose_people.py`; they are not part of the return.

## Museum use (SB-142)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24, SB-097, that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated. Material listed above as taken from other studio branches is the project's own work from the same project, not a third-party resource.
