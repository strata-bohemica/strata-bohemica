# LAND-003 r001 — PROVENANCE

**Job.** LAND-003 r001, the memory-layer earthworks kit for all chapters (framework SITE-MEMORY-001). It is in the Early Bronze Age batch 1 proposal, which is not a frozen pack.

**Brief.** `art/briefs/eba-batch1/LAND-003.md` and `art/briefs/eba-batch1/README.md`.

**Contract.** `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`, with kit metadata spec 2.0. Input SHA-256 hashes are listed in `asset.json` under `input_hashes`.

**Status.** `provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null`. This is a technical return only; historical acceptance is a separate manager decision.

## Evidence used (E = bounded observation, as quoted in the brief and research note)

| ID / locator | Statement used | Label | How it is used in the kit |
|---|---|---|---|
| EP-S4 (Krištuf & Turek 2025, abstract only, via the framework `content/research/epochs/README.md` §3) | Round barrows are a new phenomenon of the 3rd millennium BC in Bohemia. Long barrows are ancestral monuments of the 4th millennium BC. | E | Justifies the existence of the `barrow_round_*` and `barrow_long_*` families. No dimensions come from this source. |
| EBA-S2 pp. 379–380 (Vondrovský et al. 2026, as quoted in the brief) | EBA burial mounds are characteristic of the Upper Vltava (about 40 sites) and the Upper Berounka. Lowland EBA cemeteries are flat-grave cemeteries; lowland mounds may have been erased by cultivation. | E | Historical boundary: the EBA chapter adds no barrow of its own. `barrow_round_ploughed` shows what ploughing does to a mound. |
| EBA-S1 p. 23 (Jiráň ed. 2008), also research note §3.5 | Klučov (Kolín district): a ditch up to 7 m wide and almost 3 m deep, with two east entrances. | E | Upper bound only. The open ditch is 5 m × 2.5 m (R) and stays inside it. The entrance gap is generic. Klučov is not used as a template. |
| EBA-S5 p. 63 (Švejcar et al. 2023, CC BY-NC-ND, cite/link only), also research note §2.6 | Chleby (Nymburk district): an early Únětice grave pit lies between the ditch and the palisade trench of an older early-Eneolithic enclosure (about 250 × 230 m, 12 ditch breaks) and cuts the palisade trench. | E | Re-staged **abstractly** in `previews/godot_learning_chleby_*`: a silted ditch, a dashed palisade line and a 2 × 1 m grave-pit outline. No remains are shown. The outlines are preview graphics, not kit geometry. No pixels or figures from the source were used. |
| Framework §1.1 and §1.5 rule 3; research note §2.5 and §2.6 | Zone F is the memory layer. Barrows and ramparts persist; post-holes and pits do not show above ground. | R framework | Defines the kit scope and its fresh vs eroded states. |

## Reconstruction choices (R) — all editable in `source/gen_land3.py`

**Barrows.**

- Every profile, height, spread, erosion stage, colour and vegetation state is R and follows the brief targets.
- Round barrow: 12 m / 1.5 m (fresh), about 13 m / 1.2 m (grassed), 16 m / 0.4 m (ploughed).
- Long barrow: 30 × 8 m trapezoid, 1.2 / 0.8 / 0.3 m.
- Long-barrow orientation follows the chapter convention: the wide, high end is at +X (east). This orientation is a kit choice, not a claim about any specific monument.

**Ditch family.** Open ditch 5 × 2.5 m. The ditch has an **inner bank**; the brief allowed "inner bank or palisade trench" and the bank was chosen.

**Corners.** 30° corners on a 22 m centreline radius. This is a kit-design choice: three corners make a rounded 90° turn.

**Entrance gap.** 4.8 m causeway with rounded terminals. This is generic and not taken from any one site.

**Ditch terminals.** The `ditch_terminal_start_*` / `ditch_terminal_end_*` chain caps are an extra, not requested by the brief.

**Rampart remnants.** 0.8 m (low, stony crest showing) and 1.5 m (overgrown, with opaque closed scrub clumps). They are meant for hillfort chapters, not EBA.

**Hollow ways.** 0.3 m and 1.0 m deep.

**Field balk / lynchet.** 0.4 m.

**Ruin mound.** A medieval-chapter mound with the rubble wall-lines of a 9 × 5.2 m building. Its geometry is independent of LAND-002.

## Placement and people (F)

- Which features exist on the ridge or spur, and when, is decided by each chapter's research. The kit itself is generic.
- The brief's EBA boundary: only a pre-existing round barrow (FEN, planned) and a silted older enclosure ditch (ENE, planned). Nothing new is built above ground by the EBA flat graves.
- The demo scenes use a **test ridge** built in the preview script (a flat crest with 10 % flanks). It is not LAND-001, and its placements are illustrative only.
- PERSON r002 figures are scale and contact fixtures, not depicted individuals.

## Original work and third-party inputs

**Original work.** Everything in `models/`, `source/` and `previews/` is original procedural project work made for this job:

- the generator;
- `paint_atlas.py` and the 256×256 atlas, a smooth palette field with no photo pixels;
- the check, preview and Godot scripts.

**Licence.** Unselected. This is a manager/owner decision; no public licence is granted.

**Third-party media incorporated.** None. Reference photos were not used as textures.

**Fixtures (read-only, not re-exported, not included in the GLBs).**

| Fixture | SHA-256 | Use |
|---|---|---|
| `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` | `f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706` | Copied unchanged into the scratch Godot project for scale and contact renders. Its `idle` frame 0 was evaluated in Blender for the sole contact check. |

**EBA-PERSON-001.** Not used. The brief explicitly asks for PERSON r002 on the crest and in the ditch floor.

**Software.** Blender 5.2.3 (with Khronos glTF I/O 5.2.41), Godot 4.5.1, Python 3.9.6, NumPy 1.26.4 and Pillow 11.3.0. These are tools only; their output is project work.
