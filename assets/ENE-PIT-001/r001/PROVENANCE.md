# ENE-PIT-001 r001 — provenance

**Job.** ENE-PIT-001 r001, “Silo pits, clay pit and outdoor dome ovens: states”. Eneolithic batch 1 covers the Řivnáč culture, with the scene label “around 2900 BCE”. Brief: `art/briefs/eneolithic-batch1/ENE-PIT-001.md` and `README.md`. This return is a proposal, not a frozen pack.

**Contract.** `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`, kit spec 2.0. The shared rules, including the character-motion rules, come from `art/briefs/economy-batch4/README.md`.

**Status.**
- `historical_status = provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null`.
- Licence for the original project work: **unselected** (manager/owner decision).
- Technical completion and historical acceptance are separate manager decisions.

**Label (from the brief).** “Řivnáč pits and ovens — feature types after ENE-S1; sizes reconstructed”. It is on every preview and in `asset.json`.

## Evidence used (E), with locators

All E statements come through the batch research note `content/research/eneolithic/README.md` §3.3, which cites ENE-S1. ENE-S1 is Neustupný, E. (ed.) – Dobeš, M. – Turek, J. – Zápotocký, M. 2008, *Archeologie pravěkých Čech 4. Eneolit*, Praha: ARÚ AV ČR. It is **cite only**, and the locators are printed pages. I did not re-read ENE-S1 for this job; the claims are taken as the note quotes them. No restricted figure (Denemark plans) was copied or measured.

| Claim | Source / locator | How it is used |
|---|---|---|
| Among sunken features other than houses, storage pits (silos) prevail. Less common are ovens sunk into the subsoil outside dwellings, clay pits, and pits of unknown use. | ENE-S1 p. 105 | The kit's three families: silos (4 + 2 states), clay pit (2), outdoor oven (3 + spill). |
| Denemark: many storage pits belonged to the dwellings; round ovens were shallowly sunk into the rock. | ENE-S1 p. 101 | Rock-cut silo variant for the spur crown. The oven chamber is sunk 0.25 m (E type; depth R). |
| Grain from the Denemark storage pits was exclusively emmer, with one lentil sample. | ENE-S1 p. 110 | Context only. The stored grain is not shown, because the sealed silos are closed. |
| Čertovka: bottoms of several ovens, and a c. 20 m band of burnt sherds, mostly from ansa lunata jugs, running from one of them. This suggests some ovens fired pottery. | ENE-S1 p. 101 (E comparator; the firing function is R) | `oven_firing_spill`, scaled down to 6 m. The sherds are generic dark-fired fragments, not modelled jug types. |
| Funnel Beaker silos were circular to broadly oval, 1–2.5 m in diameter. Some pits held remains of dome ovens. Clay pits reached up to 15 m. | ENE-S1 p. 65 (older comparator) | The silo diameters (1.0 → 1.6 m) sit inside that range. A dome oven is the oven type. |

No reference image in `content/research/eneolithic/references/` (EN01–EN14) shows a pit or an oven. None was copied or measured.

## Reconstruction choices (R)

- **Silo profile.** Mouth Ø 0.99 m, widest Ø 1.59 m above a flat floor, floor at −1.40 m. Values are measured from the GLB slice in `checks/section_profile.json`. Walls are loess under a dark topsoil band.
- **Silo states.**
  - **Open:** fresh walls, a yellow spoil ring and a dark mouth.
  - **Sealed:** a round wicker lid with two cross-sticks on the rim, a clay seal ring and a marker stone.
  - **Emptied / airing:** the lid leans on a forked stake; a ladder pole stands on the base and rests on the east lip; the walls are sooted. Airing is an interpretation, offered as a readable state, not as evidence.
  - **Refuse:** slumped dark fill about 0.45 m below the rim, with ash lenses, sherds, small animal-bone fragments, fired daub and weeds.
