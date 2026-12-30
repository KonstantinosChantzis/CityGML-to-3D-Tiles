"""CityGML LoD2 lesen (CityGML 1.0 und 2.0, z. B. LoD2 NRW) und Kennzahlen je Gebäude berechnen."""
from dataclasses import dataclass, field

import numpy as np
from lxml import etree

from . import geometry as geo

# Dachformen nach AdV-Codeliste (bldg:roofType)
ROOF_TYPES = {
    "1000": ("Flachdach", "Flat roof"),
    "2100": ("Pultdach", "Shed roof"),
    "2200": ("Versetztes Pultdach", "Offset shed roof"),
    "3100": ("Satteldach", "Gable roof"),
    "3200": ("Walmdach", "Hip roof"),
    "3300": ("Krüppelwalmdach", "Half-hip roof"),
    "3400": ("Mansardendach", "Mansard roof"),
    "3500": ("Zeltdach", "Pyramid roof"),
    "3600": ("Kegeldach", "Cone roof"),
    "3700": ("Kuppeldach", "Dome roof"),
    "3800": ("Sheddach", "Sawtooth roof"),
    "3900": ("Bogendach", "Arched roof"),
    "4000": ("Turmdach", "Tower roof"),
    "5000": ("Mischform", "Mixed form"),
    "9999": ("Sonstiges", "Other"),
}

SURFACE_KINDS = {
    "RoofSurface": "Dach",
    "WallSurface": "Wand",
    "GroundSurface": "Boden",
    "ClosureSurface": "Abschluss",
    "OuterCeilingSurface": "Decke außen",
    "OuterFloorSurface": "Boden außen",
}


@dataclass
class Surface:
    kind: str            # Dach, Wand, Boden, …
    exterior: np.ndarray  # N×3
    holes: list = field(default_factory=list)


@dataclass
class Building:
    gml_id: str
    name: str = ""
    function: str = ""
    roof_type: str = ""
    measured_height: float = float("nan")
    storeys: int = 0
    surfaces: list = field(default_factory=list)


def _local(tag):
    return etree.QName(tag).localname if isinstance(tag, str) else ""


def _child_text(elem, localname):
    for ch in elem:
        if _local(ch.tag) == localname and ch.text and ch.text.strip():
            return ch.text.strip()
    return ""


def _parse_ring(ring):
    """LinearRing → N×3 (ohne doppelten Schlusspunkt)."""
    coords = []
    for ch in ring.iter():
        name = _local(ch.tag)
        if name == "posList" and ch.text:
            dim = int(ch.get("srsDimension", "3"))
            vals = [float(v) for v in ch.text.split()]
            coords.extend(vals[i:i + dim] for i in range(0, len(vals), dim))
        elif name == "pos" and ch.text:
            coords.append([float(v) for v in ch.text.split()])
    pts = np.array([c[:3] if len(c) >= 3 else c + [0.0] for c in coords], dtype=float)
    if len(pts) > 1 and np.allclose(pts[0], pts[-1]):
        pts = pts[:-1]
    return pts


def _parse_polygon(poly):
    exterior, holes = None, []
    for ch in poly:
        name = _local(ch.tag)
        if name in ("exterior", "outerBoundaryIs"):
            exterior = _parse_ring(ch)
        elif name in ("interior", "innerBoundaryIs"):
            holes.append(_parse_ring(ch))
    return exterior, holes


def _collect(elem, b):
    """Attribute und Begrenzungsflächen aus Building oder BuildingPart sammeln."""
    b.function = b.function or _child_text(elem, "function")
    b.roof_type = b.roof_type or _child_text(elem, "roofType")
    mh = _child_text(elem, "measuredHeight")
    if mh and np.isnan(b.measured_height):
        b.measured_height = float(mh)
    st = _child_text(elem, "storeysAboveGround")
    if st and not b.storeys:
        b.storeys = int(float(st))
    for bb in elem:
        if _local(bb.tag) != "boundedBy":
            continue
        for surf in bb:
            kind = SURFACE_KINDS.get(_local(surf.tag))
            if kind is None:
                continue
            for poly in surf.iter():
                if _local(poly.tag) == "Polygon":
                    exterior, holes = _parse_polygon(poly)
                    if exterior is not None and len(exterior) >= 3:
                        b.surfaces.append(Surface(kind, exterior, holes))
    for cp in elem:
        if _local(cp.tag) == "consistsOfBuildingPart":
            for part in cp:
                if _local(part.tag) == "BuildingPart":
                    _collect(part, b)


def read_citygml(path):
    """Liest alle Gebäude (bldg:Building) einer CityGML-Datei. Rückgabe: (Gebäude, srsName)."""
    tree = etree.parse(str(path))
    root = tree.getroot()
    srs = ""
    for env in root.iter():
        if _local(env.tag) == "Envelope":
            srs = env.get("srsName", "")
            break
    buildings = []
    for elem in root.iter():
        if _local(elem.tag) != "Building":
            continue
        gid = elem.get("{http://www.opengis.net/gml}id") or elem.get("id") or f"B{len(buildings) + 1}"
        b = Building(gml_id=gid, name=_child_text(elem, "name"))
        _collect(elem, b)
        buildings.append(b)
    return buildings, srs


