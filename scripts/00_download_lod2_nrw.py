"""Lädt echte 3D-Gebäudemodelle LoD2 NRW (CityGML) von OpenGeodata.NRW herunter.

Datenquelle: Geobasis NRW, Lizenz "Datenlizenz Deutschland – Zero – Version 2.0" (dl-zero-de/2.0)
Verzeichnis: https://www.opengeodata.nrw.de/produkte/geobasis/3dg/lod2_gml/lod2_gml/
Kachelname: LoD2_32_<Ost-km>_<Nord-km>_1_NW.gml (1 km × 1 km, EPSG:25832, Höhen DHHN2016)

Beispiel (Essen Innenstadt, 2 × 2 km):
    python scripts/00_download_lod2_nrw.py --east 361 362 --north 5701 5702
Danach:
    python scripts/02_convert_to_3dtiles.py --input "data/lod2_nrw/*.gml" --out results_nrw
"""
import argparse
import json
import urllib.error
import urllib.request
from pathlib import Path

BASE = "https://www.opengeodata.nrw.de/produkte/geobasis/3dg/lod2_gml/lod2_gml/"
REPO = Path(__file__).resolve().parents[1]


def available_files():
    """Liste der Dateien aus index.json des Verzeichnisses (leere Menge, wenn nicht abrufbar)."""
    try:
        with urllib.request.urlopen(BASE + "index.json", timeout=60) as r:
            data = json.load(r)
    except (urllib.error.URLError, ValueError) as err:
        print(f"Hinweis: index.json nicht lesbar ({err}) – lade direkt nach Kachelname.")
        return set()
    names = set()
    for ds in data.get("datasets", []):
        for f in ds.get("files", []):
            names.add(f.get("name", ""))
    return names


def main():
    ap = argparse.ArgumentParser(description="LoD2 NRW (CityGML) herunterladen")
    ap.add_argument("--east", type=int, nargs=2, default=[362, 362], help="Ost-km von bis (UTM 32)")
    ap.add_argument("--north", type=int, nargs=2, default=[5701, 5701], help="Nord-km von bis")
    ap.add_argument("--out", default=str(REPO / "data" / "lod2_nrw"))
    args = ap.parse_args()

    out = Path(args.out)
    out.mkdir(parents=True, exist_ok=True)
    names = available_files()
    for e in range(args.east[0], args.east[1] + 1):
        for n in range(args.north[0], args.north[1] + 1):
            name = f"LoD2_32_{e}_{n}_1_NW.gml"
            if names and name not in names:
                print(f"{name}: nicht im Verzeichnis – Kachel prüfen")
                continue
            target = out / name
            if target.exists():
                print(f"{name}: schon vorhanden")
                continue
            print(f"Lade {name} …")
            try:
                urllib.request.urlretrieve(BASE + name, target)
            except urllib.error.HTTPError as err:
                print(f"{name}: Fehler {err.code} – Datei nicht geladen")
                continue
            print(f"  {target.stat().st_size / 1e6:.1f} MB")


if __name__ == "__main__":
    main()
