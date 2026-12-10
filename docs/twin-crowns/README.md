# Twin Crowns landscape handover

Use [the continuous-brook Blender scene](03-Twin-Crowns-Continuous-Brook.blend) as the terrain baseline, [the numbered landmark map](Twin-Crowns-landmark-plan-brook.png) for site IDs, and [the oppidum fit drawing](Twin-Crowns-oppidum-fit.png) for the later settlement test. The four callouts on the fit drawing have their own legend.

The topographic map uses the same 14 landmark numbers. Contours are spaced every 5 m, with heavier index lines every 25 m. Elevations are relative to the Blender model’s zero. [Full-resolution map](Twin-Crowns-contours.png) · [Zoomable vector map](Twin-Crowns-contours.svg)

## The place across epochs

A brook turns around a rocky Bohemian promontory. Standing in the lowland, a settler can see three reasons to stay: open ground for crops, water within reach, and a defensible surface large enough to live on. Behind it, the ground begins to climb into wooded uplands. The summit lies beyond the circular cutaway. Keep the exposed strata visible at the rim, with fractured bedrock concentrated on the brook face and gentler soil-covered ground above.

The terrain, brook bend and woodland edge establish the identity of the place. Epoch layers add occupation, tracks, field boundaries, waterworks and fortifications as needed. Keep enough open sky and meadow for morning light on the bluff and long shadows across the brook late in the day. Check views from the ford and settlement approach as well as the museum camera. The open pasture has an irregular tree margin and a moderate average ascent of roughly 15° along the measured transect.

## Landmarks to preserve or reserve

| Map pin | Place | Design intent and timing |
|---|---|---|
| 1 | Grazing shoulder | Leave a walkable opening from the village into the uplands for sheep and goats. Route herds around the main yards. |
| 2 | Wooded ridge | Dense woods frame the rear approach and suggest a larger wild landscape. Leave breaks opening onto the grazing shoulder. |
| 3 | Village plateau | Start with a small Early Bronze settlement. Reserve contiguous gently sloping ground for the majority of a later settlement and its enclosed core. |
| 4 | Tower knoll | Reserve the level crown on the raised brook-facing buttress. A later lookout has a view towards the crossing and fields. Keep the knoll legible before construction. |
| 5 | Gate and landing | The ascent arrives on the shoulder. Reserve turning space and a later gate opening here. |
| 6 | Grain stores and grinding yard | Put sheltered working space near the stores and the route from the fields. Progress from saddle querns to rotary querns in the later Iron Age. |
| 7 | Lowland ascent | Follow the settlement-side bank and climb around the eastern shoulder. Preserve clearance between the dry approach and brook bed. |
| 8 | Ford and future bridge | Reserve the straighter eastern reach with approachable banks. Carry the field track across here, with a timber bridge in a later epoch. |
| 9 | Wet hollow and future pond bank | On the lowland side upstream of the bridge, allow a wet hollow to become a later impoundment. Most of the pond can extend beyond the disc. Show the earth bank and timber sluice. |
| 10 | Future mill | Reserve the lowland bank downstream of the bridge for a small timber medieval grain mill with a vertical wheel. A supply channel from the intake and a tailrace back to the brook need a measured fall. Leave intake, embankment height and wheel feed provisional. |
| 11 | Water-drawing place | Reserve a reachable wet bank upstream of the proposed pond intake. Check the household walk, seasonal flow and bank access before building steps or a path. |
| 12 | Arable terrace | Keep slightly elevated, drier ground for grain, connected to the crossing by a field track. |
| 13 | Flood meadow | The lowest grassland can flood and provide hay or grazing. Keep a visible height difference between meadow and fields. |
| 14 | Brook bend and cut bank | Keep the channel continuous through the full disc. Expose rock on the outside bend, with lower ground opposite. |

## Scale and fit

The Blender study uses five metres per Blender unit. Its disc is about one kilometre across. The existing Godot La Tène village file specifies a 192 m disc radius. The accepted walk uses a 500 m radius. Convert a source point (east, north, elevation) to Godot metres as (5 × east, 5 × elevation, −5 × north). Houses retain their authored metre dimensions. Reposition each epoch’s buildings and routes against the terrain when migrating it.

The proposed enclosure covers 4.13 ha within a plateau with roughly 5.4 ha of connected gently sloping ground. The three blue 12 × 6 m post houses retain the relative spacing and headings of the current La Tène village JSON after relocation to the plateau. The eighteen ochre footprints repeat that size as a capacity test. The open enclosure line, landing, main lane and pasture branch are design proposals. This tests house space and circulation at the study scale. Rampart width, ancillary buildings, population, detailed yards and a full gate design still need an epoch brief.

## Visitor mode and internal scale study

The museum uses its original flyover spectator mode only. Frame the settlement on entry and let visitors explore the valley and inspect households with the existing camera and selection controls. The standalone walking prototype is an internal design reference for scale and placement.

The [Godot walk](../../museum/studies/twin_crowns/walk.tscn) uses the exported valley, a shallow gravel ford and a five-building interpretive settlement around the landing. The two groups share a saddle-quern yard and a short house used for grain storage. A separate path leads toward the grazing shoulder. The walkthrough places grinding close to the longhouse. Landmark 6 denotes a reserved grain-working quarter across epochs, rather than a surveyed building footprint.

Launch from the repository root with Godot 4.5.1:

```sh
godot --path . res://museum/studies/twin_crowns/walk.tscn
```

J jumps to the yard, R returns to the ford, and M switches to the landscape overview. The ford-to-yard physics check traverses 240 waypoints and gains about 80 m.

The editable Blender 5.2.3 scene is the master for topography and mapping. The [runtime export script](export_valley.py) adds the local submerged gravel shoal, selects terrain, strata, brook and woodland, and names the ground for Godot collision import. It modifies the scene in memory. To rebuild the GLB from the repository root:

```sh
blender -b docs/twin-crowns/03-Twin-Crowns-Continuous-Brook.blend --python-exit-code 1 -P docs/twin-crowns/export_valley.py
```

[Production integration and rollout plan](ROLLOUT.md)
