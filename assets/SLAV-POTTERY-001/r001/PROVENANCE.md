# SLAV-POTTERY-001 r001 — provenance

**Label:** “Prague-type pottery — forms and sizes after finds from Libice and Kolín; other sizes are reconstruction.”
**Phase:** hand-made, undecorated phase I; decoration excluded.

Status: `provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null` (composite kit; the measured Libice / Senica values are recorded below and in `checks/dimension_table.json`). No historical approval is implied. Original-project licence: **unselected** (manager / owner decision).

## Inputs read

| Input | Use |
|---|---|
| `art/briefs/slavic-batch2/SLAV-POTTERY-001.md`, `README.md` | Brief, shared rules, metal and look rules |
| `art/handoffs/bronze-bohemia-opus-v2/COMMON.md`, `RETURN.md`, `templates/kit-asset.json` | Contract, kit spec 2.0 |
| `content/research/slavic/people-crafts.md` §1.1, §4.3, §4.9, §10 | Source register and pottery findings (research B) |
| `content/research/slavic/settlement-subsistence.md` §3.2–3.3 | Oven corner, hearthside vessel sunk into the floor (research A) |
| `content/research/epochs/README.md` | Continuity framework, zones (pots: zone B, lower terrace; urn: zone D via SLAV-BURIAL-001) |
| `origin/docs/economy-research: content/research/economy/crafts-exchange.md` §2.2 | Pottery breakage / discard background (Bronze Age; context only, not used as Early Slavic evidence) |
| Reference images SB01, SB02, SB03, SB05, SB09, SB10 (viewed) | Comparators for profile character, surface colour and firing clouds, tray shape. **No pixels copied**; the texture is procedural |
| LT-POTTERY-001 r001 (origin/art/lt-pottery-001-r001) | Pipeline scripts adapted (same project) |

SHA-256 of every input and fixture: `checks/input_hashes.json`.

## Evidence (E), reconstruction (R), fiction (F)

### E — bounded source observations used

| Statement | Source / locator | Where used |
|---|---|---|
| Libice house 17 pot 1: H 25.8–25.9 cm, rim Ø c. 13.7, base Ø 9.6–10 | SLAV-B2 p. 172 | `pot_vase_l`, `pot_sunk_floor`, `pot_burnt_deformed` |
| Libice house 17 pot 2: H 19.6–20.1, rim c. 15.3, base 10–10.5 | SLAV-B2 p. 172 | `pot_vase_m`, `pot_vase_urn` |
| Libice house 17 low wide pot 3: H 14.9–15.3, rim 13.7–14.8, base 8.1–8.3 | SLAV-B2 p. 172 | `pot_wide_s` |
| Libice feature 128 squat pot: H 11.1–11.4, rim c. 13, base 8.2–8.5 | SLAV-B2 p. 165 | `pot_squat_s` |
| Senica cup (Slovak comparator): H 7.9, rim 8.5, base 7 | SLAV-B7 p. 393 | `cup_small` |
| Hand-made; coarse sandy fabric with small stones and some mica; uneven bumpy surface, smoothed; sometimes red-brown slip; undecorated | SLAV-B2 pp. 165, 172, 181 | fabric, grit and mica glints, slip patches, no decoration |
| Slender vase-shaped and bulbous compressed forms; rims low, vertical or slightly everted; shoulders rounded; bases flat, often set off like a foot; one bowl fragment with inturned rim | SLAV-B2 p. 181 | profiles, foot, `bowl_inturned` |
| No potter's wheel; comb decoration only in later features | SLAV-B3 p. 162 | no rilling, no comb lines |
| Plate rims, a plate or roasting-tray fragment, bases thickened “like a cauldron”, a fingerprint inside a base (Kolín) | SLAV-B1 p. 162 | `plate_flat`, `tray_roasting` (type), 9–10.5 mm bases, fingertip impression in the inner-floor swatch |
| Trays for roasting grain at Roztoky; firing 550–850 °C | SLAV-B8 abstract | `tray_roasting` (type), Grain state |
| Stone ovens and the vessels sunk into the floor connected with them are regular house contents (Roztoky) | SLAV-B4 p. 123 | `pot_sunk_floor` |
| A hearthside vessel sunk into the floor near the oven is common at Roztoky | SLAV-S1 p. 421 (research A) | `pot_sunk_floor` |
| Štítary house 520: lower part of a vessel sunk into the floor right of the oven mouth | SLAV-S3 p. 373 (research A) | position in the household still |
| Fingertip smoothing stripes with blurred papillary lines (Slovak comparator) | SLAV-B7 pp. 392–393 | smudge texture |
| Chaff impressions concentrated on bases; poorly fired, crumbly, black in the break, brownish outside (Moravian comparator) | SLAV-B6 p. 428 | base swatch, sherd break swatch (black core, brown skin) |
| Comb-decorated sherds are later / a minority | SLAV-B6 pp. 429–430 | decoration excluded |
| Libice house 17 burnt with three restorable pots on the floor | SLAV-B2 (README anchor; pp. 161–172) | `pot_burnt_deformed` situation |
| Radim urn “ca 600 AD” (museum caption) | SB01 caption, **L** | urn context only |

