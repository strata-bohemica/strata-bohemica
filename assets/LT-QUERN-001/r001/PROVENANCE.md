# LT-QUERN-001 r001 — provenance

Brief: `art/briefs/latene-batch1/LT-QUERN-001.md` (La Tène batch 1 proposal, priority 7) with `art/briefs/latene-batch1/README.md`; contract `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` + `RETURN.md`; character-motion rules restated in the batch README and in `art/briefs/economy-batch4/README.md` (branch `docs/economy-batch4-briefs`). Research: `content/research/latene/settlement-subsistence.md` §3.10 (source IDs `LT-S…`), `people-crafts.md` §4.12, `content/research/epochs/README.md`, `content/research/economy/subsistence.md` (branch `docs/economy-research`, grinding as daily labour). Status: **provisional_reconstruction**, `scale_basis = project_fit`, `physical_dimensions_m = null`. Technical completion and historical acceptance are separate manager decisions.

## Evidence used (E) and how

| ID / locator | Observation (E) | Used for |
|---|---|---|
| LT-S12 pp. 117–118 | Saddle querns at least until LT B (possibly LT C1); Greek-type quern (slab lower stone, oval to rectangular flat runner with a hopper slot, moved back and forth) LT B–C1, perhaps from LT A; two-part round rotary quern from LT C1 or perhaps the end of LT B2; lower stone with a shallow axis hole on its convex top; runner concave above and below, with hopper, hole for the vertical axis and side socket for the handle; variants after Waldhauser 1981. | Form of `quern_rotary` (convex lower top, axis peg in the axis hole, runner concave below and above, eye, side socket + handle) and of `quern_greek`; dating labels. |
| LT-S12 pp. 77–78 | Phonolite of Kunětická hora; disc blanks carried 5–8 km to workshops; workshop at Ráby; ~100 querns from this rock; distribution up to 174 km; rotary quern "substantially increased the productivity of grinding". | Grey phonolite colouring of the stone cells; label text; learning-panel caption. |
| LT-S12 p. 33 | Grinding on two-part querns in houses or under shelters; "assumed in practically every household". | Preview placement under a shelter (helper roof) and next to a house. |
| LT-S2 p. 165 | Ráby in the regional network around Žehuň. | Context only. |
| LT-S7 p. 210 | Querns not common on central Moravian rural sites (comparator). | Context only (no asset change). |
| LT-S4 p. 530 | Greek-type quern among the LT A innovations that continue. | Greek-type label "earlier". |
| LA10 (`content/research/latene/references/LA10-gergovie-rotary-quern.jpg`, Romainbehar, CC0, Wikimedia Commons rev. 1265903630) | Gaulish 2nd-century-BC rotary quern (Clermont-Ferrand) with a concave hopper and central eye. | Visual comparator for the upper stone only. **No pixels copied, no dimensions taken.** Not Bohemian evidence. |

The handbook (LT-S12) was read through the research note's summaries and quotations; the Ráby papers, Waldhauser 1981 and Danielisová et al. 2011 were not retrieved (research note, "Not retrieved"). No measured Bohemian quern was inspected.

## Reconstruction (R) — everything not listed above

- Rotary quern: diameter 0.38 m, lower stone 0.12 m at the axis (0.11 m at the rim), runner 0.10 m at the rim, eye radius 0.03 m, oak axis peg, side socket at mid-height, L-shaped oak handle (short stub in the socket, 0.25 m upright), grey phonolite colours with pale speckles, paler worn grinding faces.
- Runner speed 30 rpm (one revolution per 2.0 s loop), constant, anticlockwise seen from above.
- Stand/tray (working surface 0.45 m), oak legs and rims, linen cloth, meal ring, swept heap, small brown flour pot, log stool (0.42 m).
- Greek-type quern: slab 0.50 × 0.35 m, rectangular runner 0.24 × 0.32 m with a slot hopper holding grain, two side holes on the +X face, two pegs + crosspiece + lever bar. The rock of the slab is not identified (warmer grey-brown).
- Broken runner: crack through the eye into two pieces with pale fresh break faces; the handle stays in piece A.
- Motion: one-handed right-hand turning; kneeling (knees down, sitting back towards the heels, trunk leaning 49–60° towards the handle) and seated on a log stool beside the stand (lean 2–45°); left hand on the left thigh; pouring a handful from the lap into the eye; sweeping meal along the worker's side of the tray towards the pot. Timing, postures and technique are game-fit choices.

## Fiction (F)

- A right-handed worker, quern stations under a lean-to beside a house, a second floor quern, the Greek-type quern lying nearby in the village preview.

## Historical boundary kept

No geared mill, no water- or animal-powered mill, no medieval millstone dressing (the grinding faces are plain), no museum stand or signage, no Celtic décor. The Greek-type quern is labelled "earlier, LT B–C1"; the label texts are in `asset.json` and in `extras.label` of each `label_anchor`.

## Inputs, fixtures and hashes

All SHA-256 values are in `checks/input_hashes.json` (fixtures read from the batch commit `21fa850` with `git show`, read-only).

| Input | Use | SHA-256 (commit blob) |
|---|---|---|
| `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` | byte comparison; copy in `source/fixtures/PERSON-001-r002/` | f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706 |
| `…/PERSON-001/r002/source/person_001.blend` | rig/mesh/skin source (copy) | b2138f9094984ac041984d50f4694a1bc296a3f81847eb5d06f8d5cb492e7963 |
| `…/PERSON-001/r002/source/gen_person.py` | unchanged pose solver (copy) | 61b95fd808f6ed48f1beab43299ac00b6d71985a3bb9bf1496cabef5a1d32928 |
| `…/PERSON-001/r002/source/person_palette.png` | palette (copy) | 9f2b4fc161398577c6912e2f282bac259df02745cba90f0fd156350c6c4c22fe |
| WORK-001 r001 `quern.glb`, `handstone.glb` | saddle-quern fixture in the learning panel (preview only) | see `checks/input_hashes.json` |
| HOUSE-001, POT-001 handoff fixtures | scale/context in the village preview | see `checks/input_hashes.json` |

The working-tree copies of every fixture are byte-identical to the commit blobs (`checks/input_hashes.json`, `working_tree`). No fixture was modified or re-exported as output. **LT-PERSON-001** was not merged and no `art/lt-person-001-r001` branch/PR existed on origin when the job started (2026-11-07), so PERSON r002 is used as a labelled rig and scale stand-in ("appearance pending LT-PERSON-001"). LT-FARM-001 `quern_shelter` was not available; the previews use a translucent preview-only lean-to proxy.

## Original work and licences

Models, textures (procedural atlas) and animations are original project work made for this job by the generators in `source/`. Own-work licence: **unselected** (owner decision). The PERSON-001 r002 mesh/rig/palette/solver are private project material reused unchanged. No third-party pixels or meshes are incorporated.
