No house plan of this period is known from Bohemia; both variants are reconstruction (R) after FEN-S1 p. 159.

# FEN-HOUSE-001 r001 — PROVENANCE

All output is a **provisional_reconstruction** with `scale_basis = project_fit`; `physical_dimensions_m` is **null**. No historical approval is implied: technical completion and historical acceptance are separate manager decisions.

Every Godot capture carries the caption "No house plan of this period is known from Bohemia; both variants are reconstruction (R) after FEN-S1 p. 159" and "PERSON r002 = stand-in, appearance pending FEN-PERSON-001".

## Evidence used (E) and how it was accessed

I did **not** re-read the primary publication for this job. Every E statement is taken from the brief `art/briefs/final-eneolithic-batch1/FEN-HOUSE-001.md` and the research summary `content/research/final-eneolithic/README.md` (§3.2, §3.3), which record their own reading of FEN-S1 with locators (printed pages). SHA-256 of both are in `checks/input_hashes.json`. No figure or photograph was measured; no reference image is cited by the brief and none was used for pixels or dimensions.

**FEN-S1:** Neustupný, E. (ed.) – Dobeš, M. – Turek, J. – Zápotocký, M. 2008. *Archeologie pravěkých Čech 4. Eneolit*. Praha: Archeologický ústav AV ČR. Cite only.

