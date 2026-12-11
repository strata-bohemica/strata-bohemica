"""Bake the collection's three orthographic previews with Blender --background --python."""
import base64
import hashlib
import json
from pathlib import Path
import sys
import struct
import zlib

import bpy
import numpy as np
from mathutils import Vector
from mathutils.bvhtree import BVHTree

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "museum/data"
DEFAULT_SIZE = 24
PREVIEW_SIZES = {"BREZ-WOMAN-001/standing": 192}


def png(rgba):
    def chunk(tag, payload):
        return struct.pack(">I", len(payload)) + tag + payload + struct.pack(">I", zlib.crc32(tag + payload))
    rows = b"".join(b"\0" + row.tobytes() for row in rgba)
    header = struct.pack(">IIBBBBB", rgba.shape[1], rgba.shape[0], 8, 6, 0, 0, 0)
    return b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", header) + chunk(b"IDAT", zlib.compress(rows, 9)) + chunk(b"IEND", b"")


def bake(path, size):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    bpy.ops.import_scene.gltf(filepath=str(path))
    points, faces, colors = [], [], []
    depsgraph = bpy.context.evaluated_depsgraph_get()
    for obj in bpy.context.visible_objects:
        if obj.type != "MESH" or obj.hide_render:
            continue
        # glTF rigs can add hidden bone-display meshes; bake the visible posed surface.
        obj = obj.evaluated_get(depsgraph)
        mesh = obj.data
        start = len(points)
        for vert in mesh.vertices:
            p = obj.matrix_world @ vert.co
            points.append((p.x, p.z, -p.y))
        mesh.calc_loop_triangles()
        color = mesh.color_attributes.active_color
        for tri in mesh.loop_triangles:
            faces.append(tuple(start + v for v in tri.vertices))
            if color:
                i = tri.vertices[0] if color.domain == "POINT" else tri.loops[0]
                rgb = color.data[i].color_srgb[:3]
            else:
                material = mesh.materials[tri.material_index] if mesh.materials else None
                rgb = material.diffuse_color[:3] if material else (0.50, 0.42, 0.32)
            colors.append(rgb)
    tree = BVHTree.FromPolygons(points, faces, all_triangles=True)
    low = np.min(points, axis=0)
    high = np.max(points, axis=0)
    span = high - low
    atlas = np.zeros((size, size * 3, 4), dtype=np.uint8)
    for axis, (horizontal, vertical) in enumerate([(2, 1), (0, 2), (0, 1)]):
        direction = Vector((0, 0, 0))
        direction[axis] = -1
        for row in range(size):
            for col in range(size):
                eye = low.copy()
                eye[axis] = high[axis] + 1
                eye[horizontal] += (col + 0.5) * span[horizontal] / size
                v = (row + 0.5) / size
                eye[vertical] += (v if axis == 1 else 1 - v) * span[vertical]
                _, normal, idx, _ = tree.ray_cast(Vector(eye), direction)
                if idx is not None:
                    shade = 0.75 + 0.25 * abs(normal[axis])
                    rgb = np.clip(np.array(colors[idx]) * shade * 255, 0, 255)
                    atlas[row, axis * size + col] = [*(rgb.astype(np.uint8) // 8 * 8), 255]
    return {"min": low.tolist(), "max": high.tolist(),
            "png": base64.b64encode(png(atlas)).decode(),
            "sha256": hashlib.sha256(path.read_bytes()).hexdigest()}


catalogue = json.loads((DATA / "assets.json").read_text())
kits = json.loads((DATA / "landscape/assemblies.json").read_text())
refs = {p["model"] for kit in kits.values() for level in ("near", "far") for p in kit[level]}
refs.update(card["model"] for card in json.loads((DATA / "exhibits/collection.json").read_text()))
out = DATA / "previews"
out.mkdir(exist_ok=True)
if "--" in sys.argv:
    requested = set(sys.argv[sys.argv.index("--") + 1:])
    if requested - refs:
        raise ValueError(f"Unknown preview models: {sorted(requested - refs)}")
    refs = requested
for ref in sorted(refs):
    asset, name = ref.split("/")
    path = ROOT / "assets" / catalogue[asset]["models"][name]["file"]
    preview = bake(path, PREVIEW_SIZES.get(ref, DEFAULT_SIZE))
    if asset == "TC-BANK-001":
        for obj in bpy.context.scene.objects:
            if obj.type == "MESH":
                modifier = obj.modifiers.new("Preview simplification", "DECIMATE")
                modifier.ratio = 0.15
        bpy.ops.export_scene.gltf(filepath=str(out / (asset + "_" + name + ".glb")), export_apply=True)
    (out / (asset + "_" + name + ".json")).write_text(json.dumps(preview, separators=(",", ":")) + "\n")
