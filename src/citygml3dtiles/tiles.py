"""Gebäude als Cesium 3D Tiles (tileset.json + Batched 3D Model .b3dm) schreiben."""
import json
import math
import struct
from pathlib import Path

import numpy as np
from pyproj import Transformer

from . import geometry as geo

# Farben (linear RGBA) für die Flächenarten
MATERIALS = {
    "Dach": [0.62, 0.20, 0.12, 1.0],
    "Wand": [0.86, 0.84, 0.80, 1.0],
}


def enu_frame(lon0, lat0, h0=0.0):
    """4×4-Matrix lokales ENU-System → ECEF (Spaltenmatrix wie in 3D Tiles)."""
    lon, lat = math.radians(lon0), math.radians(lat0)
    to_ecef = Transformer.from_crs("EPSG:4979", "EPSG:4978", always_xy=True)
    x0, y0, z0 = to_ecef.transform(lon0, lat0, h0)
    east = np.array([-math.sin(lon), math.cos(lon), 0.0])
    north = np.array([-math.sin(lat) * math.cos(lon), -math.sin(lat) * math.sin(lon), math.cos(lat)])
    up = np.array([math.cos(lat) * math.cos(lon), math.cos(lat) * math.sin(lon), math.sin(lat)])
    m = np.eye(4)
    m[:3, 0], m[:3, 1], m[:3, 2], m[:3, 3] = east, north, up, [x0, y0, z0]
    return m


class GeoFrame:
    """Umrechnung Projektions-Koordinaten (z. B. EPSG:25832) → lokales ENU um den Datenmittelpunkt."""

    def __init__(self, src_crs, center_xy, z_offset):
        self.to_geo = Transformer.from_crs(src_crs, "EPSG:4326", always_xy=True)
        self.to_ecef = Transformer.from_crs("EPSG:4979", "EPSG:4978", always_xy=True)
        self.lon0, self.lat0 = self.to_geo.transform(*center_xy)
        self.z_offset = z_offset
        self.matrix = enu_frame(self.lon0, self.lat0, 0.0)
        self.inv = np.linalg.inv(self.matrix)

    def lonlath(self, pts):
        lon, lat = self.to_geo.transform(pts[:, 0], pts[:, 1])
        return np.column_stack([lon, lat, pts[:, 2] + self.z_offset])

    def local(self, pts):
        llh = self.lonlath(pts)
        x, y, z = self.to_ecef.transform(llh[:, 0], llh[:, 1], llh[:, 2])
        ecef = np.column_stack([x, y, z, np.ones(len(x))])
        return (self.inv @ ecef.T).T[:, :3]


def _pad(data, align=8, fill=b" "):
    rest = (-len(data)) % align
    return data + fill * rest


