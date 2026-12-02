# ENE-POTTERY-001 — changelog

## r001

- **Brief:** `art/briefs/eneolithic-batch1/ENE-POTTERY-001.md`, revision r001, with shared rules from `README.md`.
- **Contract:** `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`; kit spec 2.0.

### Added
- **21 GLBs:**
  - 13 required vessels: jug_lunata_small, jug_lunata_large, jug_strap, cup_raised_handle, cup_bernburg, bowl_funnel_rim, bowl_inturned_rim, amphora_2h, amphora_plain, storage_roughened_medium, storage_roughened_large, mortar_cylindrical, pan_cylindrical;
  - spoon_clay and ladle_clay;
  - the optional amphora_gac_import;
  - sherds_scatter and sherds_pile;
  - broken states jug_lunata_large_broken, storage_roughened_medium_broken and bowl_funnel_rim_broken.
- **Materials:** one shared material and one 512² embedded atlas. All files are OPAQUE, single-sided and use no extensions.
- **Source:** a reproducible generator, the native `.blend` and the editable atlas.
- **Check scripts:** an independent GLB parser, Blender re-import and contact checks, a reopen check, input hashes, and the Godot import and GPU capture scripts. `build_all.sh` rebuilds everything.
- **Previews:** GPU previews (lineup, village ortho 25/16/4, close-ups, contact, culling, broken states, 105-instance demo) and a carry clip as GIF and MP4.

### Deviations
- **Unmerged dependencies.** ENE-HOUSE-001, WATERCARRY-001 and ENE-PERSON-001 are not merged:
  - HOUSE-001 stands in for the house;
  - the ENE person comes from the unmerged branch fixture (PR #275);
  - the POT-001 head-carry rule and a hand-hold rule defined here replace the adapters. Grip offsets are reported in asset.json.
- **Added anchors:** `grip_secondary`, `carry_grip` and `break_top`.
- **Heights:** brief heights for jugs and cups are body heights. Exported bounds include the handle crest.
- **Failed at ortho 16:** the horned-handle crescent is not readable at ortho 16 (3–5 px spike). It reads from about ortho 4.
- **Head carry:** the fixture's raised hand floats 84–110 mm from the vessel, because its clip is keyed for POT-001.
- **Hand-hold walk:** jug_lunata_large touches thigh.R by 1.0 mm at 1 of 61 samples.
- **Thick amphora wall:** amphora_2h lower-belly wall reaches 21 mm (simplified inner profile, to stay in budget).
- **Intake tool:** `tools/inspect_asset.py` was not run (it does not know the IDs).
