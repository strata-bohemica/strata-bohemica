#!/usr/bin/env python3
"""Build the High Medieval landscape and vegetation data (SB-177).

Copies the selected MED-WOODLAND and LT-HAY models into assets/, updates
museum/data/assets.json, creates museum/data/villages/high_medieval-terrain.json
with terrain cuts for the pond, millrace and hollow way, and extends
museum/data/villages/high_medieval.json with the mill, vegetation, barrows and
other memory-layer objects.
"""
import json
import math
import os
import shutil
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import anchors as anc

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DATA = os.path.join(ROOT, "museum", "data")
ASSETS = os.path.join(ROOT, "assets")
STUDIO = "/home/johnny/projects/strata-bohemica-studio/art/returns"


def load_json(path):
    with open(path, "r", encoding="utf-8") as f:
        return json.load(f)


def save_json(path, data, indent=2, trailing_newline=True):
    with open(path, "w", encoding="utf-8") as f:
        json.dump(data, f, indent=indent, ensure_ascii=False)
        if trailing_newline:
            f.write("\n")


def copy_asset_models(asset_id, batch, models):
    """Copy the source revision of one asset and refresh assets.json entries for the listed models."""
    src_dir = os.path.join(STUDIO, batch, asset_id, "r001")
    dst_dir = os.path.join(ASSETS, asset_id, "r001")
    os.makedirs(os.path.join(dst_dir, "models"), exist_ok=True)
    for name in ("asset.json", "CHANGELOG.md", "PROVENANCE.md"):
        s = os.path.join(src_dir, name)
        if os.path.exists(s):
            shutil.copy2(s, os.path.join(dst_dir, name))
    for m in models:
        shutil.copy2(
            os.path.join(src_dir, "models", m + ".glb"),
            os.path.join(dst_dir, "models", m + ".glb"),
        )

    asset_json = load_json(os.path.join(src_dir, "asset.json"))
    assets = load_json(os.path.join(DATA, "assets.json"))
    entry = assets.setdefault(asset_id, {})
    entry.setdefault("source", f"{batch}/{asset_id}")
    entry.setdefault("rev", "r001")
    models_dict = entry.setdefault("models", {})
    by_file = {}
    for m in asset_json.get("models", []):
        stem = os.path.basename(m.get("file", "")).replace(".glb", "")
        by_file[stem] = m
    for m in models:
        if m in models_dict:
            # Preserve the existing entry (already synced with the right shape).
            continue
        model = by_file[m]
        norm, _ = anc.normalize_model_anchors(asset_json, model)
        anchors_out = {}
        for aname, a in norm.items():
            if a.get("frame", "model") != "model":
                # Catalogue.anchor only accepts model-space points.
                continue
            yaw = a.get("yaw_deg_about_plusY", a.get("yaw_deg", 0.0))
            anchors_out[aname] = {
                "frame": a.get("frame", "model"),
                "source_key": a.get("source_key", ""),
                "translation": a["translation"],
                "yaw_deg": yaw,
                "yaw_deg_about_plusY": yaw,
            }
        anims = model.get("animations", {})
        if isinstance(anims, list) and len(anims) == 0:
            anims = {}
        models_dict[m] = {
            "file": f"{asset_id}/r001/models/{m}.glb",
            "animations": anims,
            "anchors": anchors_out,
        }
    # assets.json is kept with 1-space indentation and no trailing newline to match sync_assets.py output.
    save_json(os.path.join(DATA, "assets.json"), assets, indent=1, trailing_newline=False)
    print(f"Updated {asset_id}: {', '.join(models)}")