- **Rock-cut silo.** Mouth 0.87 m, 1.0 m deep, with ragged rock facets. The sealed state has three split planks with two cleats, bedded in clay-seal sausages on the rock rim, plus a marker stone.
- **Clay pit.** An irregular outline, nominally 3.0 × 2.0 m and 0.8 m deep. The fresh pit has a clean clay floor, lumps and a digging stick. The old pit is half-filled with wet dark refuse.
- **Dome oven.**
  - Outer Ø 1.2 m and 0.75 m high, built of clay over a wattle frame.
  - The chamber is sunk 0.25 m, with a 0.315 × 0.30 m mouth facing +Z.
  - **Use:** an ember bed, which is the only emissive surface; fuel sticks; and an ash apron.
  - **Cold:** grey ash.
  - **Collapsed:** a broken dome with wattle stubs and a burnt base ring.
  - This is a dome oven only. There is no perforated floor and no grate, so it is not a kiln.
- **Spill.** A 6 m band of burnt sherds narrowing away from the mouth. Its density and colour are R.
- **Sizes.** Every size, lid, ladder, seal and wall colour is R. The life-cycle order follows the brief; durations are not modelled.

## Fiction (F)

- Which pit holds what.
- The cluster of 2 silos + oven + spill beside a house.
- The 10-silo / 3-oven repeated demo with its state mix and yaws.
- The people at the pits.

## Inputs, fixtures and hashes

`checks/input_hashes.json` has the full SHA-256 list. It also records the repository HEAD at measurement time (`518779f`) and the ENE-PERSON-001 branch sha.

Read-only fixtures (never re-exported or modified):

| Fixture | SHA-256 | Use |
|---|---|---|
| `origin/art/ene-person-001-r001` @ `802aeed`: `art/returns/eneolithic-batch1/ENE-PERSON-001/r001/models/person_ene_a.glb` | `7137c3bf…f199e` | 1.70 m scale and contact figure, with its own `idle` clip. The Eneolithic notes prefer this ENE person over PERSON r002. It is unmerged (PR open). |
| `art/returns/bronze-bohemia-opus-v2/WORK-001/r001/models/person_grinding.glb` | `40d836be…f0731c` | Source of the kneeling `grind` clip, retargeted onto the ENE person (same 23-bone rig and names). The clip is used in previews and contact checks only; no quern prop is shown. |
| `art/returns/bronze-bohemia-v1/HOUSE-001/r001/model.glb` (= `art/handoffs/bronze-bohemia-opus-v2/fixtures/HOUSE-001/model.glb`) | `14be154b…ccc88a` | Labelled scale stand-in for ENE-HOUSE-001, which has no model yet. |
| `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` | `f2be7a0f…e84706` | Hashed as a read reference only; the brief names it. It is not used in previews. |
| `art/handoffs/bronze-bohemia-opus-v2/fixtures/POT-001/model.glb` | `9ea20160…35120a0` | Hashed handoff fixture; not used in previews. |
| `art/returns/bronze-bohemia-v3/KILN-001/r001/asset.json` | `92eee8ad…86b2c4` | Read only, to keep this oven apart from a grated kiln (historical boundary). |

## Original work and third-party material

- All meshes, the procedural atlas and all scripts are original project work made for this job. The atlas is generated by `source/gen_atlas.py` into `source/textures/enepit_atlas.png`.
- No third-party meshes, textures, photos or fonts are embedded in the deliverables. Preview captions use the system Arial font for rendering only; it is not shipped.
- `incorporated_resources = []`.

## Tools

- Blender 5.2.3 LTS: bpy generator, glTF exporter and importer.
- Godot 4.5.1-stable: GL Compatibility renderer, driver “OpenGL API 4.1 Metal - 90.5”, Apple M1 Pro.
- ffmpeg 9.0.2.
- Python 3 with numpy and Pillow.

Agent: GitHub Copilot CLI, model Claude Opus 5.5 (self-reported).