def build_glb(buildings_geom):
    """glTF-Binary aus [(batch_id, [(art, aussen, loecher), …]), …] im lokalen ENU-System.

    glTF ist Y-oben: (x, y, z) = (Ost, Oben, −Nord). Je Material eine Primitive mit _BATCHID.
    """
    groups = {k: {"pos": [], "nor": [], "bid": [], "idx": []} for k in MATERIALS}
    for bid, surfaces in buildings_geom:
        for kind, exterior, holes in surfaces:
            if kind not in groups:
                continue
            pts, tris = geo.triangulate(exterior, holes)
            if len(tris) == 0:
                continue
            n = geo.unit_normal(exterior)
            g = groups[kind]
            base = sum(len(p) for p in g["pos"])
            yup = np.column_stack([pts[:, 0], pts[:, 2], -pts[:, 1]])
            g["pos"].append(yup)
            g["nor"].append(np.tile([n[0], n[2], -n[1]], (len(pts), 1)))
            g["bid"].append(np.full(len(pts), float(bid)))
            g["idx"].append(tris + base)

    gltf = {"asset": {"version": "2.0", "generator": "citygml3dtiles 1.0.0"},
            "scene": 0, "scenes": [{"nodes": [0]}], "nodes": [{"mesh": 0}],
            "meshes": [{"primitives": []}], "materials": [], "accessors": [],
            "bufferViews": [], "buffers": []}
    blob = bytearray()

    def add_view(arr, target):
        nonlocal blob
        blob = bytearray(_pad(bytes(blob), 4, b"\x00"))
        offset = len(blob)
        blob.extend(arr.tobytes())
        gltf["bufferViews"].append({"buffer": 0, "byteOffset": offset, "byteLength": arr.nbytes, "target": target})
        return len(gltf["bufferViews"]) - 1

    def add_accessor(arr, ctype, atype, target, minmax=False):
        view = add_view(arr, target)
        acc = {"bufferView": view, "componentType": ctype, "count": int(arr.shape[0]), "type": atype}
        if minmax:
            acc["min"] = [float(v) for v in arr.min(axis=0)]
            acc["max"] = [float(v) for v in arr.max(axis=0)]
        gltf["accessors"].append(acc)
        return len(gltf["accessors"]) - 1

    for kind, g in groups.items():
        if not g["pos"]:
            continue
        pos = np.vstack(g["pos"]).astype(np.float32)
        nor = np.vstack(g["nor"]).astype(np.float32)
        bid = np.concatenate(g["bid"]).astype(np.float32)
        idx = np.vstack(g["idx"]).astype(np.uint32).ravel()
        gltf["materials"].append({"name": kind, "doubleSided": True,
                                  "pbrMetallicRoughness": {"baseColorFactor": MATERIALS[kind],
                                                           "metallicFactor": 0.0, "roughnessFactor": 0.9}})
        prim = {"attributes": {"POSITION": add_accessor(pos, 5126, "VEC3", 34962, True),
                               "NORMAL": add_accessor(nor, 5126, "VEC3", 34962),
                               "_BATCHID": add_accessor(bid, 5126, "SCALAR", 34962)},
                "indices": add_accessor(idx, 5125, "SCALAR", 34963),
                "material": len(gltf["materials"]) - 1, "mode": 4}
        gltf["meshes"][0]["primitives"].append(prim)

    blob = _pad(bytes(blob), 4, b"\x00")
    # Gesamtlänge auf 8 Byte bringen (für b3dm), Puffer entsprechend verlängern
    js_len = len(_pad(json.dumps({**gltf, "buffers": [{"byteLength": len(blob)}]},
                                 separators=(",", ":")).encode("utf-8"), 4, b" "))
    if (28 + js_len + len(blob)) % 8:
        blob += b"\x00" * 4
    gltf["buffers"].append({"byteLength": len(blob)})
    js = _pad(json.dumps(gltf, separators=(",", ":")).encode("utf-8"), 4, b" ")
    if (28 + len(js) + len(blob)) % 8:
        js += b" " * 4
    total = 12 + 8 + len(js) + 8 + len(blob)
    out = struct.pack("<4sII", b"glTF", 2, total)
    out += struct.pack("<I4s", len(js), b"JSON") + js
    out += struct.pack("<I4s", len(blob), b"BIN\x00") + blob
    return out


def build_b3dm(glb, batch_table, batch_length):
    """Batched 3D Model (3D Tiles 1.0) mit JSON-Feature- und Batch-Tabelle."""
    ft = json.dumps({"BATCH_LENGTH": batch_length}, separators=(",", ":")).encode("utf-8")
    ft += b" " * ((-(28 + len(ft))) % 8)
    bt = _pad(json.dumps(batch_table, separators=(",", ":"), ensure_ascii=False).encode("utf-8"), 8)
    glb = _pad(glb, 8, b"\x00")
    total = 28 + len(ft) + len(bt) + len(glb)
    header = struct.pack("<4sIIIIII", b"b3dm", 1, total, len(ft), 0, len(bt), 0)
    return header + ft + bt + glb


