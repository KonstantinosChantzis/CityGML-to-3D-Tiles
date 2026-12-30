"""Ergebnisse schreiben: Excel (Kennzahlen, Gebäude, Dachflächen, Prüfung, Kacheln), CSV, GeoPackage."""
import json
from pathlib import Path

import geopandas as gpd
import numpy as np
import pandas as pd
from openpyxl.styles import Font, PatternFill
from openpyxl.utils import get_column_letter
from shapely.geometry import Polygon
from shapely.ops import unary_union

from .citygml import roof_surfaces

FUNCTION_NAMES = {"31001_1000": "Wohngebäude", "31001_2000": "Wirtschaft/Gewerbe",
                  "31001_3000": "Öffentliche Zwecke"}


def footprint(b):
    """2D-Grundriss aus den Bodenflächen (Ersatz: Projektion aller Flächen)."""
    grounds = [s for s in b.surfaces if s.kind == "Boden"]
    src = grounds or b.surfaces
    polys = []
    for s in src:
        p = Polygon(s.exterior[:, :2], [h[:, :2] for h in s.holes])
        if p.is_valid and p.area > 0.01:
            polys.append(p)
    return unary_union(polys) if polys else None


def summary(metrics, tile_result):
    df = pd.DataFrame(metrics)
    vol = df["volumen_m3"].dropna()
    n_err = int((df["status"] == "Fehler").sum())
    return {
        "gebaeude": len(df),
        "kacheln": len(tile_result["kacheln"]),
        "groesse_kb": round(sum(t["bytes"] for t in tile_result["kacheln"]) / 1024, 1),
        "dachflaechen": int(df["anzahl_dachflaechen"].sum()),
        "dachflaeche_m2": round(float(df["dachflaeche_m2"].sum()), 1),
        "grundflaeche_m2": round(float(df["grundflaeche_m2"].sum()), 1),
        "hoehe_min_m": float(df["hoehe_berechnet_m"].min()),
        "hoehe_max_m": float(df["hoehe_berechnet_m"].max()),
        "hoehe_mittel_m": round(float(df["hoehe_berechnet_m"].mean()), 2),
        "volumen_m3": round(float(vol.sum()), 1),
        "gebaeude_mit_volumen": int(len(vol)),
        "gebaeude_ok": len(df) - n_err,
        "gebaeude_fehler": n_err,
        "dachtypen": {k: int(v) for k, v in df["dachtyp"].value_counts().items()},
    }


def _autosize(ws):
    for col in ws.columns:
        width = max(len(str(c.value)) if c.value is not None else 0 for c in col)
        ws.column_dimensions[get_column_letter(col[0].column)].width = min(max(10, width + 2), 60)
    for c in ws[1]:
        c.font = Font(bold=True, color="FFFFFF")
        c.fill = PatternFill("solid", fgColor="1F3864")
    ws.freeze_panes = "A2"


def write_results(buildings, metrics, tile_result, out_dir, src_crs="EPSG:25832"):
    out = Path(out_dir)
    out.mkdir(parents=True, exist_ok=True)
    s = summary(metrics, tile_result)

    det = pd.DataFrame([{k: v for k, v in m.items() if k != "pruefung"} for m in metrics])
    det.insert(3, "funktion_name", det["funktion"].map(FUNCTION_NAMES).fillna(""))
    det["huelle_geschlossen"] = det["huelle_geschlossen"].map({True: "ja", False: "nein"})
    det["pruefhinweise"] = ["; ".join(f"{i[0]} {i[2]}".strip() for i in m["pruefung"]) for m in metrics]

    roofs = [r for b in buildings for r in roof_surfaces(b)]
    roof_df = pd.DataFrame([{k: v for k, v in r.items() if k != "geometrie"} for r in roofs])

    checks = []
    for m in metrics:
        for de, en, detail in m["pruefung"]:
            checks.append({"gml_id": m["gml_id"], "pruefung": de, "check": en, "detail": detail})
    chk_df = pd.DataFrame(checks, columns=["gml_id", "pruefung", "check", "detail"])
    tiles_df = pd.DataFrame(tile_result["kacheln"])

    kpi = pd.DataFrame([
        ("Gebäude · Buildings", s["gebaeude"], ""),
        ("Dachflächen · Roof surfaces", s["dachflaechen"], ""),
        ("Dachfläche gesamt · Total roof area", s["dachflaeche_m2"], "m²"),
        ("Grundfläche gesamt · Total footprint", s["grundflaeche_m2"], "m²"),
        ("Gebäudehöhe min · Height min", s["hoehe_min_m"], "m"),
        ("Gebäudehöhe max · Height max", s["hoehe_max_m"], "m"),
        ("Gebäudehöhe Mittel · Height mean", s["hoehe_mittel_m"], "m"),
        ("Volumen (geschlossene Hüllen) · Volume (closed shells)", s["volumen_m3"], "m³"),
        ("Gebäude ohne Fehler · Buildings OK", s["gebaeude_ok"], ""),
        ("Gebäude mit Prüfhinweis · Buildings with findings", s["gebaeude_fehler"], ""),
        ("3D-Tiles-Kacheln (b3dm) · 3D Tiles tiles", s["kacheln"], ""),
        ("Größe 3D Tiles · Size 3D Tiles", s["groesse_kb"], "KB"),
    ], columns=["Kennzahl · Key figure", "Wert · Value", "Einheit · Unit"])

    xlsx = out / "gebaeude_kennzahlen.xlsx"
    with pd.ExcelWriter(xlsx, engine="openpyxl") as xw:
        kpi.to_excel(xw, sheet_name="Kennzahlen", index=False)
        det.to_excel(xw, sheet_name="Gebäude", index=False)
        roof_df.to_excel(xw, sheet_name="Dachflächen", index=False)
        chk_df.to_excel(xw, sheet_name="Prüfung", index=False)
        tiles_df.to_excel(xw, sheet_name="Kacheln", index=False)
        for ws in xw.book.worksheets:
            _autosize(ws)
    det.to_csv(out / "gebaeude_kennzahlen.csv", index=False, sep=";", encoding="utf-8-sig")

    gpkg = out / "gebaeude_lod2.gpkg"
    if gpkg.exists():
        gpkg.unlink()
    fp = gpd.GeoDataFrame(det.copy(), geometry=[footprint(b) for b in buildings], crs=src_crs)
    fp.to_file(gpkg, layer="gebaeude_grundriss", driver="GPKG")
    rg = gpd.GeoDataFrame(roof_df.copy(), geometry=[Polygon(r["geometrie"]) for r in roofs], crs=src_crs)
    rg.to_file(gpkg, layer="dachflaechen_3d", driver="GPKG")

    (out / "zusammenfassung.json").write_text(
        json.dumps({**s, "zentrum_lon": round(tile_result["zentrum_lon"], 6),
                    "zentrum_lat": round(tile_result["zentrum_lat"], 6),
                    "hoehenversatz_m": tile_result["hoehenversatz_m"]}, indent=2, ensure_ascii=False),
        encoding="utf-8")
    return s, det, roof_df, chk_df


def nan_to_none(v):
    return None if isinstance(v, float) and np.isnan(v) else v