def roof_type_name(code, lang="de"):
    if not code:
        return "fehlt" if lang == "de" else "missing"
    de, en = ROOF_TYPES.get(code, (f"Code {code}", f"code {code}"))
    return de if lang == "de" else en


def building_metrics(b, height_tol=0.5):
    """Kennzahlen und Prüfergebnis für ein Gebäude."""
    roofs = [s for s in b.surfaces if s.kind == "Dach"]
    walls = [s for s in b.surfaces if s.kind == "Wand"]
    grounds = [s for s in b.surfaces if s.kind == "Boden"]
    allz = np.concatenate([s.exterior[:, 2] for s in b.surfaces]) if b.surfaces else np.array([np.nan])
    ground_z = float(np.min(np.concatenate([s.exterior[:, 2] for s in grounds]))) if grounds else float(np.nanmin(allz))
    top_z = float(np.nanmax(allz))
    polys = [(s.exterior, s.holes) for s in b.surfaces]
    closed = geo.is_closed(polys) if polys else False
    roof_area = sum(geo.polygon_area(s.exterior, s.holes) for s in roofs)
    roof_proj = sum(geo.projected_area(s.exterior, s.holes) for s in roofs)
    slope = (sum(geo.slope_deg(s.exterior) * geo.polygon_area(s.exterior, s.holes) for s in roofs) / roof_area
             if roof_area > 0 else float("nan"))
    m = {
        "gml_id": b.gml_id,
        "name": b.name,
        "funktion": b.function,
        "dachtyp_code": b.roof_type,
        "dachtyp": roof_type_name(b.roof_type, "de"),
        "roof_type": roof_type_name(b.roof_type, "en"),
        "geschosse": b.storeys,
        "gelaende_z": round(ground_z, 2),
        "first_z": round(top_z, 2),
        "hoehe_berechnet_m": round(top_z - ground_z, 2),
        "hoehe_attribut_m": round(b.measured_height, 2) if not np.isnan(b.measured_height) else None,
        "grundflaeche_m2": round(sum(geo.polygon_area(s.exterior, s.holes) for s in grounds), 2),
        "dachflaeche_m2": round(roof_area, 2),
        "dachflaeche_projiziert_m2": round(roof_proj, 2),
        "wandflaeche_m2": round(sum(geo.polygon_area(s.exterior, s.holes) for s in walls), 2),
        "dachneigung_mittel_grad": round(slope, 1) if not np.isnan(slope) else None,
        "anzahl_dachflaechen": len(roofs),
        "anzahl_flaechen": len(b.surfaces),
        "huelle_geschlossen": closed,
        "volumen_m3": round(geo.shell_volume(polys), 1) if closed else None,
    }
    m["pruefung"] = check_building(b, m, height_tol)
    m["status"] = "Fehler" if m["pruefung"] else "OK"
    return m


def check_building(b, m, height_tol=0.5):
    """Qualitätsprüfung: Liste von (Prüfung DE, Prüfung EN, Detail)."""
    issues = []
    if m["hoehe_attribut_m"] is None:
        issues.append(("measuredHeight fehlt", "measuredHeight missing", ""))
    elif abs(m["hoehe_attribut_m"] - m["hoehe_berechnet_m"]) > height_tol:
        diff = m["hoehe_attribut_m"] - m["hoehe_berechnet_m"]
        issues.append(("Höhe weicht ab", "Height deviates", f"{diff:+.2f} m"))
    if not b.roof_type:
        issues.append(("Dachtyp fehlt", "Roof type missing", ""))
    if m["anzahl_dachflaechen"] == 0:
        issues.append(("Keine Dachfläche", "No roof surface", ""))
    if m["grundflaeche_m2"] == 0:
        issues.append(("Keine Grundfläche", "No ground surface", ""))
    if not m["huelle_geschlossen"]:
        issues.append(("Hülle nicht geschlossen", "Shell not closed", "Volumen nicht berechnet"))
    degenerate = sum(1 for s in b.surfaces if geo.polygon_area(s.exterior, s.holes) < 0.01)
    if degenerate:
        issues.append(("Entartete Flächen", "Degenerate surfaces", str(degenerate)))
    return issues


def roof_surfaces(b):
    """Einzelne Dachflächen mit Fläche, Neigung und Ausrichtung."""
    rows = []
    for i, s in enumerate([s for s in b.surfaces if s.kind == "Dach"], start=1):
        az = geo.azimuth_deg(s.exterior)
        rows.append({
            "gml_id": b.gml_id,
            "dachflaeche_nr": i,
            "flaeche_m2": round(geo.polygon_area(s.exterior, s.holes), 2),
            "neigung_grad": round(geo.slope_deg(s.exterior), 1),
            "ausrichtung_grad": round(az, 1) if az is not None else None,
            "ausrichtung": orientation_label(az),
            "geometrie": s.exterior,
        })
    return rows


def orientation_label(az):
    """Himmelsrichtung (DE · EN) aus dem Azimut."""
    if az is None:
        return "flach · flat"
    names = ["N", "NO · NE", "O · E", "SO · SE", "S", "SW", "W", "NW"]
    return names[int(((az + 22.5) % 360) // 45)]
