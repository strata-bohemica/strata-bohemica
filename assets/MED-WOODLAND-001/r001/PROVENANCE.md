# MED-WOODLAND-001 r001 — provenance

Brief: `art/briefs/medieval-batch1/MED-WOODLAND-001.md` (High medieval batch 1, c. 1320, Kouřim / Kolín district).
Research read: `content/research/medieval/settlement-subsistence.md` §1.1 (source register) and §3.9 (woodland),
`content/research/medieval/people-crafts.md` (iron tools, Semonice), `content/research/epochs/README.md` (zone E).
The sources themselves were cited through these research documents; no page was re-inspected by this job.

## Evidence / reconstruction / fiction

| Label | Element | Source and locator |
|---|---|---|
| E | The slope belt between the Černý Kostelec hills and the Český Brod plateau was pulled into fields, wooded or pastured, and fully cleared by the first half of the 14th century | MED-S1 (Klír – Kypta – Marounek 2022, *Památky středních Čech* 36(2)) p. 10 |
| E | Lipská hora: royal woodland, later cleared; Kouřim burghers obtained it as pasture in 1327 → wood pasture / pasture on cleared land | MED-S1 p. 3 |
| E | Hollow ways up to 2 m deep, erosion on the slopes → the hollow way through the patch | MED-S1 pp. 2, 4–5 |
| E | Road “to the church field and into the wood” (Kozojedy) → hollow way leading into the wood | MED-S2 (Klápště 2016, *Archeologické rozhledy* 68) p. 121 |
| E (comparator) | Fields and forests at the ends of parcels → woodland edge at the far end of the furlong, `strip_link` | MED-S4 (Horák – Klír 2017, *IANSA* 8(1)) p. 45, Fig. 3 caption |
| E (later comparator) | Villagers hauling firewood from a town forest → firewood stack and `cart_stop` | MED-S3 (Šulista – Preusz 2022, *Archaeologia historica* 47(1)) rp. 3 |
| E (comparator) | Iron axes c. 1300: 197 mm long / 120 mm edge and 205 mm / 127 mm edge (Semonice manor) → axe head c. 0.20 m, edge 0.12 m on `prop_axe` and the stand-in | MED-B4 p. 266 via people-crafts.md |
| R | Men's tunic, hose and axe use as depicted (person appearance comes from MED-PERSON-001) | MB01 Velislav Bible fol. 185r (reference image) |
| R | Tree mix (oak, hornbeam, hazel), pollarded oaks with browse line, hornbeam pollard, hazel/hornbeam coppice at 1/4/8 years, regrowth heights | brief: “not found in any source read … tree mix and management forms are R” |
| R | Axe-cut stumps (V-notch / pencil tops, chips), brush piles, faggots and rod bundles with withy bands, split billets in a post-framed stack, chopping block | game-fit reconstruction; no tool-mark source |
| R | Pannage in late October (autumn state default), lopping in winter (bare state used for the lop previews), haft 0.74 m, ladder 3 m | reconstruction |
| F | Patch layout (positions of trees, coupes, stumps, burnt patch, firewood place, hollow way), all preview placements, pigs and persons | fiction for previews |

Historical boundary kept: no conifer plantations, no sawn stumps, no charcoal kilns or glassworks, no hunting.
Label (in previews and `asset.json`): “The woodland edge — cleared slopes and pastures near Kouřim by the 14th century; tree mix and management are reconstruction”.

## Original work and incorporated project material

- Original to this job: `source/gen_woodland.py` (new pollards, stools, stumps, brush/faggots, firewood, patch terrain,
  anchors), `source/gen_textures.py` palette/cells, `source/gen_person_woodland.py` (5 clips),
  `source/graft_person_props.py`, `source/proplib.py`, `source/inspect_glb.py`, Godot plans/scripts.
- Re-used project code (private project material, licence unselected): WOODLAND-001 r001 (economy batch 9)
  `gen_woodland.py` lines 74–527 (bark/leaf/stool helpers) and `gen_textures.py` lines 65–616 (painters);
  MED-WAGON-001 r001 `glb_lib.py` (verbatim) and `kitlib.py` (basis of `proplib.py`).
