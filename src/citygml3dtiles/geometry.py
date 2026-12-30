"""Geometrie-Funktionen für 3D-Polygone (Fläche, Normale, Neigung, Triangulierung, Volumen)."""
import math

import numpy as np
import mapbox_earcut as earcut


def newell_normal(pts):
    """Nicht normierte Flächennormale nach Newell (Länge = 2 × Fläche)."""
    p = np.asarray(pts, dtype=float)
    q = np.roll(p, -1, axis=0)
    nx = np.sum((p[:, 1] - q[:, 1]) * (p[:, 2] + q[:, 2]))
    ny = np.sum((p[:, 2] - q[:, 2]) * (p[:, 0] + q[:, 0]))
    nz = np.sum((p[:, 0] - q[:, 0]) * (p[:, 1] + q[:, 1]))
    return np.array([nx, ny, nz])


def polygon_area(exterior, holes=()):
    """3D-Fläche eines ebenen Polygons (Löcher werden abgezogen)."""
    area = np.linalg.norm(newell_normal(exterior)) / 2.0
    for h in holes:
        area -= np.linalg.norm(newell_normal(h)) / 2.0
    return float(area)


def projected_area(exterior, holes=()):
    """Horizontal projizierte Fläche (Grundrissfläche)."""
    area = abs(newell_normal(exterior)[2]) / 2.0
    for h in holes:
        area -= abs(newell_normal(h)[2]) / 2.0
    return float(area)


def unit_normal(exterior):
    n = newell_normal(exterior)
    length = np.linalg.norm(n)
    if length == 0:
        return np.array([0.0, 0.0, 0.0])
    return n / length


def slope_deg(exterior):
    """Neigung der Fläche gegenüber der Horizontalen in Grad (0 = flach, 90 = senkrecht)."""
    n = unit_normal(exterior)
    return float(math.degrees(math.acos(min(1.0, abs(n[2])))))


def azimuth_deg(exterior):
    """Ausrichtung (Exposition) der Fläche: 0 = Nord, 90 = Ost, 180 = Süd, 270 = West.

    Bei (fast) flachen Flächen wird None zurückgegeben.
    """
    n = unit_normal(exterior)
    if math.hypot(n[0], n[1]) < 0.05:
        return None
    return float(math.degrees(math.atan2(n[0], n[1])) % 360.0)


def triangulate(exterior, holes=()):
    """Trianguliert ein ebenes 3D-Polygon mit Löchern (earcut in der Projektionsebene).

    Rückgabe: (Punkte N×3, Dreiecke M×3 als Indizes). Die Dreiecke haben dieselbe
    Orientierung wie die Normale des Außenrings.
    """
    rings = [np.asarray(exterior, dtype=float)] + [np.asarray(h, dtype=float) for h in holes]
    pts = np.vstack(rings)
    n = newell_normal(rings[0])
    if np.linalg.norm(n) == 0 or len(rings[0]) < 3:
        return pts, np.zeros((0, 3), dtype=np.int64)
    drop = int(np.argmax(np.abs(n)))
    keep = [i for i in range(3) if i != drop]
    pts2d = pts[:, keep]
    ends = np.cumsum([len(r) for r in rings]).astype(np.uint32)
    idx = np.asarray(earcut.triangulate_float64(pts2d, ends), dtype=np.int64).reshape(-1, 3)
    # Orientierung an die Polygonnormale anpassen
    fixed = []
    for a, b, c in idx:
        tn = np.cross(pts[b] - pts[a], pts[c] - pts[a])
        if np.dot(tn, n) < 0:
            fixed.append((a, c, b))
        else:
            fixed.append((a, b, c))
    return pts, np.asarray(fixed, dtype=np.int64).reshape(-1, 3)


def shell_volume(polygons):
    """Volumen einer geschlossenen Hülle (Divergenzsatz), Polygone mit Normalen nach außen."""
    allpts = np.vstack([np.asarray(p[0], dtype=float) for p in polygons])
    ref = allpts.mean(axis=0)
    vol = 0.0
    for exterior, holes in polygons:
        pts, tris = triangulate(np.asarray(exterior) - ref, [np.asarray(h) - ref for h in holes])
        for a, b, c in tris:
            vol += np.dot(pts[a], np.cross(pts[b], pts[c])) / 6.0
    return float(abs(vol))


def is_closed(polygons, decimals=3):
    """Prüft, ob jede Kante der Hülle genau zweimal vorkommt (wasserdichte Hülle)."""
    edges = {}
    for exterior, holes in polygons:
        for ring in [exterior] + list(holes):
            r = [tuple(np.round(np.asarray(p, dtype=float), decimals)) for p in ring]
            for i in range(len(r)):
                a, b = r[i], r[(i + 1) % len(r)]
                if a == b:
                    continue
                key = (a, b) if a < b else (b, a)
                edges[key] = edges.get(key, 0) + 1
    if not edges:
        return False
    return all(v == 2 for v in edges.values())
