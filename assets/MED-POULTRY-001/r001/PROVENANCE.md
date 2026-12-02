# MED-POULTRY-001 r001 — provenance

Brief: `art/briefs/medieval-batch1/MED-POULTRY-001.md` and the batch README (`art/briefs/medieval-batch1/README.md`). Contract: `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`. Research: `content/research/medieval/settlement-subsistence.md` §3.8 (table rows at lines 267–273) and §2 source list.

Label: “Hens and geese — hens were part of the rent (charter of 1320, Beroun region)”.

## Evidence (E), reconstruction (R), fiction (F)

| Claim | Class | Source and locator |
|---|---|---|
| Březová Lhota charter of 16 October 1320 (regional comparator, Beroun): after the rent-free years each hide contributed 4 groschen and **4 hens** to the land tax; in 1338 the villagers paid altogether **60 hens** (*kurů*) | E | MED-S3 rp. 2 (Šulista – Preusz 2022, author version, repository pages) |
| 1606 probate inventory (later comparator): 28 hens, 1 cock, 8 geese on one farmstead | E (later) | MED-S3 rp. 3 |
| Domestic fowl and (mainly domestic) geese only marginally represented in rural and urban medieval bone assemblages; mostly at castles | E second-hand | MED-S5 pp. 8, 10 (citing Winklerová 2011, not read: MED-L1) |
| Small flocks in the demo (6 hens, a cock, 3 chicks; 8 geese incl. 2 ganders, 3 goslings across yard, pond and bank) | R | Reconciles the two statements above, as the brief asks |
| Bird sizes (hen about 0.36 m, cock 0.46 m, chick 0.11 m, goose 0.71 m, gander 0.79 m, gosling 0.22 m tall), proportions, plumage colours (brown/partridge, speckled, white, dark; grey, pied, white, dark-grey geese), behaviour clips | R | No breed standard or measured medieval bird is claimed |
| Wicker hen basket with a lid flap, wattle hen-house on stilts with a slatted ramp (the brief's “ladder”), perch and nest box, hazel goose switch, wooden feed bowl, grain scatter | R | Brief design list; forms are generic, not from a find |
| Who owes hens, who herds geese (a child goose-herd in the demo), rent-hen handover between two villagers | F | Scene staging only |
| Appearance of the villager in `person_poultry.glb` | (inherited) | MED-PERSON-001 r001 PROVENANCE (unmerged branch, see fixtures) |

No ducks, turkeys, peafowl, guinea fowl, ornamental breeds or dovecotes are modelled. No reference image of poultry exists in `content/research/medieval/references/` (MA01–MA18, MB01–MB08 checked by title); no reference pixels are used anywhere.

## Original and third-party inputs

- **Original (this job):** every bird and prop mesh, rig, clip and the 512² atlas `source/textures/poultry_atlas.png` are generated procedurally by the scripts in `source/` (Blender 5.2.3 bpy + Python/Pillow, seeded). No external textures, scans, photos or downloaded models.
- **Project inputs (other jobs, read-only):** `source/med_person_base/` holds byte copies of MED-PERSON-001 r001 `person_med_a.blend`, `palette_a.png` and `gen_person_r002.py` (MED-PERSON's copy of PERSON r002 `gen_person.py`). They supply the body mesh, skin, bind pose, palette and the five r002 clips of `person_poultry.glb`. Byte identity with the branch blobs is checked in `checks/input_hashes.json` (`byte_identical_to_fixture: true` for all three).
- **Fixtures used only in previews (never re-exported):** listed below. The hashes are of the git blobs at the stated commit (`git show <commit>:<path>`), computed by `source/make_metadata.py`.

## Fixture hashes (SHA-256)

| Fixture | Path | Ref @ commit | SHA-256 |
|---|---|---|---|
| PERSON-001 r002 model.glb | `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` | merged (HEAD of the work clone) @ 518779f | `f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706` |
| MED-PERSON-001 r001 person_med_a.glb | `art/returns/medieval-batch2/MED-PERSON-001/r001/models/person_med_a.glb` | origin/art/med-person-001-r001 @ 5beb904 | `656bfb05e5eade2aa90c0099605f36dd186b2b6f723dd98e3b4acefd10ce4072` |
| MED-PERSON-001 r001 person_med_a.blend | `art/returns/medieval-batch2/MED-PERSON-001/r001/source/person_med_a.blend` | origin/art/med-person-001-r001 @ 5beb904 | `fab6ad689de11cb53b35c70e20370d99cb3b3da74525143ae3291399719dc916` |
| MED-PERSON-001 r001 gen_person_r002.py | `art/returns/medieval-batch2/MED-PERSON-001/r001/source/gen_person_r002.py` | origin/art/med-person-001-r001 @ 5beb904 | `61b95fd808f6ed48f1beab43299ac00b6d71985a3bb9bf1496cabef5a1d32928` |
| MED-PERSON-001 r001 palette_a.png | `art/returns/medieval-batch2/MED-PERSON-001/r001/source/palette_a.png` | origin/art/med-person-001-r001 @ 5beb904 | `3c4e8015e9c8d3063dc8380c065702f4a6976b58d55f738c0e38aa72b59a71ee` |
| SLAV-HEN-001 r001 hen.glb | `art/returns/slavic-batch1/SLAV-HEN-001/r001/models/hen.glb` | origin/art/slav-hen-001-r001 @ 4821527 | `1df76d1982c9dbca480406305eec7704af4bada2943ddb751f4ee7ee2e9212ba` |
| SLAV-HEN-001 r001 cock.glb | `art/returns/slavic-batch1/SLAV-HEN-001/r001/models/cock.glb` | origin/art/slav-hen-001-r001 @ 4821527 | `1ad645f2422fdc5c97fb6d6c5e85ab53d2649830bb40735b6ebc886ce92183cc` |
| SLAV-HEN-001 r001 chick.glb | `art/returns/slavic-batch1/SLAV-HEN-001/r001/models/chick.glb` | origin/art/slav-hen-001-r001 @ 4821527 | `bb3b4eb36994df15e810a8f3c84794a3d0518ee230980974dc4973478df76226` |
| MED-VILLAGE-001 r001 village_green_pond.glb | `art/returns/medieval-batch1/MED-VILLAGE-001/r001/models/village_green_pond.glb` | origin/art/med-village-001-r001 @ 050edd4 | `fda8552127f4782e559da6b5cf240ff93b6185767824bc9349383416effd387b` |
| MED-FARMSTEAD-001 r001 fence_wattle_5m.glb | `art/returns/medieval-batch1/MED-FARMSTEAD-001/r001/models/fence_wattle_5m.glb` | origin/art/med-farmstead-001-r001 @ 723e3b1 | `8ccd8994adfaebc3e41cea6cbd71dbdc0485e184990ec4a8e5459e755cbaa105` |
| MED-FARMSTEAD-001 r001 gate_yard.glb | `art/returns/medieval-batch1/MED-FARMSTEAD-001/r001/models/gate_yard.glb` | origin/art/med-farmstead-001-r001 @ 723e3b1 | `668c245fae63d0a7fe0b00d647cca20c5117f25eabd7aae2f9ca93e3e7460241` |
| MED-FARMSTEAD-001 r001 yard_props.glb | `art/returns/medieval-batch1/MED-FARMSTEAD-001/r001/models/yard_props.glb` | origin/art/med-farmstead-001-r001 @ 723e3b1 | `9066a9b7e0ddaacf336c8d8838ea0447d0b766ebaf1f41f014dad8355a820b10` |
| MED-FARMSTEAD-001 r001 dung_heap.glb | `art/returns/medieval-batch1/MED-FARMSTEAD-001/r001/models/dung_heap.glb` | origin/art/med-farmstead-001-r001 @ 723e3b1 | `4fc3163a72442856f05e36f83dc847905a103b7fe5515cf3fb7f64231498892e` |
| PERSON-VAR-001 r001 person_child.glb | `art/returns/economy-batch6/PERSON-VAR-001/r001/models/person_child.glb` | origin/art/person-var-001-r001 @ 6d956b1 | `0c3477f9fb558fba91c67dfa078682c4d642a61487ce54ea9eccbceb4f6e0a20` |

Only PERSON r002 is merged. All other fixtures come from **unmerged** PR branches and may change before merge; the previews show them at the commits above.

## Inputs not available

- The shared rules file named in the assignment (`work4/art/briefs/economy-batch4/README.md`) and the economy research checkout (`econ/content/research/economy/`) did not exist in this environment. The character-motion rules restated in `art/briefs/medieval-batch1/README.md` (“Characters and motion”) were followed instead. The economy notes (subsistence.md, crafts-exchange.md) were not read.
- The Winklerová 2011 zooarchaeology study is cited second-hand through MED-S5 only.

## Licence

Own work: unselected original project work (manager/owner decision). MED-PERSON-derived parts follow that job's terms. MED-S3 is CC BY-NC-ND 4.0 (cited only, nothing copied); MED-S5 is CC BY 4.0 (cited only).
