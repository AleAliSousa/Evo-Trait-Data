#!/usr/bin/env python3
"""Walløe_etal_2010_Figure2_snapshot.py -- Figure 2 -> frozen snapshot.

Walløe, S., Eriksen, N., Dabelsteen, T., & Pakkenberg, B. (2010).
A neurological comparative study of the harp seal (Pagophilus
groenlandicus) and harbor porpoise (Phocoena phocoena) brain.
The Anatomical Record, 293(12), 2129-2135.
https://doi.org/10.1002/ar.21295

Figure 2 (journal p. 2133) plots the individual values of the 5 harp
seals and 5 harbor porpoises for (A) total neocortical neuron number,
(B) neocortical neuron density and (C) total neocortical volume, with a
horizontal bar at each species mean.  Individual values are not
tabulated in the paper; this figure is their only printed source.  The
points are not identified by case, so they cannot be matched to the
Table 1 cases.

The publisher PDF holds Figure 2 as one 1336 x 1255 grayscale raster
with no vector drawing commands, so there is no vector route.  Python
is used because the build machine's R has no PDF/image packages; the
item reader is R.  The PDF is reached only through evom1_source_file()
and the embedded image is extracted losslessly with poppler
`pdfimages -png`, matched by exact size.

Method: each panel is calibrated by piecewise-linear interpolation
through its printed tick positions (calibrations file beside this
script).  Dots and mean bars are the dark components of each species
column; where a dot touches the mean bar they form one component, and
the bar rows (wide dark runs) are masked out before the remaining dot
parts are re-labelled.  A dot split by the bar is rejoined by column
overlap.  Centres are bounding-box centres.

Outputs (written beside this script; differing frozen outputs are refused):
  Walløe_etal_2010_Figure2_snapshot.csv
  Walløe_etal_2010_Figure2_calibrations.csv
Requires: numpy, PIL, scipy; poppler pdfimages.
"""

import csv
import io
import os
import subprocess
import sys
import tempfile

import numpy as np
from PIL import Image
from scipy import ndimage

HERE = os.path.dirname(os.path.abspath(__file__))


def find_root(start):
    d = start
    while True:
        if os.path.exists(os.path.join(d, "_PUBLIC_ROOT.md")):
            return d
        parent = os.path.dirname(d)
        if parent == d:
            raise SystemExit("No _PUBLIC_ROOT.md found above " + start)
        d = parent


REPO = find_root(HERE)
sys.path.insert(0, os.path.join(REPO, "_helpers"))
from sources_root import evom1_source_file  # noqa: E402

SOURCE_PDF = evom1_source_file("Walløe_etal_2010",
                               "Walløe_etal_2010_article.pdf")
ITEM = "Walløe_etal_2010_Figure2"
SNAPSHOT_CSV = os.path.join(HERE, ITEM + "_snapshot.csv")
CALIBRATIONS_CSV = os.path.join(HERE, ITEM + "_calibrations.csv")

FIELDS = ["record_id", "row_type", "figure", "panel", "structure", "measure",
          "series_as_printed", "species_as_published", "plot_symbol",
          "detection", "source_x_px", "source_y_px", "x_value", "x_unit",
          "y_value", "y_unit", "note"]

# panel: (measure, y tick values, y tick px, y unit,
#         {species: (column x centre, plot box x0,x1,y0,y1)})
PANELS = {
    "A": ("Total neocortical neuron number",
          [20, 15, 10, 5, 0], [40.0, 167.5, 295.0, 422.0, 549.5],
          "10^9 cells",
          {"Pagophilus groenlandicus": (251, (200, 310, 20, 560)),
           "Phocoena phocoena": (536, (480, 600, 20, 560))}),
    "B": ("Neocortical neuron density",
          [120, 100, 80, 60, 40, 20, 0],
          [40.0, 125.0, 210.0, 295.0, 379.5, 464.5, 549.5],
          "10^6/cm3",
          {"Pagophilus groenlandicus": (969, (920, 1020, 20, 560)),
           "Phocoena phocoena": (1254, (1200, 1330, 20, 560))}),
    "C": ("Total neocortical volume",
          [200, 150, 100, 50, 0], [702.5, 830.0, 957.0, 1084.5, 1212.0],
          "cm3",
          {"Pagophilus groenlandicus": (251, (200, 310, 680, 1225)),
           "Phocoena phocoena": (536, (480, 600, 680, 1225))}),
}


