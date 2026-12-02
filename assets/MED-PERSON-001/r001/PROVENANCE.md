# MED-PERSON-001 r001 — provenance

**Preview label:** “Villager, around 1320 — clothing reconstructed from wool finds and Bohemian drawings of about 1340; no village garments survive.”

Status: `provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null`. Original-project licence: **unselected**. No historical approval is implied.

## Boundary statement

- **No Bohemian village textile, garment or dress find was inspected.** Garment cut, length, fibre per garment, colour, layering, footwear, hair and head-covering rules are all **R** (reconstruction).
- The **Velislav Bible** (Prague, NK ČR XXIII.C.124) is an **elite Prague manuscript of about 1340 (date L = lead from secondary descriptions)**, about 20 years later than the scene label. Its drawings are comparators, not measurements. No pixels were copied into textures; the 256² palettes are flat colour fields.
- Body proportions, the 1.70 m height, skeleton, skinning rig, clips and `carry_anchor` are inherited unchanged from PERSON r002 (game-fit, not stature data).

## Evidence (E) — cited, bounded

| ID | Locator | What it supports here |
|---|---|---|
| MED-B6 | Blažková-Dubská 2008 (review of Březinová 2007), *Archeologické rozhledy* 60, **p. 164** | 285 textiles of the 13th–15th c. from the Czech lands are dominated by fulled/unfulled **wool**; linen survives badly (rarity ≠ absence); silk only at richer sites → wool tunics/gowns, linen veil and shirt edge (R choice per garment) |
| MED-B13 | Hoch – Staněk 2015, *Archaeologia historica* 40(2), **abstract** | Nearly 300 leather finds from Brno cesspits, almost all shoe parts, 13th–15th c. (Moravian town comparator) → low leather shoes |
| MED-B14 | Velislav Bible, **fol. 185r** (reference MB01) and **fol. 182r** (MB02); Commons scans, PD as asserted on Commons (see `content/research/medieval/references/CREDITS-B.md`) | 185r lower register (viewed): men in knee-length tunics pouched over a girdle, close hose (one pair green), low pointed shoes, bobbed hair, some beards; a woman in a long gown with head veil. 182r: short belted tunics. The upper register of 185r shows a martyrdom and was **not** modelled; haloes not used |
| MED-S2 | Klápště 2016, *Archeologické rozhledy* 68, **p. 128** | Large S-shaped temple rings date mid-12th–mid-13th c. → deliberately **absent** from the 1320 look |
| MED-B3 | Suchomasty, **p. 115** | Brass ring buckle Ø 3 cm — context only; fittings belong to MED-DRESSACC-001 and are not in the base mesh |
| MB08 | Maastricht 14th-c. leather turnshoes (Western comparator, CREDITS-B) | slight toe point (R) |

Research used: `content/research/medieval/people-crafts.md` §3 and §4.1–§4.2 (its R garment rules — men's hood/brimmed hat and women's apron are left to MED-DRESSACC-001 / not modelled; barefoot fieldwork is an allowed game option, not the default); reference MB01 viewed directly; `CREDITS-B.md` for MB01/MB02 status. Zone placement (zone B, lower-terrace village) follows the batch README table, which applies the framework in `content/research/epochs/README.md`. The economy research (`subsistence.md`, `crafts-exchange.md` on docs/economy-research) was not present at the given read path in this environment and was not consulted; nothing here depends on it.

## Reconstruction (R)

| Part | Choice |
|---|---|
| `person_med_a` “tunic and hose” | knee-length wool tunic, long sleeves slightly wide at the cuff (real thickness + cuff lining), girdled and **pouched over the girdle**; leather girdle as a non-metal garment band; off-white linen shirt edge at the neck; close hose to the thigh (no braies shown); low leather shoes with slight point; bob to the ears, short beard |
| `person_med_b` “gown and veil” | ankle-length wool gown, long fitted sleeves, woven girdle; off-white linen veil over the head falling to the shoulders (married-woman default); hair hidden; leather shoes |
| Shape keys | `hem_hitched` (a, b): hem tucked into the girdle for field work/harvest. `veil_off` (b): veil collapses into the hair cap and reveals two long braids (girls) |
| Palettes | a: undyed grey-brown tunic, dull olive-green hose (single accent, after MB01; not “Lincoln green”). b: muted woad-blue gown (accent), undyed girdle. c: faded madder red-brown tunic (accent), dark-brown hose. d: undyed grey gown, weld-yellow girdle (accent). No embroidery, stripes, checks, aprons, heraldic colours, fur trim, metal |
| Gown skinning | skirt skinned to thighs/shins with a flared hem so it swings in walk (stylised animation-fit) |
| Attachment nodes | `head_wear` (head), `belt_front`, `belt_side.L/R`, `waist_tuck` (pelvis), `shoulder_cape` (chest) — empty nodes, positions are game-fit |

## Fiction (F)

The four individuals, their palettes and pairing; the placeholder girdle buckle/purse/knife/keys/hood in `previews/placeholders_*.png` (preview-only helpers, labelled “placeholder, not MED-DRESSACC-001”).

## Inputs and hashes

Original project work: `source/gen_med_person.py` and the check/preview scripts (several adapted from PERSON r002 and SLAV-PERSON-001 r001 project tooling). No third-party media incorporated.

| Input | SHA-256 | Use |
|---|---|---|
| PERSON r002 `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` | f2be7a0f…4706 | parity baseline, 1.70 m fixture |
| PERSON r002 `source/gen_person.py` | 61b95fd8…2928 | copied unchanged to `source/gen_person_r002.py`; executed for rig, skin weights, clips and anchor |
| POT-001 fixture `art/handoffs/bronze-bohemia-opus-v2/fixtures/POT-001/model.glb` | 9ea20160…20a0 | carry contact |
| HOUSE-001 fixture `art/handoffs/bronze-bohemia-opus-v2/fixtures/HOUSE-001/model.glb` | 14be154b…c88a | village views, **scale only — not a medieval house** (MED-FARMHOUSE-001 not merged) |
| NEO/EBA/LT/SLAV-PERSON-001 r001 `person_*_a/b.glb` from unmerged branches `origin/art/neo-person-001-r001@fb789d60`, `eba-…@fded89f6`, `lt-…@6ba3a730`, `slav-…@0ea85e59` | (branch commits) | read-only ortho-16 comparison only; not incorporated |

Full hashes are in `asset.json` (`fixtures_used_not_incorporated`, `models[].sha256`). MED-POTTERY-001 (`pitcher`) was not merged, so the carry contact is reported with POT-001 only.
