#!/usr/bin/env python3
"""Sigaard_etal_2016_Figure3_snapshot.py -- Figure 3 -> frozen snapshot.

Sigaard, R. K., Kjær, M., & Pakkenberg, B. (2016). Development of the cell
population in the brain white matter of young children. Cerebral Cortex,
26(1), 89-95. https://doi.org/10.1093/cercor/bhu178

Figure 3 (journal p. 93) shows the white-matter cell distribution of 4
infants (newborn, 8, 19 and 33 months) as pie charts.  Each pie's legend
prints the exact percentage of every cell type, so the frozen snapshot is
a transcription of those printed legend percentages, not a digitization
of slice angles.  The percentages are the distribution of counted cells
(the Results text's wording for the mean distribution), which need not
equal the shares of the estimated total numbers in Figure 2 exactly.

The publisher PDF holds Figure 3 as one 1051 x 675 colour raster image.
Python is used because the build machine's R has no PDF/image packages;
the item reader is R.  The PDF is reached only through
evom1_source_file(); this script verifies the embedded image size and
writes the transcribed legend values frozen below.

Outputs (written beside this script; differing frozen outputs are refused):
  Sigaard_etal_2016_Figure3_snapshot.csv
  Sigaard_etal_2016_Figure3_calibrations.csv
Requires: PIL; poppler pdfimages.
"""

import csv
import io
import os
import subprocess
import sys
import tempfile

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

SOURCE_PDF = evom1_source_file("Sigaard_etal_2016",
                               "Sigaard_etal_2016_article.pdf")
ITEM = "Sigaard_etal_2016_Figure3"
SNAPSHOT_CSV = os.path.join(HERE, ITEM + "_snapshot.csv")
CALIBRATIONS_CSV = os.path.join(HERE, ITEM + "_calibrations.csv")

FIELDS = ["record_id", "row_type", "figure", "panel", "structure", "measure",
          "series_as_printed", "species_as_published", "plot_symbol",
          "detection", "source_x_px", "source_y_px", "x_value", "x_unit",
          "y_value", "y_unit", "matched_subject_age_months", "matched_sex",
          "note"]

# (panel title as printed, age months, sex, [(legend label, percent), ...])
PIES = [
    ("Newborn", 0.0, "female",
     [("Neurons", 7.99), ("Oligo", 74.0), ("Astro", 15.3),
      ("Micro", 1.91), ("UnID", 0.84)]),
    ("8 months", 8.0, "male",
     [("Neurons", 4.16), ("Oligo", 81.6), ("Astro", 13.2),
      ("Micro", 0.76), ("UnID", 0.25)]),
    ("19 months", 19.0, "female",
     [("Neurons", 2.06), ("Oligo", 81.6), ("Astro", 15.2),
      ("Micro", 0.68), ("UnID", 0.41)]),
    ("33 months", 33.0, "female",
     [("Neurons", 1.43), ("Oligo", 78.5), ("Astro", 18.9),
      ("Micro", 0.75), ("UnID", 0.45)]),
]


def verify_image(pdf_path):
    with tempfile.TemporaryDirectory() as td:
        prefix = os.path.join(td, "img")
        subprocess.run(["pdfimages", "-png", pdf_path, prefix], check=True,
                       capture_output=True)
        for name in sorted(os.listdir(td)):
            if Image.open(os.path.join(td, name)).size == (1051, 675):
                return
    raise SystemExit("Figure 3 image (1051 x 675) not found in the PDF")


def fmt(v):
    return f"{v:.10g}" if isinstance(v, float) else str(v)


def build_rows():
    verify_image(SOURCE_PDF)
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
        note="Figure 3 (journal p. 93): cell distribution in 4 infants "
             "(newborn, 8, 19 and 33 months). Legend abbreviations: Oligo "
             "oligodendrocytes, Astro astrocytes, Micro microglia, UnID "
             "unidentified cells. Percentages are printed in the legends "
             "and transcribed exactly; slice angles were not digitized.")
    add(row_type="units", figure="Figure 3",
        note="x: infant age in months (pie title); y: printed legend "
             "percentage of counted white-matter cells.")
    for title, age, sex, legend in PIES:
        for label, pct in legend:
            add(row_type="data", figure="Figure 3", panel=title,
                structure="Subcortical white matter",
                measure="Cell distribution (percent of counted cells)",
                series_as_printed=label, species_as_published="Homo sapiens",
                plot_symbol="pie slice with printed legend percentage",
                detection="printed legend transcription",
                source_x_px="", source_y_px="", x_value=fmt(age),
                x_unit="months (pie title)", y_value=fmt(pct),
                y_unit="percent", matched_subject_age_months=fmt(age),
                matched_sex=sex,
                note=f"Legend percentage as printed for the {title} pie. "
                     f"Subject: {sex}, {title} in Table 1 order.")
    cals = [dict(figure="Figure 3", panel="", axis="y",
                 method="no axis calibration: percentages printed in the "
                        "pie legends and transcribed",
                 tick_values="", tick_positions_px="")]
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
