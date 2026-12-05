# ENE-FIRING-001 r001 — provenance

Brief: `art/briefs/eneolithic-batch2/ENE-FIRING-001.md`. Status `provisional_reconstruction`, `scale_basis = project_fit`,
`physical_dimensions_m: null`. Licence of the original project work: **unselected** (manager/owner decision). No
historical approval is implied; technical completion and historical acceptance are separate manager decisions.

## Evidence (E / R / F)

| Element | Class | Source / locator |
|---|---|---|
| Band of burnt sherds (c. 20 m), mostly ansa lunata jugs, running from an oven at Čertovka | **E, comparator** | ENE-S1 p. 101 |
| That this oven fired pottery ("suggests") | **R** | ENE-S1 p. 101 wording |
| Ovens sunk into the subsoil outside dwellings | **E** | ENE-S1 p. 105 |
| Round ovens shallowly sunk into rock (Denemark) | **E** | ENE-S1 p. 101 (via ENE-PIT-001 oven) |
| Vessel forms (horned-handle jugs, raised-handle cups, Bernburg cups) | **E** | research `content/research/eneolithic/README.md` §3.11 (via ENE-POTTERY-001) |
| Loading through the mouth, only small vessels, three pots per firing, pre-heating, stoking through a gap under a mouth stone, hooking out, throwing failures onto the band | **R** | brief; research §4 process map |
| Tools: fire_paddle, hook_stick (hazel fork), fuel_twigs, ember_rake (green branch), MouthStone | **R** | brief dimensions |
| Band growth stages s1 (1.5 m) / s2 (3.5 m); s3 = ENE-PIT-001 `oven_firing_spill` footprint (6 m, scaled from 20 m) | **R** | brief; ENE-PIT-001 r001 |
| The potter, the day, which oven (oven_A1) | **F** | — |
| Excluded: grate / perforated floor, potter's wheel, storage pots in the dome, temperature on screen | — | brief "Historical boundary" |

No image comparator was used (the brief: "No EN image shows firing; none is used").

## Inputs

All geometry, rigs, textures and clips are original project work made with Blender 5.2.3 LTS / Python by this
run or by the project returns listed below. No third-party assets, scans or downloaded textures.

- **ENE-PIT-001 r001** (`origin/art/ene-pit-001-r001` @ f6b9bb6, not merged on main): oven generator
  `source/vendor/gen_kit.py` + `source/vendor/pit_params.py` imported unchanged as a module, atlas
  `source/vendor/textures/enepit_atlas.png` unchanged. `State_Loaded` = `oven_dome_cold` built by the same code with
  the inner mouth jambs widened 0.05 m (outer face unchanged); `State_Band_s3` = its `model_spill()` (same seed,
  same faces); s1/s2 cut from it.
- **ENE-POTTERY-001 r001** (`origin/art/ene-pottery-001-r001` @ 2e9c45c, not merged): vessel GLBs instanced in the
  Godot previews and checks; their profiles were sampled for the three low-poly `LoadedPot_*` proxies baked into
  `oven_loaded.glb`. `sherds_scatter` is the failure swap. Never re-exported.
- **ENE-PERSON-001 r001** (`origin/art/ene-person-001-r001` @ 802aeed, not merged): `person_ene_a.blend` and
  `palette_a.png` copied to `source/fixture_ENE-PERSON-001/` (a COPY is edited by `gen_person_firing.py`, the
  original is untouched); its generator `source/vendor/gen_ene_person.py` and the PERSON-001 r002 solver
  `source/vendor/gen_person_r002.py` it builds on are vendored for the IK helpers. Body/skin/bones byte-identical
  (`checks/parity_person_ene_a.json`).
- **ENE-SETTLE-001 r001** (@ 609d0d7) `layout_acropolis.glb` and **ENE-HOUSE-001 r001** (@ c9d20ef)
  `sunken_4x4.glb`: preview village only.
- Dependency branches were fetched read-only; this return contains no edits to them.

## Fixture hashes (sha256)

