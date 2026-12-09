# Twin Crowns production rollout

## Release target

Ship the accepted landscape through the museum’s existing Early Bronze epoch selector. A visitor opens the museum, chooses Early Bronze, arrives at the plateau, inspects the grinding household, walks to the ford and can switch back to another epoch. Keep the existing default epoch for the first release. Early Bronze can ship with its current draft designation.

The standalone walk already verifies scale, ford depth, ascent, building collision and quern placement. The production entry point is [museum_village.tscn](../../museum/app/museum_village.tscn). Static terrain alone does not connect visitor UI, epoch state or animated crafts.

| Step | Work | Evidence to advance |
|---|---|---|
| 1. Establish the integration base | Fetch current main, compare the feature branch against it, inspect all intervening terrain commits and resolve overlapping museum work in an integration worktree. Preserve the accepted source commit as the comparison point. | Reviewed branch diff and a clean import with Godot 4.5.1. Record baseline Web pack size and load behaviour before integration. |
| 2. Integrate Early Bronze | Reuse the valley and accepted metre coordinates in the normal village renderer. Move prototype placements into epoch data. Bind house IDs to the existing homesteads and grinding craft. Resolve heights from terrain; share one terrain/collision instance. Update camera bounds and navigation for the 500 m radius. Start the visitor at the yard and retain access to the ford. | Normal selector opens the five-house settlement. The grinding worker, evidence card, time controls and overview work. Switching epochs repeatedly restores the correct terrain, camera and inhabitants. |
| 3. Verify the visitor build | Run the full museum checks and the ford walking regression. Exercise Early Bronze from a fresh session in English and Czech. Test keyboard/mouse and a narrow touch viewport. Check shadows and readability at the ford, landing and pasture opening. Measure Web pack and first load against the baseline. | Record Godot version, tested SHA, screenshots, actual transfer size and any observed browser regression. Keep the Blender source and maps outside the runtime import. |
| 4. Preview the actual Web artifact | Open an integration PR. The Pages workflow builds PRs without deploying. Download its web-export artifact and serve it over HTTP. Exercise the normal museum URL flow, including a return to the existing default epoch. | Full museum checks, successful Web export and independent review at the final SHA. Inspect the web-audio result; the current workflow treats it as report-only. |
| 5. Release and check | Merge the reviewed integration change to main. Runtime paths trigger the existing Pages build and deployment. Verify the deployed SHA in Actions and open the museum root in a fresh browser session. | Early Bronze selector, grinding household, ford and epoch switching pass on the deployed build. Record the deployment URL, SHA and outcome. |
| 6. Expand across epochs | Reuse the same landscape for each later conversion. Re-site houses, roads and camera entries per epoch. Introduce the bridge, tower, waterworks and mill only in epochs that support them. Check settlement capacity before committing the fortified layout. | Each migrated epoch passes its data checks and an in-browser visit. The brook, ridge, plateau and landmark coordinates remain consistent between epochs. |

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

The [Web preset](../../export_presets.cfg) includes runtime resources and excludes docs. The [Pages workflow](../../.github/workflows/pages.yml) publishes the single-threaded Godot export at the site root and keeps the separate diorama under /diorama/. A documentation-only merge does not trigger a Pages deployment. The standalone walk currently resides under museum and can affect pack size even before it is reachable through the visitor UI.

If the live check fails, revert the production integration change on main through the usual review path, let Pages redeploy and repeat the default-epoch and Early Bronze smoke tests. Keep the committed source, decisions and maps available for the fix.