BATCH_FIELDS = ["gml_id", "funktion", "dachtyp", "roof_type", "hoehe_berechnet_m", "hoehe_attribut_m",
                "grundflaeche_m2", "dachflaeche_m2", "wandflaeche_m2", "dachneigung_mittel_grad",
                "volumen_m3", "status"]


def write_tileset(buildings, metrics, out_dir, src_crs="EPSG:25832", tile_size=250.0,
                  height_mode="relative", geoid_undulation=0.0):
    """Schreibt tileset.json und tiles/*.b3dm (Raster-Kacheln je tile_size Meter).

    height_mode "relative": tiefster Geländepunkt = 0 m (für Cesium ohne Gelände);
    "absolute": NHN-Höhe + geoid_undulation (für Cesium World Terrain o. ä.).
    """
    out = Path(out_dir)
    (out / "tiles").mkdir(parents=True, exist_ok=True)
    for old in (out / "tiles").glob("*.b3dm"):
        old.unlink()
    allpts = np.vstack([s.exterior for b in buildings for s in b.surfaces])
    zmin = min(m["gelaende_z"] for m in metrics)
    z_offset = -zmin if height_mode == "relative" else geoid_undulation
    center = ((allpts[:, 0].min() + allpts[:, 0].max()) / 2, (allpts[:, 1].min() + allpts[:, 1].max()) / 2)
    frame = GeoFrame(src_crs, center, z_offset)

    tiles = {}
    for b, m in zip(buildings, metrics):
        pts = np.vstack([s.exterior for s in b.surfaces])
        key = (int(math.floor(pts[:, 0].mean() / tile_size)), int(math.floor(pts[:, 1].mean() / tile_size)))
        tiles.setdefault(key, []).append((b, m))

    children, tile_info = [], []
    regions = []
    for (tx, ty), items in sorted(tiles.items()):
        geom, table = [], {f: [] for f in BATCH_FIELDS}
        llh_all = []
        for bid, (b, m) in enumerate(items):
            surfs = [(s.kind, frame.local(s.exterior), [frame.local(h) for h in s.holes]) for s in b.surfaces]
            geom.append((bid, surfs))
            llh_all.append(frame.lonlath(np.vstack([s.exterior for s in b.surfaces])))
            for f in BATCH_FIELDS:
                table[f].append(m.get(f))
        llh = np.vstack(llh_all)
        region = [math.radians(llh[:, 0].min()), math.radians(llh[:, 1].min()),
                  math.radians(llh[:, 0].max()), math.radians(llh[:, 1].max()),
                  float(llh[:, 2].min()), float(llh[:, 2].max())]
        regions.append(region)
        name = f"tile_{tx}_{ty}.b3dm"
        data = build_b3dm(build_glb(geom), table, len(items))
        (out / "tiles" / name).write_bytes(data)
        children.append({"boundingVolume": {"region": region}, "geometricError": 0.0,
                         "content": {"uri": f"tiles/{name}"}})
        tile_info.append({"kachel": name, "gebaeude": len(items), "bytes": len(data)})

    r = np.array(regions)
    root_region = [float(r[:, 0].min()), float(r[:, 1].min()), float(r[:, 2].max()), float(r[:, 3].max()),
                   float(r[:, 4].min()), float(r[:, 5].max())]
    heights = [m["hoehe_berechnet_m"] for m in metrics]
    tileset = {
        "asset": {"version": "1.0", "tilesetVersion": "1.0.0", "gltfUpAxis": "Y"},
        "properties": {"hoehe_berechnet_m": {"minimum": min(heights), "maximum": max(heights)}},
        "geometricError": 500.0,
        "root": {"transform": [float(v) for v in frame.matrix.T.ravel()],
                 "boundingVolume": {"region": root_region}, "geometricError": 100.0,
                 "refine": "ADD", "children": children},
    }
    (out / "tileset.json").write_text(json.dumps(tileset, indent=2), encoding="utf-8")
    return {"kacheln": tile_info, "zentrum_lon": frame.lon0, "zentrum_lat": frame.lat0,
            "hoehenversatz_m": z_offset, "root_region": root_region}
