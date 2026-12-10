"""Export the accepted terrain for the Godot walk from its Blender master."""
from itertools import groupby
from pathlib import Path

import bpy

def scale_woodland(mesh):
    """The master stores each trunk followed by its three crown lobes."""
    trunk_slot = mesh.materials.find("Branch clay")
    runs = groupby(mesh.polygons, key=lambda face: face.material_index == trunk_slot)
    heights = []
    for is_trunk, trunk_faces in runs:
        if not is_trunk:
            raise ValueError("Expected a trunk before its crown")
        trunk = {index for face in trunk_faces for index in face.vertices}
        _, crown_faces = next(runs)
        tree = trunk | {index for face in crown_faces for index in face.vertices}
        root = min((mesh.vertices[i].co for i in trunk), key=lambda point: point.z).copy()
        for index in tree:
            point = mesh.vertices[index].co
            point[:] = root + (point - root) * 0.4
        heights.append(5 * max(mesh.vertices[i].co.z - root.z for i in tree))
    if not heights or min(heights) < 6 or max(heights) > 20:
        raise ValueError(f"Woodland height outside the museum scale: {heights}")
    print(f"Woodland: {len(heights)} trees, {min(heights):.1f}–{max(heights):.1f} m tall")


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
    if group == "04":
        scale_woodland(obj.data)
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