def build_terrain():
    src = load_json(os.path.join(DATA, "villages", "breznice-terrain.json"))
    src["note"] = (
        "Shared Březnice height field with MED landscape cuts (SB-177): pond on the common, "
        "millrace from the brook to the mill, and the hollow way leading east. "
        "Original note: " + src.get("note", "")
    )
    src["cuts"] = [
        # Pond on the common.
        {"x": 8.0, "z": 0.0, "radius_m": 8.0, "edge_m": 2.0, "depth_m": 1.0},
        # Millrace from the brook to the mill (west of the village).
        {"x": -48.0, "z": 32.0, "radius_m": 1.5, "edge_m": 1.0, "depth_m": 0.4},
        {"x": -50.5, "z": 33.5, "radius_m": 1.5, "edge_m": 1.0, "depth_m": 0.4},
        {"x": -53.0, "z": 35.0, "radius_m": 1.5, "edge_m": 1.0, "depth_m": 0.4},
        # Hollow way running east from the fields toward the village.
        {"x": 56.0, "z": 24.0, "radius_m": 2.5, "edge_m": 1.5, "depth_m": 0.6},
        {"x": 53.0, "z": 14.0, "radius_m": 2.5, "edge_m": 1.5, "depth_m": 0.6},
        {"x": 51.0, "z": 10.0, "radius_m": 2.0, "edge_m": 1.0, "depth_m": 0.5},
    ]
    out = os.path.join(DATA, "villages", "high_medieval-terrain.json")
    save_json(out, src)
    print(f"Wrote {out}")


def within_disc(pos, radius=70.0):
    return math.hypot(pos[0], pos[1]) <= radius


