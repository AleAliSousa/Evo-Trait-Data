#!/usr/bin/env python3
"""Kjær_etal_2017_Figure2_snapshot.py -- Figure 2 -> frozen snapshot.

Kjær, M., Fabricius, K., Sigaard, R. K., & Pakkenberg, B. (2017).
Neocortical development in brain of young children--a stereological study.
Cerebral Cortex, 27(12), 5477-5484. https://doi.org/10.1093/cercor/bhw314

Figure 2 (journal p. 5481) plots the individual bilateral neocortical cell
numbers of the 10 children: (a) neurons, (b) total glia, (c) oligodendrocytes,
(d) astrocytes and (e) microglia against age in months, and (f) the percentage
distribution of the four cell types as stacked bars.  Individual cell numbers
are not tabulated in the paper; this figure is their only printed source.

The publisher PDF holds Figure 2 as one 1346 x 1695 grayscale raster image
with no vector drawing commands, so there is no vector route.  Python is used
because the build machine's R has no PDF/image packages; the item reader is R.
The PDF is reached only through evom1_source_file() and the embedded image is
extracted losslessly with poppler `pdfimages -png`, matched by exact size.

Method: each scatter panel is calibrated by piecewise-linear interpolation
through its printed tick positions (calibrations file beside this script).
For every child the marker centre is found by template correlation (disc for
a solid symbol, ring for an open symbol) in a window around the x position of
the child's Table 1 age.  The newborn and 14-day markers overlap in panels
(b) and (d); those four centres, and the panel (f) segment boundaries, are
visual adjudications recorded in the adjudications file and applied last.

Printed fault kept as printed: the caption states open symbols are females
and solid symbols males, and that holds for the six youngest children, but
the symbols of the four oldest (17-month male, 19-month female, 23-month
male, 33-month female) are drawn reversed in every scatter panel.  Subject
identity and sex here follow Tables 1-2 and the Table 3 sex means, which the
digitized values reproduce; plot_symbol records the symbol as drawn.

Outputs (written beside this script; differing frozen outputs are refused):
  Kjær_etal_2017_Figure2_snapshot.csv
  Kjær_etal_2017_Figure2_calibrations.csv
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

SOURCE_PDF = evom1_source_file("Kjær_etal_2017", "Kjær_etal_2017_article.pdf")
ITEM = "Kjær_etal_2017_Figure2"
SNAPSHOT_CSV = os.path.join(HERE, ITEM + "_snapshot.csv")
CALIBRATIONS_CSV = os.path.join(HERE, ITEM + "_calibrations.csv")
ADJUDICATIONS_CSV = os.path.join(HERE, ITEM + "_adjudications.csv")

FIELDS = ["record_id", "row_type", "figure", "panel", "structure", "measure",
          "series_as_printed", "species_as_published", "plot_symbol",
          "detection", "source_x_px", "source_y_px", "x_value", "x_unit",
          "y_value", "y_unit", "matched_subject_age_months", "matched_sex",
          "note"]

# Table 1 order: (age label as printed, age in months, sex in Tables 1-2).
# The 14-day age is 14/30.44 = 0.46 months for matching; the figure plots
# both youngest children at approximately 0.
SUBJECTS = [("Newborn", 0.0, "female"), ("14 days", 0.46, "female"),
            ("4 months", 4.0, "male"), ("8 months", 8.0, "male"),
            ("9 months", 9.0, "male"), ("15 months", 15.0, "male"),
            ("17 months", 17.0, "male"), ("19 months", 19.0, "female"),
            ("23 months", 23.0, "male"), ("33 months", 33.0, "female")]

# panel: (measure, series, x tick values, x tick px, y tick values, y tick px,
#         y search window)
PANELS = {
    "a": ("Total bilateral number of neurons", "Neurons",
          [0, 10, 20, 30, 40], [140.0, 264.0, 388.5, 513.0, 637.5],
          [30, 20, 10, 0], [59.0, 169.0, 279.0, 389.0], (45, 405)),
    "b": ("Total bilateral number of glia", "Total Glial",
          [0, 10, 20, 30, 40], [837.0, 961.0, 1086.0, 1210.0, 1335.0],
          [40, 30, 20, 10, 0], [59.0, 141.5, 224.0, 306.5, 389.0], (45, 405)),
    "c": ("Total bilateral number of oligodendrocytes", "Oligodendrocytes",
          [0, 10, 20, 30, 40], [140.0, 264.0, 388.5, 513.0, 637.5],
          [25, 20, 15, 10, 5, 0],
          [631.5, 697.5, 763.5, 829.5, 895.5, 961.0], (620, 975)),
    "d": ("Total bilateral number of astrocytes", "Astrocytes",
          [0, 10, 20, 30, 40], [837.0, 961.0, 1085.5, 1209.5, 1334.5],
          [15, 10, 5, 0], [631.5, 741.5, 851.5, 961.0], (620, 975)),
    "e": ("Total bilateral number of microglia", "Microglia",
          [0, 10, 20, 30, 40], [140.0, 264.0, 388.5, 513.0, 637.5],
          [0.6, 0.4, 0.2, 0.0], [1187.0, 1296.5, 1406.5, 1516.5],
          (1175, 1505)),
}

BAR_CENTERS = [820.5, 874.5, 929.0, 983.0, 1037.0, 1091.0, 1145.5, 1199.5,
               1253.0, 1307.0]
BAR_TOP, BAR_BOTTOM = 1219.0, 1547.0   # 100% and 0% lines, panel (f)
BAR_SERIES = ["Total Neurons", "Microglia", "Astrocytes", "Oligodendrocytes"]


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
            if im.size == (1346, 1695):
                return np.array(im.convert("L"))
    raise SystemExit("Figure 2 image (1346 x 1695) not found in the PDF")


def kernel(shape):
    k = np.zeros((19, 19))
    for iy, dy in enumerate(range(-9, 10)):
        for ix, dx in enumerate(range(-9, 10)):
            r = (dx * dx + dy * dy) ** 0.5
            inside = r <= 6 if shape == "disc" else 4.8 <= r <= 7.3
            if inside:
                k[iy, ix] = 1.0
            elif 8 <= max(abs(dx), abs(dy)) <= 9:
                k[iy, ix] = -0.35
    k[k > 0] /= (k > 0).sum()
    k[k < 0] /= abs(k[k < 0].sum())
    return k


def load_adjudications():
    rows = []
    with open(ADJUDICATIONS_CSV, encoding="utf-8", newline="") as fh:
        rows = list(csv.DictReader(fh))
    centers = {}
    boundaries = {}
    for r in rows:
        if r["action"] == "set_center":
            centers[(r["panel"], float(r["subject_age_months"]))] = (
                float(r["x_px"]), float(r["y_px"]), r["reason"])
        elif r["action"] == "set_boundaries":
            boundaries[float(r["subject_age_months"])] = (
                [float(v) for v in r["x_px"].split(";")], r["reason"])
    return centers, boundaries


def fmt(v):
    return f"{v:.10g}" if isinstance(v, float) else str(v)


def build_rows():
    img = extract_image(SOURCE_PDF)
    dark = (255.0 - img.astype(float)) / 255.0
    scores = {shape: correlate2d(dark, kernel(shape), mode="same",
                                 boundary="fill")
              for shape in ("disc", "ring")}
    adj_centers, adj_bounds = load_adjudications()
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
        note="Figure 2 (journal p. 5481): total bilateral neuron and glial "
             "cell numbers in the neocortex of all 10 children: (a) neurons, "
             "(b) all glia, (c) oligodendrocytes, (d) astrocytes, "
             "(e) microglia, (f) percent distribution. Caption states open "
             "symbols are females and solid symbols males; the four oldest "
             "children's symbols are drawn reversed (see item README). "
             "Regression lines and bands are not digitized as data; the "
             "printed panel equations are recorded in the item README and "
             "checked in internal_checks/.")
    for panel in "abcde":
        add(row_type="units", figure="Figure 2", panel=panel,
            note="x: age in months (panel c axis title reads 'Age months'); "
                 "y: total bilateral cell number in 10^9 cells.")
    add(row_type="units", figure="Figure 2", panel="f",
        note="x: age in months as labelled (0, 0, 4, 8, 9, 15, 17, 19, 23, "
             "33); y: percent distribution of neocortical cells. Stack "
             "order bottom to top: Total Neurons, Microglia, Astrocytes, "
             "Oligodendrocytes.")

    for panel, (measure, series, xv, xp, yv, yp, (y0, y1)) in PANELS.items():
        for age_label, age, sex in SUBJECTS:
            # Symbol as drawn: caption rule for the six youngest, reversed
            # for the four oldest (verified on the raster in every panel).
            caption_open = sex == "female"
            drawn_open = caption_open if age < 17 else not caption_open
            shape = "ring" if drawn_open else "disc"
            symbol = "open circle" if drawn_open else "solid circle"
            # x position of the child's age from the tick calibration:
            pairs = sorted(zip(xv, xp))
            expected_x = float(np.interp(age, [p[0] for p in pairs],
                                         [p[1] for p in pairs]))
            key = (panel, age)
            if key in adj_centers:
                cx, cy, reason = adj_centers[key]
                detection = "visual adjudication"
                note = reason
            else:
                s = scores[shape]
                x_lo, x_hi = int(round(expected_x)) - 4, int(round(expected_x)) + 5
                sub = s[y0:y1 + 1, x_lo:x_hi]
                yy, xx = np.unravel_index(np.argmax(sub), sub.shape)
                cx, cy = float(x_lo + xx), float(y0 + yy)
                detection = "template correlation"
                note = ""
            if age >= 17:
                note = (note + " " if note else "") + \
                    "Symbol drawn reversed relative to the caption rule; " \
                    "sex and identity follow Tables 1-2."
            add(row_type="data", figure="Figure 2", panel=panel,
                structure="Neocortex", measure=measure,
                series_as_printed=series, species_as_published="Homo sapiens",
                plot_symbol=symbol, detection=detection,
                source_x_px=fmt(cx), source_y_px=fmt(cy),
                x_value=fmt(interp(xv, xp, cx)), x_unit="months",
                y_value=fmt(interp(yv, yp, cy)), y_unit="10^9 cells",
                matched_subject_age_months=fmt(age), matched_sex=sex,
                note=(note + " " if note else "") +
                     f"Subject: {sex}, {age_label} in Table 1 order "
                     f"(matched by plotted age).")

    # Panel (f): stacked-bar segment boundaries (adjudicated; the microglia
    # segment is 1-4 px tall, at the resolution limit).
    for i, (age_label, age, sex) in enumerate(SUBJECTS):
        bounds, reason = adj_bounds[age]
        edges = [BAR_BOTTOM] + bounds[::-1] + [BAR_TOP]
        # edges bottom->top: 0%, neuron/micro, micro/astro, astro/oligo, 100%
        for j, series in enumerate(BAR_SERIES):
            lo, hi = edges[j], edges[j + 1]
            pct = (lo - hi) / (BAR_BOTTOM - BAR_TOP) * 100.0
            add(row_type="data", figure="Figure 2", panel="f",
                structure="Neocortex",
                measure="Percent distribution of neocortical cells",
                series_as_printed=series, species_as_published="Homo sapiens",
                plot_symbol="stacked bar segment",
                detection="visual adjudication",
                source_x_px=fmt(BAR_CENTERS[i]),
                source_y_px=fmt((lo + hi) / 2.0),
                x_value=fmt(age), x_unit="months (bar label)",
                y_value=fmt(pct), y_unit="percent",
                matched_subject_age_months=fmt(age), matched_sex=sex,
                note=f"Segment boundaries at y = {hi:g} to {lo:g} px in the "
                     f"1346 x 1695 image. {reason} Subject: {sex}, "
                     f"{age_label} in Table 1 order.")

    cals = []
    for panel, (measure, series, xv, xp, yv, yp, _) in PANELS.items():
        cals.append(dict(figure="Figure 2", panel=panel, axis="x",
                         method="piecewise linear through printed tick positions",
                         tick_values=";".join(fmt(v) for v in xv),
                         tick_positions_px=";".join(fmt(v) for v in xp)))
        cals.append(dict(figure="Figure 2", panel=panel, axis="y",
                         method="piecewise linear through printed tick positions",
                         tick_values=";".join(fmt(v) for v in yv),
                         tick_positions_px=";".join(fmt(v) for v in yp)))
    cals.append(dict(figure="Figure 2", panel="f", axis="y",
                     method="linear through the 0% and 100% bar lines",
                     tick_values="100;0",
                     tick_positions_px=f"{BAR_TOP:g};{BAR_BOTTOM:g}"))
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
    data = [r for r in rows if r["row_type"] == "data"]
    print("data rows:", len(data))


if __name__ == "__main__":
    main()
