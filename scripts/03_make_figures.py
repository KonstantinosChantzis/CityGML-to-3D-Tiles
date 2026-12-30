"""Grafiken für README aus den Ergebnissen (3D-Ansicht, Höhenkarte, Dachflächen)."""
import sys
from pathlib import Path

import geopandas as gpd
import matplotlib
import numpy as np
import pandas as pd

matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402
from mpl_toolkits.mplot3d.art3d import Poly3DCollection  # noqa: E402

REPO = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPO / "src"))
from citygml3dtiles import geometry as geo  # noqa: E402
from citygml3dtiles.citygml import read_citygml  # noqa: E402

IMG = REPO / "images"
RES = REPO / "results"
COL = {"Dach": "#B5482E", "Wand": "#E4DED4", "Boden": "#9AA5B1"}
plt.rcParams["font.family"] = "DejaVu Sans"


def title(ax_or_fig, text, sub):
    ax_or_fig.text(0.01, 0.97, text, fontsize=15, fontweight="bold", ha="left", va="top",
                   transform=ax_or_fig.transFigure if hasattr(ax_or_fig, "transFigure") else ax_or_fig.transAxes)
    ax_or_fig.text(0.01, 0.925, sub, fontsize=10.5, color="#555", ha="left", va="top",
                   transform=ax_or_fig.transFigure if hasattr(ax_or_fig, "transFigure") else ax_or_fig.transAxes)


def fig_3d(buildings, det):
    fig = plt.figure(figsize=(12, 7.5), dpi=150)
    ax = fig.add_axes([0.0, -0.06, 1.0, 1.0], projection="3d")
    allp = np.vstack([s.exterior for b in buildings for s in b.surfaces])
    x0, y0, z0 = allp[:, 0].min(), allp[:, 1].min(), allp[:, 2].min()
    light = -np.array([np.cos(np.radians(45)) * np.sin(np.radians(225)),
                       np.cos(np.radians(45)) * np.cos(np.radians(225)), np.sin(np.radians(45))])
    for b in buildings:
        for s in b.surfaces:
            if s.kind == "Boden":
                continue
            p = s.exterior - [x0, y0, z0]
            n = geo.unit_normal(s.exterior)
            shade = 0.55 + 0.45 * max(0.0, -float(np.dot(n, light)))
            base = np.array(matplotlib.colors.to_rgb(COL[s.kind]))
            pc = Poly3DCollection([p], facecolors=[np.clip(base * shade, 0, 1)], edgecolors="#3A3A3A",
                                  linewidths=0.4)
            pc.set_clip_on(False)
            ax.add_collection3d(pc)
    ax.set_xlim(0, allp[:, 0].max() - x0)
    ax.set_ylim(0, allp[:, 1].max() - y0)
    ax.set_zlim(0, 60)
    ax.set_box_aspect((np.ptp(allp[:, 0]), np.ptp(allp[:, 1]), 60), zoom=1.3)
    ax.view_init(elev=32, azim=-62)
    ax.set_axis_off()
    for _, r in det.iterrows():
        if r["status"] == "Fehler":
            b = next(b for b in buildings if b.gml_id == r["gml_id"])
            p = np.vstack([s.exterior for s in b.surfaces]) - [x0, y0, z0]
            ax.text(p[:, 0].mean(), p[:, 1].mean(), p[:, 2].max() + 6, r["gml_id"].split("_")[-1],
                    color="#C62828", fontsize=10, fontweight="bold", ha="center")
    title(fig, "3D-Stadtmodell LoD2 aus CityGML (16 Gebäude, synthetisch, Raum Essen)",
          "Dachflächen rot, Wandflächen hell · rot beschriftet: Gebäude mit Prüfhinweis (B07, B12, B15)")
    fig.savefig(IMG / "01_3d_ansicht_lod2.png", facecolor="white")
    plt.close(fig)


