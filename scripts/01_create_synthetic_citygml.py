"""Erzeugt eine kleine synthetische CityGML-2.0-Datei (LoD2) mit 16 fiktiven Gebäuden im Raum Essen.

Koordinaten: EPSG:25832 (ETRS89 / UTM 32N), Höhen in m über NHN (fiktiv).
Eingebaute Prüffälle (bekannt, für den Test):
  - B07: measuredHeight um +3,00 m zu hoch
  - B12: roofType fehlt
  - B15: eine Wandfläche fehlt → Hülle nicht geschlossen
"""
import json
import math
from pathlib import Path

import numpy as np

REPO = Path(__file__).resolve().parents[1]
OUT = REPO / "data" / "synthetic_lod2_essen.gml"
PARAMS = REPO / "data" / "synthetic_buildings_params.json"

# id, Mitte E, Mitte N, Länge, Breite, Drehung (Grad), Gelände z, Traufhöhe, Firsthöhe über Traufe, Dachtyp, Funktion
BUILDINGS = [
    ("B01", 362412.0, 5701812.0, 14.0, 10.0, 12, 74.2, 6.2, 4.0, "3100", "31001_1000"),
    ("B02", 362440.0, 5701840.0, 12.0, 9.0, 12, 74.6, 6.0, 3.5, "3100", "31001_1000"),
    ("B03", 362468.0, 5701868.0, 16.0, 11.0, 12, 75.0, 9.0, 4.5, "3200", "31001_1000"),
    ("B04", 362450.0, 5701790.0, 22.0, 14.0, 12, 74.4, 12.5, 0.0, "1000", "31001_2000"),
    ("B05", 362560.0, 5701800.0, 30.0, 18.0, 0, 75.3, 8.0, 0.0, "1000", "31001_2000"),
    ("B06", 362595.0, 5701845.0, 13.0, 9.5, 0, 75.8, 5.8, 3.2, "2100", "31001_1000"),
    ("B07", 362620.0, 5701812.0, 15.0, 10.0, 0, 76.0, 6.5, 4.2, "3100", "31001_1000"),
    ("B08", 362660.0, 5701860.0, 18.0, 12.0, 0, 76.4, 15.5, 0.0, "1000", "31001_3000"),
    ("B09", 362405.0, 5702030.0, 20.0, 12.0, -8, 76.9, 9.5, 5.0, "3200", "31001_1000"),
    ("B10", 362440.0, 5702060.0, 12.0, 8.5, -8, 77.2, 6.0, 3.8, "3100", "31001_1000"),
    ("B11", 362475.0, 5702020.0, 11.0, 8.0, -8, 76.8, 3.2, 1.6, "2100", "31001_2000"),
    ("B12", 362470.0, 5702080.0, 25.0, 15.0, -8, 77.5, 18.0, 0.0, "", "31001_1000"),
    ("B13", 362560.0, 5702040.0, 14.0, 10.0, 25, 77.6, 6.4, 4.4, "3100", "31001_1000"),
    ("B14", 362600.0, 5702070.0, 17.0, 11.0, 25, 78.1, 9.2, 4.6, "3200", "31001_1000"),
    ("B15", 362640.0, 5702030.0, 13.0, 9.0, 25, 78.0, 6.1, 3.6, "3100", "31001_1000"),
    ("B16", 362670.0, 5702085.0, 40.0, 16.0, 25, 78.6, 21.5, 0.0, "1000", "31001_2000"),
]
FUNCTION_NAMES = {"31001_1000": "Wohngebäude", "31001_2000": "Gebäude für Wirtschaft oder Gewerbe",
                  "31001_3000": "Gebäude für öffentliche Zwecke"}


def solid(L, W, he, hr, roof):
    """Lokale Flächen (u, v, z über Gelände) mit Normalen nach außen."""
    c = [(-L / 2, -W / 2), (L / 2, -W / 2), (L / 2, W / 2), (-L / 2, W / 2)]

    def eave(i):
        if roof == "2100":
            return he + (hr if c[i][1] > 0 else 0.0)
        return he

    b = [(x, y, 0.0) for x, y in c]
    t = [(c[i][0], c[i][1], eave(i)) for i in range(4)]
    faces = [("GroundSurface", [b[0], b[3], b[2], b[1]])]
    if roof in ("1000", "", "2100"):
        faces.append(("RoofSurface", [t[0], t[1], t[2], t[3]]))
        for i in range(4):
            j = (i + 1) % 4
            faces.append(("WallSurface", [b[i], b[j], t[j], t[i]]))
    elif roof == "3100":
        r0, r1 = (-L / 2, 0.0, he + hr), (L / 2, 0.0, he + hr)
        faces += [("RoofSurface", [t[0], t[1], r1, r0]), ("RoofSurface", [r0, r1, t[2], t[3]]),
                  ("WallSurface", [b[0], b[1], t[1], t[0]]), ("WallSurface", [b[1], b[2], t[2], r1, t[1]]),
                  ("WallSurface", [b[2], b[3], t[3], t[2]]), ("WallSurface", [b[3], b[0], t[0], r0, t[3]])]
    elif roof == "3200":
        a = L / 2 - W / 2
        r0, r1 = (-a, 0.0, he + hr), (a, 0.0, he + hr)
        faces += [("RoofSurface", [t[0], t[1], r1, r0]), ("RoofSurface", [t[2], t[3], r0, r1]),
                  ("RoofSurface", [t[1], t[2], r1]), ("RoofSurface", [t[3], t[0], r0])]
        for i in range(4):
            j = (i + 1) % 4
            faces.append(("WallSurface", [b[i], b[j], t[j], t[i]]))
    return faces