### R — reconstruction choices (editable)

- Every profile beyond the three measured values per pot: maximum diameters (vase_l 0.197 m in the upper third, vase_m 0.181, wide_s 0.171, squat_s 0.158, cup 0.097), shoulder and neck curves, rim lip flare (~3 mm), foot set-off (~1.8 mm at 6.5 mm height).
- Wall thickness 5–7 mm, base 7–10.5 mm, plate 15 mm floor, tray 20 mm floor and ~36 mm rim.
- Hand-made asymmetry: rim radius ± 3–5 mm, rim height variation 1–4 mm, ≤ 0.6° rim tilt, 1–2 mm upper-body lean, body waviness and lumps (fixed seeds).
- `bowl_inturned` Ø ~0.20 m; `plate_flat` Ø 0.30 m; `tray_roasting` 0.61 × 0.51 × 0.07 m with rounded corners (SB10 shape, a later 8th–9th c. comparator; only the type is attested for the scene).
- Colours and texture: gritty grey-brown, red-brown slip, firing clouds, soot band (Sooted), grain layer (Grain), fire damage (blackened and oxidised patches, crack, spalls) — procedural stylisation.
- `pot_sunk_floor`: which pot is sunk (pot_vase_l as the brief asks), complete pot rather than the lower part, rim ~0–4 mm above the floor, packed-clay collar.
- `pot_vase_urn`: a flat stone slab lid (Ø ~0.20 m, 20 mm).
- `pot_burnt_deformed`: slump 3 %, lean 1 cm, bulge, rim break and crack.
- `sherd_scatter`: 15 curved sherds and one base fragment over ~0.86 × 0.60 m.
- Anchors `carry_grip` at half height on the axis (POT-001 convention) and the generalised carry adapter (lift = carry_grip.y + 0.02).

### F — fiction

- Who owns which pot, what is cooked or stored, placement in the household still, the villagers and the head-carrying action (a game-fit clip of the shared rig, not a documented technique).

## Original and third-party inputs

- **All models, the atlas and all scripts are original project work** generated by `source/gen_slav_pottery.py` (fixed seeds). No third-party meshes, textures or photos are incorporated (`incorporated_resources: []`).
- Reference photos SB01–SB10 are CC BY-SA 4.0 Commons images listed in `content/research/slavic/references/CREDITS-B.md`; they were only looked at. Museum stands and labels in them were not modelled.
- Pipeline scripts were adapted from the project's own LT-POTTERY-001 r001 and POTTERY-003 r001 returns (see asset.json `adapted_project_code`).

## Fixtures (read-only, never re-exported)

| Fixture | SHA-256 | Use |
|---|---|---|
| SLAV-PERSON-001 r001 `models/person_slav_a.glb` (origin/art/slav-person-001-r001 @ 0ea85e5, PR #198, not merged) | c525090a4be054f4bb0e039594d206d45faa631a1fcb0620a2530a616cbcf9ee | standing villager, scale in all stills |
| SLAV-PERSON-001 r001 `models/person_slav_b.glb` | 5f1b636fefbd0a54bfe6910b1e16de2301b1f2036354b80a9f70917009e79481 | carrying villager (carry_walk) |
| SLAV-PERSON-001 r001 `source/glb_eval.py` (unchanged from PERSON r002) | 20811b24779509a0a8126ef8cfbf0b2d28a1542dd2ba796b0984a7897226e185 | imported (not copied) by `source/carry_contact.py` |
| KILN-001 r001 `hearth_base.glb`, `hearth_dome_top.glb`, `fire_embers.glb` | see `checks/input_hashes.json` | **labelled stand-in** for the Early Slavic corner stone oven (batch-1 SLAV-OVEN-001 / SLAV-HOUSE-001 not merged); not an Early Slavic oven |
| PERSON-001 r002 `model.glb`, POT-001 `model.glb` | see `checks/input_hashes.json` | hashed for reference (rig parity and the POT-001 adapter rule); not rendered |

No HOUSE-001 is shown: the household still uses a preview-only loess floor patch without walls, so no Bronze Age house is implied to be Early Slavic.

## Museum use (SB-142)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24, SB-097, that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated. Material listed above as taken from other studio branches is the project's own work from the same project, not a third-party resource.
