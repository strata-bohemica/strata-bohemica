"""Export the accepted terrain for the Godot walk from its Blender master."""
from pathlib import Path

import bpy

root = Path(__file__).resolve().parents[2]
output = root / "museum/studies/twin_crowns/valley.glb"
names = {"01": "Valley-col", "02": "Stratum", "03": "Brook", "04": "Woodland"}
bpy.ops.object.select_all(action="DESELECT")
for obj in bpy.context.scene.objects:
    group = obj.name[:2]
    if obj.type != "MESH" or group not in names:
        continue
    obj.select_set(True)
    obj.name = names[group]
    if group == "01":
        for vertex in obj.data.vertices:
            x, _, z = vertex.co
            distance = abs(x - 69)
            if distance < 3.5:
                blend = min(1.0, (3.5 - distance) / 1.8)
                ford_bed = -0.55 + 0.009 * x - 0.10
                vertex.co.z += max(0.0, ford_bed - z) * blend**2 * (3 - 2 * blend)

result = bpy.ops.export_scene.gltf(
    filepath=str(output), use_selection=True, export_yup=True,
    export_animations=False, export_cameras=False, export_lights=False,
)
if "FINISHED" not in result:
    raise RuntimeError(f"Terrain export failed: {result}")
