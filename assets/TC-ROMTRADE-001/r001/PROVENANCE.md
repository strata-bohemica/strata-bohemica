# TC-ROMTRADE-001 · r001

## Basis

Studio inputs at `d23635162624a541685924e235cb35fd3cb6ff7c`. Read-only museum fixtures and scene references at `d99a484c5c5e41c62fcc6c146230a6efd1a67b76`. The private source and return GLBs are authored in metres. The proof uses native fixture scale unless described below.

- Studio content/research/epochs/plan/roman-period-plan.md §1 N34 (local terrines), N39–40 (rare imports) and §2.1 ROM-IMPORT-001. The rare bronze vessel belongs at one household. §2.3 excludes LT coin exchange.
- Studio art/briefs/roman-period-batch1/ROM-IMPORT-001.md, Evidence: bronze vessels and buckets at AD 80/90–150/160 (APČ 8 pp. 108–110); hides, fur, wax and honey as counter-goods are an author assumption (p. 67). ROM-IMPORT-001 PROVENANCE, trade_bundle row, records the four modelled examples. None documents a particular delivery.
- Museum museum/data/villages/roman_period.json, houses 1–2 and note on hypothetical layout. Studio ROM-HOUSE-002 brief, Required GLBs, identifies the south entry. The existing house sets the working scale.

## Components

- **folded_pack_rest** · E local settlement and exchange context. R thick folded textile resting under the packed load. F layers, fibre appearance and placement.
- **travel_lashing_spread** · R loose two-strand lashing with slack bends after unloading. F length, twist and knot. No period-specific tying method claimed.
- **goods_sorting_groundsheet** · E local ceramic and regional imported vessel types. R textile spread to sort the opened goods. F colour, selvedge and arrangement.

## Reuse decisions

- `art/returns/economy-batch7/VISIT-001/r001/models/pack_bundle.glb` · VISIT-001 pack_bundle, reviewed D, grip unverified in motion. Reused the tied hide and frame assembly as a static packed comparator on the folded rest.
- `art/returns/roman-period-batch1/ROM-IMPORT-001/r001/models/trade_bundle.glb` · ROM-IMPORT-001 trade_bundle, review C rated A. Its fur, hide, wax and honey group is already open for sorting. Keep the fixture as one group.
- `art/returns/latene-batch2/LT-EXCHANGE-001/r001/models/coin_balance.glb` · LT-EXCHANGE-001 coin balance, review C rated A but small at ortho 16. The Roman plan §2.3 excludes LT coin exchange; left the balance out of the unloading scene.
- `art/returns/roman-period-batch1/ROM-POTTERY-001/r001/models/terrine_fine.glb` · Roman local hand-formed fine terrine. Reused the vessel at native scale, without the ROM-POTTERY carrying clip whose hand gap is documented.
- `art/returns/roman-period-batch1/ROM-IMPORT-001/r001/models/bucket_bronze.glb` · ROM-IMPORT-001 bronze pail, one rare household import. Used the standing bail and empty interior.
- `art/returns/roman-period-batch1/ROM-HOUSE-002/r001/models/house_600x500.glb` · ROM-HOUSE-002 south-entry 6 × 5 m house matches house 1 in the village manifest. Retained it for yard and clearance scale.
- `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` · Shared PERSON-001 r002 at native scale in the grid proof.

Fixture hashes, mesh names and reopened bounds are in `checks/fixtures.json`. Fixture geometry and textures appear only in the packed demonstration. Original geometry and pigment colours are project work. Public licence and historical approval remain with the owner.