| Locator | Statement (as summarised in the brief) | Used for |
|---|---|---|
| FEN-S1 p. 22; pp. 125, 130 | No sources for younger-Eneolithic house architecture; houses and storage did not reach below ground; CW settlements built above ground | Surface-founded houses (floor at +0.03 m on the ground, no sunken floor); `house_trace` shows nothing dug |
| FEN-S1 pp. 149, 158 | Rectangular sunken features once read as dugouts were probably not a common dwelling type | No sunken huts in the kit |
| FEN-S1 p. 159 (author's hypothesis) | BB dwellings probably surface-founded, e.g. **log constructions** or **shallowly anchored post constructions** | House B (log) and House A (shallow posts, 0.35 m underground part) |
| FEN-S1 p. 159 (statement, citing Zápotocký 1960a, not read) | Post structures, perhaps houses, at Kozly | Context only |
| FEN-S1 p. 159 (distant comparator) | Csepel boat-shaped longhouse 16 × 6 m | **Not modelled** |
| FEN-S1 pp. 154, 158 | 1–3 sunken features per unit: large amorphous pits of many smaller bowl-shaped, uneven-bottomed pits, and small circular flat-bottomed pits | `pit_complex_*` and `pit_round_flat_*` (types only; sizes R) |
| FEN-S1 p. 162 | Settlement storage vessels average 16 l | Pot slots sized for POT-001 r001 (scale fixture) |

## Reconstruction (R) — editable design choices (`source/fen_house_params.py`)

- **House A (post, default).** 7.0 × 4.5 m outer; 7 wall posts + 2 gable ridge posts + 2 door jambs (11, Ø 0.2 / 0.14 m) set 0.35 m into the ground (modelled, hidden by the host ground); wattle-and-daub walls 0.16 m thick, 1.6 m high; gabled thatch 0.34 m thick, ridge top 4.0 m, eaves 0.42 m beyond the walls; door 0.8 × 1.6 m at x = 1.2 on +Z with a wattle leaf; beaten-earth floor at +0.03 m; plank sleeping bench at the −X end (top 0.40 m); central hearth slot; four pot slots along the +X wall.
- **House B (log, variant).** 5.0 × 4.0 m; 8 courses of Ø 0.24 m round logs saddle-notched at the corners, ends projecting 0.26 m; on 30 flat sill stones laid on the surface (9 per long side, 6 per gable end; tops 0.14 m); low 28° gabled roof of bark slabs on three purlins, weighted with four poles and a ridge log (ridge ≈ 3.0 m); door 0.8 × 1.4 m; same furnishing scheme.
- **Roof-off.** Hides roof, roof frame, gables, the upper wall band (above 1.0 m: `WallsUpper`/`PostsUpper`/`LogsUpper`) and the door leaf; same origin and footprint.
- **States.** Construction (posts up, rods half-woven, rod pile, daub heap); abandoned (door gone, sagging roof with holes, weeds); collapsed (roof fallen in as slabs, posts/logs leaning or lying, daub slumped); trace (7.2 × 5.2 m darker soil, 14 daub lumps, 16 charcoal flecks, 8 sherds, 3 rotting stumps at the surface, **no post-holes, no pits**). The decay sequence and its look are R.
- **Pits.** Round: 1.2 m Ø × 0.6 m, flat bottom, spoil ring with a flat crest; half-filled at −0.30 m with refuse; filled as a faint disc. Complex: 4.3 × 2.8 m, five merged bowls 0.35–0.9 m deep, stratified loess walls (topsoil 0.19 m over loess), flat-topped yellow loam spoil heap; wooden spade and wicker basket at the edge (fresh); weathered = slumped and silted (max 0.56 m); filled = dark patch. Functions (clay extraction; storage/refuse) are R.
- **Yard props.** Clay/daub heap, log seat; empty slots for DRYRACK-001, FENCE-001, QUERN-002 (anchors only).

## Fiction (F)

Which household lives where; clutter, hides and pot positions; the farmstead demo layout and the people placed in previews.

## Historical boundary — checked

No sunken floors, no post-holes in the trace state, no palisades, cellars, chimneys, windows, stone walls, upper storeys, painted walls or Csepel-type longhouses. CW early state: use the houses without the pits (`godot_farmstead_cw_ortho27_grid.png` shows that layout).

## Original vs third-party inputs

- **Original project work (this job):** all geometry (`source/fen_house_geom.py`, `source/gen_lib.py` adapted from the project's own ENE-HOUSE-001 r001 generator), the procedural atlas (`source/make_atlas.py` → `source/textures/fen_house_atlas.png`, fixed seeds, no photographic or third-party pixels), all scripts.
- **Licence:** unselected; manager/owner decision. **Incorporated third-party resources:** none.
- **Fixtures** were used **only** for scale/contact checks and previews; they are not returned. Copies lived in a scratch folder; the sources are unchanged. FEN-PERSON-001 had no branch on origin (`git ls-remote origin 'refs/heads/art/fen-person*'` returned nothing), so PERSON r002 is the labelled stand-in.

| Fixture (scratch name) | Source | SHA-256 |
|---|---|---|
| `person_r002.glb` | art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb (labelled stand-in: FEN-PERSON-001 had no branch) | `f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706` |
| `pot_r001.glb` | art/returns/bronze-bohemia-v1/POT-001/r001/model.glb | `9ea20160b718577e8091c6e91134b32bbd9c6e2379285f50371b756fe35120a0` |
| `house_r001.glb` | art/handoffs/bronze-bohemia-opus-v2/fixtures/HOUSE-001/model.glb | `14be154b4c679230e9f8c997b8a249d04aad6646846425f4a08a44e795ccc88a` |
| `kiln_hearth_base.glb` | art/returns/bronze-bohemia-v3/KILN-001/r001/models/hearth_base.glb | `2e12bf68e61480642433a85b1d4c949f23b7207032adbb00fcef2cbcef631de2` |
| `kiln_hearth_open_top.glb` | art/returns/bronze-bohemia-v3/KILN-001/r001/models/hearth_open_top.glb | `c13b6fe99d3921707dc4856dbad489f5118e84c7ace8690d7911324455467420` |
| `kiln_fire_embers.glb` | art/returns/bronze-bohemia-v3/KILN-001/r001/models/fire_embers.glb | `c9dfda43f5390b5fb305fcf36ad167fa0cf2062000eeb3b21267fdb37b9a5a82` |

The hashes of the brief, the batch README, COMMON.md, RETURN.md, the kit-asset template and the research READMEs are in `checks/input_hashes.json`.

## Museum use (T0 import)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24 that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated (`incorporated_resources` is empty). Reference photographs listed above were viewed only.
- **Models copied:** only the house models one epoch village needs for its first, empty step; the other models of this asset stay in the studio.
