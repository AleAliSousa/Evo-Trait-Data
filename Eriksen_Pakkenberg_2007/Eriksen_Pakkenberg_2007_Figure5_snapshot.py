#!/usr/bin/env python3
"""Eriksen_Pakkenberg_2007_Figure5_snapshot.py -- Figure 5 -> frozen snapshot.

Eriksen, N., & Pakkenberg, B. (2007). Total neocortical cell number in
the mysticete brain. The Anatomical Record, 290(1), 83-95.
https://doi.org/10.1002/ar.20404

Figure 5 (journal p. 91) plots, for each of the 5 common minke whales,
the total neuron number (squares) and glial cell number (triangles) of
(A) the entire neocortex, (B) the primary auditory cortex (PAC) and
(C) the visual cortex, each against hemisphere weight (left panels) and
total body length (right panels).  Individual cell numbers are not
tabulated in the paper; this figure is their only printed source.  The
left and right panels of a row plot the same five values twice, which
gives a built-in digitization cross-check.

The publisher PDF holds Figure 5 as one 802 x 935 grayscale raster with
no vector drawing commands, so there is no vector route.  Python is used
because the build machine's R has no PDF/image packages; the item reader
is R.  The PDF is reached only through evom1_source_file() and the
embedded image is extracted losslessly with poppler `pdfimages -png`,
matched by exact size.

Method: each panel is calibrated by piecewise-linear interpolation
through its printed tick positions (calibrations file beside this
script).  Markers are the dark components inside each panel; squares and
triangles are told apart by how much of their bounding box they fill.
A marker is matched to a Table 1 animal by its plotted hemisphere
weight (left panels) or total body length (right panels).

Outputs (written beside this script; differing frozen outputs are refused):
  Eriksen_Pakkenberg_2007_Figure5_snapshot.csv
  Eriksen_Pakkenberg_2007_Figure5_calibrations.csv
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

SOURCE_PDF = evom1_source_file("Eriksen_Pakkenberg_2007",
                               "Eriksen_Pakkenberg_2007_article.pdf")
ITEM = "Eriksen_Pakkenberg_2007_Figure5"
SNAPSHOT_CSV = os.path.join(HERE, ITEM + "_snapshot.csv")
CALIBRATIONS_CSV = os.path.join(HERE, ITEM + "_calibrations.csv")

FIELDS = ["record_id", "row_type", "figure", "panel", "structure", "measure",
          "series_as_printed", "species_as_published", "plot_symbol",
          "detection", "source_x_px", "source_y_px", "x_value", "x_unit",
          "y_value", "y_unit", "matched_animal", "matched_sex", "note"]

# Table 1 column order: (animal, sex, total length cm, hemisphere weight g).
SUBJECTS = [(1, "female", 802, 1142), (2, "female", 780, 1079),
            (3, "male", 771, 1119), (4, "male", 756, 1033),
            (5, "male", 678, 974)]

# panel: (structure, x kind, x tick values, x tick px, y tick values,
#         y tick px, y unit, plot box x0,x1,y0,y1)
PANELS = {
    "A-left": ("Entire neocortex", "hemisphere weight",
               [950, 1000, 1050, 1100, 1150, 1200, 1250],
               [49.0, 95.0, 140.0, 186.0, 232.0, 278.0, 323.0],
               [125, 100, 75, 50, 25, 0],
               [61.0, 98.0, 134.0, 171.0, 207.0, 243.0],
               "10^9 cells", (52, 345, 50, 240)),
    "A-right": ("Entire neocortex", "total body length",
                [625, 675, 725, 775, 825],
                [520.5, 581.5, 642.5, 703.0, 764.5],
                [125, 100, 75, 50, 25, 0],
                [62.0, 98.0, 134.0, 171.0, 207.0, 242.5],
                "10^9 cells", (525, 795, 50, 240)),
    "B-left": ("Primary auditory cortex (PAC)", "hemisphere weight",
               [900, 950, 1000, 1050, 1100, 1150, 1200],
               [48.0, 94.0, 139.5, 185.0, 231.0, 276.0, 322.0],
               [50, 40, 30, 20, 10, 0],
               [404.0, 437.0, 470.0, 503.0, 536.0, 568.0],
               "10^8 cells", (52, 345, 395, 565)),
    "B-right": ("Primary auditory cortex (PAC)", "total body length",
                [625, 675, 725, 775, 825],
                [521.5, 582.0, 643.0, 703.5, 764.5],
                [50, 40, 30, 20, 10, 0],
                [403.0, 436.0, 469.0, 502.0, 535.0, 567.0],
                "10^8 cells", (525, 795, 395, 565)),
    "C-left": ("Visual cortex", "hemisphere weight",
               [900, 950, 1000, 1050, 1100, 1150, 1200],
               [46.0, 91.5, 137.0, 183.0, 228.0, 274.0, 319.0],
               [20, 15, 10, 5, 0],
               [729.0, 769.0, 809.0, 849.0, 888.5],
               "10^8 cells", (50, 345, 720, 886)),
    "C-right": ("Visual cortex", "total body length",
                [625, 675, 725, 775, 825],
                [526.0, 587.0, 648.0, 708.5, 769.0],
                [20, 15, 10, 5, 0],
                [729.0, 769.0, 809.0, 849.0, 888.5],
                "10^8 cells", (530, 795, 720, 886)),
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
        subprocess.run(["pdfimages", "-png", "-f", "9", "-l", "9",
                        str(SOURCE_PDF), os.path.join(tmp, "img")],
                       check=True)
        for name in sorted(os.listdir(tmp)):
            path = os.path.join(tmp, name)
            with Image.open(path) as im:
                if im.size == (802, 935):
                    return np.asarray(im.convert("L")).astype(int)
    raise SystemExit("Figure 5 raster (802 x 935) not found in the PDF")


def panel_markers(im, box):
    x0, x1, y0, y1 = box
    dark = im < 160
    lab, _ = ndimage.label(dark)
    found = []
    for i, sl in enumerate(ndimage.find_objects(lab), 1):
        ys, xs = sl
        sel = lab[sl] == i
        area = int(sel.sum())
        w, h = xs.stop - xs.start, ys.stop - ys.start
        cx, cy = (xs.start + xs.stop - 1) / 2, (ys.start + ys.stop - 1) / 2
        if not (x0 <= cx <= x1 and y0 <= cy <= y1):
            continue
        if not (18 <= area <= 80 and 5 <= w <= 10 and 5 <= h <= 10):
            continue
        # Squares are solid (area about 49-64); triangles are smaller
        # (area about 25-32).
        kind = "square" if area > 40 else "triangle"
        found.append({"kind": kind, "cx": cx, "cy": cy, "area": area})
    return found


def main():
    im = extract_figure()
    rows = [{"record_id": "r0001", "row_type": "caption", "figure": "Figure 5",
             "note": "Figure 5 (journal p. 91): total cell number in the "
                     "minke whale. (A) Entire neocortex, (B) primary "
                     "auditory cortex (PAC), (C) visual cortex; left "
                     "panels against hemisphere weight, right panels "
                     "against total body length. Squares indicate "
                     "neurons, triangles indicate glial cells. The left "
                     "and right panels of a row plot the same five values "
                     "twice."}]
    calib = []
    rid = 2
    for panel, (structure, x_kind, xv, xp, yv, yp, y_unit, box) \
            in PANELS.items():
        rows.append({"record_id": f"r{rid:04d}", "row_type": "units",
                     "figure": "Figure 5", "panel": panel,
                     "note": f"x: {x_kind} in "
                             f"{'g' if x_kind == 'hemisphere weight' else 'cm'}"
                             f"; y: number of cells in {y_unit}."})
        rid += 1
        calib.append({"figure": "Figure 5", "panel": panel, "axis": "x",
                      "method": "piecewise linear through printed tick "
                                "positions",
                      "tick_values": ";".join(str(v) for v in xv),
                      "tick_positions_px": ";".join(str(v) for v in xp)})
        calib.append({"figure": "Figure 5", "panel": panel, "axis": "y",
                      "method": "piecewise linear through printed tick "
                                "positions",
                      "tick_values": ";".join(str(v) for v in yv),
                      "tick_positions_px": ";".join(str(v) for v in yp)})
        found = panel_markers(im, box)
        squares = [m for m in found if m["kind"] == "square"]
        triangles = [m for m in found if m["kind"] == "triangle"]
        if len(squares) != 5 or len(triangles) != 5:
            raise SystemExit(f"panel {panel}: expected 5 squares and 5 "
                             f"triangles, found {len(squares)} and "
                             f"{len(triangles)}")
        x_index = 3 if x_kind == "hemisphere weight" else 2
        for kind, series in (("square", "Neurons"),
                             ("triangle", "Glial cells")):
            pts = sorted((m for m in found if m["kind"] == kind),
                         key=lambda m: m["cx"])
            used = set()
            for m in pts:
                x_val = interp(xv, xp, m["cx"])
                subj = min((s for s in SUBJECTS if s[0] not in used),
                           key=lambda s: abs(s[x_index] - x_val))
                used.add(subj[0])
                rows.append({
                    "record_id": f"r{rid:04d}", "row_type": "data",
                    "figure": "Figure 5", "panel": panel,
                    "structure": structure,
                    "measure": f"Total number of {series.lower()}",
                    "series_as_printed": series,
                    "species_as_published": "Balaenoptera acutorostrata",
                    "plot_symbol": kind,
                    "detection": "dark component bounding-box centre",
                    "source_x_px": m["cx"], "source_y_px": m["cy"],
                    "x_value": round(x_val, 1),
                    "x_unit": "g" if x_kind == "hemisphere weight" else "cm",
                    "y_value": round(interp(yv, yp, m["cy"]), 4),
                    "y_unit": y_unit,
                    "matched_animal": subj[0], "matched_sex": subj[1],
                    "note": f"Animal {subj[0]} in Table 1 column order "
                            f"(matched by plotted {x_kind})."})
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
