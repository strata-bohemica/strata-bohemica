# TC-ROUTE-001 · r001

## Basis

Studio inputs at `a4dd7932deb6c053b7dee199fc95efcc84d884a7`. Read-only museum fixtures and scene references at `d99a484c5c5e41c62fcc6c146230a6efd1a67b76`. The private source and return GLBs are authored in metres. The proof uses native fixture scale unless described below.

- Museum docs/twin-crowns/README.md, landmarks 5 and 7, reserves a turning place on the shoulder and a dry lowland ascent. The project terrain supplies the route relationship. There is no measured historic road section.
- Studio content/research/epochs/asset-review/D-medieval-economy-museum.md, MED-VILLAGE-001, MED-DESERT-001 and MED-WAGON-001. The first road is graded U for terrain, the deserted road has untested slope draping, and the wagon review flags hoof contact on the animated team. The proof uses the static cart alone.

## Components

- **cambered_bend** · E · Project ascent and landing. R · Convex road crown between twin worn wheel tracks. F · Grade, radius and surface wear.
- **passing_bay_toe** · E · Project reservation of turning space. R · Flattened outer apron and parallel stock tread. F · Width, pass location and use by animals.
- **exposed_inside_shoulder** · E · Project bluff. R · Grassy inner berm with a stony exposed scarp. F · Section and erosion history.
- **ascent_distant** · R/F · Simplified combined surface without loose stones and vegetation.

## Reuse decisions

- `art/returns/medieval-batch1/MED-VILLAGE-001/r001/models/hollow_way_segment.glb` · Straight 20 m depressed section with fresh and deep states. Retain for linear cuttings.
- `art/returns/medieval-batch1/MED-DESERT-001/r001/models/hollow_way_deep.glb` · A deep, wooded straight hollow way. Its banks cannot form the raised outside passing place.
- `art/returns/medieval-batch1/MED-WAGON-001/r001/models/cart_two_wheel.glb` · Native two-wheel cart provides shaft length, axle width and wheel-ground contacts.
- `art/returns/bronze-bohemia-opus-v2/PERSON-001/r002/model.glb` · PERSON-001 r002 supplies the scale figure in the metre-grid plates.

Fixture hashes, mesh names and reopened bounds are in `checks/fixtures.json`. Fixture geometry and textures appear only in the packed demonstration. Original geometry and pigment colours are project work. Public licence and historical approval remain with the owner.
