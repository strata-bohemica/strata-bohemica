# ENE-TEXTILE-001 r001 — provenance

This is a Řivnáč-culture clay textile tool kit: spindle whorls, a spool, three weight types, a 12-weight loom row and a dressing basket. It is a game prop set for Eneolithic batch 1 (a proposal, not a frozen pack). It is **not** a historical approval.

## Brief and contract

- **Brief:** `art/briefs/eneolithic-batch1/ENE-TEXTILE-001.md` plus the shared rules in `art/briefs/eneolithic-batch1/README.md`.
- **Research:** `content/research/eneolithic/README.md` §3.12–3.13; `content/research/epochs/README.md`.
- **Contract:** `art/handoffs/bronze-bohemia-opus-v2/COMMON.md` and `RETURN.md`, followed as if this job were in that pack, with kit spec 2.0 (`templates/kit-asset.json`).
- **Input hashes:** `checks/input_hashes.json` holds the SHA-256 of every input, including the fixtures with their source commits.
- **Missing research:** the economy research files named in the assignment (`content/research/economy/subsistence.md`, `crafts-exchange.md`) were not in the checkout. They were not used.

## Evidence labels

**E** = bounded observation from an identified source. **R** = reconstruction or inference. **F** = fiction or placement.

| Feature | Label | Basis |
|---|---|---|
| Spindle whorls are frequent; spools; spherical, cylindrical and conical weights; all relate to textile production | E | ENE-S1 p. 106 (research §3.12, §3.13) |
| Wool much used, as many clay whorls suggest | E (author's inference) / R | ENE-S1 p. 19. Only affects the off-white yarn colour, which is R |
| Heavy "bombastic" whorls in the Cham culture | E, contemporary comparator (not Řivnáč) | ENE-S1 p. 113. `whorl_heavy` follows it as R |
| Whorl forms (biconical, flat, truncated-conical), sizes Ø 0.035 / 0.045 / 0.06 m, hole Ø ~9–10 mm | R | Brief sizes; hole sized to SPIN-001's shaft |
| Spool: 0.06 m, waisted, solid | R | Brief size. No perforation is modelled because none is reported in the inspected text |
| Weights: 0.086–0.100 m, one transverse perforation near the top (Ø ~11.5 mm, 8 facets) | Types E; everything else R | Brief: 0.08–0.10 m with a perforation near the top |
| Hanging the weights on an upright warp-weighted loom; warp bundles, tie loops, heading band | R | Brief: "their use on an upright loom is R". The source also leaves net weights or other uses open |
| Row geometry (2 ranks × 6, pitch 0.105 m, ties at y 0.33) | F/R fit | Read from LOOM-001 r001 (`gen_report.json`, `loom_frame.glb` @ 54f0601d) |
| Basket (coiled, stylised) and its contents | R/F dressing | — |
| Colours: buff, grey-brown, dark and orange-fired clay | R (stylised) | Brief: fired clay, buff to grey-brown |

### Not modelled, by design

- No flax-processing chain.
- No Bronze Age truncated-pyramid weights (LOOMWEIGHT-001 is not used in this chapter).
- No metal.

## Comparators (viewed, not copied)

- **EN13:** Cham culture pottery and tools, Museum of Western Bohemia (Wikimedia Commons, Zde, CC BY-SA 4.0). Cham, not Řivnáč.
- **MC11:** spindle whorls, Neolithic to Bronze Age, City of Prague Museum (Wikimedia Commons). General whorl proportions only.

No image, texture or mesh from any reference was incorporated. The atlas is painted procedurally by `source/gen_textile.py`.

## Fixtures (read-only; copied into a throwaway Godot project)

| Fixture | Source |
|---|---|
| `loom_frame.glb` | LOOM-001 r001, `origin/art/loom-001-r001` @ 54f0601d (unmerged) |
| `spindle_whorl.glb`, `person_spinning.glb` | SPIN-001 r001, `origin/art/spin-001-r001` @ f96d8fa9 (unmerged) |
| `person_ene_a.glb` | ENE-PERSON-001 r001, `origin/art/ene-person-001-r001` @ 802aeedc (unmerged) |
| `sunken_4x4_roofoff.glb` | ENE-HOUSE-001 r001, `origin/art/ene-house-001-r001` @ c9d20efb (unmerged) |
| `person_r002.glb` | `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb`, the 1.70 m scale fixture |

## Tools

- Blender 5.2.3 with glTF I/O 5.2.41.
- Godot 4.5.1-stable (Compatibility / OpenGL on an Apple M1 Pro GPU).
- Python 3 with numpy.
- ffmpeg.

## License

Own work. License unselected: a manager or owner decision. No incorporated third-party resources.