def fig_heights():
    gdf = gpd.read_file(RES / "gebaeude_lod2.gpkg", layer="gebaeude_grundriss")
    fig, ax = plt.subplots(figsize=(11, 8), dpi=150)
    fig.subplots_adjust(top=0.86, left=0.06, right=0.95, bottom=0.08)
    gdf.plot(column="hoehe_berechnet_m", cmap="YlOrRd", vmin=0, vmax=24, edgecolor="#333", linewidth=0.6,
             ax=ax, legend=True, legend_kwds={"label": "Gebäudehöhe (m)", "shrink": 0.7})
    for _, r in gdf.iterrows():
        c = r.geometry.representative_point()
        ax.annotate(f"{r['gml_id'].split('_')[-1]}\n{r['hoehe_berechnet_m']:.1f} m", (c.x, c.y), ha="center",
                    va="center", fontsize=7.5, color="#111")
    ax.set_aspect("equal")
    ax.ticklabel_format(style="plain", useOffset=False)
    ax.tick_params(labelsize=8)
    ax.set_xlabel("Ost (m, EPSG:25832)", fontsize=9)
    ax.set_ylabel("Nord (m)", fontsize=9)
    for v in (362500,):
        ax.axvline(v, color="#1F3864", ls="--", lw=0.8)
    ax.axhline(5702000, color="#1F3864", ls="--", lw=0.8)
    title(fig, "Gebäudehöhen (First − Gelände) und 3D-Tiles-Kacheln",
          "Gestrichelt: Grenzen der 4 Kacheln (250 m) · Höhen aus den LoD2-Flächen berechnet")
    fig.savefig(IMG / "02_gebaeudehoehen_karte.png", facecolor="white")
    plt.close(fig)


def fig_roofs():
    roofs = pd.read_excel(RES / "gebaeude_kennzahlen.xlsx", sheet_name="Dachflächen")
    det = pd.read_excel(RES / "gebaeude_kennzahlen.xlsx", sheet_name="Gebäude")
    fig, (a1, a2) = plt.subplots(1, 2, figsize=(12, 6), dpi=150)
    fig.subplots_adjust(top=0.82, wspace=0.35, left=0.1, right=0.97, bottom=0.12)
    by_type = det.groupby("dachtyp")["dachflaeche_m2"].sum().sort_values()
    bars = a1.barh(by_type.index, by_type.values, color="#B5482E")
    a1.bar_label(bars, labels=[f"{v:,.0f} m²".replace(",", ".") for v in by_type.values], padding=4, fontsize=9)
    a1.set_xlim(0, by_type.max() * 1.3)
    a1.set_title("Dachfläche je Dachtyp", loc="left", fontsize=11, fontweight="bold")
    a1.tick_params(labelsize=9)
    order = ["flach · flat", "N", "NO · NE", "O · E", "SO · SE", "S", "SW", "W", "NW"]
    by_or = roofs.groupby("ausrichtung")["flaeche_m2"].sum().reindex(order).dropna()
    bars = a2.bar(by_or.index, by_or.values, color="#1F3864")
    a2.bar_label(bars, labels=[f"{v:,.0f}".replace(",", ".") for v in by_or.values], padding=3, fontsize=8.5)
    a2.set_ylim(0, by_or.max() * 1.18)
    a2.set_ylabel("Dachfläche (m²)", fontsize=9)
    a2.set_title("Dachfläche nach Ausrichtung", loc="left", fontsize=11, fontweight="bold")
    a2.tick_params(axis="x", labelsize=8.5, rotation=30)
    for a in (a1, a2):
        a.spines[["top", "right"]].set_visible(False)
    total = f"{roofs['flaeche_m2'].sum():,.1f}".replace(",", " ").replace(".", ",").replace(" ", ".")
    title(fig, f"Dachflächen: {len(roofs)} Flächen, {total} m²",
          "3D-Fläche je Dachfläche mit Neigung und Ausrichtung (z. B. als Grundlage für Solarpotenzial)")
    fig.savefig(IMG / "03_dachflaechen_dachtyp_ausrichtung.png", facecolor="white")
    plt.close(fig)


def main():
    buildings, _ = read_citygml(REPO / "data" / "synthetic_lod2_essen.gml")
    det = pd.read_excel(RES / "gebaeude_kennzahlen.xlsx", sheet_name="Gebäude")
    IMG.mkdir(exist_ok=True)
    fig_3d(buildings, det)
    fig_heights()
    fig_roofs()
    print("Grafiken gespeichert in images/")


if __name__ == "__main__":
    main()
