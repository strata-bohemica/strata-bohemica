#!/usr/bin/env python3
"""Build the High Medieval (MED) village layout (SB-167).

usage: python3 tools/build_high_medieval.py

Two rows of four parcels around a common, a pond and three field strips on the shared
Březnice terrain. The built rectangle is 90 x 80 m so its farthest corner (66.4 m) stays
inside the shared 70 m disc; the parcels are reduced to 22.5 x 28 m (class R) rather than
enlarging the disc and disturbing epoch 1. Outputs museum/data/villages/high_medieval.json.
"""
import json, math, os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DATA = os.path.join(ROOT, "museum/data/villages")

terrain = json.load(open(os.path.join(DATA, "breznice-terrain.json")))
base = json.load(open(os.path.join(DATA, "breznice.json")))
furrows = json.load(open(os.path.join(DATA, "breznice-furrows.json")))
n, step, x0, z0 = terrain["size"], terrain["step_m"], terrain["x0"], terrain["z0"]
H = [h / 100.0 for h in terrain["heights_cm"]]

def height_at(x, z):
    c = max(0, min(n - 1, int(round((x - x0) / step))))
    r = max(0, min(n - 1, int(round((z0 - z) / step))))
    return H[r * n + c]

# Built rectangle: common 90 x 24 m along x, one 28 m deep parcel row on each side.
CX, CZ = 8.0, 0.0
COMMON_L, COMMON_W = 90.0, 24.0
PARCEL_W, PARCEL_D = 22.5, 28.0
X0, X1 = CX - COMMON_L / 2.0, CX + COMMON_L / 2.0          # -37 .. 53
Z_BACK, Z_FRONT = CZ - COMMON_W / 2.0 - PARCEL_D, CZ - COMMON_W / 2.0   # -40 .. -12 (north)
Z_FRONT_S, Z_BACK_S = CZ + COMMON_W / 2.0, CZ + COMMON_W / 2.0 + PARCEL_D  # 12 .. 40 (south)
COLS = [X0 + i * PARCEL_W for i in range(5)]

houses, parcels = [], []
for i in range(4):
    xa, xb = COLS[i], COLS[i + 1]
    xc = (xa + xb) / 2.0
    # north row: ids 1-4, gable to the common (+Z, south)
    hid = i + 1
    zc = (Z_BACK + Z_FRONT) / 2.0
    houses.append({"id": hid, "cluster": "north", "label": "Usedlost %d" % hid,
                   "pos": [round(xc, 2), round(zc, 2)], "y": round(height_at(xc, zc), 2),
                   "yaw_deg": 0.0, "door": "S", "row": "north"})
    parcels.append({"id": hid, "house_id": hid, "row": "north",
                    "width_m": PARCEL_W, "depth_m": PARCEL_D,
                    "corners": [[round(xa, 2), round(Z_BACK, 2)], [round(xb, 2), round(Z_BACK, 2)],
                                [round(xb, 2), round(Z_FRONT, 2)], [round(xa, 2), round(Z_FRONT, 2)]],
                    "note": "R: parcel with house, front yard and a back strip (záhumenice); class (R)."})
    # south row: ids 5-8, gable to the common (-Z, north) after a 180 deg turn
    hid = i + 5
    zc = (Z_FRONT_S + Z_BACK_S) / 2.0
    houses.append({"id": hid, "cluster": "south", "label": "Usedlost %d" % hid,
                   "pos": [round(xc, 2), round(zc, 2)], "y": round(height_at(xc, zc), 2),
                   "yaw_deg": 180.0, "door": "N", "row": "south"})
    parcels.append({"id": hid, "house_id": hid, "row": "south",
                    "width_m": PARCEL_W, "depth_m": PARCEL_D,
                    "corners": [[round(xa, 2), round(Z_FRONT_S, 2)], [round(xb, 2), round(Z_FRONT_S, 2)],
                                [round(xb, 2), round(Z_BACK_S, 2)], [round(xa, 2), round(Z_BACK_S, 2)]],
                    "note": "R: parcel with house, front yard and a back strip (záhumenice); class (R)."})

