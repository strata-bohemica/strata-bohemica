# SLAV-IRONKIT-001 r001 — provenance

**Job.** Scarce iron and stone: knives, axe, adze, awl, rings, whetstone, pounder (`art/briefs/slavic-batch2/SLAV-IRONKIT-001.md`, Early Slavic batch 2 — a proposal, not a frozen pack). Contract: `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`, kit metadata spec 2.0.

**Status.** `provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null` (composite kit). Technical completion and historical acceptance are separate manager decisions. No historical approval is implied.

**Scene label (brief).** “Iron was scarce — knife and whetstone after Senica (Slovakia, 6th c.); other tools reconstruction.”

## Evidence used (E / R / F)

Source IDs are those of `content/research/slavic/people-crafts.md` §1.1. Only the page locators quoted in the brief and the research note were used. I did not re-open the original articles.

| Source | Locator | What it supports here | Label |
|---|---|---|---|
| SLAV-B7 Farkaš – Choma – Jelínek 2021, Senica (Slovak comparator) | p. 394 | Iron knife: pointed blade with one convex and one concave side, tang broken, preserved L 8.2 cm, H 1.4 cm, thickness 0.4 cm; “the knife had a convex blade”. → `knife_convex` blade height max 14.3 mm, spine 4.0 mm (measured, `checks/dimensions.json`). | E |
| SLAV-B7 | p. 394 | Open eyelet of rectangular iron wire with hammered tips, 3.9 × 3.2 cm, wire 0.6 cm. → `ring_wire_set` eyelet 38.9 × 31.9 mm, wire 6 × 6 mm, flattened tips. | E |
| SLAV-B7 | p. 394 | Rusty sandstone whetstone, slightly convex upper side, ground vertical sides, 8.5 × 6.8 × 4.4 cm. → `whetstone` 85.0 × 68.0 × 44.0 mm. | E |
| SLAV-B3 Profantová 2005, Roztoky | p. 162 | One ring among unidentifiable iron fragments from four houses → two small wire rings (size **R**). Stone pounders from three features; stone mostly local, one gneiss from ≥ 30 km → `pounder_stone` as a river cobble (shape and size **R**). | E (presence) / R (form) |
| SLAV-B10 Vích et al. 2021 | p. 370 | Tool forms reached their functional shape in the Late Iron Age and changed little → La Tène-like knife/axe silhouettes are acceptable as **references** only. | E (statement) |
| Research note §4.4, §4.7, §4.8, §9 | — | Iron objects are few and small; axe (shaft-hole, R form), adze and wooden containers are R; no forge, no weapons, no La Tène shears/saws/chains/keys/locks. | R |
| SB04, SB08 (Commons, CC BY-SA 4.0) | captions | Iron blades among cremation-grave goods; burnt and corroded; captions only. Viewed as comparators; **no measurements and no pixels taken**. | L |

**R (reconstruction, editable):**
- `knife_convex` blade length 0.110 m (brief range 0.10–0.12 m; the Senica fragment is broken). Also the wooden handle (0.090 m), the leather sheath and its slotted hanger strap.
- `knife_small` (blade 0.080 m from the brief, antler handle, thong loop).
- `axe_shafthole`: narrow head with eye block, 0.163 m poll to edge, 0.076 m edge, 0.60 m haft.
- `adze_iron`: socketed transverse blade with a 0.052 m edge on a knee haft, handle 0.40 m, knee 110°.
- `awl_bone_handle`, the two small rings, and the pounder's size and pecked end.
- Colours and materials. Iron is dark grey-brown with a lighter ground edge, never orange rust.

**F (fiction):**
- Who owns which tool, and where the tools lie or hang.
- The interior post with pegs (`toolrack_slav`).
- Every layout in the village and interior previews.

**Scarcity rule (brief, written into `asset.json`).**
- One knife per adult.
- One axe and one adze per two houses.
- No swords, spears or sickles in this job.
- Also no shears, saws, chains, keys, locks or weapons.

## Fixtures and inputs (read-only; SHA-256)

| Fixture | Use | SHA-256 |
|---|---|---|
| SLAV-PERSON-001 r001 `models/person_slav_b.glb`. Fetched from `origin/art/slav-person-001-r001` @ `0ea85e59`, “Return SLAV-PERSON-001 r001 (Early Slavic batch 2)”, extracted read-only into the scratch folder. | Knife in `hand.R` (`work`), sheathed knife at `belt_side.R`, village and interior figures | `5f1b636fefbd0a54bfe6910b1e16de2301b1f2036354b80a9f70917009e79481` |
| SLAV-PERSON-001 r001 `models/person_slav_a.glb` (same commit) | Contact check only (same rig and hands; has its own knife on the left hip, so it is not shown with a second knife) | `c525090a4be054f4bb0e039594d206d45faa631a1fcb0620a2530a616cbcf9ee` |
| PERSON r002 `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` | 1.70 m scale figure in the village and interior previews; belt and hand contact check (its `belt_side.R` is recreated at the SLAV-PERSON-001 offset) | `f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706` |
| HOUSE-001 `art/handoffs/bronze-bohemia-opus-v2/fixtures/HOUSE-001/model.glb` | **Scale stand-in only.** The batch-1 Early Slavic sunken house was not merged when this job ran. A preview-only shader cuts the house away for the interior still. This is not an Early Slavic house. | `14be154b4c679230e9f8c997b8a249d04aad6646846425f4a08a44e795ccc88a` |
| POT-001 fixture | Copied into the check project; not rendered | `9ea20160b718577e8091c6e91134b32bbd9c6e2379285f50371b756fe35120a0` |

**Unchanged project code copied into `source/`.** These are used for the person contact checks; they are project material, not third-party:
- `glb_eval.py` (PERSON r002 / SLAV-PERSON-001 independent glTF evaluator), SHA-256 `20811b24…e185`;
- `garment_check.py` (SLAV-PERSON-001 r001 crossing test), SHA-256 `6fe820a5…6ebc`.

## Original work and third-party media

- All geometry, the 256² atlas (`source/ironkit_atlas.png`: flat colour cells written by the generator) and every script are original project work for this job.
- No third-party textures, models or pixels are incorporated (`incorporated_resources: []`).
- Licence of the original work: **unselected** (owner's decision).

## Museum use (SB-142)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24, SB-097, that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated. Material listed above as taken from other studio branches is the project's own work from the same project, not a third-party resource.