- `person_woodland.glb` embeds MED-PERSON-001 r001 `person_med_a` mesh, skin and image unchanged (parity in
  `source/build/person_props_report.json`); its `.blend` was opened read-only and never saved back.
- No third-party assets, fonts or textures. The atlas is procedurally painted with Pillow.

## Input and fixture hashes (sha256; full values in `checks/input_hashes.json`)

All inputs were read-only copies; each is byte-identical to the blob on the listed origin branch (or HEAD).

| File (under art/returns/) | sha256 | ref @ commit | use |
|---|---|---|---|
| economy-batch9/WOODLAND-001/r001/source/gen_textures.py | 8afce63c626ae1f3… | woodland-001-r001 @ 39c3e8bb2e | atlas painter base |
| economy-batch9/WOODLAND-001/r001/source/gen_woodland.py | 8117cbbd23fec462… | woodland-001-r001 @ 39c3e8bb2e | kit generator base |
| medieval-batch2/MED-PERSON-001/r001/source/person_med_a.blend | fab6ad689de11cb5… | med-person-001-r001 @ 5beb904c2a | rig, mesh, materials |
| medieval-batch2/MED-PERSON-001/r001/source/gen_person_r002.py | 61b95fd808f6ed48… | med-person-001-r001 @ 5beb904c2a | clip helpers |
| medieval-batch2/MED-PERSON-001/r001/models/person_med_a.glb | 656bfb05e5eade2a… | med-person-001-r001 @ 5beb904c2a | graft base + parity |
| medieval-batch1/MED-WAGON-001/r001/source/glb_lib.py | a13b6070aaf50027… | med-wagon-001-r001 @ 0e5f85603e | glTF parser |
| medieval-batch1/MED-WAGON-001/r001/source/kitlib.py | ddc4bbb92740a3f4… | med-wagon-001-r001 @ 0e5f85603e | proplib basis |
| medieval-batch1/MED-WAGON-001/r001/models/cart_two_wheel.glb | 227f9e1379cadc63… | med-wagon-001-r001 @ 0e5f85603e | preview fixture at cart_stop |
| medieval-batch1/MED-WAGON-001/r001/models/wagon_loads.glb | fd31460bc4eafce3… | med-wagon-001-r001 @ 0e5f85603e | preview fixture (load_firewood) |
| medieval-batch1/MED-FIELD-001/r001/models/strip_fallow_grazed.glb | 79fe7feedce628e6… | med-field-001-r001 @ 805a975977 | strip_end on strip_link |
| medieval-batch1/MED-FIELD-001/r001/models/headland_tile.glb | a202dd0c6c133675… | med-field-001-r001 @ 805a975977 | preview fixture |
| medieval-batch1/MED-VILLAGE-001/r001/models/hollow_way_segment.glb | 85a12531bea9db37… | med-village-001-r001 @ 050edd4b35 | preview fixture |
| slavic-batch1/SLAV-PIG-001/r001/models/pig_sow.glb | b6ca8d28c9dae5e6… | slav-pig-001-r001 @ ca2d481dab | pannage fixture |
| slavic-batch1/SLAV-PIG-001/r001/models/pig_young.glb | 695ac4cf481d2106… | slav-pig-001-r001 @ ca2d481dab | pannage fixture |
| slavic-batch1/SLAV-PIG-001/r001/models/pig_piglet.glb | d829c69c6094394e… | slav-pig-001-r001 @ ca2d481dab | pannage fixture |
| bronze-bohemia-opus-v2/PERSON-001/r002/model.glb | f2be7a0f948e5549… | repo HEAD (last commit 7154b994bd) | 1.70 m scale fixture |

Not used: MED-IRONKIT-001 `axe_felling.glb` (unmerged branch). The firewood stand-in axe is labelled `axe_standin_pending_batch2`.
