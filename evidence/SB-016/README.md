# SB-016 evidence: the year and its seasons

- `spring.png`, `summer.png`, `autumn.png`, `winter.png`: the same overview at noon in each season, rendered by
  `tools/season_screenshots.gd` with weather off. Spring has ploughed fields and fresh leaves, summer green/ripe fields
  and full leaves, autumn stubble and brown leaves, winter fallow fields, bare trees and snow.
- `museum_village-tests.log`: `checks/museum_village/run.sh` (all tests) on the branch, including the new
  `test_season.gd` (purity, hidden-state mutant, year wrap and continuity, sun targets, field states, foliage, snow,
  the year slider, and the fire/hearth/animal day cycles).

Reproduce:

```sh
GODOT=/path/to/Godot_v4.5.1-stable_linux.x86_64 checks/museum_village/run.sh
GODOT=/path/to/Godot_v4.5.1-stable_linux.x86_64 godot --path . --windowed --resolution 960x540 \
  -s res://tools/season_screenshots.gd -- evidence/SB-016
```