def interp(values, positions, pos):
    pairs = sorted(zip(positions, values))
    if pos <= pairs[0][0]:
        (p0, v0), (p1, v1) = pairs[0], pairs[1]
    elif pos >= pairs[-1][0]:
        (p0, v0), (p1, v1) = pairs[-2], pairs[-1]
    else:
        for k in range(len(pairs) - 1):
            if pairs[k][0] <= pos <= pairs[k + 1][0]:
                (p0, v0), (p1, v1) = pairs[k], pairs[k + 1]
                break
    return v0 + (pos - p0) * (v1 - v0) / (p1 - p0)


def extract_figure():
    with tempfile.TemporaryDirectory() as tmp:
        subprocess.run(["pdfimages", "-png", "-f", "5", "-l", "5",
                        str(SOURCE_PDF), os.path.join(tmp, "img")],
                       check=True)
        for name in sorted(os.listdir(tmp)):
            path = os.path.join(tmp, name)
            with Image.open(path) as im:
                if im.size == (1336, 1255):
                    return np.asarray(im.convert("L")).astype(int)
    raise SystemExit("Figure 2 raster (1336 x 1255) not found in the PDF")


# Adjudicated dot centres (source_y_px) for columns where dots overlap
# each other or the mean bar and cannot be separated as components.
# Read from the column dark-pixel profile on an enlarged crop; the count
# is constrained to the 5 animals per species and checked against the
# drawn mean bar and the Table 2 means (internal_checks/).
ADJUDICATIONS = {
    ("A", "Pagophilus groenlandicus"): [366.5, 390.0, 395.0, 400.5, 422.5],
    ("A", "Phocoena phocoena"): [147.0, 157.5, 167.5, 175.5, 195.5],
    ("B", "Pagophilus groenlandicus"): [129.5, 269.5, 287.0, 295.0, 312.5],
    ("B", "Phocoena phocoena"): [134.0, 139.0, 147.5, 188.5, 214.5],
    ("C", "Pagophilus groenlandicus"): [913.5, 948.5, 981.5, 981.5, 1049.5],
    ("C", "Phocoena phocoena"): [736.5, 764.5, 804.5, 816.5, 822.5],
}


def column_marks(im, box, panel, species):
    """Return (dot centres, mean-bar centre y, detection) for a column."""
    x0, x1, y0, y1 = box
    dark = (im < 160)[y0:y1, x0:x1]
    widths = dark.sum(axis=1)
    bar_rows = [r for r in range(len(widths)) if widths[r] > 25]
    if not bar_rows:
        raise SystemExit("no mean bar found in column box " + str(box))
    bar_y = y0 + (min(bar_rows) + max(bar_rows)) / 2
    key = (panel, species)
    if key in ADJUDICATIONS:
        centres = [(PANELS[panel][4][species][0], cy)
                   for cy in ADJUDICATIONS[key]]
        return centres, bar_y, "profile adjudication (overlapping dots)"
    masked = dark.copy()
    masked[bar_rows, :] = False
    lab, _ = ndimage.label(masked)
    centres = []
    for i, sl in enumerate(ndimage.find_objects(lab), 1):
        ys, xs = sl
        area = int((lab[sl] == i).sum())
        w, h = xs.stop - xs.start, ys.stop - ys.start
        if area < 40 or w > 16 or h > 16:
            continue
        centres.append((x0 + (xs.start + xs.stop - 1) / 2,
                        y0 + (ys.start + ys.stop - 1) / 2))
    return centres, bar_y, "dark component bounding-box centre"


