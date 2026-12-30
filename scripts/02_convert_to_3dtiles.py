"""CityGML LoD2 → Kennzahlen, Qualitätsprüfung und Cesium 3D Tiles.

Aufruf (Standard = synthetische Testdaten):
    python scripts/02_convert_to_3dtiles.py
    python scripts/02_convert_to_3dtiles.py --input data/lod2_nrw/*.gml --tile-size 250
    python scripts/02_convert_to_3dtiles.py --height-mode absolute --geoid 46.5   # mit Gelände in Cesium
"""
import argparse
import glob
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO / "src"))

from citygml3dtiles.citygml import building_metrics, read_citygml  # noqa: E402
from citygml3dtiles.report import write_results  # noqa: E402
from citygml3dtiles.tiles import write_tileset  # noqa: E402


def main():
    ap = argparse.ArgumentParser(description="CityGML LoD2 → 3D Tiles")
    ap.add_argument("--input", nargs="+", default=[str(REPO / "data" / "synthetic_lod2_essen.gml")])
    ap.add_argument("--out", default=str(REPO / "results"))
    ap.add_argument("--crs", default="EPSG:25832")
    ap.add_argument("--tile-size", type=float, default=250.0, help="Kachelgröße in Metern")
    ap.add_argument("--height-mode", choices=["relative", "absolute"], default="relative")
    ap.add_argument("--geoid", type=float, default=0.0, help="Geoidundulation in m (nur absolute)")
    ap.add_argument("--height-tol", type=float, default=0.5, help="Toleranz measuredHeight in m")
    args = ap.parse_args()

    files = [f for pattern in args.input for f in sorted(glob.glob(pattern))]
    if not files:
        sys.exit("Keine CityGML-Datei gefunden.")
    buildings = []
    for f in files:
        bs, srs = read_citygml(f)
        print(f"{Path(f).name}: {len(bs)} Gebäude ({srs or 'ohne srsName'})")
        buildings.extend(b for b in bs if b.surfaces)
    metrics = [building_metrics(b, args.height_tol) for b in buildings]

    out = Path(args.out)
    tiles = write_tileset(buildings, metrics, out / "3dtiles", args.crs, args.tile_size,
                          args.height_mode, args.geoid)
    s, _, _, chk = write_results(buildings, metrics, tiles, out, args.crs)

    print(f"Gebäude: {s['gebaeude']} · Dachflächen: {s['dachflaechen']} · Dachfläche: {s['dachflaeche_m2']} m²")
    print(f"Höhe: {s['hoehe_min_m']}–{s['hoehe_max_m']} m (Mittel {s['hoehe_mittel_m']} m)")
    print(f"Volumen: {s['volumen_m3']} m³ ({s['gebaeude_mit_volumen']} geschlossene Hüllen)")
    print(f"3D Tiles: {s['kacheln']} Kacheln, {s['groesse_kb']} KB → {out / '3dtiles' / 'tileset.json'}")
    print(f"Prüfung: {s['gebaeude_ok']} OK, {s['gebaeude_fehler']} mit Hinweis")
    for _, r in chk.iterrows():
        print(f"  {r['gml_id']}: {r['pruefung']} {r['detail']}")


if __name__ == "__main__":
    main()
