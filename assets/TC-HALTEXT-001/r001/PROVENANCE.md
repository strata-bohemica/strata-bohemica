# TC-HALTEXT-001 · r001

## Basis

Studio inputs at `c15e46318c2e9b3ba4da014c3223811a3fe986e5`. Read-only museum fixtures and scene references at `d99a484c5c5e41c62fcc6c146230a6efd1a67b76`. The private source and return GLBs are authored in metres. The proof uses native fixture scale unless described below.

- Studio content/research/museum-lba/EPOCH-2-plan.md §3 carries weaving and spinning forward. EPOCH-2-crafts.md, rows 2 and 5, cites APČ 6 pp. 37–38, 73 for whorls, household weaving and pyramidal weights with a horizontal hole. It limits the Březnice suspension inference to its own context.
- Studio content/research/hallstatt/README.md, textile design paragraph and textile reuse table, specifies LOOM-001 and SPIN-001 reuse. art/briefs/hallstatt-batch1/HAL-HOUSE-001.md and its finished medium fixture supply the bay dimensions.
- Museum museum/data/villages/hallstatt_c.json, house 3 (Tkadlena), supplies the candidate household activity. Exact furnishings and distribution are illustrative.

## Components

- **spindle_rest** · E regional spindle whorls and textile work. R folded cloth supporting two working spindles. F bench placement. Substitution for the proposed winding cross.
- **sorted_skein_rail** · E household weaving and spun fibre. R removable skeins on a low stick rail, yarn thickness and ties. F grouping by stage.
- **weighted_warp_bundle** · E general pyramidal clay weights with a horizontal hole. R spare bundle tied through a new generic weight, folded strands and colour. F store arrangement.

## Reuse decisions

- `art/returns/economy-batch5/LOOM-001/r001/models/loom_weaving.glb` · LOOM-001 woven state supplies the existing 18 weights, upright frame and cloth. Review D records normal-distance legibility as unverified. Used at native scale.
- `art/returns/economy-batch8/WEAVE-001/r001/models/person_weaving.glb` · WEAVE-001, review D records 35 author passes. The posed worker stands at the imported weaver_origin.
- `art/returns/economy-batch8/WEAVE-001/r001/models/weft_bobbin.glb` · The existing WEAVE-001 weft bobbin is attached by its grip for a static weave_pass pose.
- `art/returns/bronze-bohemia-v3/LOOMWEIGHT-001/r002/models/loomweight.glb` · LOOMWEIGHT-001 r002 is a Březnice specimen study. Read its PROVENANCE, including the unresolved function. Kept its mesh and wear out of the Hallstatt bundle. The new perforated weight follows the general Ha C description.
- `art/returns/economy-batch5/SPIN-001/r001/models/spindle_whorl.glb` · SPIN-001 includes a wound spindle, low whorl and yarn leader. Two originals rest on the folded textile in the proof.
- `art/returns/medieval-batch2/MED-TEXTILE-001/r001/models/yarn_skeins.glb` · MED-TEXTILE-001 includes a loose hank, skein and lying niddy-noddy. The dated cross supplies no evidence for a Hallstatt winding cross. The scene uses the supported spindle stock instead.
- `art/returns/hallstatt-batch1/HAL-HOUSE-001/r001/models/hut_m_400x320_roofoff.glb` · HAL-HOUSE-001 CHECKS §§6–8 give this medium roof-off hut a 4.00 × 3.20 m floor at −0.95 m. Reused the complete fit fixture. The review classifies the sunken hut as a regional comparator.
- `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` · PERSON-001 r002, shared human reference in the metre-grid views.

Fixture hashes, mesh names and reopened bounds are in `checks/fixtures.json`. Fixture geometry and textures appear only in the packed demonstration. Original geometry and pigment colours are project work. Public licence and historical approval remain with the owner.
