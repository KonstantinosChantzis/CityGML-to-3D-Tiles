"""Tests mit der synthetischen CityGML-Datei (bekannte, eingebaute Fälle)."""
import json
import struct
import sys
from pathlib import Path

import numpy as np
import pytest

REPO = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO / "src"))

from citygml3dtiles import geometry as geo  # noqa: E402
from citygml3dtiles.citygml import building_metrics, read_citygml  # noqa: E402
from citygml3dtiles.tiles import write_tileset  # noqa: E402

GML = REPO / "data" / "synthetic_lod2_essen.gml"
PARAMS = {p["id"]: p for p in json.loads((REPO / "data" / "synthetic_buildings_params.json").read_text("utf-8"))}


@pytest.fixture(scope="module")
def data():
    buildings, srs = read_citygml(GML)
    return buildings, srs, [building_metrics(b) for b in buildings]


def test_read(data):
    buildings, srs, _ = data
    assert srs == "EPSG:25832"
    assert len(buildings) == 16


def test_values_match_analytic(data):
    _, _, metrics = data
    for m in metrics:
        p = PARAMS[m["gml_id"].split("_")[-1]]
        assert m["hoehe_berechnet_m"] == pytest.approx(p["hoehe_m"], abs=0.02)
        assert m["dachflaeche_m2"] == pytest.approx(p["dach_m2"], rel=1e-3)
        if m["volumen_m3"] is not None:
            assert m["volumen_m3"] == pytest.approx(p["volumen_m3"], rel=1e-3)


def test_built_in_findings(data):
    _, _, metrics = data
    found = {m["gml_id"].split("_")[-1]: [i[0] for i in m["pruefung"]] for m in metrics if m["pruefung"]}
    assert found == {"B07": ["Höhe weicht ab"], "B12": ["Dachtyp fehlt"], "B15": ["Hülle nicht geschlossen"]}


def test_totals(data):
    _, _, metrics = data
    assert sum(m["anzahl_dachflaechen"] for m in metrics) == 31
    assert sum(m["dachflaeche_m2"] for m in metrics) == pytest.approx(4067.8, abs=0.1)


def test_geometry_unit_cube():
    sq = np.array([[0, 0, 0], [1, 0, 0], [1, 1, 0], [0, 1, 0]], dtype=float)
    assert geo.polygon_area(sq) == pytest.approx(1.0)
    assert geo.slope_deg(sq) == pytest.approx(0.0)
    hole = np.array([[0.25, 0.25, 0], [0.75, 0.25, 0], [0.75, 0.75, 0], [0.25, 0.75, 0]], dtype=float)
    pts, tris = geo.triangulate(sq, [hole])
    area = sum(np.linalg.norm(np.cross(pts[b] - pts[a], pts[c] - pts[a])) / 2 for a, b, c in tris)
    assert area == pytest.approx(0.75)


def test_tileset(tmp_path, data):
    buildings, _, metrics = data
    res = write_tileset(buildings, metrics, tmp_path, tile_size=250.0)
    ts = json.loads((tmp_path / "tileset.json").read_text())
    assert ts["asset"]["version"] == "1.0"
    assert len(ts["root"]["children"]) == 4 == len(res["kacheln"])
    assert sum(t["gebaeude"] for t in res["kacheln"]) == 16
    for child in ts["root"]["children"]:
        raw = (tmp_path / child["content"]["uri"]).read_bytes()
        magic, version, length, ftj, ftb, btj, btb = struct.unpack("<4sIIIIII", raw[:28])
        assert magic == b"b3dm" and version == 1 and length == len(raw) and length % 8 == 0
        glb = raw[28 + ftj + ftb + btj + btb:]
        assert glb[:4] == b"glTF"
        assert struct.unpack("<I", glb[8:12])[0] == len(glb)
        batch = json.loads(raw[28 + ftj:28 + ftj + btj])
        assert len(batch["gml_id"]) == json.loads(raw[28:28 + ftj])["BATCH_LENGTH"]
