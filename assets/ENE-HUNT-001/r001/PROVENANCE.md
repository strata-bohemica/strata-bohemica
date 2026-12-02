# ENE-HUNT-001 r001 — provenance

## Status

ENE-HUNT-001 r001 is a kit for the Eneolithic hunting return and butchering in the outer settlement. It contains seven props and two motion GLBs on the ENE-PERSON-001 villager. It is a draft for manager review:

- `historical_status = provisional_reconstruction`;
- `scale_basis = project_fit`;
- `physical_dimensions_m = null`.

Preview label on every render: "Eneolithic hunting return — species after Denemark (ENE-S1 p. 110); methods reconstructed".

## Evidence (E / R / F / T)

| Item | Status | Source / locator | How it is used |
|---|---|---|---|
| Red deer 2nd and wild boar 3rd most common animals at Kutná Hora–Denemark (after aurochs/cattle); wild species aurochs, red deer, boar, roe deer, beaver, bear | **E** | ENE-S1 p. 110 | Choice of species: a red deer stag on the pole and a wild boar at the butchering spot. "Prominent at Denemark" is not claimed as typical of all Řivnáč sites (research §9 q. 11). |
| Homolka: domestic : wild about 10 : 1 | **E** (comparator) | ENE-S1 p. 110 | Hunting is shown as an occasional event (one team, one spot), not as the main food source. |
| Cimburk (Funnel Beaker): red deer dominate wild species; bones show chopping and breaking typical of kitchen processing; many antlers worked | **E** (older local comparator) | ENE-S1 p. 81 | Butchering at the settlement; `butcher_spot_done` shows the left-over bones (long bones, ribs, a scapula, vertebrae, a lower jaw); `antler_stock` has cut and worked antler. |
| Bone and antler tools and antler hammer-axes common on Řivnáč sites | **E** | ENE-S1 p. 109 | `antler_stock`: cut beam sections, tine offcuts, an antler hammer-axe blank with a started shaft hole and a perforated sleeve (no finished tool claimed). |
| Arrowheads triangular / heart-shaped; bone arrowheads with square tang | **E** | ENE-S1 p. 109 | Not modelled: the kit shows no hunting or weapons. |
| Frogs in the Denemark diet | **T** (title only) | ENE-S7 | Not modelled (brief boundary). |
| Pole carrying with tied legs, two carriers, pole on the right shoulder | **R** | — | `deer_carcass_pole`, `person_pole_carry`. |
| Butchering on a spread hide, kneeling worker, flint blade, log block, basket, joints, drying rack | **R** | — | `butcher_spot_*`, `person_butcher`, `flint_blade`, `meat_rack`. |
| Animal proportions, coat colours, antler size, carcass pose | **R** | — | Low-poly game forms, no anatomical claim. |
| People, their clothing, the event itself | **F** | ENE-PERSON-001 (itself a reconstruction) | Mesh and palette from ENE-PERSON-001 `person_ene_a`. |

**Historical boundary kept:**

- no killing, wounds, blood pools or dogs;
- no bear or aurochs carcass (the optional aurochs horn core was not added);
- no frogs;
- the `done` state shows darkened, trampled loam, not blood.

## Author, tools and licence

- **Author:** GitHub Copilot CLI agent (procedural, original work). The harness states the model as `claude-opus-5.5` (Copilot CLI 1.0.108-1); this cannot be verified from inside the session.
- **Original work (this return):** everything in `source/` except `source/fixture_ENE-PERSON-001/`:
  - the prop generator `gen_props.py`;
  - the motion generator `gen_people.py`;
  - `hunt_params.py`;
  - the palette `textures/hunt_palette.png`;
  - all check, Godot and preview scripts.

  `glb_tools.py` adapts the glTF evaluator idea of the ENE-PERSON-001 / PERSON r002 `glb_eval.py` (rewritten). `verify_reimport.py`, `compose_previews.py`, `make_metadata.py` and `build_all.sh` follow the structure of the ENE-PERSON-001 r001 scripts.
- **Reused project work (unchanged copies in `source/fixture_ENE-PERSON-001/`):**

  | File | SHA-256 | Origin |
  |---|---|---|
  | `person_ene_a.blend` | 4aa14eb64f271bcb4f455e505a25ee3d446919a65f40987be1ad43b96a197171 | ENE-PERSON-001 r001, branch `origin/art/ene-person-001-r001` @ 802aeedc (PR #275, **unmerged**) |
  | `palette_a.png` | 1da96de250490722fee1c4f68ea50257f958c1f5d750e12eaa6b6734259a8199 | same branch, `source/palette_a.png` (the .blend links it as `//palette_a.png`) |
  | `gen_person_r002.py` | 61b95fd808f6ed48f1beab43299ac00b6d71985a3bb9bf1496cabef5a1d32928 | identical to merged `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/source/gen_person.py` |

  The person mesh, skin, inverse bind matrices, palette image and attachment nodes are used unchanged. `checks/glb_inspect.json` shows that both person GLBs are bit-identical to the fixture's `person_ene_a.glb` in positions, indices, weights, joint names, IBMs and palette image.
- **Fixtures used only for checks and previews (not in the ZIP):**

  | File | SHA-256 | Origin | Use |
  |---|---|---|---|
  | ENE-PERSON-001 `models/person_ene_a.glb` | 7137c3bf241c49600d42a28aaf49ba57137bd1decb2d0ff001cf0063103f199e | `origin/art/ene-person-001-r001` @ 802aeedc | Parity check; 1.70 m reference figure in previews |
  | ENE-PALISADE-001 `models/gate_corridor_12m.glb` | f8635d2203d0b45eaaecfc7b1602bef6782d6a04740efb3bb1fe9506738ab034 | `origin/art/ene-palisade-001-r001` @ 0be594fe (PR #286, **unmerged**) | Gate corridor in the village views only; its leaf is rotated open in the preview scene |

- **Not available:** ENE-TOOLKIT-001 and ENE-WORKSHOP-001 do not exist. Instead, the kit uses its own plain `flint_blade.glb`, and the state strip shows `antler_stock` beside `person_ene_a`.
- **Third-party assets:** none. There are no fonts in the models; the preview captions use Godot's default font and system Arial (Pillow).
- **Tools:**
  - Blender 5.2.3 LTS with the Khronos glTF Blender I/O v5.2.41 exporter;
  - Python 3 with NumPy and Pillow;
  - Godot 4.5.1.stable.official (gl_compatibility / opengl3 on an Apple M1 Pro);
  - ffmpeg.
- **Licence:** unselected original project work; the manager/owner decides.