def analytic(L, W, he, hr, roof):
    """Erwartete Werte (für Tests)."""
    if roof in ("1000", ""):
        return {"dach": L * W, "vol": L * W * he, "hoehe": he}
    if roof == "2100":
        return {"dach": L * math.hypot(W, hr), "vol": L * W * (he + hr / 2), "hoehe": he + hr}
    if roof == "3100":
        return {"dach": 2 * L * math.hypot(W / 2, hr), "vol": L * W * he + L * W * hr / 2, "hoehe": he + hr}
    return {"dach": L * W * math.hypot(W / 2, hr) / (W / 2),
            "vol": L * W * he + W * hr / 2 * (L - W) + W * W * hr / 3, "hoehe": he + hr}


def poslist(pts):
    ring = list(pts) + [pts[0]]
    return " ".join(f"{x:.3f} {y:.3f} {z:.3f}" for x, y, z in ring)


def main():
    out = []
    params = []
    allpts = []
    for bid, cx, cy, L, W, rot, z0, he, hr, roof, func in BUILDINGS:
        ang = math.radians(rot)
        ca, sa = math.cos(ang), math.sin(ang)
        faces = solid(L, W, he, hr, roof)
        if bid == "B15":
            # letzte Wandfläche (westliche Giebelwand) weglassen → Hülle offen
            faces = faces[:-1]
        exp = analytic(L, W, he, hr, roof)
        measured = exp["hoehe"] + (3.0 if bid == "B07" else 0.0)
        storeys = max(1, int(he // 3.0))
        params.append({"id": bid, "L": L, "W": W, "he": he, "hr": hr, "roof": roof, "z0": z0,
                       "dach_m2": round(exp["dach"], 2), "volumen_m3": round(exp["vol"], 1),
                       "hoehe_m": round(exp["hoehe"], 2), "measuredHeight": round(measured, 2)})
        surf_xml = []
        for k, (kind, pts) in enumerate(faces, start=1):
            world = []
            for u, v, z in pts:
                world.append((cx + u * ca - v * sa, cy + u * sa + v * ca, z0 + z))
            allpts.extend(world)
            surf_xml.append(f"""      <bldg:boundedBy>
        <bldg:{kind} gml:id="{bid}_S{k:02d}">
          <bldg:lod2MultiSurface>
            <gml:MultiSurface>
              <gml:surfaceMember>
                <gml:Polygon gml:id="{bid}_P{k:02d}">
                  <gml:exterior>
                    <gml:LinearRing>
                      <gml:posList srsDimension="3">{poslist(world)}</gml:posList>
                    </gml:LinearRing>
                  </gml:exterior>
                </gml:Polygon>
              </gml:surfaceMember>
            </gml:MultiSurface>
          </bldg:lod2MultiSurface>
        </bldg:{kind}>
      </bldg:boundedBy>""")
        roof_xml = f"\n      <bldg:roofType>{roof}</bldg:roofType>" if roof else ""
        out.append(f"""  <core:cityObjectMember>
    <bldg:Building gml:id="DENW_FIKTIV_{bid}">
      <gml:name>{bid} (fiktiv)</gml:name>
      <bldg:function>{func}</bldg:function>{roof_xml}
      <bldg:measuredHeight uom="urn:adv:uom:m">{measured:.2f}</bldg:measuredHeight>
      <bldg:storeysAboveGround>{storeys}</bldg:storeysAboveGround>
{chr(10).join(surf_xml)}
    </bldg:Building>
  </core:cityObjectMember>""")
    a = np.array(allpts)
    lo, hi = a.min(axis=0), a.max(axis=0)
    xml = f"""<?xml version="1.0" encoding="UTF-8"?>
<!-- Synthetische Testdaten (fiktiv), Raum Essen, EPSG:25832, Höhen NHN. Erzeugt mit 01_create_synthetic_citygml.py -->
<core:CityModel xmlns:core="http://www.opengis.net/citygml/2.0"
    xmlns:bldg="http://www.opengis.net/citygml/building/2.0"
    xmlns:gml="http://www.opengis.net/gml"
    xmlns:xlink="http://www.w3.org/1999/xlink">
  <gml:name>Synthetisches LoD2-Stadtmodell Essen (fiktiv)</gml:name>
  <gml:boundedBy>
    <gml:Envelope srsName="EPSG:25832" srsDimension="3">
      <gml:lowerCorner>{lo[0]:.3f} {lo[1]:.3f} {lo[2]:.3f}</gml:lowerCorner>
      <gml:upperCorner>{hi[0]:.3f} {hi[1]:.3f} {hi[2]:.3f}</gml:upperCorner>
    </gml:Envelope>
  </gml:boundedBy>
{chr(10).join(out)}
</core:CityModel>
"""
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text(xml, encoding="utf-8")
    PARAMS.write_text(json.dumps(params, indent=2, ensure_ascii=False), encoding="utf-8")
    print(f"{len(BUILDINGS)} Gebäude geschrieben: {OUT.relative_to(REPO)}")


if __name__ == "__main__":
    main()