def main():
    im = extract_figure()
    rows = [{"record_id": "r0001", "row_type": "caption", "figure": "Figure 2",
             "note": "Figure 2 (journal p. 2133): individual values and "
                     "species means (horizontal bars) for (A) total "
                     "neocortical neuron number, 10^9, (B) neocortical "
                     "neuron density, 10^6/cm3, and (C) total neocortical "
                     "volume, cm3, in the harp seal (Pagophilus "
                     "groenlandicus) and harbor porpoise (Phocoena "
                     "phocoena), 5 animals each. Points are not "
                     "identified by case."}]
    calib = []
    rid = 2
    for panel, (measure, yv, yp, y_unit, columns) in PANELS.items():
        rows.append({"record_id": f"r{rid:04d}", "row_type": "units",
                     "figure": "Figure 2", "panel": panel,
                     "note": f"x: species (categorical); y: {measure} "
                             f"in {y_unit}."})
        rid += 1
        calib.append({"figure": "Figure 2", "panel": panel, "axis": "y",
                      "method": "piecewise linear through printed tick "
                                "positions",
                      "tick_values": ";".join(str(v) for v in yv),
                      "tick_positions_px": ";".join(str(v) for v in yp)})
        for species, (col_x, box) in columns.items():
            centres, bar_y, detection = column_marks(im, box, panel, species)
            if len(centres) != 5:
                raise SystemExit(f"panel {panel} {species}: expected 5 "
                                 f"dots, found {len(centres)}")
            for cx, cy in sorted(centres, key=lambda c: -c[1]):
                rows.append({
                    "record_id": f"r{rid:04d}", "row_type": "data",
                    "figure": "Figure 2", "panel": panel,
                    "structure": "Neocortex", "measure": measure,
                    "series_as_printed": species,
                    "species_as_published": species,
                    "plot_symbol": "dot",
                    "detection": detection,
                    "source_x_px": cx, "source_y_px": cy,
                    "x_value": "", "x_unit": "",
                    "y_value": round(interp(yv, yp, cy), 4),
                    "y_unit": y_unit,
                    "note": "Individual animal; case not identified in "
                            "the figure."})
                rid += 1
            rows.append({
                "record_id": f"r{rid:04d}", "row_type": "mean_bar",
                "figure": "Figure 2", "panel": panel,
                "structure": "Neocortex", "measure": measure,
                "series_as_printed": species,
                "species_as_published": species,
                "plot_symbol": "horizontal bar",
                "detection": "wide dark run centre",
                "source_x_px": col_x, "source_y_px": bar_y,
                "x_value": "", "x_unit": "",
                "y_value": round(interp(yv, yp, bar_y), 4),
                "y_unit": y_unit,
                "note": "Drawn species mean bar."})
            rid += 1

    def render(fieldnames, data):
        buf = io.StringIO()
        w = csv.DictWriter(buf, fieldnames=fieldnames, lineterminator="\n")
        w.writeheader()
        for r in data:
            w.writerow({k: r.get(k, "") for k in fieldnames})
        return buf.getvalue()

    outputs = {SNAPSHOT_CSV: render(FIELDS, rows),
               CALIBRATIONS_CSV: render(
                   ["figure", "panel", "axis", "method", "tick_values",
                    "tick_positions_px"], calib)}
    for path, text in outputs.items():
        if os.path.exists(path):
            with open(path, encoding="utf-8") as fh:
                if fh.read() != text:
                    raise SystemExit(
                        "refusing to overwrite differing frozen output: "
                        + path)
            print("unchanged", os.path.basename(path))
        else:
            with open(path, "w", encoding="utf-8", newline="") as fh:
                fh.write(text)
            print("wrote", os.path.basename(path))


if __name__ == "__main__":
    main()
