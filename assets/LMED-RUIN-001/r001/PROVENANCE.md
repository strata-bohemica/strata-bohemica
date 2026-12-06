# LMED-RUIN-001 r001 — Provenance

Decay states of the MED farmhouse (three-part and small), through-barn, log granary and yard pieces, plus a debris set. This is all original procedural project work. No external meshes, textures or photo pixels are incorporated.

## Authorship and tools

- **Author:** a GitHub Copilot CLI agent run, detached and autonomous. Model `claude-opus-5.5`. Job LMED-RUIN-001.
- **Geometry:** pure-Python and numpy builders in `source/lmr_*.py`. Blender 5.2.3 (`--factory-startup`) assembles the meshes and exports glTF via `source/gen_ruin.py`.
- **Atlas:** `source/gen_atlas.py` (Pillow) generates `source/textures/lmr_atlas.png` (1024², RGBA). It is fully procedural, built from noise, stripes and hand-coded shapes. No photo or reference-image pixels were used. LM01–LM10 were not sampled.
- **Checks:**
  - an independent glTF parser (`source/inspect_glb.py`);
  - Blender re-import (`source/check_blender.py`);
  - Godot 4.5.1 import and `check.gd`;
  - GPU renders from Godot 4.5.1 GL Compatibility on an Apple M1 Pro (Metal, via OpenGL 4.1).
- **Licence:** unselected original project work; the decision rests with the manager/owner. `incorporated_resources` is empty.

## Geometry source (stand-in, labelled)

The brief says to derive the states from the MED returns if they are on `main`, and otherwise to use a labelled stand-in.

At job time, `origin/main` (5d11d9ac, 2026-11-09) held **no** `art/returns/medieval-batch1/` returns. The footprints, origins, anchors and heights were therefore measured read-only from the unmerged MED r001 PR branches. This is a **labelled stand-in**:

| MED job | Branch / commit | GLBs used (sha256 in `asset.json` `fixture_hashes`) |
|---|---|---|
| MED-FARMHOUSE-001 | `art/med-farmhouse-001-r001` @ b4675acd (PR #228) | `farmhouse_three_part.glb`, `farmhouse_small.glb` |
| MED-BARN-001 | `art/med-barn-001-r001` @ 022cd0d0 (PR #233) | `barn_through.glb`, `granary_log.glb` |
| MED-FARMSTEAD-001 | `art/med-farmstead-001-r001` @ 723e3b19 (PR #234) | `fence_wattle_5m.glb`, `gate_yard.glb`, `yard_tank.glb`, `well_windlass.glb` |

- The MED dimensions agree with the brief's stand-in house figure (6.3 × 15.2 m) and granary figure (3 × 3 m).
- The brief's barn figure "8 × 12 m" does not match MED `barn_through`, which measures 14 × 8 m. The MED geometry is followed.
- If the MED PRs change before merge, re-run `source/build_all.sh` (footprint and ridge checks) against the merged files.
- **Scale fixture:** PERSON r002, `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb`, read-only and 1.70 m. Its previews are labelled "appearance pending MED-PERSON-001".

## Evidence classes

Locators are those given in the brief and the research note `content/research/late-medieval/README.md` (§3.1, §3.2, §4). This run worked from those statements and did not re-read the source publications.

### E — bounded observation

- **Horní Lhotka** (LMED-S1 pp. 4, 9): rectangular platforms fit three-part houses; constructions barely show on the surface; buildings were timber-dominated. This supports the `platform` end state as a low rectangular mound on the house platform, and the timber (not stone-wall) build.
- **Horní Lhotka** (LMED-S1 pp. 8–9): tanks lay near houses, and moisture must have harmed timber. This supports moss on the sills, dark wet tank hollows, and placing `tank_silting` / `tank_breached` beside the houses.
- **Březová Lhota** (LMED-S2 rp. 9, 13), comparator only: stone footings of three-part houses survive as low relics. This supports the sill stones kept in `timber_salvaged` and `platform`.
- **Březová Lhota** (LMED-S2 rp. 2, 4): periods recorded as "pustá" and renewed. This is context only.
- **Regenholz** (LMED-S4 p. 163), comparator: the built-up area later lay under grass, then forest. This supports the grassed `platform` and the birch and elder in the intermediate states.

### R — reconstruction (this return)

- **Every intermediate state, its order and its timing.** No source gives decay rates or salvage, so all of the following are R:
  - **Sagging ridge:** the dip, measured against the MED ridge, is 0.37 m (big house), 0.34 m (small house) and 0.353 m (barn); see `checks/ridge_sag.json`.
  - **Rotting thatch:** dark grey-brown with gaps, moss tiles and tufts.
  - **Doors:** each hangs from one hinge with an iron strap.
  - **Daub:** flaking.
  - **Gables:** the rear gable leans 9°.
  - **Wall slump:** walls drop to 0.5–1.2 m, with clay spread.
  - **Vegetation:** nettles, elder and young birch.
  - **Salvage:** the salvage pattern (sills, a corner-post stump, a clay mound and hearth stones remain).
  - **Platform:** the mound shape.
- **Materials and colours:** grey weathered wood, pale flaking daub, sill moss, dark wet water. They follow the README's look rules and are stylised, not measured.
- **Iron remains:** only hinge straps on the hanging and fallen door and gate leaves, plus a hinge strap and nails on the debris-set door. They are dark grey-brown with rust (the `iron` atlas tile).
- **Kept from MED:** the big-house store-room cellar pit (floor −0.6 m) is kept open in `roof_sagging` / `roof_fallen`, because the MED geometry has it.
- **Granary:** 4 states. The brief's GLB table lists no `timber_salvaged`.
- **Barn and granary:** no `hearth_slot`, because the MED sources have no hearth.

### F — fiction / placement

- **Who removed the timber.** The cart ruts in `timber_salvaged` imply salvage by neighbours, a choice the sources do not support.
- **Placement:** which plot shows which state, the 12-plot demo mix, and where the yard pieces sit.

### L — not read / limits

- The source PDFs (LMED-S1, S2, S4) were not re-read by this run.
- LM01–LM04 present-day relic photographs are **comparators only**. They were not measured, traced or sampled, and no image shows a 16th-century ruin.
- The Horní Lhotka and Březová Lhota plans (NC-SA / NC-ND) were not traced.
- Merged MED geometry is unverified, because the MED returns were not on `main` (see above).
- MED-PERSON-001 was not merged, so PERSON r002 stands in.

## Historical boundary

- No burning, scorch marks, skeletons, weapons, coins, pottery displays, signage or "battle" props.
- Iron appears only as hinge remains.
- No historical approval is implied: technical completion and historical acceptance are separate manager decisions.

## Museum use (T0 import)

- **Licence of the imported copy:** CC BY 4.0 under the museum `LICENSE-ASSETS.md` (the studio licence note above is superseded by this file: the owner decided on 2026-11-24 that the museum licence covers the models of all further epochs).
- **Third-party material:** none incorporated (`incorporated_resources` is empty). Reference photographs listed above were viewed only.
- **Models copied:** only the house models one epoch village needs for its first, empty step; the other models of this asset stay in the studio.
