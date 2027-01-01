#!/usr/bin/env python3
"""Kjær_etal_2017_Figure3_snapshot.py -- Figure 3 -> frozen snapshot.

Kjær, M., Fabricius, K., Sigaard, R. K., & Pakkenberg, B. (2017).
Neocortical development in brain of young children--a stereological study.
Cerebral Cortex, 27(12), 5477-5484. https://doi.org/10.1093/cercor/bhw314

Figure 3 (journal p. 5482) plots the total bilateral neuron number in the
four cortical subregions (frontal, temporal, parietal, occipital) for 9 of
the 10 children, with the mean and SEM of each lobe.  Open symbols are
females and solid symbols males.  The paper states that child "#10" was not
subdivided for technical reasons, without naming the child.

The publisher PDF holds Figure 3 as one 645 x 448 grayscale raster image
with no vector drawing commands.  Python is used because the build
machine's R has no PDF/image packages; the item reader is R.  The PDF is
reached only through evom1_source_file() and the embedded image is extracted
losslessly with poppler `pdfimages -png`, matched by exact size.

Method: the y axis is calibrated by piecewise-linear interpolation through
its printed tick positions.  Marker centres were detected by template
correlation (disc/ring) and settled on enlarged crops where points overlap
each other or the mean/SEM lines; the centres are frozen in the table below
and this script verifies that each centre sits on marker ink in the
extracted image before writing the snapshot.  The mean line and SEM cap
positions are read from the long horizontal runs in each lobe column.

Subject matching: each lobe carries 4 open and 5 solid symbols, so the
unsubdivided child is male.  The four lobe means sum to the Figure 2(a)
neuron mean of the nine subdivided children only when the excluded child
is the 17-month-old male (the one child not in Sigaard et al. 2016):
lobe-mean sum 20.66 x 10^9 against 20.65 x 10^9 for the other nine.
Within each sex, the assignment of the four lobe values to children that
minimises the squared difference from each child's Figure 2(a) total is
essentially exact (every lobe sum within 0.09 x 10^9 of the plotted total),
so matched ages are recorded; the assignment is checked in
internal_checks/.  This identification is an inference from the printed
figures, recorded as such in the item README.

Outputs (written beside this script; differing frozen outputs are refused):
  Kjær_etal_2017_Figure3_snapshot.csv
  Kjær_etal_2017_Figure3_calibrations.csv
Requires: numpy, PIL; poppler pdfimages.
"""

import csv
import io
import os
import subprocess
import sys
import tempfile

import numpy as np
from PIL import Image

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
ITEM = "Kjær_etal_2017_Figure3"
SNAPSHOT_CSV = os.path.join(HERE, ITEM + "_snapshot.csv")
CALIBRATIONS_CSV = os.path.join(HERE, ITEM + "_calibrations.csv")

FIELDS = ["record_id", "row_type", "figure", "panel", "structure", "measure",
          "series_as_printed", "species_as_published", "plot_symbol",
          "detection", "source_x_px", "source_y_px", "x_value", "x_unit",
          "y_value", "y_unit", "matched_subject_age_months", "matched_sex",
          "note"]

Y_VALUES = [10, 8, 6, 4, 2, 0]
Y_POSITIONS = [46.5, 112.5, 179.0, 246.0, 312.5, 379.0]
LOBE_X = {"Frontal": 174.0, "Temporal": 307.5, "Parietal": 440.5,
          "Occipital": 574.0}

# (lobe, sex, age months, centre x px, centre y px, detection)
POINTS = [
    ("Frontal", "female", 0.0, 154, 111, "template correlation"),
    ("Frontal", "female", 33.0, 164, 96, "template correlation"),
    ("Frontal", "female", 19.0, 193, 111, "template correlation"),
    ("Frontal", "female", 0.46, 193, 144, "template correlation"),
    ("Frontal", "male", 9.0, 155, 140, "template correlation"),
    ("Frontal", "male", 8.0, 174, 64, "template correlation"),
    ("Frontal", "male", 23.0, 174, 121, "visual adjudication"),
    ("Frontal", "male", 15.0, 174, 157, "template correlation"),
    ("Frontal", "male", 4.0, 184, 82, "template correlation"),
    ("Temporal", "female", 33.0, 288, 219, "template correlation"),
    ("Temporal", "female", 0.46, 288, 239, "visual adjudication"),
    ("Temporal", "female", 0.0, 297, 261, "template correlation"),
    ("Temporal", "female", 19.0, 307, 293, "template correlation"),
    ("Temporal", "male", 9.0, 307, 220, "template correlation"),
    ("Temporal", "male", 4.0, 307, 245, "visual adjudication"),
    ("Temporal", "male", 23.0, 317, 267, "template correlation"),
    ("Temporal", "male", 15.0, 327, 218, "template correlation"),
    ("Temporal", "male", 8.0, 327, 245, "visual adjudication"),
    ("Parietal", "female", 33.0, 412, 253, "template correlation"),
    ("Parietal", "female", 0.0, 440, 204, "visual adjudication"),
    ("Parietal", "female", 19.0, 441, 227, "visual adjudication"),
    ("Parietal", "female", 0.46, 450, 255, "template correlation"),
    ("Parietal", "male", 15.0, 421, 186, "template correlation"),
    ("Parietal", "male", 9.0, 431, 262, "template correlation"),
    ("Parietal", "male", 8.0, 441, 172, "template correlation"),
    ("Parietal", "male", 23.0, 460, 204, "template correlation"),
    ("Parietal", "male", 4.0, 470, 253, "template correlation"),
    ("Occipital", "female", 19.0, 545, 285, "visual adjudication"),
    ("Occipital", "female", 0.46, 555, 283, "visual adjudication"),
    ("Occipital", "female", 0.0, 574, 217, "template correlation"),
    ("Occipital", "female", 33.0, 574, 283, "visual adjudication"),
    ("Occipital", "male", 8.0, 564, 298, "template correlation"),
    ("Occipital", "male", 23.0, 574, 100, "template correlation"),
    ("Occipital", "male", 15.0, 574, 177, "template correlation"),
    ("Occipital", "male", 4.0, 583, 286, "visual adjudication"),
    ("Occipital", "male", 9.0, 603, 283, "template correlation"),
]

