# EBA-POTTERY-001 r001 — provenance

**Job.** Únětice vessel set, Early Bronze Age batch 1 (proposal, not a frozen pack), brief `art/briefs/eba-batch1/EBA-POTTERY-001.md`, shared rules `art/briefs/eba-batch1/README.md`, contract `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` + `RETURN.md`. Kit spec 2.0. Status **draft**; `scale_basis = project_fit`; `historical_status = provisional_reconstruction`; `physical_dimensions_m = null`. Technical completion and historical acceptance are separate manager decisions.

## Sources used (cited from the brief and the research note; not re-read beyond it)

| ID | Locator | Used for | Label |
|---|---|---|---|
| EBA-S1 | Jiráň (ed.) 2008, *Archeologie pravěkých Čech 5*, p. 41 | later-phase pottery technically excellent; early-phase surfaces now smooth/matt (soil damage) | E |
| EBA-S1 | p. 42 | smoothed necks, roughened or finger-impressed bodies on large vessels; handles and swallow-tail lugs set into holes drilled in the dried wall | E |
| EBA-S1 | pp. 45–47 | form list: storage jars (barrel bodies, lugs/tongue lugs at the neck–body junction, four-handled jars with a plastic band), amphora-/vase-like pots with swallow-tail lugs, T-rim bowls, flat bowls with one or four handles, jugs, two-handled amphorae, classical cups (smooth, lustrous, sharp carination, handle set low), colanders (bulbous with dense holes; deep bowls with pierced bases), miniatures, deep cylindrical lids with a top handle | E |
| EBA-S1 | p. 47 | plastic bands with dimples/notches; incised fringe and zigzags persisting in eastern Central Bohemia | E |
| EBA-S1 | p. 48 | crack repair with cord/bast/thong through drilled holes; resin-sealed cracks | E |
| EBA-S1 | p. 49 | East Bohemian wide classical cups also in eastern Central Bohemia (Ohrada, Kolín district) | E |
| EBA-S1 | pp. 62–63 | birch-bark dipper with a bronze-strip handle (Polepy) | E |
| EBA-S10 | Thér – Kosová – Schimerová 2026, abstract | coil building dominant in east Bohemia (no wheel look) | A (abstract), east Bohemian |

**Comparator images** (silhouette and finish only; no measurement, no tracing, no pixels copied into textures): EB05 (Haldensleben museum, Únětice cup, CC BY 4.0), EB06 (Brno museum, classical cup and biconical vessel, CC BY-SA 4.0), EB07 (Brno museum, jug and cup, CC BY-SA 4.0), EB08 (Brno museum, two-handled amphora with plastic band and knob, CC BY-SA 4.0); EB04 (Ryzner plate XIII, public domain) was viewed but shows metal and amber ornaments, not pottery, so it informed nothing here. Credits: `content/research/eba/references/CREDITS.md`.

Economy research (`content/research/economy/crafts-exchange.md`, branch `docs/economy-research`, read via `git show`): its pottery section concerns the LBA Březnice anchor (S-ZEN wall medians 11/5/4 mm for storage jar/bowl/cup, breakage to the dump). Used only as a plausibility check for wall classes; no EBA claim is drawn from it. `subsistence.md` was not needed for this kit.

## E / R / F per part

| Part | E | R (reconstruction) | F (fiction / placement) |
|---|---|---|---|
| Classical cups s/m/l | form, lustrous smooth surface, sharp carination, low handle, sizes vary (S1 pp. 45–47) | heights 0.07/0.10/0.14 m (brief R), profile, 3–4.5 mm wall, brown-black colour, roughness 0.35 | — |
| Wide cup | type present in eastern Central Bohemia (S1 p. 49) | rim 0.164 m, height 0.076 m, profile | — |
| Jug | jugs common; fringe decoration (S1 pp. 45–47) | 0.22 m, profile, shoulder lines + 7 fringe groups (texture) | — |
| Two-handled amphora | common on settlements (S1 p. 45); plastic band (p. 47) | 0.32 m (brief R), handles at the neck base, band + front knob, fringe below band (after EB08 silhouette) | — |
| Storage jars | barrel bodies, finger impressions, lugs, 4-handled jars with band, repair holes (S1 pp. 42, 45–48) | 0.55 m (brief R), 11 mm wall, impression pattern, tongue-lug outline, handle positions | — |
| Repaired jar | cord/bast/thong through drilled holes (S1 p. 48) | crack path, three stitches | — |
| Swallow-tail pot | pots with swallow-tail lugs (S1 p. 45) | ovoid profile, lug outline, soot band (R use trace) | — |
| Bowls | T-rims; flat bowls with one or four handles (S1 p. 45) | all sizes and profiles | — |
| Colanders | two types (S1 p. 47) | sizes; holes as opaque dark dots (brief preference), no through-holes | — |
| Lid | deep cylindrical lid with top handle (S1 p. 47) | sized to fit the swallow-tail pot neck | lid-on-pot pairing in previews |
| Miniatures | copies of large forms, common on settlements (S1 p. 47) | four forms, 3–5 cm | household (toy) reading R per brief |
| Birch-bark dipper | bark dipper with bronze-strip handle at Polepy (S1 pp. 62–63) | shape, organic strip default, bronze variant node | — |
| Colours | — | fresh-from-use brown-black fine ware, brown-grey coarse ware, birch bark, bast cord, fresh golden-brown bronze | — |
| Domestic still, mat, carry scene | — | — | F (placement, people, mat) |

## Original work and inputs

- Models, atlas and scripts are original procedural project work generated by `source/gen_vessels.py` (atlas seed 19001). No third-party media are incorporated (`incorporated_resources = []`). Own-work licence: **unselected** (manager/owner decision).
- `source/inspect_glb.py` and `source/godot/collect_check.py` are adapted from the project-internal POTTERY-003 r001 return; `source/glbutil.py` re-implements the PERSON r002 evaluator approach (skinning, LINEAR sampling).

## Fixtures (read-only; never re-exported)

| Fixture | Use | SHA-256 |
|---|---|---|
| EBA-PERSON-001 r001 `model.glb` (= person_eba_a; PR #147, commit fded89f6, draft) | carry test, village figure, large line-up | 3de91e955e52ef3b834c901987fcb6b0bf7e41289e7b9151d09ef9eeeca4b4f4 |
| EBA-PERSON-001 r001 `models/person_eba_b.glb` (PR #147) | second figure | e21ca59cbaa6fe65ae21fc8c2128cf013fd0bb4c2a64c55012a0cf6d3cbdd85c |
| EBA-HOUSE-001 r001 `models/longhouse_16m_roofoff.glb` (PR #150, commit 8d42ebee, draft) | domestic still context | 83a0a85237e7c756c796841672445466f826724c279c2632ebe5d90824b3c4ee |
| PERSON-001 r002 `model.glb` | Godot import cross-check, carry cross-check (same clip) | see `checks/input_hashes.json` |
| POT-001 r001 fixture `model.glb` | line-up scale, carry-rule control | see `checks/input_hashes.json` |
| HOUSE-001 fixture | hashed only (fallback if EBA-HOUSE-001 is absent; not used in this build) | see `checks/input_hashes.json` |

All other input hashes (brief, contract, research, comparator images): `checks/input_hashes.json`.

## Historical boundary kept

No wheel-thrown look (no rilling; irregular burnish/finger texture), no glaze, no painted decoration, no graphite finish, no Věteřov barrel vessels with lobed feet. Bronze appears only as the dipper's optional strip handle (E Polepy), in fresh golden-brown, no patina. Miniatures are household objects; grave use belongs to EBA-BURIAL-001.
