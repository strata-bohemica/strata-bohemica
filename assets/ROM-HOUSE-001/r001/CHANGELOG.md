# ROM-HOUSE-001 — changelog

## r001 (draft)

- First return: ten GLBs (`hut_s_300x280`, `hut_m_420x340`, `hut_l_560x460`, three `*_roofoff`, `hut_m_planks`, `hut_m_loom`, `hut_l_oven`, `hut_states`). They share one material and one 1024² procedural atlas.
- Reproducible build (`source/build_all.sh`): two byte-identical generator runs, Blender re-import, `.blend` reopen re-export, Godot 4.5.1 import, check and GPU previews (63 files).
- The generator was adapted from LT-HOUSE-001 r001 (unmerged PR #169) for the six-post type B1 plan.
- Run history: a first run was stopped on purpose before the docs were written. The resumed run:
  - fixed a stale variable in `make_params.py`;
  - reshaped the Dig spoil into two lumpy heaps, with lumps scaled by radius so no face folds (winding check 0 / 16 458);
  - separated the two persons in the oven view;
  - added word-wrapped preview captions;
  - wrote `asset.json`, `PROVENANCE.md`, `CHECKS.md` and this file.
