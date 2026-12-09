# Twin Crowns production rollout

## Release target

Deliver two independently verifiable outcomes. **T0 visibility** means every available epoch can be selected and viewed in the public museum. **Twin Crowns adoption** means the selected epoch uses the accepted valley in the original flyover spectator mode. Ship visibility first if a terrain conversion needs more time. Track both outcomes per epoch until all 15 pass on the deployed SHA.

## Starting point and scope

The local [registry](../../museum/data/periods/index.json) at `832c0a5` already lists all 15 period manifests. Eleven are drafts; four are established. The selector orders entries by manifest year and starts in the oldest established epoch, Late Bronze. The [draft regression](../../checks/museum_village/test_draft_epochs.gd) exercises loading, pending households, time scrubbing, draft labels and the Early Bronze grinding craft. Local registration establishes the inventory. Public availability must be verified against a deployed build.

For T0, each settlement needs a named, selectable entry, its expected period-specific buildings visible in a useful opening shot, and working spectator controls. An unstaffed house can carry a pending explanation in Czech and English. Preserve existing crafts, exhibits, time controls and evidence cards. New workers, defences, bridges, ponds and mills can follow their own epoch briefs. The walk controller, guideposts and shortcuts belong to the internal scale study.

## Epoch checklist

Each row gives the acceptance baseline from the local manifests and homesteads. “Sites / staffed” counts visible building or ruin sites and the households with a craft. Verify all rows once on the current Web artifact for visibility, then again on Twin Crowns as each conversion lands.

| Epoch in selector order | Status | Sites / staffed | Distinguishing check |
|---|---|---:|---|
| Late Neolithic | Draft | 4 / 0 | Both apsidal and projecting-wall house forms appear. |
| Eneolithic | Draft | 9 / 1 | Sunken and surface houses sit correctly; the stone-working household and abandoned house remain visible. |
| Final Eneolithic | Draft | 2 / 0 | The post-built and log-built houses are both in frame. |
| Early Bronze | Draft | 5 / 1 | Two groups frame the accepted yard; select the grinding household and pan to the continuous brook. |
| Middle Bronze | Draft | 4 / 0 | Trench houses and the small post hut have supported footprints. |
| Late Bronze | Established, default | 12 / 12 | Březnice opens first on a fresh visit; all staffed houses and the exhibit survive a round trip through the selector. |
| Hallstatt C | Established | 5 / 5 | Five households retain their workplaces and selectable crafts. |
| La Tène | Draft | 3 / 0 | Three 12 × 6 m post houses fit the plateau. Keep the larger oppidum fit drawing as planning evidence. |
| Roman period | Draft | 3 / 0 | Render the two surface-house types and smaller hut. |
| Migration period | Draft | 2 / 0 | Both three-post hut footprints read from the spectator camera. |
| Early Slavic | Established | 4 / 4 | Four staffed houses and six exhibits retain their links and positions. |
| Hillfort period | Draft | 5 / 0 | Four log houses and one wattle house form the village below the future hillfort. |
| Early state | Draft | 4 / 0 | Church and official house are individually visible alongside the two log houses. |
| High medieval | Established | 8 / 8 | Eight staffed households and the exhibit retain their activities and access from the camera. |
| Deserted village, today | Draft | 3 / 0 | The three farm platforms remain ruins. Use the manifest’s epilogue label; its internal ID is `late_medieval`. |

## Delivery sequence

1. **Establish the release base and find the visibility gap.** Fetch current main and the last successful Pages deployment. Capture their SHAs, compare their registries with the inventory above, and review the feature branch from its merge base. Open the public museum in a fresh browser session and enumerate the selector in desktop and narrow layouts. Record each epoch as absent, listed only, or rendered successfully. Also record cold Web transfer and time to the first interactive overview. A complete public inventory closes the visibility milestone immediately.
2. **Close any T0 visibility gaps in one focused PR.** Follow the existing [loader](../../museum/app/village_loader.gd) and selector. Fix the evidenced cause: missing manifest registration, unavailable layout/asset, inaccessible selector entry, stale export or camera framing. Preserve draft labels and the default. Drive the real selector through every entry in both languages; assert the selected ID, site count, occupied/pending total, and the ability to select another epoch after a time scrub. Include the last item on a narrow viewport and a return to the default. Check the browser artifact for missing imports and invisible meshes. Release this independently if it improves the current museum.
3. **Prove production terrain integration with Early Bronze.** Use the [normal museum entry point](../../museum/app/museum_village.tscn), the accepted 500 m radius and full-size assets. Give the village renderer one shared source for mesh, height, normal, water and bounds. Port the validated five placements to epoch data and bind their existing IDs to the loader. Seat doors and craft stations, preserve any authored ground cuts, and set a per-epoch overview target. Keep the original spectator controls and evidence selection. Verify the yard, ford, tower knoll and pasture from above. Test switches between migrated and existing landscapes in both directions.
4. **Convert the other epochs in reviewable batches.** First migrate the simpler drafts (Late Neolithic, Final Eneolithic, Middle Bronze, La Tène, Roman, Migration, Hillfort, Early State and the deserted epilogue). Migrate Eneolithic separately to verify its terrain cuts and staffed household. Then migrate Hallstatt C, Early Slavic and High Medieval with their crafts and exhibits. Migrate the Late Bronze default once the shared renderer and multi-epoch transitions have passed. Each batch uses the same valley coordinates and preserves the epoch’s archaeological identity. Fit each footprint and evidence-card target individually; translate a whole village only where its sites actually fit. Use the checklist above for every batch.
5. **Preview, release and verify each deployable change.** Run the full museum suite, export using Godot 4.5.1 and open the Pages PR’s `web-export` artifact over HTTP. Compare transfer size and time to interactivity. Check the spectator on desktop and a narrow touch viewport, including pan, zoom, household selection and repeated epoch switches. Inspect the pack for accidental walk-only resources. Record final SHA, CI results, independent review verdict and labelled screenshots. Merge through the normal reviewed path and verify the resulting Pages deployment at the public museum root.
6. **Close against the live artifact.** Keep a release record with one row per registry ID: deployed SHA, visible T0 pass, Twin Crowns pass, sites/staffed, screenshot and any issue. Exercise all 15 on the same final deployed SHA. Check a fresh default visit, both selector languages, the unstaffed epilogue and a return to the default. A partially migrated release can pass T0 visibility while terrain adoption remains in progress.

## Build and backout

From the repository root, with the matching Godot 4.5.1 Web templates installed:

```sh
GODOT=/path/to/godot checks/museum_village/run.sh
mkdir -p build/web
godot --headless --import
godot --headless --import
godot --headless --export-release "Web" build/web/index.html
python3 -m http.server 8000 --directory build/web
```

The [Web preset](../../export_presets.cfg) includes runtime resources and excludes docs. The [Pages workflow](../../.github/workflows/pages.yml) publishes the single-threaded Godot export at the site root and keeps the separate diorama under /diorama/. A documentation-only merge does not trigger a Pages deployment. During integration, exclude the study scene and its controller from the Web pack while retaining the shared valley asset. Inspect the exported artifact and verify the museum opens directly in spectator mode.

If the live check fails, revert the production integration change on main through the usual review path, let Pages redeploy and repeat the default-epoch and Early Bronze smoke tests. Keep the committed source, decisions and maps available for the fix.