def build_village():
    v = load_json(os.path.join(DATA, "villages", "high_medieval.json"))

    # Terrain pads are now present.
    v["note"] = (
        "F: hypothetical composed High Medieval colonisation village (F) on the shared Březnice terrain, "
        "with no claim of settlement at a specific site. Two rows of four parcels around a 90 x 24 m common; "
        "a pond, millrace and hollow way are cut into the MED terrain (SB-177). "
        "Memory layer: prehistoric barrows, a rampart remnant, an old hollow way and field balks (R), "
        "shown as surviving landscape marks. Vegetation uses selected MED-WOODLAND pollards, coppice and stumps, "
        "plus LT-HAY-001 meadow tiles (R)."
    )

    v["memory_class"] = "F"

    v["mill"] = {
        "pos": [-45.0, 32.0],
        "yaw_deg": 90.0,
        "model": "MED-MILL-001/mill_house",
        "class": "R",
        "note": "R: water mill by the brook; the plan places MED-MILL-001 near the stream (R).",
    }

    v["barrows"] = [
        {
            "pos": [-28.0, -52.0],
            "yaw_deg": 15.0,
            "diameter_m": 12.0,
            "height_m": 1.1,
            "seed": 31,
            "stones": 14,
            "note": "R: a long/prehistoric barrow surviving as a grassed mound in the landscape (R). (F)",
        },
        {
            "pos": [22.0, -56.0],
            "yaw_deg": 110.0,
            "diameter_m": 10.0,
            "height_m": 0.9,
            "seed": 47,
            "stones": 12,
            "note": "R: a prehistoric barrow surviving as a grassed mound in the landscape (R). (F)",
        },
    ]

    # Generic memory objects from LAND-003; the view does not place them yet, but the data is recorded.
    v["memory_objects"] = [
        {
            "ref": "LAND-003/rampart_remnant_overgrown",
            "pos": [-12.0, 54.0],
            "yaw_deg": -10.0,
            "scale": 1.0,
            "class": "R",
            "note": "R: prehistoric rampart remnant overgrown as landscape memory (F).",
        },
        {
            "ref": "LAND-003/hollow_way_old",
            "pos": [54.0, 18.0],
            "yaw_deg": -70.0,
            "scale": 1.0,
            "class": "R",
            "note": "R: old hollow way preserved as a landscape mark (F).",
        },
        {
            "ref": "LAND-003/field_balk",
            "pos": [53.0, -34.5],
            "yaw_deg": 90.0,
            "scale": 1.0,
            "class": "R",
            "note": "R: field balk between strips (F).",
        },
        {
            "ref": "LAND-003/field_balk",
            "pos": [53.0, 34.5],
            "yaw_deg": 90.0,
            "scale": 1.0,
            "class": "R",
            "note": "R: field balk between strips (F).",
        },
    ]

    v["vegetation"] = [
        # Meadow tiles in the back strips.
        {"ref": "LT-HAY-001/meadow_tile", "pos": [-15.0, -37.0], "yaw_deg": 0.0, "scale": 1.0, "class": "R", "note": "R: mown meadow / louka behind the north row (LT-HAY-001)."},
        {"ref": "LT-HAY-001/meadow_tile", "pos": [20.0, -37.0], "yaw_deg": 0.0, "scale": 1.0, "class": "R", "note": "R: mown meadow / louka behind the north row (LT-HAY-001)."},
        {"ref": "LT-HAY-001/meadow_tile", "pos": [-15.0, 37.0], "yaw_deg": 0.0, "scale": 1.0, "class": "R", "note": "R: mown meadow / louka behind the south row (LT-HAY-001)."},
        {"ref": "LT-HAY-001/meadow_tile", "pos": [20.0, 37.0], "yaw_deg": 0.0, "scale": 1.0, "class": "R", "note": "R: mown meadow / louka behind the south row (LT-HAY-001)."},
        {"ref": "LT-HAY-001/haycock", "pos": [-5.0, -38.0], "yaw_deg": 0.0, "scale": 1.0, "class": "R", "note": "R: haycock (LT-HAY-001)."},
        {"ref": "LT-HAY-001/haycock", "pos": [10.0, 38.0], "yaw_deg": 0.0, "scale": 1.0, "class": "R", "note": "R: haycock (LT-HAY-001)."},

        # Woodland edge: pollards, coppice stools and stumps.
        {"ref": "MED-WOODLAND-001/oak_pollard", "pos": [-55.0, -20.0], "yaw_deg": 30.0, "scale": 0.9, "class": "R", "note": "R: pollarded oak at the woodland edge (MED-WOODLAND-001)."},
        {"ref": "MED-WOODLAND-001/oak_pollard", "pos": [58.0, -25.0], "yaw_deg": 120.0, "scale": 0.85, "class": "R", "note": "R: pollarded oak at the woodland edge (MED-WOODLAND-001)."},
        {"ref": "MED-WOODLAND-001/hornbeam_pollard", "pos": [-58.0, 25.0], "yaw_deg": 200.0, "scale": 0.95, "class": "R", "note": "R: pollarded hornbeam (MED-WOODLAND-001)."},
        {"ref": "MED-WOODLAND-001/hornbeam_pollard", "pos": [60.0, 15.0], "yaw_deg": 45.0, "scale": 0.9, "class": "R", "note": "R: pollarded hornbeam (MED-WOODLAND-001)."},
        {"ref": "MED-WOODLAND-001/coppice_stool", "pos": [-50.0, -40.0], "yaw_deg": 80.0, "scale": 1.0, "class": "R", "note": "R: coppice stool (MED-WOODLAND-001)."},
        {"ref": "MED-WOODLAND-001/coppice_stool", "pos": [55.0, 40.0], "yaw_deg": 160.0, "scale": 1.0, "class": "R", "note": "R: coppice stool (MED-WOODLAND-001)."},
        {"ref": "MED-WOODLAND-001/stumps_set", "pos": [-45.0, -48.0], "yaw_deg": 0.0, "scale": 1.0, "class": "R", "note": "R: stumps from woodland clearance (MED-WOODLAND-001)."},
        {"ref": "MED-WOODLAND-001/stumps_set", "pos": [48.0, 48.0], "yaw_deg": 90.0, "scale": 1.0, "class": "R", "note": "R: stumps from woodland clearance (MED-WOODLAND-001)."},
    ]

    # Sanity check: every added point must fit the disc.
    for group, key in ((v.get("barrows", []), "barrows"), (v.get("memory_objects", []), "memory_objects"), (v.get("vegetation", []), "vegetation")):
        for item in group:
            pos = item["pos"]
            if not within_disc(pos):
                raise RuntimeError(f"{key} point {pos} is outside the 70 m disc")

    save_json(os.path.join(DATA, "villages", "high_medieval.json"), v)
    print("Updated high_medieval.json")


def update_period():
    p = load_json(os.path.join(DATA, "periods", "high_medieval.json"))
    p["village"]["terrain"] = "villages/high_medieval-terrain.json"
    p["note"] = "Epocha MED. Rytmus dne je F (fikce) a přebírá segmenty bronze_late. Pravidlo F: neděle bez polních prací. Terén a vegetace jsou z SB-177; usedlosti přijdou v SB-168."
    save_json(os.path.join(DATA, "periods", "high_medieval.json"), p)
    print("Updated periods/high_medieval.json")


if __name__ == "__main__":
    copy_asset_models("MED-WOODLAND-001", "medieval-batch1", ["coppice_stool", "hornbeam_pollard", "oak_pollard", "stumps_set"])
    copy_asset_models("LT-HAY-001", "latene-batch1", ["meadow_tile", "haycock"])
    build_terrain()
    build_village()
    update_period()
    print("Done.")
