#!/usr/bin/env python3
"""Mortensen_etal_2014_Figure4_snapshot.py -- Figure 4 -> frozen snapshot.

Mortensen, H. S., Pakkenberg, B., Dam, M., Dietz, R., Sonne, C.,
Mikkelsen, B., & Eriksen, N. (2014). Quantitative relationships in
delphinid neocortex. Frontiers in Neuroanatomy, 8, 132.
https://doi.org/10.3389/fnana.2014.00132

Figure 4 (article p. 5) plots the individual neocortical neuron number
(diamonds) and glial cell number (circles) of the 10 long-finned pilot
whales against total brain weight, coloured and labelled by group
(AF adult females pink, AM adult males green, JF juvenile females dark
red, JM juvenile males blue).  Individual cell numbers are not tabulated
in the paper; this figure is their only printed source.

The publisher PDF holds Figure 4 as one 945 x 698 colour JPEG raster
with no vector drawing commands, so there is no vector route.  Python is
used because the build machine's R has no PDF/image packages; the item
reader is R.  The PDF is reached only through evom1_source_file() and the
embedded image is extracted losslessly with poppler `pdfimages -png`,
matched by exact size.

Method: axes are calibrated by piecewise-linear interpolation through
the printed tick positions (calibrations file beside this script).
Markers are the saturated-colour components of the raster (10 circles,
10 diamonds); each centre is the saturation-weighted centroid of its
component.  A marker is matched to a Table 1 individual by its plotted
brain weight (x) and group colour/label.

Printed irregularity kept as printed: the two lightest juvenile points
carry group labels/colours swapped against Table 1 -- the 3,142 g point
(Table 1 individual 2, juvenile female) is drawn blue and labelled JM,
and the 3,272 g point (individual 3, juvenile male) is drawn dark red
and labelled JF.  Sex means from Table 2 agree with the Table 1 sexes,
so identity and sex here follow Table 1; plot_group records the drawing.
The digitized neuron points also imply a higher mean and maximum than
Table 2 and the Results text print (see the item README and errata).

Outputs (written beside this script; differing frozen outputs are refused):
  Mortensen_etal_2014_Figure4_snapshot.csv
  Mortensen_etal_2014_Figure4_calibrations.csv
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

SOURCE_PDF = evom1_source_file("Mortensen_etal_2014",
                               "Mortensen_etal_2014_article.pdf")
ITEM = "Mortensen_etal_2014_Figure4"
SNAPSHOT_CSV = os.path.join(HERE, ITEM + "_snapshot.csv")
CALIBRATIONS_CSV = os.path.join(HERE, ITEM + "_calibrations.csv")

FIELDS = ["record_id", "row_type", "figure", "panel", "structure", "measure",
          "series_as_printed", "species_as_published", "plot_symbol",
          "plot_group", "detection", "source_x_px", "source_y_px",
          "x_value", "x_unit", "y_value", "y_unit",
          "matched_individual", "matched_sex", "matched_maturity", "note"]

# Table 1 order: (individual, sex, sexual maturity, total brain weight g).
SUBJECTS = [(1, "male", "Juvenile", 3062), (2, "female", "Juvenile", 3142),
            (3, "male", "Juvenile", 3272), (4, "male", "Juvenile", 3487),
            (5, "male", "Juvenile", 3705), (6, "male", "Juvenile", 3858),
            (7, "female", "Adult", 3473), (8, "female", "Adult", 3665),
            (9, "male", "Adult", 3800), (10, "male", "Adult", 4618)]

# Printed tick positions in the 945 x 698 raster (tick marks and gridlines).
X_TICKS = ([3000, 3500, 4000, 4500], [142.5, 383.5, 625.0, 866.5])
Y_TICKS = ([180, 140, 100, 60, 20], [54.0, 188.0, 321.5, 455.5, 589.5])

# Marker colours as drawn (mean RGB of each saturated component).
GROUP_COLOURS = {"JM": (40, 92, 131), "JF": (207, 63, 75),
                 "AF": (232, 78, 150), "AM": (70, 145, 38)}
# Neuron diamonds are drawn in darker shades of the group colours.
DIAMOND_COLOURS = {"JM": (37, 59, 101), "JF": (209, 68, 80),
                   "AF": (234, 83, 153), "AM": (73, 147, 42)}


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
                if im.size == (945, 698):
                    return np.asarray(im.convert("RGB")).astype(int)
    raise SystemExit("Figure 4 raster (945 x 698) not found in the PDF")


def markers(im):
    sat = im.max(axis=2) - im.min(axis=2)
    lab, _ = ndimage.label(sat > 60)
    found = []
    for i, sl in enumerate(ndimage.find_objects(lab), 1):
        ys, xs = sl
        sel = lab[sl] == i
        area = int(sel.sum())
        if area < 140:
            continue
        w = sat[sl][sel].astype(float)
        yy, xx = np.mgrid[ys.start:ys.stop, xs.start:xs.stop]
        cx = float((xx[sel] * w).sum() / w.sum())
        cy = float((yy[sel] * w).sum() / w.sum())
        rgb = im[sl][sel].mean(axis=0)
        # Circles (glia) fill their bounding box; diamonds (neurons) fill
        # about half of theirs.
        fill = area / float((xs.stop - xs.start) * (ys.stop - ys.start))
        kind = "circle" if fill > 0.65 else "diamond"
        table = GROUP_COLOURS if kind == "circle" else DIAMOND_COLOURS
        group = min(table, key=lambda g: float(
            ((rgb - np.array(table[g])) ** 2).sum()))
        found.append({"kind": kind, "group": group, "cx": cx, "cy": cy,
                      "area": area})
    return found


def main():
    im = extract_figure()
    found = markers(im)
    circles = [m for m in found if m["kind"] == "circle"]
    diamonds = [m for m in found if m["kind"] == "diamond"]
    if len(circles) != 10 or len(diamonds) != 10:
        raise SystemExit("expected 10 circles and 10 diamonds, found "
                         f"{len(circles)} and {len(diamonds)}")

    rows = []
    rows.append({"record_id": "r0001", "row_type": "caption",
                 "figure": "Figure 4",
                 "note": "Figure 4 (article p. 5): neocortical cell number "
                         "in individual long-finned pilot whales against "
                         "brain weight (g). Diamonds indicate neurons, "
                         "circles indicate glial cells. AF adult females "
                         "(pink), AM adult males (green), JF juvenile "
                         "females (dark red), JM juvenile males (blue). "
                         "Caption ranges: neurons 29.1-46.3 x 10^9, glial "
                         "cells 99.9-183 x 10^9."})
    rows.append({"record_id": "r0002", "row_type": "units",
                 "figure": "Figure 4",
                 "note": "x: total brain weight in g (Table 1); "
                         "y: neocortical cell number in 10^9 cells."})
    rid = 3
    for kind, series, measure in (
            ("diamond", "Neurons", "Total number of neocortical neurons"),
            ("circle", "Glial cells",
             "Total number of neocortical glial cells")):
        pts = sorted((m for m in found if m["kind"] == kind),
                     key=lambda m: m["cx"])
        # Match to Table 1 individuals by plotted brain weight.
        used = set()
        for m in pts:
            x_val = interp(X_TICKS[0], X_TICKS[1], m["cx"])
            subj = min((s for s in SUBJECTS if s[0] not in used),
                       key=lambda s: abs(s[3] - x_val))
            used.add(subj[0])
            ind, sex, maturity, brain_g = subj
            group_table = ("A" if maturity == "Adult" else "J") + \
                          ("F" if sex == "female" else "M")
            note = (f"Individual {ind} in Table 1 order "
                    f"(matched by plotted brain weight).")
            if m["group"] != group_table:
                note = (f"Drawn {m['group']} but Table 1 individual {ind} "
                        f"is {group_table}; group labels/colours of "
                        "individuals 2 and 3 are swapped in the figure. "
                        + note)
            rows.append({
                "record_id": f"r{rid:04d}", "row_type": "data",
                "figure": "Figure 4", "panel": "",
                "structure": "Neocortex", "measure": measure,
                "series_as_printed": series,
                "species_as_published": "Globicephala melas",
                "plot_symbol": kind, "plot_group": m["group"],
                "detection": "saturated-colour component centroid",
                "source_x_px": round(m["cx"], 2),
                "source_y_px": round(m["cy"], 2),
                "x_value": round(x_val, 1), "x_unit": "g",
                "y_value": round(interp(Y_TICKS[0], Y_TICKS[1], m["cy"]), 4),
                "y_unit": "10^9 cells",
                "matched_individual": ind, "matched_sex": sex,
                "matched_maturity": maturity, "note": note})
            rid += 1

    def render(fieldnames, data):
        buf = io.StringIO()
        w = csv.DictWriter(buf, fieldnames=fieldnames, lineterminator="\n")
        w.writeheader()
        for r in data:
            w.writerow({k: r.get(k, "") for k in fieldnames})
        return buf.getvalue()

    calib = [{"figure": "Figure 4", "panel": "", "axis": "x",
              "method": "piecewise linear through printed tick positions",
              "tick_values": ";".join(str(v) for v in X_TICKS[0]),
              "tick_positions_px": ";".join(str(v) for v in X_TICKS[1])},
             {"figure": "Figure 4", "panel": "", "axis": "y",
              "method": "piecewise linear through printed tick positions",
              "tick_values": ";".join(str(v) for v in Y_TICKS[0]),
              "tick_positions_px": ";".join(str(v) for v in Y_TICKS[1])}]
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
