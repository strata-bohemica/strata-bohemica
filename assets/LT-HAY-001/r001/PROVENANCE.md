# LT-HAY-001 r001 — provenance

Job: LT-HAY-001 r001, “Hay meadow, scythe mowing, drying, stacking and a hay barn + motions” (La Tène batch 1 proposal, `art/briefs/latene-batch1/LT-HAY-001.md`, priority 12; contract `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`). Scene label: late La Tène farmstead, around 120 BCE, zone A (brook and floodplain).

Status: `provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null`. Original-project licence: **unselected** (manager/owner decision). No historical approval is implied.

## Evidence, reconstruction and fiction

| Class | Statement | Source and locator |
|---|---|---|
| **E** | Hay harvest is linked to the scythe (present from the early La Tène) and to scythe hafting rings. | LT-S12 p. 55 (via `content/research/latene/settlement-subsistence.md` §3.7) |
| **E** | Meadows and hay as the main winter fodder are a new La Tène subsistence model, probably from LT A; some small timber buildings are read as hay barns. | LT-S12 p. 55 |
| **E** | The short scythe was “probably used to cut grass”. | LT-S4 p. 530 |
| **E (local)** | A scythe is illustrated “from Kolín” (Fig. 28: 8) after the Kolín hoard publication; attribution of the figure to the hoard is our reading (**R**). | LT-S12 p. 54, Fig. 28 |
| **E (comparator, measured)** | Short scythe blades 352–495 mm long (e.g. 446 × 45 × 28 mm; 495 × 49 × 39 mm), NW Moravia, Zadní Arnoštov hoards. Cited only (CC BY-NC-ND). | LT-S8 pp. 188, 195, 201 |
| **E** | Four- to six-post square or oblong plans are attributed to granaries and hay barns, partly of the oboroh type with a sliding roof. | LT-S12 pp. 50–51, Fig. 27 |
| **R** | Meadow flora (flowering grasses, meadow cranesbill, buttercup), cut-swath rows, spread hay, short regrowth; cock and stack shapes; stakes; the barn superstructure, pegs and the roof-sliding mechanism; the raised pole floor; rake and two-tine fork (wood); whetstone; hay bundle with rope; all postures, grips, timings and step lengths. | Reconstruction for the game, no measured source |
| **R** | Scythe: blade 0.45 m and 45 mm wide (inside the LT-S8 comparator range), snath 1.40 m with one side peg and a hafting ring (ring = E concept, form R). Not a copy of the Kolín figure. | — |
| **R** | Sizes: meadow tile 20 × 20 m (brief), haycock 1.2 m, stack 3 m + pole, barn 3.5 × 3.5 m with 5 m posts (brief values, R within the E four-post type). | brief |
| **F** | Who mows, rakes, pitches and carries; how many mowers; placement of tiles, barn, cocks and the brook in the demos. | — |

Historical boundary kept: short scythe with one straight snath and a single peg (no medieval long scythe or two-handled snath), no horse-drawn hay rake, no wagon loading, no Celtic fantasy décor, no weapons. Iron reads as dark grey-brown with a lighter worn edge band. Label used in captions: “Hay-making — new in the La Tène period; scythe after the Kolín hoard; barn after four-post plans; details are reconstruction”.

Reference images: none of `content/research/latene/references/LA01–LA22` show hay barns or hay-making. LA11 (Bratislava iron tools) and LA22 (Země Keltů small shed, open-air museum, **R** comparator, not evidence) were viewed for general proportion and the earthy look only. No reference pixels were copied into textures.

## Inputs and fixtures (read-only)

| Input | Use | Hash |
|---|---|---|
| LT-PERSON-001 r001 `models/person_lt_a.glb`, `source/person_lt_a.blend`, `source/palette_a.png`, `source/gen_person_r002.py` from the unmerged PR branch `origin/art/lt-person-001-r001` @ `6ba3a73` (read with `git archive`, no worktree or git state change) | Base character for `person_hay.glb` (byte-identical mesh, skin, bind pose, palette, `carry_anchor`, ten LT attachment nodes); idle t=0 seam reference; 1.70 m scale fixture in previews | `checks/input_hashes.json` |
| PERSON-001 r002 `model.glb` | Imported into the Godot test project only (not used in renders) | `checks/input_hashes.json` |
| WATER-001 r001 `bank.glb`, `water.glb` | Brook fixture in the ortho-25 village view | `checks/input_hashes.json` |
| POT-001, HOUSE-001 fixtures | Imported into the Godot test project only | `checks/input_hashes.json` |

LT-PERSON-001 is used (not the PERSON r002 stand-in) because its PR branch exists; it is **not merged**, so `person_hay.glb` must be re-checked if LT-PERSON-001 changes before merge. LT-IRONTOOL-001 (`scythe_short`, `whetstone`) and CARRYLOAD-001 are **not merged**: this return ships its own `scythe_short.glb` and `whetstone.glb` as labelled stand-ins sized after LT-IRONTOOL-001 r001's published bounds (scythe 1.5 m class, whetstone 0.10 m), and its own carry convention (rope-tied bundle on the back).

## Original work

All meshes, the 512² atlas (`source/textures/hay_atlas.png`, procedurally painted by `source/make_atlas.py`), animations and scripts are original project work produced by the generators in `source/`. No third-party media is incorporated. The LT-PERSON-001 mesh, palette and rig are earlier project work, used unchanged.

Author: GitHub Copilot (autonomous AI modelling agent dispatched as the requested Opus 5.5 modeller; model identity as stated by the dispatching harness).