fields = [
    [[X0, Z_BACK], [X1, Z_BACK], [X1, Z_BACK + 6.0], [X0, Z_BACK + 6.0]],
    [[X0, Z_BACK_S - 6.0], [X1, Z_BACK_S - 6.0], [X1, Z_BACK_S], [X0, Z_BACK_S]],
    [[X1, -10.0], [X1 + 11.0, -10.0], [X1 + 11.0, 10.0], [X1, 10.0]],
]

paths = [
    {"kind": "lane_north", "class": "R", "points": [[X0 + 2, -10.0], [CX - 20, -10.0], [CX + 20, -10.0], [X1 - 2, -10.0]]},
    {"kind": "lane_south", "class": "R", "points": [[X0 + 2, 10.0], [CX - 20, 10.0], [CX + 20, 10.0], [X1 - 2, 10.0]]},
    {"kind": "hollow_way", "class": "F", "points": [[58.0, 32.0], [56.0, 22.0], [52.0, 14.0], [X1 - 2.0, 10.0]]},
    {"kind": "lane_east", "class": "R", "points": [[X1 - 2.0, -10.0], [X1 + 2.0, 0.0], [X1 - 2.0, 10.0]]},
]

def in_rect(x, z, xa, xb, za, zb, margin=0.0):
    return xa - margin <= x <= xb + margin and za - margin <= z <= zb + margin

def in_field(x, z, margin=1.0):
    for f in fields:
        xs = [p[0] for p in f]
        zs = [p[1] for p in f]
        if in_rect(x, z, min(xs), max(xs), min(zs), max(zs), margin):
            return True
    return False

trees = []
for tr in base["trees"]:
    x, z = tr["pos"]
    if in_rect(x, z, X0 - 16.0, X1 + 13.0, Z_BACK - 4.0, Z_BACK_S + 4.0):
        continue
    if in_field(x, z):
        continue
    if math.hypot(x, z) > 70.0:
        continue
    trees.append(tr)

houses.sort(key=lambda h: h["id"])
parcels.sort(key=lambda p: p["id"])

max_corner = max(math.hypot(c[0], c[1]) for p in parcels for c in p["corners"])

village = {
    "id": "high_medieval",
    "schema": 1,
    "disc_radius_m": 70.0,
    "note": ("F: hypothetical composed High Medieval colonisation village (F) on the shared Březnice terrain, "
             "with no claim of settlement at a specific site. Two rows of four parcels around a 90 x 24 m common; "
             "the common length is R (Horní Lhotka 155 x 33 m is E; Berounsko 140 x 160 m with 35 x 50-60 m parcels "
             "is an E comparator). The parcels are reduced to 22.5 x 28 m (R) so the whole 90 x 80 m built area, "
             "farthest corner %.1f m, fits the shared 70 m disc, which is left unchanged. Pond on the common (R); "
             "the two back field strips and the side tract are R, the hollow way is F in its course; the back 6 m "
             "of each parcel is its záhumenice strip. Terrain pads come in MED-14."
             % max_corner),
    "layout": {
        "extent_m": [COMMON_L, PARCEL_D * 2.0 + COMMON_W],
        "area_m2": COMMON_L * (PARCEL_D * 2.0 + COMMON_W),
        "common_m": [COMMON_L, COMMON_W],
        "parcel_m": [PARCEL_W, PARCEL_D],
        "max_corner_radius_m": round(max_corner, 2),
        "class": "R",
        "note": "R: the built rectangle is reduced from the plan's 100 x 90 m to 90 x 80 m so it fits the 70 m disc without touching epoch 1; class (R).",
    },
    "common": {"pos": [CX, CZ], "length_m": COMMON_L, "width_m": COMMON_W, "class": "R",
               "note": "R: regular common 90 x 24 m (class R); Horní Lhotka is 155 x 33 m (E) and Berounsko 140 x 160 m (E comparator)."},
    "pond": {"pos": [CX, CZ], "radius_m": 8.0, "class": "R",
             "note": "R: a pond on the common; the plan places a rybník on the náves (R)."},
    "houses": houses,
    "parcels": parcels,
    "paths": paths,
    "fields": fields,
    "stream": base["stream"],
    "trees": trees,
}

out = os.path.join(DATA, "high_medieval.json")
json.dump(village, open(out, "w"), indent=2, ensure_ascii=False)
print("Wrote %s: %d houses, %d parcels, %d fields, %d paths, %d trees, max corner %.2f m"
      % (out, len(houses), len(parcels), len(fields), len(paths), len(trees), max_corner))
