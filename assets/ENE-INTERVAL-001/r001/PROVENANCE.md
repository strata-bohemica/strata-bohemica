# PROVENANCE — ENE-INTERVAL-001 r001

The brief is `art/briefs/eneolithic-batch2/ENE-INTERVAL-001.md`. The research is `content/research/eneolithic/README.md` §2.5 (zone F), §2.6 (interval text) and §3.5. Status: `provisional_reconstruction`, `scale_basis = project_fit` and `physical_dimensions_m: null`. No historical approval is implied.

## Evidence (E / R / F)

| Item | Class | Source / locator |
|---|---|---|
| Funnel Beaker dates, Kolín area, 3900/3800–3500/3400 BC. Used for `State_BarrowUse`, `State_DitchOpen` and the cue text | **E** | ENE-S3 p. 45 |
| Baden culture c. 3400–3100 BC. Used for the `State_BadenHollows` date band | **E** | ENE-S2 p. 368 |
| Řivnáč radiocarbon dating, which gives "around 2900 BC" for the spur states | **E** | ENE-S1 p. 97 |
| Long barrows not used for further burials for c. 1000 years, which gives the `State_TimberRotting` → `State_Eroded` timing | **E** | ENE-S4 pp. 205, 209 |
| Kolín I-9: a Řivnáč sunken house c. 1.5 m from a long-barrow enclosure, dating "indirect and uncertain". Motivates `view_barrow` and the "new village on old land" reading | **E** (the authors' caveat) | ENE-S3 p. 124 |
| Denemark shoe-last adze, probably brought from a Neolithic settlement. The basis of `old_adze` and `find_pick_up` | **E** for the find, **R** for the scene | ENE-S1 p. 107 |
| Unfinished ditches show haste (context for clearance before trench cutting) | **E** (author's reading) | ENE-S1 p. 102 |
| Nothing above ground persists from the Neolithic; no rondel | **R** | research §2.6 citing framework §1.5 |
| Ditch size. DitchOpen: 5.0 m top, 1.2 m floor, 1.8 m deep, trapezoidal, spoil bank 1.2 m. Within the Cimburk 4–5 m / 1.5–2 m range and the Šťáralka range | **R** within E ranges | ENE-S1 p. 65; ENE-S3 p. 126 (research §3.5) |
| Every decay, silting and grassing stage of the longhouse, barrow timber and ditch, with their look and timing | **R** | — |
| Baden phase shown only as three faint grassed hollows and sherds in a molehill. No Baden asset and no Baden people | **R** | brief |
| Spur scrub (hawthorn, blackthorn, young oak) on thin soil over the ENE-SETTLE-001 outcrops; cleared before the trench was cut; two brush heaps; peg line | **R** | brief; outcrops/palisade line from ENE-SETTLE-001 |
| All motions: `brush_drag_*`, `find_pick_up`, `look_over_land` | **R** | brief |
| That it happens on this spur; the people; the season and day | **F** | — |
| Preview demo layout (kit positions, camera path, villagers) | **F** (preview only) | `source/demo_layout.py` |

**Excluded, as the brief requires:** human remains, opening the barrow, burial in the old mound, a rondel, Baden or Funnel Beaker people, and any "return" of the same village. No comparator images were used; no EN image shows a ruin or clearance.

## Original work and inputs

- **Original (this job):** all geometry, produced by `source/gen_interval.py` and `meshkit.py` (procedural Python that writes GLB directly). Also the atlas `source/textures/ene_interval_atlas.png`, painted procedurally by `gen_textures.py` with no photo or third-party texture input. Also the new clips, produced by `gen_person_clips.py` with its own IK and keyframes. The own-work licence is **unselected** (manager/owner decision).
- **Project-internal inputs.** These are unmerged PR branches, fetched read-only from origin. The files are not re-exported; they are referenced through `Instance_*` slots.

| Dependency | Branch @ commit | File | sha256 | Use |
|---|---|---|---|---|
| LNE-HOUSE-001 | art/lne-house-001-r001 @ ef4f26a | lnehouse_decay.glb | 7de2285ac73079a3e89035e78ca20159cd91bee8adb066066b2edcef36752ea8 | `State_Decay` slot (proxy shipped) |
| ENE-LONGBARROW-001 | art/ene-longbarrow-001-r001 @ a9a5071 | longbarrow_kolin_use.glb | 0b2ac01240cbfe212a2bdbdf48e88210cd4e9e5e678f8c91f9bdfd8d6c5b2fdb | `State_BarrowUse` slot; footprint/anchors |
| ENE-LONGBARROW-001 | same | longbarrow_kolin_eroded.glb | e0fc0f6882621536ca3f3868b44a8dce1d8b314cb3edb7fe38f4d0e9bbcb300c | `State_Eroded` slot |
| ENE-PALISADE-001 | art/ene-palisade-001-r001 @ 0be594f | palisade_10m_trench.glb | b9449cb25cce81a489fb7e5805965be31e7bc609a5ed351e7f1a04756552fe87 | 4 slots in `State_PalisadeTrench` |
| ENE-PALISADE-001 | same | palisade_10m_halfbuilt.glb | 50016c1b200a7b1f2c06b8425e2832c45131e38c44c33cb9e412da0006de0d36 | 4 slots in `State_PalisadeHalfbuilt` |
| ENE-SETTLE-001 | art/ene-settle-001-r001 @ 609d0d7 | layout_acropolis.glb | 2063bc1e40512f11361c071300d224ea10c51bb1e05ebee367c24994549707a4 | palisade_line / outcrop reference (continuity) |
| LAND-003 | art/land-003-r001 @ 9c0fe99 | ditch_segment_silted.glb | 28d46ef0ea98b4f9ab8f34ceb8cd5d00df43bfcb9a45944489cc008449731c2a | DitchSilted profile reference (continuity) |
| ENE-PERSON-001 | art/ene-person-001-r001 @ 802aeed | person_ene_a.glb | 7137c3bf241c49600d42a28aaf49ba57137bd1decb2d0ff001cf0063103f199e | body, skin, 5 original clips of `person_interval.glb` |
| ENE-TOOLKIT-001 | art/ene-toolkit-001-r001 @ 7f17d15 | axe_spilite_hafted.glb | 603a9723995f16fe9d61de34d5d0f1543d116a70b56f05f1cc21ca3f2330307a | reference only (retarget note) |

- **Vendored parameter files** (read-only copies, imported so that footprints match):
  - `source/vendor/ene_longbarrow_params.py`, from ENE-LONGBARROW-001 `source/lb_params.py`.
  - `source/vendor/ene_settle_layout.py`, from ENE-SETTLE-001 `source/generator/layout.py`.
  - `source/vendor/glb_eval.py`, from ENE-PERSON-001.
- **Fixture (previews only):** `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb`, the 1.70 m character on main. sha256 `f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706`.
- **No third-party assets, fonts or textures** are inside the GLBs. The preview labels use macOS system Arial in the PNG composites and Godot's default font in the renders; neither is shipped.
