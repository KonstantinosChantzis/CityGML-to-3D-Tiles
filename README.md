# CityGML LoD2 to Cesium 3D Tiles – building heights and roof areas

[English](#english) | [Deutsch](#deutsch)

<a id="english"></a>

A Python pipeline that turns a **CityGML LoD2 city model** (e.g. the free 3D building models of NRW) into **Cesium 3D Tiles** for the web:
**read CityGML** (1.0 and 2.0, buildings and building parts) → **compute key figures per building** (height, roof area, roof pitch and orientation, footprint, wall area, volume) → **quality check** (measuredHeight, roof type, closed shell) → **write 3D Tiles** (tileset.json + Batched 3D Models in 250 m tiles, with attributes per building) → **CesiumJS viewer** (colour by height, roof type or check status, click for attributes, DE/EN).

![CesiumJS viewer – coloured by building height](images/00_cesium_viewer_hoehe.png)

---

## Key results

Test data: `data/synthetic_lod2_essen.gml` – 16 fictitious LoD2 buildings in the Essen area (EPSG:25832), with flat, shed, gable and hip roofs and three built-in errors.

| | |
|---|---|
| Buildings / roof surfaces | **16 / 31** |
| Total roof area (3D) | **4,067.8 m²** |
| Total footprint | **3,650.5 m²** |
| Building height (ridge − ground) | **4.8 – 21.5 m**, mean **11.99 m** |
| Volume (15 closed shells) | **45,285.9 m³** |
| 3D Tiles | **4 tiles** (b3dm), **23.0 KB**, 4 buildings per tile |
| Quality check | **13 OK**, **3 findings** (all built-in errors found) |
| Validation | 3d-tiles-validator: **0 errors, 0 warnings** · glTF validator: **0 errors, 0 warnings** |

Findings of the check:

| Building | Check | Detail |
|---|---|---|
| B07 | Height deviates | measuredHeight **+3.00 m** above the computed height |
| B12 | Roof type missing | `bldg:roofType` not set |
| B15 | Shell not closed | one gable wall missing → volume not computed |

**Interpretation:** All computed heights, roof areas and volumes match the analytically known values of the synthetic buildings (tests with pytest, deviation < 0.1 %). The three built-in errors are found exactly, and the tiles open in CesiumJS with all attributes. Flat roofs make up 2,079 m² of the roof area, south-facing pitched roofs 728 m² – the roof table (area, pitch, orientation) can be used directly as a basis for a solar potential study.

![3D view of the LoD2 buildings](images/01_3d_ansicht_lod2.png)

![Building heights and tile grid](images/02_gebaeudehoehen_karte.png)

![Roof area by roof type and orientation](images/03_dachflaechen_dachtyp_ausrichtung.png)

| Roof type (EN) | Check status (DE) |
|---|---|
| ![Viewer – roof type](images/04_cesium_viewer_dachtyp_en.png) | ![Viewer – check status](images/05_cesium_viewer_pruefstatus.png) |

---

## Workflow

| Step | Content |
|---|---|
| 1. Data | `scripts/00_download_lod2_nrw.py` loads real LoD2 NRW tiles (1 km × 1 km) · `scripts/01_create_synthetic_citygml.py` creates the test file |
| 2. Read | `citygml.py`: CityGML 1.0/2.0 without namespace dependency, Building + BuildingPart, Roof/Wall/GroundSurface, posList/pos, holes |
| 3. Key figures | `geometry.py`: 3D area (Newell), pitch, orientation, triangulation (earcut), volume (divergence theorem), closed-shell check |
| 4. Check | measuredHeight vs. computed height (tolerance 0.5 m), roof type, roof/ground surface present, closed shell, degenerate surfaces |
| 5. 3D Tiles | `tiles.py`: EPSG:25832 → WGS84 → local ENU frame, glTF 2.0 (roofs and walls as two materials, `_BATCHID`), b3dm with batch table, tileset.json with regions |
| 6. Results | Excel (key figures, buildings, roof surfaces, check, tiles), CSV, GeoPackage (footprints 2D, roof surfaces 3D) |
| 7. Viewer | `viewer/index.html`: CesiumJS 1.123, OpenStreetMap background (no token), styles by height / roof type / status, attribute panel, DE/EN |

## Limitations

- The test data are **synthetic** (fictitious buildings). The download script for LoD2 NRW was not run here (no internet access in the build environment); the reader is written for the NRW structure (CityGML 1.0, building parts) but must still be tested with real tiles.
- Heights: default `--height-mode relative` places the lowest ground point at 0 m (Cesium without terrain). For Cesium World Terrain use `--height-mode absolute --geoid <N>` (geoid undulation, approx. 46–47 m in Essen).
- One level of detail per tile (no simplified LOD levels) and no textures; real city models with many thousand buildings are split into 250 m tiles.
- In real data, edges split by T-junctions can be reported as "shell not closed" – this is a hint, not necessarily an error.

---

## Repository structure

```
CityGML-to-3D-Tiles/
├── data/
│   ├── synthetic_lod2_essen.gml           # 16 fictitious LoD2 buildings (CityGML 2.0, EPSG:25832)
│   └── synthetic_buildings_params.json    # expected values for the tests
├── scripts/
│   ├── 00_download_lod2_nrw.py            # download real LoD2 NRW tiles
│   ├── 01_create_synthetic_citygml.py     # create the test data
│   ├── 02_convert_to_3dtiles.py           # CityGML → key figures, check, 3D Tiles, Excel/GPKG
│   └── 03_make_figures.py                 # figures for the README
├── src/citygml3dtiles/
│   ├── citygml.py                         # read CityGML, key figures, check
│   ├── geometry.py                        # area, pitch, orientation, triangulation, volume
│   ├── tiles.py                           # glTF/b3dm and tileset.json
│   └── report.py                          # Excel, CSV, GeoPackage
├── results/
│   ├── 3dtiles/                           # tileset.json + tiles/*.b3dm
│   ├── gebaeude_kennzahlen.xlsx           # sheets: Kennzahlen, Gebäude, Dachflächen, Prüfung, Kacheln
│   ├── gebaeude_kennzahlen.csv
│   ├── gebaeude_lod2.gpkg                 # gebaeude_grundriss (2D), dachflaechen_3d (3D)
│   └── zusammenfassung.json
├── viewer/index.html                      # CesiumJS viewer
├── images/                                # figures and viewer screenshots
├── tests/test_citygml_3dtiles.py          # pytest
├── requirements.txt
└── LICENSE
```

## Run

```bash
pip install -r requirements.txt
python scripts/01_create_synthetic_citygml.py
python scripts/02_convert_to_3dtiles.py
python scripts/03_make_figures.py
pytest -q

# Viewer: start a web server in the repository folder and open http://localhost:8000/viewer/
python -m http.server 8000

# Real data (LoD2 NRW, Essen city centre, 2 × 2 km)
python scripts/00_download_lod2_nrw.py --east 361 362 --north 5701 5702
python scripts/02_convert_to_3dtiles.py --input "data/lod2_nrw/*.gml" --out results_nrw
# then open http://localhost:8000/viewer/?tileset=../results_nrw/3dtiles/tileset.json
```

Optional check of the tiles: `npx 3d-tiles-validator --tilesetFile results/3dtiles/tileset.json`

## Tools

Python · lxml · NumPy · pyproj · Shapely · GeoPandas · mapbox-earcut · pandas / openpyxl · Matplotlib · glTF 2.0 · Cesium 3D Tiles (b3dm) · CesiumJS · pytest

## Data sources

- Test data: synthetic, created by `scripts/01_create_synthetic_citygml.py` (fictitious buildings, no real objects).
- Real data (download script): 3D building models LoD2 NRW, Geobasis NRW, [OpenGeodata.NRW](https://www.opengeodata.nrw.de/produkte/geobasis/3dg/lod2_gml/), licence Datenlizenz Deutschland – Zero – Version 2.0.
- Viewer background: © OpenStreetMap contributors.

## License

MIT License – see [LICENSE](LICENSE)

---
---

<a id="deutsch"></a>

# Deutsch

# CityGML LoD2 zu Cesium 3D Tiles – Gebäudehöhen und Dachflächen

Eine Python-Pipeline, die ein **CityGML-LoD2-Stadtmodell** (z. B. die freien 3D-Gebäudemodelle NRW) in **Cesium 3D Tiles** für das Web umwandelt:
**CityGML lesen** (1.0 und 2.0, Gebäude und Gebäudeteile) → **Kennzahlen je Gebäude** (Höhe, Dachfläche, Dachneigung und Ausrichtung, Grundfläche, Wandfläche, Volumen) → **Qualitätsprüfung** (measuredHeight, Dachtyp, geschlossene Hülle) → **3D Tiles schreiben** (tileset.json + Batched 3D Models in 250-m-Kacheln, mit Attributen je Gebäude) → **CesiumJS-Viewer** (einfärben nach Höhe, Dachtyp oder Prüfstatus, Klick zeigt Attribute, DE/EN).

![CesiumJS-Viewer – eingefärbt nach Gebäudehöhe](images/00_cesium_viewer_hoehe.png)

---

## Wichtigste Ergebnisse

Testdaten: `data/synthetic_lod2_essen.gml` – 16 fiktive LoD2-Gebäude im Raum Essen (EPSG:25832) mit Flach-, Pult-, Sattel- und Walmdächern und drei eingebauten Fehlern.

| | |
|---|---|
| Gebäude / Dachflächen | **16 / 31** |
| Dachfläche gesamt (3D) | **4.067,8 m²** |
| Grundfläche gesamt | **3.650,5 m²** |
| Gebäudehöhe (First − Gelände) | **4,8 – 21,5 m**, Mittel **11,99 m** |
| Volumen (15 geschlossene Hüllen) | **45.285,9 m³** |
| 3D Tiles | **4 Kacheln** (b3dm), **23,0 KB**, je 4 Gebäude |
| Qualitätsprüfung | **13 OK**, **3 Prüfhinweise** (alle eingebauten Fehler gefunden) |
| Validierung | 3d-tiles-validator: **0 Fehler, 0 Warnungen** · glTF-Validator: **0 Fehler, 0 Warnungen** |

Prüfhinweise:

| Gebäude | Prüfung | Detail |
|---|---|---|
| B07 | Höhe weicht ab | measuredHeight **+3,00 m** über der berechneten Höhe |
| B12 | Dachtyp fehlt | `bldg:roofType` nicht gesetzt |
| B15 | Hülle nicht geschlossen | eine Giebelwand fehlt → Volumen nicht berechnet |

**Interpretation:** Alle berechneten Höhen, Dachflächen und Volumen stimmen mit den bekannten Sollwerten der synthetischen Gebäude überein (Tests mit pytest, Abweichung < 0,1 %). Die drei eingebauten Fehler werden genau gefunden, und die Kacheln öffnen sich in CesiumJS mit allen Attributen. Flachdächer haben 2.079 m² Dachfläche, nach Süden geneigte Dächer 728 m² – die Dachflächentabelle (Fläche, Neigung, Ausrichtung) ist direkt als Grundlage für eine Solarpotenzial-Analyse nutzbar.

![3D-Ansicht der LoD2-Gebäude](images/01_3d_ansicht_lod2.png)

![Gebäudehöhen und Kachelraster](images/02_gebaeudehoehen_karte.png)

![Dachfläche nach Dachtyp und Ausrichtung](images/03_dachflaechen_dachtyp_ausrichtung.png)

---

## Ablauf

| Schritt | Inhalt |
|---|---|
| 1. Daten | `scripts/00_download_lod2_nrw.py` lädt echte LoD2-NRW-Kacheln (1 km × 1 km) · `scripts/01_create_synthetic_citygml.py` erzeugt die Testdatei |
| 2. Lesen | `citygml.py`: CityGML 1.0/2.0 ohne feste Namensräume, Building + BuildingPart, Roof-/Wall-/GroundSurface, posList/pos, Löcher |
| 3. Kennzahlen | `geometry.py`: 3D-Fläche (Newell), Neigung, Ausrichtung, Triangulierung (earcut), Volumen (Divergenzsatz), Prüfung geschlossene Hülle |
| 4. Prüfung | measuredHeight gegen berechnete Höhe (Toleranz 0,5 m), Dachtyp, Dach-/Bodenfläche vorhanden, geschlossene Hülle, entartete Flächen |
| 5. 3D Tiles | `tiles.py`: EPSG:25832 → WGS84 → lokales ENU-System, glTF 2.0 (Dächer und Wände als zwei Materialien, `_BATCHID`), b3dm mit Batch-Tabelle, tileset.json mit Regionen |
| 6. Ergebnisse | Excel (Kennzahlen, Gebäude, Dachflächen, Prüfung, Kacheln), CSV, GeoPackage (Grundrisse 2D, Dachflächen 3D) |
| 7. Viewer | `viewer/index.html`: CesiumJS 1.123, OpenStreetMap-Hintergrund (ohne Token), Darstellung nach Höhe / Dachtyp / Status, Attributfenster, DE/EN |

## Grenzen

- Die Testdaten sind **synthetisch** (fiktive Gebäude). Das Download-Skript für LoD2 NRW wurde hier nicht ausgeführt (kein Internetzugang in der Build-Umgebung); der Leser ist für den Aufbau der NRW-Daten (CityGML 1.0, Gebäudeteile) geschrieben, muss aber noch mit echten Kacheln getestet werden.
- Höhen: Standard `--height-mode relative` setzt den tiefsten Geländepunkt auf 0 m (Cesium ohne Gelände). Für Cesium World Terrain `--height-mode absolute --geoid <N>` verwenden (Geoidundulation, in Essen ca. 46–47 m).
- Eine Detailstufe je Kachel (keine vereinfachten LOD-Stufen) und keine Texturen; echte Stadtmodelle mit vielen tausend Gebäuden werden in 250-m-Kacheln aufgeteilt.
- In echten Daten können durch T-Stöße geteilte Kanten als „Hülle nicht geschlossen“ gemeldet werden – das ist ein Hinweis, nicht unbedingt ein Fehler.

---

## Ausführen

```bash
pip install -r requirements.txt
python scripts/01_create_synthetic_citygml.py
python scripts/02_convert_to_3dtiles.py
python scripts/03_make_figures.py
pytest -q

# Viewer: Webserver im Repository-Ordner starten und http://localhost:8000/viewer/ öffnen
python -m http.server 8000

# Echte Daten (LoD2 NRW, Essen Innenstadt, 2 × 2 km)
python scripts/00_download_lod2_nrw.py --east 361 362 --north 5701 5702
python scripts/02_convert_to_3dtiles.py --input "data/lod2_nrw/*.gml" --out results_nrw
# danach http://localhost:8000/viewer/?tileset=../results_nrw/3dtiles/tileset.json öffnen
```

Optionale Prüfung der Kacheln: `npx 3d-tiles-validator --tilesetFile results/3dtiles/tileset.json`

## Werkzeuge

Python · lxml · NumPy · pyproj · Shapely · GeoPandas · mapbox-earcut · pandas / openpyxl · Matplotlib · glTF 2.0 · Cesium 3D Tiles (b3dm) · CesiumJS · pytest

## Datenquellen

- Testdaten: synthetisch, erzeugt mit `scripts/01_create_synthetic_citygml.py` (fiktive Gebäude, keine realen Objekte).
- Echte Daten (Download-Skript): 3D-Gebäudemodelle LoD2 NRW, Geobasis NRW, [OpenGeodata.NRW](https://www.opengeodata.nrw.de/produkte/geobasis/3dg/lod2_gml/), Lizenz Datenlizenz Deutschland – Zero – Version 2.0.
- Viewer-Hintergrund: © OpenStreetMap-Mitwirkende.

## Lizenz

MIT-Lizenz – siehe [LICENSE](LICENSE)
