# PERSON-VAR-001 r001 — provenance

## Status

PERSON-VAR-001 r001 is a draft with two rigged inhabitant variants, a child and an elder, built on the accepted PERSON-001 r002 rig. `historical_status = provisional_reconstruction`, `scale_basis = project_fit`, `physical_dimensions_m = null`. Neither variant depicts a documented person, age group, garment, hairstyle, gait or carrying technique. Technical completion is not historical approval. Integration and acceptance stay with the manager.

## Author, tools and licence

- **Author:** GitHub Copilot, an autonomous AI modelling agent dispatched as the "Opus 5.5" modeller slot. The model identity is as stated by the dispatching harness and cannot be verified from inside the session. All geometry, weights, clips and palette come from the r002 procedural generator, edited for this job (`source/gen_variants.py`). Inspection and preview scripts were adapted from r002 or written new.
- **Tools actually used:** Blender 5.2.3 LTS with Khronos glTF Blender I/O v5.2.41; Godot 4.5.1.stable.official.f62fdbde1 (headless import/state checks and windowed GPU captures, `gl_compatibility`/`opengl3`, adapter "Apple M1 Pro", OpenGL 4.1 Metal - 90.5); Python 3.9.6 with NumPy 1.26.4 and Pillow 11.3.0; FFmpeg 9.0.2; macOS 26.7.1.
- **Licence:** not selected. Original project work; the owner/manager decides. No public licence is granted.

## Evidence labels

| Element | Label | Basis / locator |
|---|---|---|
| A household includes more than adults (motivation for child/elder variants) | E (model input) → R | S22 = Šálková et al. 2022, *Sci Rep* 12:20323, Table 2 p. 11. "People at one moment ÷ houses at the same time" = 5.0 people per house, an implied model assumption, not an observation. Read via `content/research/economy/subsistence.md` M10 and §2.11 (branch `docs/economy-research`, commit d8918fd). Ages are not given. |
| Ages, age roles, child labour, elders | none inspected → R/F | `subsistence.md` §2.11: "Age and sex labour division, child labour, elders: nothing inspected. R/F." |
| Child stature ~1.15 m, ~6 heads tall; elder ~1.62 m with slight stoop | R | Game-fit choices for readability beside the 1.70 m r002 adult. No skeletal or stature source was consulted. |
| Grey hair, tunic tones, no hair knot for the child | R/F | Readability choices; not dress evidence. |
| Belted knee-length tunic, leg wraps, shoes | R (inherited) | r002 design, reused unchanged. |
| Gaits, speeds, follow_walk reach, elder head carry | R/F | Game motion design. The elder carry reuses the r002 adapter rule with the actual POT-001 fixture. |
| Placement of people in previews | F | Preview composition only. |

`crafts-exchange.md` was searched for dress, textile, child, age and garment terms, and the §2.3 "Clay weights and textiles" lines found were read. It gives no dress, age or stature information that could be applied to these models, so nothing was taken from it.

## Inputs (read-only; hashes also in `checks/input_hashes.json`)

| Repository file | SHA-256 | Use |
|---|---|---|
| art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb | f2be7a0f948e554974e2fb76aeda1fa583a8a4f4fe755c8469a0dbf46ae84706 | Actual 1.70 m adult: rig-parity reference and line-up/village scale previews. Not modified, not shipped. |
| art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/source/gen_person.py | 61b95fd808f6ed48f1beab43299ac00b6d71985a3bb9bf1496cabef5a1d32928 | Copied and edited into `source/gen_variants.py` (mesh, rig, weights, solver, gait kept). |
| …/r002/source/inspect_glb.py | 8c0c8e6fd421451c852e6b54a6174b1280d19a48fb8024ca5f452c5a7b625ee2 | Copied; only the docstring changed. |
| …/r002/source/glb_eval.py | 20811b24779509a0a8126ef8cfbf0b2d28a1542dd2ba796b0984a7897226e185 | Copied and adapted: `--gait`, key-rate-aware sampling, carry check only when present. |
| …/r002/source/verify_reimport.py | 5d1c2da48e0904dc2aeb1e674b4ecca3546990a2cdc28857ac87a829e2688059 | Copied; docstring and output file name changed. |
| …/r002/source/godot_check.gd | 62f845bcf83f6d6e411bcc8c8fb24ef021c62d984c7fb28cb0ab89722241273e | Copied and parametrised by file; rig parity with r002 added. |
| art/handoffs/bronze-bohemia-opus-v2/fixtures/POT-001/model.glb | 9ea20160b718577e8091c6e91134b32bbd9c6e2379285f50371b756fe35120a0 | Elder carry contact and previews only. Not in any exported GLB. |
| art/handoffs/bronze-bohemia-opus-v2/fixtures/HOUSE-001/model.glb | 14be154b4c679230e9f8c997b8a249d04aad6646846425f4a08a44e795ccc88a | Village-angle preview only. |
| art/briefs/economy-batch6/PERSON-VAR-001.md | 2184bd19ee4c867655f502644f9717106fdb59820ed45c1f818fb4f5eabe13db | Brief |
| art/briefs/economy-batch6/README.md | c8dc1d65e6b6989548e3e96a57f6cfa57698a3dda153e1ebdea80ecdced5a0eb | Batch rules |
| art/briefs/economy-batch4/README.md (work4 checkout) | fe88072c86fc805aa2cdc925cfc6453544d2addea0f8c3003cba8163829f40ec | Shared and character-motion rules |
| art/handoffs/bronze-bohemia-opus-v2/COMMON.md / RETURN.md / templates/kit-asset.json | 8e22c54c… / 5a54eec9… / 2e49186c… (full in checks/) | Contract and metadata template |
| content/research/economy/subsistence.md (econ checkout, docs/economy-research) | abc5b0d656dc8cdd62717e94d383f9d585fdcc3fec2ba9c0483a8b2b95232c6d | Demography evidence limits (M10, §2.11) |
| content/research/economy/crafts-exchange.md | ba23b7f986b7e8a0cd7a6f1938605433aed90f035b9c64ec410d8f5d6f41d178 | Read; nothing applicable |

No reference images are cited by the brief, and none were used.

## Outputs

| File | SHA-256 |
|---|---|
| models/person_child.glb | 0c3477f9fb558fba91c67dfa078682c4d642a61487ce54ea9eccbceb4f6e0a20 |
| models/person_elder.glb | 6ef446e395764afde8b020996476c6ddd282f4a6d722882d06499928c0f7d290 |
| source/person_var_palette.png (= embedded image in both GLBs) | 988cfdc5b8bb6ebd5d2ad14c9805a09a05ed918989088a19d8371b145a0e8a88 |

## Incorporated resources

- PERSON-001 r002 generator, mesh, rig, weights, palette layout and check scripts. Project-internal private material, licence unselected. Modified as described in CHANGELOG.md and source/README.md.
- POT-001 and HOUSE-001 r001 fixtures. Project-internal. Used for contact checks and previews only; not exported.
- No third-party media, photographs, fonts in models, or downloaded assets. The preview sheet labels use the macOS system Arial font, rendered into the PNGs by Pillow; no font file is shipped.