| File | sha256 |
|---|---|
| `art/returns/eneolithic-batch1/ENE-PIT-001/r001/models/oven_dome_cold.glb` | `a85ac3db063f19f811cdeb7384526f66aee764e29c3fe03bae8c8abe01c05291` |
| `art/returns/eneolithic-batch1/ENE-PIT-001/r001/models/oven_dome_use.glb` | `d371a63ae706dd15128d92e757781b816db8782a982a82002170f1b5be1d5fce` |
| `art/returns/eneolithic-batch1/ENE-PIT-001/r001/models/oven_firing_spill.glb` | `9477297b6279848124be00f52d75def6b06568d2f98ad40b9a49a04f5f2b8a2d` |
| `art/returns/eneolithic-batch1/ENE-POTTERY-001/r001/models/jug_strap.glb` | `2d7fef11bfa5d85be9b71929eccfa18bf80cccb95b25465b8876b04e22ae8945` |
| `art/returns/eneolithic-batch1/ENE-POTTERY-001/r001/models/cup_raised_handle.glb` | `a1a81c2f9753ea6a2099013e9401bef05d2806ca3798b6e292d20c0a7820249a` |
| `art/returns/eneolithic-batch1/ENE-POTTERY-001/r001/models/jug_lunata_small.glb` | `20305da79efe58e5d87b7d5917b4d3874c56103d9042ef606da5ece4b049abc9` |
| `art/returns/eneolithic-batch1/ENE-POTTERY-001/r001/models/cup_bernburg.glb` | `eb9fd9cd48ae1d119911fa1e1faf7c4a5eafd224e07c03775e6789a401d3d733` |
| `art/returns/eneolithic-batch1/ENE-POTTERY-001/r001/models/sherds_scatter.glb` | `76c7d88870e8bc74a24c12b71e13330e7725cbe1b28103d4bfd7c2a0ebb5b461` |
| `art/returns/eneolithic-batch1/ENE-POTTERY-001/r001/models/amphora_plain.glb` | `8a562d1cb5daefba394094815d91f2c22a51013f8c3e52e39c88e87c2f7a63d1` |
| `art/returns/eneolithic-batch1/ENE-POTTERY-001/r001/models/amphora_2h.glb` | `9c16da12d81c705f8f89786491b8988724476571f406fdcd885148cb7b5bf8a5` |
| `art/returns/eneolithic-batch1/ENE-POTTERY-001/r001/models/storage_roughened_medium.glb` | `8866f9882701051ee42ecd28fe4074c836182d8e641281e6eb55a1beca28f2c1` |
| `art/returns/eneolithic-batch1/ENE-POTTERY-001/r001/models/storage_roughened_large.glb` | `38f18b2d08bedf91baa764ff2f7e132647baa5599817c7e38518085643066914` |
| `art/returns/eneolithic-batch1/ENE-PERSON-001/r001/models/person_ene_a.glb` | `7137c3bf241c49600d42a28aaf49ba57137bd1decb2d0ff001cf0063103f199e` |
| `art/returns/eneolithic-batch1/ENE-SETTLE-001/r001/models/layout_acropolis.glb` | `2063bc1e40512f11361c071300d224ea10c51bb1e05ebee367c24994549707a4` |
| `art/returns/eneolithic-batch1/ENE-HOUSE-001/r001/models/sunken_4x4.glb` | `831ae26872c13f900251bff5a576096d1a30db07355d4df944f514f1d7c4400b` |
| `source/fixture_ENE-PERSON-001/person_ene_a.blend (copy shipped in this return)` | `4aa14eb64f271bcb4f455e505a25ee3d446919a65f40987be1ad43b96a197171` |
| `source/fixture_ENE-PERSON-001/palette_a.png (copy shipped in this return)` | `1da96de250490722fee1c4f68ea50257f958c1f5d750e12eaa6b6734259a8199` |
| `source/vendor/textures/enepit_atlas.png (copy shipped in this return)` | `39ffc62361d2e72830f16bc4e12d5abb70443769e5e55aa6196c5d4d08ff604d` |
| `source/vendor/gen_kit.py (copy shipped in this return)` | `cea3ac6d07431e44030a62a7c0be569dd79559276058554fd791217af1870d45` |
| `source/vendor/pit_params.py (copy shipped in this return)` | `c8420089839688c3e8dff13ec32619b36cfd5fcdc6262a90a20707489364e39e` |
| `source/vendor/gen_ene_person.py (copy shipped in this return)` | `8896b0dd89da9275069398b2a48b615d4ef5cb208f5db0b09b25e849a40bc4c2` |
| `source/vendor/gen_person_r002.py (copy shipped in this return)` | `61b95fd808f6ed48f1beab43299ac00b6d71985a3bb9bf1496cabef5a1d32928` |

## Shipped models (sha256)

| File | sha256 |
|---|---|
| `models/firing_props.glb` | `f2791a346cb44448d492bf412cb8a0ec30ae17147b58ccab462325826615b141` |
| `models/oven_loaded.glb` | `671feb13634c988b2dd93850e62ce87c0c40454213edfdfabb472cc3231dafba` |
| `models/person_firing.glb` | `36296027a7636a6aa85d4ac57a58a666ee8a0d6a70f324592d4746e8a7c1e5d1` |
| `models/sherd_band_states.glb` | `1c1c6411aec330828a9e4b6120e6ef3d76501a24cc05c8acec6100908c922d23` |

## Agent

GitHub Copilot CLI (autonomous run) — claude-opus-5.5 (GitHub Copilot CLI 1.0.108-1). Tools: see `asset.json` `tools`.
