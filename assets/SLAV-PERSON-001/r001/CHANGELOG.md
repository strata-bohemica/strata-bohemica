# SLAV-PERSON-001 r001 — changelog

**Brief:** `art/briefs/slavic-batch2/SLAV-PERSON-001.md` (Early Slavic batch 2 proposal, research B `content/research/slavic/people-crafts.md` §3, §4.1, §4.2), shared rules `art/briefs/slavic-batch2/README.md`, contract `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` / `RETURN.md`.

**Revision:** r001 (first return).

## Delivered

- `model.glb` = `models/person_slav_a.glb` ("shirt and leg-wraps"), `models/person_slav_b.glb` ("long shirt-dress"), `models/person_slav_c.glb` and `models/person_slav_d.glb` (a and b meshes with palettes c and d).
- Rig, skin, bind pose, `carry_anchor` and the five clips are the unchanged PERSON r002 ones (parity proved field by field).
- Ten attachment empties from the brief table.
- Editable sources (`source/person_slav_{a,b}.blend`), reproducible generator, palettes, check scripts, checks and GPU previews.

## Design iterations (measured or viewed, then changed)

1. **Head-cloth.** The first version (thick 7 mm rim, hem at the ear top, small knot) read as a cap or helmet in the GPU close-ups. Changed to a thinner (4 mm) cloth whose stand-off grows from 4 mm at the forehead to 14 mm at the back of the head, a lower hem that covers the upper ears, and a knot with two short ends at the nape.
2. **Braid.** It stood off the back in the side view; moved closer, then moved out by 3 mm after `garment_check.py` measured a 1.75–2.6 mm braid/back crossing. Final: 0.0 mm in all clips.
3. **Palette c.** Faded red-brown leg bands read as bare legs at village zoom; replaced by dark undyed wool bands, and c's shirt changed from light-brown hemp (too close to r002's tunic at ortho 16) to grey-brown wool.
4. **Beard of c.** A pure skin-tone beard cell left visible ridges around the jaw; changed to a short stubble tone (60 % skin + 40 % hair).
5. **Accent of d.** The one muted accent moved to a faded red-brown head-cloth, which separates d from b at ortho 16.
6. **Crossing test.** `garment_check.py` first counted the long sleeves as part of the skirt (shared edges, 0 mm depth but non-zero edge counts); the skirt set now excludes arm-weighted triangles. A forearms-vs-skirt pair was added after the `work` close-up.

## Deviations from the brief and why

- **Silhouette b is a second model sharing the rig, not a shape key.** The shirt-dress with head-cloth and braid and the shirt with trousers, beard and knife need different topology.
- **Metadata spec.** `asset.json` follows `templates/person-asset.json` spec 1.0, as the brief requires for PERSON jobs (the dispatch note mentioned kit spec 2.0); a kit-style `models` list is added so every GLB is enumerated with path, bounds, triangles, materials, textures, anchors and animations.
- **Staging house.** The batch-1 Early Slavic sunken house is not merged; HOUSE-001 stages the village views for scale only and is labelled so on the renders.
- **Comparison.** EBA-PERSON-001 and NEO-PERSON-001 are not in this clone. The ortho-16 comparison shows PERSON r002 and LT-PERSON-001 r001 a/b (read-only from its unmerged branch).
- **Second carry test.** SLAV-POTTERY-001 is not merged; only POT-001 was tested.
- **Knife on b.** The brief asks for the knife on silhouette a only; b has none in the base mesh (`belt_side.*` nodes are free for SLAV-IRONKIT-001).
- **Godot node names.** Godot replaces `.` with `_` (`ear_ornament_L`); `chest_appliqué` keeps its UTF-8 name.
- **Intake tool.** `tools/inspect_asset.py` does not know this ID and was not edited; independent checks in `checks/` replace it.
