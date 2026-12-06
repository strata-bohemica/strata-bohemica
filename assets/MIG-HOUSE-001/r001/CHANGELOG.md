# MIG-HOUSE-001 — changelog

## r001 (draft)

**First return.** Nine GLBs:

- `hut_s_corner_320x280`, `hut_m_threepost_380x300`, `hut_l_threepost_460x360`;
- `hut_s/m/l_roofoff`, `hut_m_nohearth`, `hut_l_loom`, `hut_states`.

They share one material and one 1024² procedural atlas.

**Reproducible build** (`source/build_all.sh`): two byte-identical generator runs, Blender re-import, `.blend` reopen and re-export, Godot 4.5.1 import, check and GPU previews (66 files).

**Generator.** Adapted from ROM-HOUSE-001 r001 (unmerged branch, original project code) for the Březno plans:

- corner posts or three-post gables;
- door in the south long wall under a thatched hood;
- clay hearth, bench, chest and loom placeholder.

**Fixes during the run:**

- `geom.py`'s ear-clipping triangulator now uses a strict containment test. Collinear points on gable end-caps had left 18 open roof edges.
- The `entry` anchor was moved beyond the hood front (open sky). Overlapping interior anchors were spread out.
- The hearth clay colour was muted.
- Preview framing and labels were fixed. Composed labels use a Unicode font, because PIL's default font cannot draw "ř".
