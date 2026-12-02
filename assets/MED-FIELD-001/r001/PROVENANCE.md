# MED-FIELD-001 r001 — provenance

This is a kit of high-medieval strip furlong tiles for the colonisation-village scene (Kouřim–Kolín area, Central Bohemia, 14th century). It covers three courses: winter corn (rye, wheat), spring corn (oats, barley) and fallow. It also includes a balk, terrace steps, a headland, a field-stone pile and an extra snow overlay.

This is a **draft for manager review**. It is not historically approved. Every output is `provisional_reconstruction` with `scale_basis = project_fit`. `physical_dimensions_m` is null because the tiles are scaled game tiles, not measured objects.

**Label (required):** *Strip fields of a colonisation village — strip pattern after Horní Lhotka; three courses and crops are reconstruction.*

## Brief and inputs

- **Brief:** `art/briefs/medieval-batch1/MED-FIELD-001.md` (r001) and `art/briefs/medieval-batch1/README.md`.
- **Research:** `content/research/medieval/settlement-subsistence.md` §3.6 with its source table, and `references/CREDITS-A.md` / `MEDregistry-A.json`.
- **Contract:** `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`, applied as if this job were in that pack. Metadata follows `templates/kit-asset.json` (spec 2.0).
- **Style and conventions** follow the accepted FIELD-001 / FIELD-002 returns: earthy stylised palette, a painted ground atlas plus an alpha card atlas, independent GLB measurement, and Godot GPU captures.

