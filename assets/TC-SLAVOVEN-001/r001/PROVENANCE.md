# TC-SLAVOVEN-001 · r001

## Basis

Studio inputs at `51f128b9cffbc24f76bd571b312a7350a342f877`. Read-only museum fixtures and scene references at `d99a484c5c5e41c62fcc6c146230a6efd1a67b76`. The private source and return GLBs are authored in metres. The proof uses native fixture scale unless described below.

- Studio content/research/epochs/plan/early-slavic-plan.md H12 and H14; content/research/slavic/settlement-subsistence.md §3.3, SLAV-S1 pp. 421, 424. These studio readings record secondary clay domes at Roztoky and swept-out charcoal in front of ovens.
- Studio art/briefs/slavic-batch1/SLAV-OVEN-001.md, “Form and size”, notes the SA06 repair-loaf comparator. E covers the secondary clay oven and clearing traces. The clay portion shapes, tools and repair method remain R.
- Museum museum/data/villages/early_slavic.json, terrace house 1, grinding and oven. Placements and the cleaning episode are F. Studio C-latene-to-slavic.md grades SLAV-OVEN A, with house contact to check, and SLAV-WORKSHOP B.

## Components

- **repair_clay_stack** · E · clay oven and comparative repair loaves. R · stacked hand-sized portions of unfired clay, flattened tops and loose crumbs. F · amount and place.
- **hearth_rake_rest** · E · evidence for swept fireboxes. R · wooden paddle shaft in a forked rest; exact tool form and parking arrangement are unverified. F · which side of the mouth.
- **raked_ash_fan** · E · charcoal swept out in front of ovens (SLAV-S1 p. 424). R · fluted grey ash and charcoal mixture, fan depth and sweep marks. F · location and episode.

## Reuse decisions

- `art/returns/slavic-batch1/SLAV-HOUSE-001/r001/models/house_297x288_roofoff.glb` · Native roof-off 2.97 × 2.88 m house supplies floor, pit and ramp for the overhead fit view. SLAV-HOUSE-001 asset.json traces the plan to Štítary house 640, SLAV-S3 p. 374.
- `art/returns/slavic-batch1/SLAV-OVEN-001/r001/models/oven_clay_bread.glb` · Actual oven_clay_bread dome at native scale. The fixture contains a closure slab, flame and loaves in separate states. The proof displays the open empty dome only.
- `art/returns/slavic-batch2/SLAV-WORKSHOP-001/r001/models/hearth_tools.glb` · Blowpipe and tongs for a metalworking hearth. The new parked wooden rake depicts a different activity.
- `art/returns/slavic-batch2/SLAV-POTTERY-002/r001/models/clay_lump_set.glb` · Small generic potting lumps. Prepared portions in the maintenance stack serve a different scene.
- `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` · Original PERSON-001 scale reference in the proof or metre-grid plates.

Fixture hashes, mesh names and reopened bounds are in `checks/fixtures.json`. Fixture geometry and textures appear only in the packed demonstration. Original geometry and pigment colours are project work. Public licence and historical approval remain with the owner.
