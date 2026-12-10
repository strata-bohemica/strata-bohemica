# TC-LOGJAM-001 · r001

## Basis

Studio inputs at `adc4a6ef09fbbb2e7a45fcea406ff9252f9a6c07`. Read-only museum fixtures and scene references at `d99a484c5c5e41c62fcc6c146230a6efd1a67b76`. The private source and return GLBs are authored in metres. The proof uses native fixture scale unless described below.

- Studio art/briefs/twin-crowns/long-run/02 and its README, art/handoffs/bronze-bohemia-opus-v2/COMMON.md and RETURN.md. The brief defines the intended scene.
- Studio content/research/epochs/asset-review/A-neolithic-to-final-eneolithic.md, §3 individual kit rows and cross-cutting limitations. Prior draft-kit verdicts are separate from these author checks.
- Museum docs/twin-crowns/README.md, “The place across epochs”, landmark table and “Scale and fit”. Pin 2 is the wooded ridge, 13 the flood meadow and 14 the continuous brook bend. The terrain study uses 5 m per source unit. All returned GLBs already use metres.

## Components

- **wedged_fork** · R: two driftwood limbs fixed at the bank edge with a partly submerged heel. F: flood height and direction.
- **caught_twigs** · R: crosswise limbs bridge the upstream crotch. F: exact snag and density.
- **slackwater_wrack** · R: leaves and reed fragments concentrated on the sheltered, bankward side. F: waterline and placement.
- **logjam_distant** · R: simplified fork, lodged sticks and compact wrack patches. F: same fictional flood event.

## Reuse decisions

- `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` · Shared PERSON-001 r002 scale fixture, proof and metre grids only.
- `art/returns/neolithic-batch1/NEO-WOODLAND-001/r001/models/oak_trunk_felled.glb` · NEO-WOODLAND-001, review U. Reused lengthwise at the bank as a backstop. It supplies the fallen tree but lacks the upstream-catching fork.
- `art/returns/neolithic-batch1/NEO-WOODLAND-001/r001/models/brush_pile.glb` · NEO-WOODLAND-001, review U. The tall, roughly circular pile conceals the sheltered pocket and extends across the flow. Replaced with a low crosswise raft.
- `art/returns/bronze-bohemia-opus-v2/VEG-001/r001/models/grass_wet.glb` · Reused wet grass in small bank patches.
- `art/returns/bronze-bohemia-opus-v2/VEG-001/r001/models/oak_summer.glb` · Reused summer oak behind the bank.

Fixture hashes, mesh names and reopened bounds are in `checks/fixtures.json`. Fixture geometry and textures appear only in the packed demonstration. Original geometry and pigment colours are project work. Public licence and historical approval remain with the owner.
