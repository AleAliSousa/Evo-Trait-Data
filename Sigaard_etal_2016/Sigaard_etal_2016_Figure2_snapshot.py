#!/usr/bin/env python3
"""Sigaard_etal_2016_Figure2_snapshot.py -- Figure 2 -> frozen snapshot.

Sigaard, R. K., Kjær, M., & Pakkenberg, B. (2016). Development of the cell
population in the brain white matter of young children. Cerebral Cortex,
26(1), 89-95. https://doi.org/10.1093/cercor/bhu178

Figure 2 (journal p. 92) plots the individual total bilateral cell numbers
in the subcortical white matter of the 9 infants: (a) neurons (squares),
(b) microglia (diamonds; the gray symbol is the 23-month-old male who died
from meningitis), (c) oligodendrocytes (circles) and (d) astrocytes
(triangles), against age in months.  Open symbols are females and solid
symbols males.  Individual cell numbers are not tabulated in the paper;
this figure is their only printed source.

The publisher PDF holds Figure 2 as one 878 x 750 grayscale raster image
with no vector drawing commands.  Python is used because the build
machine's R has no PDF/image packages; the item reader is R.  The PDF is
reached only through evom1_source_file() and the embedded image is extracted
losslessly with poppler `pdfimages -png`, matched by exact size.

Method: each panel is calibrated by piecewise-linear interpolation through
its printed tick positions (calibrations file beside this script).  For
every infant the marker centre is found by template correlation with the
panel's symbol shape in a window around the x position of the infant's
Table 1 age.  The newborn and 14-day markers overlap in every panel; those
eight centres are visual adjudications recorded in the adjudications file
and applied last.

Outputs (written beside this script; differing frozen outputs are refused):
  Sigaard_etal_2016_Figure2_snapshot.csv
  Sigaard_etal_2016_Figure2_calibrations.csv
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
from scipy.signal import correlate2d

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

SOURCE_PDF = evom1_source_file("Sigaard_etal_2016",
                               "Sigaard_etal_2016_article.pdf")
ITEM = "Sigaard_etal_2016_Figure2"
SNAPSHOT_CSV = os.path.join(HERE, ITEM + "_snapshot.csv")
CALIBRATIONS_CSV = os.path.join(HERE, ITEM + "_calibrations.csv")
ADJUDICATIONS_CSV = os.path.join(HERE, ITEM + "_adjudications.csv")

FIELDS = ["record_id", "row_type", "figure", "panel", "structure", "measure",
          "series_as_printed", "species_as_published", "plot_symbol",
          "detection", "source_x_px", "source_y_px", "x_value", "x_unit",
          "y_value", "y_unit", "matched_subject_age_months", "matched_sex",
          "note"]

SUBJECTS = [("Newborn (6 min)", 0.0, "female"), ("14 days", 0.46, "female"),
            ("4 months", 4.0, "male"), ("8 months", 8.0, "male"),
            ("9 months", 9.0, "male"), ("15 months", 15.0, "male"),
            ("19 months", 19.0, "female"), ("23 months", 23.0, "male"),
            ("33 months", 33.0, "female")]

X_LEFT_V, X_LEFT_P = [0, 10, 20, 30, 40], [93.0, 172.0, 250.5, 329.0, 408.0]
X_RIGHT_V, X_RIGHT_P = [0, 10, 20, 30, 40], [553.5, 632.0, 711.0, 789.5, 868.5]
Y_TOP_V, Y_TOP_P = [1.0, 0.8, 0.6, 0.4, 0.2, 0.0], \
    [103.0, 143.5, 184.0, 224.5, 265.0, 305.5]

# panel: (measure, series, female shape, male shape, symbol word,
#         x values, x px, y values, y px, y search window)
PANELS = {
    "a": ("Total bilateral number of neurons", "Neurons",
          "opensquare", "square", "square",
          X_LEFT_V, X_LEFT_P, Y_TOP_V, Y_TOP_P, (90, 320)),
    "b": ("Total bilateral number of microglia", "Microglia",
          "opendiamond", "diamond", "diamond",
          X_RIGHT_V, X_RIGHT_P, Y_TOP_V, Y_TOP_P, (90, 320)),
    "c": ("Total bilateral number of oligodendrocytes", "Oligodendrocytes",
          "opencircle", "circle", "circle",
          X_LEFT_V, X_LEFT_P, [40, 30, 20, 10, 0],
          [482.5, 533.0, 583.5, 634.0, 684.5], (470, 700)),
    "d": ("Total bilateral number of astrocytes", "Astrocytes",
          "opentriangle", "triangle", "triangle",
          X_RIGHT_V, X_RIGHT_P, [10, 8, 6, 4, 2, 0],
          [482.0, 522.5, 563.0, 603.5, 644.0, 684.0], (470, 700)),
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


def extract_image(pdf_path):
    with tempfile.TemporaryDirectory() as td:
        prefix = os.path.join(td, "img")
        subprocess.run(["pdfimages", "-png", pdf_path, prefix], check=True,
                       capture_output=True)
        for name in sorted(os.listdir(td)):
            im = Image.open(os.path.join(td, name))
            if im.size == (878, 750):
                return np.array(im.convert("L"))
    raise SystemExit("Figure 2 image (878 x 750) not found in the PDF")


def kernel(shape):
    k = np.zeros((19, 19))
    for iy, dy in enumerate(range(-9, 10)):
        for ix, dx in enumerate(range(-9, 10)):
            r = (dx * dx + dy * dy) ** 0.5
            if shape == "square":
                inside = max(abs(dx), abs(dy)) <= 4
            elif shape == "opensquare":
                inside = 3.5 <= max(abs(dx), abs(dy)) <= 5
            elif shape == "diamond":
                inside = abs(dx) + abs(dy) <= 5
            elif shape == "opendiamond":
                inside = 3.8 <= abs(dx) + abs(dy) <= 5.5
            elif shape == "circle":
                inside = r <= 4.5
            elif shape == "opencircle":
                inside = 3.2 <= r <= 5.2
            elif shape == "triangle":
                inside = -5 <= dy <= 5 and abs(dx) <= (dy + 5) * 0.55
            else:  # opentriangle
                inside = (-5 <= dy <= 5 and abs(dx) <= (dy + 5) * 0.55
                          and (dy >= 3.5
                               or abs(abs(dx) - (dy + 5) * 0.55) <= 1.2))
            if inside:
                k[iy, ix] = 1.0
            elif 8 <= max(abs(dx), abs(dy)) <= 9:
                k[iy, ix] = -0.35
    k[k > 0] /= (k > 0).sum()
    k[k < 0] /= abs(k[k < 0].sum())
    return k


def load_adjudications():
    centers = {}
    with open(ADJUDICATIONS_CSV, encoding="utf-8", newline="") as fh:
        for r in csv.DictReader(fh):
            if r["action"] == "set_center":
                centers[(r["panel"], float(r["subject_age_months"]))] = (
                    float(r["x_px"]), float(r["y_px"]), r["reason"])
    return centers


def fmt(v):
    return f"{v:.10g}" if isinstance(v, float) else str(v)


def build_rows():
    img = extract_image(SOURCE_PDF)
    dark = (255.0 - img.astype(float)) / 255.0
    shapes = ["square", "opensquare", "diamond", "opendiamond", "circle",
              "opencircle", "triangle", "opentriangle"]
    scores = {shape: correlate2d(dark, kernel(shape), mode="same",
                                 boundary="fill") for shape in shapes}
    adj = load_adjudications()
    rows = []
    n = 0

    def add(**kw):
        nonlocal n
        n += 1
        r = dict.fromkeys(FIELDS, "")
        r["record_id"] = f"r{n:04d}"
        r.update(kw)
        rows.append(r)

    add(row_type="caption", figure="Figure 2",
        note="Figure 2 (journal p. 92): total bilateral number of cells in "
             "the subcortical white matter by age (n = 9): (a) neurons, "
             "(b) microglia, (c) oligodendrocytes, (d) astrocytes. The "
             "gray symbol in (b) is the male subject who died from "
             "meningitis. Open symbols are females, solid symbols males. "
             "Regression lines and bands are not digitized as data; the "
             "printed panel equations are recorded in the item README and "
             "checked in internal_checks/.")
    for panel in "abcd":
        add(row_type="units", figure="Figure 2", panel=panel,
            note="x: months after birth; y: total bilateral cell number "
                 "in 10^9 cells.")

    for panel, (measure, series, fshape, mshape, word, xv, xp, yv, yp,
                (y0, y1)) in PANELS.items():
        for age_label, age, sex in SUBJECTS:
            shape = fshape if sex == "female" else mshape
            gray = panel == "b" and age == 23.0
            symbol = ("gray " if gray else
                      "open " if sex == "female" else "solid ") + word
            pairs = sorted(zip(xv, xp))
            expected_x = float(np.interp(age, [p[0] for p in pairs],
                                         [p[1] for p in pairs]))
            key = (panel, age)
            if key in adj:
                cx, cy, reason = adj[key]
                detection, note = "visual adjudication", reason
            else:
                s = scores[shape]
                x_lo = int(round(expected_x)) - 4
                sub = s[y0:y1 + 1, x_lo:x_lo + 9]
                yy, xx = np.unravel_index(np.argmax(sub), sub.shape)
                cx, cy = float(x_lo + xx), float(y0 + yy)
                detection, note = "template correlation", ""
            if gray:
                note = (note + " " if note else "") + \
                    "Gray symbol: the 23-month-old male who died from " \
                    "meningitis (caption). The printed microglia summary " \
                    "in the Results text excludes this point without " \
                    "saying so (see item README)."
            add(row_type="data", figure="Figure 2", panel=panel,
                structure="Subcortical white matter", measure=measure,
                series_as_printed=series, species_as_published="Homo sapiens",
                plot_symbol=symbol, detection=detection,
                source_x_px=fmt(cx), source_y_px=fmt(cy),
                x_value=fmt(interp(xv, xp, cx)), x_unit="months",
                y_value=fmt(interp(yv, yp, cy)), y_unit="10^9 cells",
                matched_subject_age_months=fmt(age), matched_sex=sex,
                note=(note + " " if note else "") +
                     f"Subject: {sex}, {age_label} in Table 1 order "
                     f"(matched by plotted age).")

    cals = []
    for panel, (_, _, _, _, _, xv, xp, yv, yp, _) in PANELS.items():
        cals.append(dict(figure="Figure 2", panel=panel, axis="x",
                         method="piecewise linear through printed tick positions",
                         tick_values=";".join(fmt(v) for v in xv),
                         tick_positions_px=";".join(fmt(v) for v in xp)))
        cals.append(dict(figure="Figure 2", panel=panel, axis="y",
                         method="piecewise linear through printed tick positions",
                         tick_values=";".join(fmt(v) for v in yv),
                         tick_positions_px=";".join(fmt(v) for v in yp)))
    return rows, cals


def write_if_changed(path, fieldnames, rows):
    buf = io.StringIO()
    w = csv.DictWriter(buf, fieldnames=fieldnames, lineterminator="\n")
    w.writeheader()
    for r in rows:
        w.writerow(r)
    text = buf.getvalue()
    if os.path.exists(path) and os.path.getsize(path) > 0:
        with open(path, encoding="utf-8") as fh:
            if fh.read() == text:
                print(f"unchanged: {os.path.basename(path)}")
                return
        raise SystemExit(f"REFUSING to overwrite differing frozen output: {path}")
    with open(path, "w", encoding="utf-8", newline="") as fh:
        fh.write(text)
    print(f"wrote: {os.path.basename(path)} ({len(rows)} rows)")


def main():
    rows, cals = build_rows()
    write_if_changed(SNAPSHOT_CSV, FIELDS, rows)
    write_if_changed(CALIBRATIONS_CSV,
                     ["figure", "panel", "axis", "method", "tick_values",
                      "tick_positions_px"], cals)
    print("data rows:", sum(r["row_type"] == "data" for r in rows))


if __name__ == "__main__":
    main()