| Input | SHA256 | Use |
|---|---|---|
| art/briefs/medieval-batch1/MED-FIELD-001.md | 1f16b9406ffdc2b183e34949f79a5ea62e52733ae2b1af400ed557d137fd5d29 | Brief |
| art/briefs/medieval-batch1/README.md | 97feec402b98e09e13459f81da35b82c702781d4d886a5cac8525f7f4f5478bf | Shared batch rules |
| content/research/medieval/settlement-subsistence.md | b58cffd2065c2b09674f2ba9767f8bc8772561f18572fc2e25bdeb57e8b4d135 | Evidence, source register |
| content/research/medieval/references/MEDregistry-A.json | dbaa554cd52bb11c2705dc5d4f13cb20d5077788750791fde071ac4b05ddc7b0 | Image author/licence/revision |
| references/MA15-oat-rye-mixed-field-track.jpg | 4756c92b23bf8d8f283213d86b1c4fd3f20cc4e8d759008bfdc6dbc1d80eca0f | Visual comparator only |
| references/MA16-rye-habitus-field-edge.jpg | e543666e41ee05f60ac4cbb7c4340e73e4cd33b8cfa53952523fcfcac68e72e9 | Visual comparator only |
| references/MA17-oats-ripe-panicles.jpg | e09a318ff9535d7ea94b43b03e2882e8a917269cfd8d8e938f9d37ea1cc214e0 | Visual comparator only |
| references/MA18-malikov-lanova-ves-strip-plan-1828.jpg | ad7287f7432dbb667d7b1e04b56c8a7554a9135f51248b9503e9b5529d61ce3d | Visual comparator only (strip layout) |
| templates/kit-asset.json (opus-v2) | 2e49186cb1bd1f135da6a6e94867d8e7d223ff37df3acb3f50becfc0c982211c | Metadata template |
| MED-PERSON-001 r001 `models/person_med_a.glb` (origin/art/med-person-001-r001 @ 5beb904c2a145c44c39bee2a62e7a7eb581e2d9d, PR #229 open) | 656bfb05e5eade2aa90c0099605f36dd186b2b6f723dd98e3b4acefd10ce4072 | 1.70 m villager (tunic) in every scale/contact preview. Read-only copy in the scratch dir; not part of the return. |
| MED-PERSON-001 r001 `models/person_med_b.glb` (same commit) | afa9d0b9190995fd9cd3e719ea914a87998468239c018b4b49851caa0f7c5366 | 1.70 m villager (gown) in the village views |
| PERSON-001 r002 `model.glb` | f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706 | Hash-checked only. Not placed: the batch rule says to use MED-PERSON-001 once its PR exists. |

No fixture, sibling return or shared file was modified. Sibling files were read with `git show` from a fetched remote-tracking ref.

## Evidence classes

| Class | Statement | Source / locator |
|---|---|---|
| E | Horní Lhotka: four furlongs; in the north and south furlongs the strips continue the farmstead plots, and in the side furlongs they run perpendicular. Strips are about 25–40 m wide and 200–400 m long, running from the village to the end of the field area. | MED-S1 (Klír – Kypta – Marounek 2022, *Památky středních Čech* 36(2)) p. 9, via settlement-subsistence.md §3.6 |
| E | Furlong boundaries are terrace steps up to 1.2 m, in places only decimetres high. This is the basis for the `high` (1.2 m) and `low` (0.3 m) steps. | MED-S1 p. 9 |
| E (estimate) | Holdings are about ¼–½ hide, ≈ 4.5–9.0 ha. The two plot-attached furlongs plus two side furlongs are common in Central Bohemia. | MED-S1 p. 10 |
| E (comparator) | Manure went to the fields next to the village. This places the `manure_drop_1..4` anchors at the near (+Z) end only. | MED-S4 (Horák – Klír 2017) pp. 54–55 |
| E | There was no millet in 14th-century Kutná Hora diets, and millet cultivation was abandoned in the High Middle Ages, so no millet is modelled. | MED-S5 (Drtikolová Kaupová et al. 2026) pp. 8, 10 |
| E (later comparator) | Wheat, rye, barley and oats were sown, and land was left fallow (Březová Lhota, 1606 inventory). | MED-S3 (Šulista – Preusz 2022) rp. 3 |
| L | A three-course rotation (winter corn, spring corn, fallow) from about the 13th century. This is a lead to be confirmed. | MED-L2: cs.wikipedia "Trojpolní systém" rev. 24759254 |
| R | Tile size 12 × 60 m (game scale), 0.15 m ridge-and-furrow crown, edge furrows, balk 1.5 m × 0.15 m, 5 m deep terrace segment, 8 m headland. | Design (brief §Design) |
| R | Heights above local ground (canopy body): rye ripe 1.20 m, wheat ripe 0.95, oats ripe 0.90, barley ripe 0.72, rye tall 0.95, wheat tall 0.80, oats/barley green 0.45/0.40 m. Ears and awns rise above. Densities, colours, the stubble form and the seasonal states are also R. | Design. MA15–MA17 were consulted for habit and colour only. |
| R | Rye is the main crop; wheat and barley are minority variants (the brief's proportions). | Design |
| R | Weeds: cornflower, corncockle, poppy and mayweed at the edges of ripe strips; thistle and dock on fallow and the balk. | Brief (R) |
| R | Stooks and sheaves on stubble are stand-ins (node `harvest_standin`) until MED-HARVEST-001. | Design |
| R | Snow overlay (extra), SNOW-001 compatible. | Design |
| F | Village demo layout (3 strips \| balk \| 3 strips, a terrace step down to a fallow furlong) and the three-course overview are demo arrangements, not a plan of a real village. | Preview only |

**Historical boundary kept:** there is no millet, maize, potato, buckwheat, sugar beet or clover. There are no hedges between strips, no stone walls and no modern straight-sown rows. Ear tufts are scattered at random over a textured canopy body (broadcast sowing), not in drill rows.

## Original vs third-party

- **All geometry and both textures are original procedural work** by this agent's scripts (`source/paint_atlas.py`, `source/gen_med_field.py`):
  - `medf_ground.jpg` (2048², sha256 c6e6afab…18a8)
  - `medf_cards.png` (1024², sha256 36e5c104…b619)
- No photo, scan, third-party texture or model was incorporated (`incorporated_resources: []`).
- MA15–MA18 (Wikimedia Commons: CC0 / CC BY-SA 4.0 / CC BY-SA 3.0 / CC BY-SA 4.0; authors W.carter, Stefan.lefnaer, Rasbak, Jan Pešta) were viewed as visual comparators only. No pixels were copied.
- MED-S1 is CC BY-NC-SA. It is cited only, and no figure was copied.
- The MED-PERSON-001 fixtures appear only in previews and are not shipped.

## Agent and tools

- Author: GitHub Copilot CLI agent (detached run). Model requested Opus 5.5; the runtime exposes no verifiable model identifier, so this is unverified.
- Tools: Blender 5.2.3 LTS with Khronos glTF Blender I/O v5.2.41; Godot 4.5.1-stable (official); Python 3.9.6 with Pillow 11.3.0 and numpy 1.26.4; macOS on Apple M1 Pro.
