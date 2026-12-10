# The east plot at Březnice Mini

Charred millet, barley, several wheats and pulses occur in settlement deposits (E). A grain can identify a crop. Locating the plant in a particular plot, choosing the density of a stand and showing how much straw remained after harvest require separate evidence. Mini's varying field colours and its calendar are illustrative (F). [Šálková 2010, abstract](https://dspace.jcu.cz/items/624580c4-4be1-47ac-937b-5b8c95e5bcd3) · [Šálková et al. 2022, p. 6](https://doi.org/10.1038/s41598-022-24753-x)

Figure 4 compares habitats inferred from wild-plant assemblages at Březnice and nearby Hvožďany. Grassland indicators account for a larger share at Březnice. The authors identify twelve taxa associated with boundary belts and describe fields on predominantly dry ground. The reconstruction permits a dry grassy margin (R). The ecological groups overlap, and the graph measures taxa rather than land area. Figure 6 models field suitability from soils, slope and travel cost. Its hatched walking catchments give no individual path alignment. [Šálková et al. 2022, figs. 4 and 6](https://naos-be.zcu.cz/server/api/core/bitstreams/7115b54d-fe44-4a16-9a8c-ea51b7a2400d/content)

At Opava, two Late Bronze Age wooden ards supplied patterns for replica tillage. Trials with reconstructed sole ards on grassland produced narrow spaced grooves. This supports the physical appearance of worked soil (R). Neither the dimensions of Mini's turning space nor its sowing pattern follow from the experiment. [Kováčik et al. 2022, pp. 168, 172](https://www.arup.cas.cz/wp-content/uploads/2020/04/AR_2022_2_cover-text.pdf#page=18) · [Regional tillage experiment](https://publicaciones.unirioja.es/ojs/index.php/cig/en/article/view/3131)

## Reading the model

The three seasonal ground patches occupy the north, south and east of the disc. Each carries its own furrow table. Only the east plot has a household commute and a working ard line in the layout. House 1's path approaches from the northwest and crosses the field outline before reaching the team. The centre of the run goes from (59.57, −2.69) to (55.38, 10.67). A spectator should be able to trace the path into a widening worn patch and follow the worked ground to a ragged grassy lip. The two marks on the [field plan](../evidence/mini-field-edges/plan.svg) use world metres, east and south positive.

1. **Entrance.** Keep wear in the last stretch of the existing path and at the near head of the run. The yard design leaves the approach from house 1 open. Use low ground wear through the team's working space. The flare, width and frequency of use are F.
2. **Outer margin.** Around (53, 15.7) the plot edge crosses a slope falling south and west. At x = 53 the model surface falls from 12.54 m at z = 15 to 12.09 m at z = 18. Use a taper of dry rough grass toward this lower shoulder. The brook is on the other side of the settlement. Moisture here is inferred from this illustrative terrain. Exact species, tuft size, siting and season colours are F.

## Modeller briefs and acceptance

Both pilots occupy the east plot on the sampled Mini height grid. Each has one draw surface, at most 800 triangles, no textures and no collision. The [marked spectator view](../evidence/mini-field-edges/acceptance.webp) locates both in the same 1280 × 720 frame, at the shipped 175 m overview distance and 20° yaw.

| Assignment | Editable model | Four seasonal states and acceptance |
|---|---|---|
| Turn the final 1.7 m wide path into a working headland centred at (59.02, −3.55). Follow its arriving tangent, then bend across the furrows for 3.9 m and widen to 2.3 m. | [Entrance generator](../museum/view/mini_field_entrance.gd) | Spring clods, summer weed and cereal strays, autumn straw and short stems, winter dead stalks and frost. The overlap runs back 4 m across the existing path fade so that wear reads continuously from house 1. |
| Fit a 9 m taper outside the southern lip, from (48.66, 15.36) to (57.4, 14.68), spreading up to 2 m downslope. | [Margin generator](../museum/view/mini_field_margin.gd) | Short spring blades, taller summer grass, ochre autumn blades and low winter growth. The seed fixes the clump positions through the year. Look for an irregular interruption of the smooth soil outline. |

These seasonal appearances are F. Deep snow conceals both ground treatments along with the approach path. The seasonal gate uses the existing snow value. [Camera captures before](../evidence/mini-field-edges/before) · [Matched captures after and remaining seasons](../evidence/mini-field-edges/after)

The matched spring frames added two draws and 869 rendered primitives at each yaw (20°, −40°, 80°). Captures and the field plan are excluded from the web pack. The full-day movement check on the modelled slope sampled 231 working poses, including five forward and three return turns. The render geometry has no physics body.
