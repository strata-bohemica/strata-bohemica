"""Sample the unmodified Blender master for the museum terrain height queries."""
import json
import math
from pathlib import Path

import bpy
from mathutils import Vector
from mathutils.bvhtree import BVHTree

ground = next(obj for obj in bpy.context.scene.objects if obj.name.startswith("01"))
surface = BVHTree.FromObject(ground, bpy.context.evaluated_depsgraph_get())
down = Vector((0, 0, -1))
heights = []
for row in range(501):
    for column in range(501):
        x, y = (column - 250) * 0.4, (row - 250) * 0.4
        radius = math.hypot(x, y)
        if radius > 99.96:
            x, y = x * 99.96 / radius, y * 99.96 / radius
        hit = surface.ray_cast(Vector((x, y, 80)), down)[0]
        elevation = hit.z if hit else 0
        # Apply the same ford grading as the glTF exporter.
        blend = max(0, min(1, (3.5 - abs(x - 69)) / 1.8))
        elevation += max(0, -0.65 + 0.009 * x - elevation) * blend**2 * (3 - 2 * blend)
        heights.append(round(elevation * 500))

grid = dict(schema=1, size=501, step_m=2, x0=-500, z0=500, heights_cm=heights)
output = Path(__file__).resolve().parents[2] / "museum/data/landscape/twin_crowns.json"
output.write_text(json.dumps(grid, separators=(",", ":")) + "\n")