# (lobe, series, y px of the drawn line/cap)
SUMMARIES = [
    ("Frontal", "Mean", 114.0),
    ("Temporal", "Mean", 245.0), ("Temporal", "Mean + SEM", 237.0),
    ("Temporal", "Mean - SEM", 254.0),
    ("Parietal", "Mean", 223.0), ("Parietal", "Mean + SEM", 212.0),
    ("Parietal", "Mean - SEM", 235.0),
    ("Occipital", "Mean", 245.0), ("Occipital", "Mean + SEM", 222.5),
    ("Occipital", "Mean - SEM", 268.0),
]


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
            if im.size == (645, 448):
                return np.array(im.convert("L"))
    raise SystemExit("Figure 3 image (645 x 448) not found in the PDF")


def fmt(v):
    return f"{v:.10g}" if isinstance(v, float) else str(v)


def build_rows():
    img = extract_image(SOURCE_PDF)
    rows = []
    n = 0

    def add(**kw):
        nonlocal n
        n += 1
        r = dict.fromkeys(FIELDS, "")
        r["record_id"] = f"r{n:04d}"
        r.update(kw)
        rows.append(r)

    add(row_type="caption", figure="Figure 3",
        note="Figure 3 (journal p. 5482): total bilateral number of neurons "
             "in 9 children divided into cortical subregions (frontal, "
             "temporal, parietal and occipital lobe), mean +/- SEM. Open "
             "symbols are females, solid symbols males. The unsubdivided "
             "child is identified in this build as the 17-month-old male "
             "(inference from the lobe sums; see item README).")
    add(row_type="units", figure="Figure 3",
        note="x: cortical subregion (category); y: total bilateral number "
             "of neurons in 10^9 cells.")

    for lobe, sex, age, cx, cy, detection in POINTS:
        # Verify marker ink at the frozen centre (ring interior may be
        # white, so test the 17 x 17 marker window for substantial ink).
        window = img[max(cy - 8, 0):cy + 9, max(cx - 8, 0):cx + 9]
        if int((window < 140).sum()) < 40:
            raise SystemExit(f"No marker ink at frozen centre ({cx}, {cy}) "
                             f"for {lobe} {sex} {age} months")
        add(row_type="data", figure="Figure 3", panel="",
            structure=lobe + " lobe",
            measure="Total bilateral number of neurons",
            series_as_printed="Females" if sex == "female" else "Males",
            species_as_published="Homo sapiens",
            plot_symbol="open circle" if sex == "female" else "solid circle",
            detection=detection, source_x_px=fmt(float(cx)),
            source_y_px=fmt(float(cy)), x_value="", x_unit="subregion",
            y_value=fmt(interp(Y_VALUES, Y_POSITIONS, float(cy))),
            y_unit="10^9 cells", matched_subject_age_months=fmt(age),
            matched_sex=sex,
            note="Subject matched by sex and by the four-lobe sum against "
                 "the child's Figure 2(a) total (see item README).")

    for lobe, series, cy in SUMMARIES:
        add(row_type="summary", figure="Figure 3", panel="",
            structure=lobe + " lobe",
            measure="Total bilateral number of neurons",
            series_as_printed=series, species_as_published="Homo sapiens",
            plot_symbol="mean line" if series == "Mean" else "SEM cap",
            detection="axis line run", source_x_px=fmt(LOBE_X[lobe]),
            source_y_px=fmt(cy), x_value="", x_unit="subregion",
            y_value=fmt(interp(Y_VALUES, Y_POSITIONS, cy)),
            y_unit="10^9 cells", matched_subject_age_months="",
            matched_sex="",
            note="Drawn mean line / SEM cap of the 9 plotted children, read "
                 "from the horizontal line run in the lobe column."
                 + (" Frontal SEM caps are not separately legible in the "
                    "raster and are not recorded." if lobe == "Frontal"
                    else ""))

    cals = [dict(figure="Figure 3", panel="", axis="y",
                 method="piecewise linear through printed tick positions",
                 tick_values=";".join(fmt(v) for v in Y_VALUES),
                 tick_positions_px=";".join(fmt(v) for v in Y_POSITIONS)),
            dict(figure="Figure 3", panel="", axis="x",
                 method="category centres from the printed tick stubs",
                 tick_values="Frontal;Temporal;Parietal;Occipital",
                 tick_positions_px="174;307.5;440.5;574")]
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
    print("data rows:", sum(r["row_type"] == "data" for r in rows),
          "summary rows:", sum(r["row_type"] == "summary" for r in rows))


if __name__ == "__main__":
    main()
