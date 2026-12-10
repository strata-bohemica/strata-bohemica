# Maintenance studies for the Březnice Mini

Kuna and colleagues describe up to three successive plaster layers on wall daub at Březnice (§5.3.1). This supports returning to a wall to renew its finish. The size of an exposed repair, its colour after drying, and the moment at which the museum shows it are modeller choices. Figure 9 is the authors’ interpretation of a house biography and provides context for the building materials. [Kuna et al., deposition analysis](https://naos-be.zcu.cz/server/api/core/bitstreams/5d93fa40-360f-4931-8205-53a35c41cb0b/content)

Hvožďany lies about 5 km from Březnice. Both Ha A2/B1 assemblages contain abundant millet. These crop remains document plants available in the region. They cannot identify the covering on a house. A deposit of burned building material gives little purchase on the shape of an intact eave. The roof substrate, fastening method, interval between repairs and prevailing exposure of a particular house remain open. [Šálková et al., comparative settlement analysis](https://www.academia.edu/127775960/Waste_disposal_processes_and_landfill_management_in_Late_Bronze_Age_inner_periphery_of_the_central_Europe_B%C5%99eznice_settlement_site_South_Bohemia_)

Experimental buildings require roof maintenance. Näsman records renewal of a reconstructed roof and specifically notes the loss of information when its decay went undocumented. Use the observation to motivate different states of upkeep. Assigning a repaired length to a Březnice ridge or eave is F. [Näsman, maintenance of reconstructed houses](https://www.exarc.net/issue-2013-2/ea/aspects-realizing-house-reconstructions-scandinavian-perspective)

At Hitzacker experimental builders seated paired rafters on the eaves beams and lashed them at the ridge. Figures 9–10 illustrate laying reed in courses. The builders opened tied bundles and spread the stems by hand. This is the visual reference for the slight variation along a renewed edge. This northern German longhouse offers a physical reference for load paths. Its measurements and joints do not establish the external ridge or eave treatment at Březnice. The Mini retains the host roof pitch and existing covering. [Hitzacker reconstruction, sections on timber framing and roof truss](https://www.exarc.net/issue-2018-2/ea/construction-bronze-age-longhouse-model)

## Modelling schedule

Each row proposes an F history for an existing house. A and B refer to the HOUSE-004 and HOUSE-005 hosts respectively. Their project footprints are 15 × 5.5 m and 8.5 × 5 m. Both ridges run along local X. The door side is +Z. Apply the existing yaw once at the house root. The yaw and door directions below are copied from Mini.

| ID | Host | Yaw / door | Proposed spectator cue and reason |
|---|---|---|---|
| 1 | A plain | 81.7° E | Pilot. A run of new bundles has restored the lower door-side slope. Carry the lighter tips through the eave outline for half the roof length. |
| 2 | B limewash | −87.8° W | Pilot. Keep a quiet roof over a renewed wall panel beside the entrance. Feather the margins where fresh clay meets the old coat. |
| 3 | A pattern | −81.2° W | A darker old slope across from the door. Let the original gable finish show at close range. |
| 4 | B plain | −95.7° W | A short raised cap at the negative-X end marks a local ridge repair. |
| 5 | A limewash | 92.3° E | A nearly uniform roof with a slight difference between slopes suggests even upkeep. |
| 6 | B plain | 85.3° E | Renewal along most of the back eave makes a long pale lower edge against an older roof. |
| 7 | A plain | −87.1° W | A low patch of renewed clay on the door wall stops short of the opening. Leave the roof quiet. |
| 8 | B pattern | 86.4° E | Keep the old cap and slightly subdue the door-side roof face. The existing finish carries the close view. |
| 9 | A limewash | 82.0° E | Renew a segment across the middle of the ridge. Both slopes should meet the cap. |
| 10 | B plain | 76.0° E | A single, relatively fresh roof coat gives a broad warm plane. Avoid discrete patches. |
| 11 | A plain | −91.7° W | Renew the positive-X end of the door-side eave. Its short run should distinguish it from house 1. |
| 12 | B limewash | −82.1° W | A worn patch reveals an earlier wall coat on the back face. Keep the entrance quiet. |

Roof-edge modeller — fit cap and eave meshes directly to the host Roof surface, preserving the original pitch. Target at most 120 additional triangles and one draw per repaired house. Wall and roof finish modeller — reuse the host texture coordinates and retain their relief, with no additional geometry or image atlas. Use the existing host GLBs as scale references. Deliver an editable Blender scene for each geometry family, compact game exports and matching Godot views of the actual hosts. Judge houses 1 and 2 at default orbit, from the opposite side and close up before extending either family.

## Attachment and material references

Home coordinates are in metres, with positive X along the ridge and +Z at the doorway. Each long house has a roof edge near |Z| = 3.17 and a wall at |Z| = 2.75. On the compact host these distances are 2.94 and 2.50. The signed side, run centre and half-length for each fitted finish are recorded directly in the [Mini house schedule in the epoch manifest](../museum/data/periods/bronze_late.json). The ridge caps sample the host surface at each vertex. Their run lengths are 2.85 m on house 4 and 3.8 m on house 9. Both use a single vertex-coloured material.

For the eave, retain the existing thatch fibres and pull the outer portion down and outward. For face weathering, preserve the fibre pattern and distribute tonal change across one slope. Roof freshness and exposure direction are F. The daub patch follows the existing wall surface up to the face of the frame. The local layer sequence supports resurfacing, while the extent, colour, age and placement of a visible patch are F. House 12 uses the older coat showing through the later finish. The host patterns on houses 3 and 8 predate this pass. The schedules of the associated crafts supply no evidence for these treatments.
