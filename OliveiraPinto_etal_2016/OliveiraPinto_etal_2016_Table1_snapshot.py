#!/usr/bin/env python3
"""OliveiraPinto_etal_2016_Table1_snapshot.py -- build the frozen snapshot of
Table 1 from the publisher PDF.

Oliveira-Pinto, A. V., et al. (2016). Do age and sex impact on the absolute
cell numbers of human brain regions? Brain Structure and Function, 221,
3547-3559. https://doi.org/10.1007/s00429-015-1118-4

Table 1 (printed p. 3549) is a rotated (landscape) printed table: 33 cases
with demographic and clinical data, and a printed mean row at the foot. This
script reads the PDF's word layer with PyMuPDF and reconstructs the printed
grid geometrically: printed rows run down the page (word x-centre), printed
columns run across it (word y-centre bands fixed from the header geometry).
No value is typed into this script; every cell comes from the word layer.

Why Python: this machine's R has no PDF or image packages (base R only), so
the PDF extraction cannot be done in R. Python is used for the snapshot
only; the item reader is R, per house rules.

Declared repairs (each asserted to apply; the snapshot otherwise keeps the
text layer exactly as extracted):
  1. The U+FB01 ligature in the header word "fixation" (2 occurrences, both
     in the Time column header) is written "fi", as printed.
  2. Case 23's Braak cell: the text layer carries the symbol-font token
     "\\3"; the page image (600 dpi) shows "<3", which is written instead.
     Verified against the rendered page image, 2026-12-21/22.

The script refuses to overwrite a differing frozen snapshot.

Run (from anywhere; EVOM1_SOURCES must point at the sources repository or
its local stand-in):
  EVOM1_SOURCES=<sources root> python3 OliveiraPinto_etal_2016_Table1_snapshot.py
Writes OliveiraPinto_etal_2016_Table1_snapshot.csv beside this script.
"""
import csv
import sys
from collections import defaultdict
from pathlib import Path

HERE = Path(__file__).resolve().parent
d = HERE
while d != d.parent and not (d / "_PUBLIC_ROOT.md").exists():
    d = d.parent
if not (d / "_PUBLIC_ROOT.md").exists():
    raise SystemExit("repository root (_PUBLIC_ROOT.md) not found above this script")
sys.path.insert(0, str(d / "_helpers"))
from sources_root import evom1_source_file  # noqa: E402

import fitz  # PyMuPDF  # noqa: E402

PAPER = "OliveiraPinto_etal_2016"
PDF_NAME = "Oliveira-Pinto-2016-Do_age_and_sex_impact_on_t.pdf"
OUT = HERE / "OliveiraPinto_etal_2016_Table1_snapshot.csv"

CAPTION = ("Table 1 Demographic and clinical data. Morphological markers for "
           "Alzheimer's and argyrophilic grain disease were found in some "
           "cases, but they were maintained in the sample since changes in "
           "cell numbers are reportedly related to dementia, rather than to "
           "plaques and tangles (Andrade-Moraes et al. 2013)")

# Column bands by word y-centre, fixed from the header geometry of the
# rotated table (printed p. 3549). The band names are the printed headers.
BANDS = [
    ("Case", 695, 1e9),
    ("Sex", 665, 695),
    ("Age (years)", 630, 665),
    ("Brain weight (g)", 565, 630),
    ("Cbl weight (g)", 515, 565),
    ("MTL weight (g)", 460, 515),
    ("CDR", 425, 460),
    ("IQCODE", 390, 425),
    ("Braak", 355, 390),
    ("CERAD", 320, 355),
    ("AP diagnostic", 270, 320),
    ("Time from death to fixation (pH at fixation)", 175, 270),
    ("Cause of death", -1e9, 175),
]
COLS = [b[0] for b in BANDS]


def band_of(yc):
    for name, lo, hi in BANDS:
        if lo < yc <= hi:
            return name
    return None


def join_words(words):
    """Reading order inside one cell of the rotated table is decreasing
    y-centre; a word ending in '-' joins the next without a space."""
    out = ""
    for yc, t in sorted(words, key=lambda w: -w[0]):
        if out.endswith("-"):
            out += t
        elif out:
            out += " " + t
        else:
            out = t
    return out


def main():
    pdf = evom1_source_file(PAPER, PDF_NAME)
    doc = fitz.open(pdf)
    page = doc[2]  # printed p. 3549
    words = []
    for w in page.get_text("words"):
        x0, y0, x1, y1, text = w[0], w[1], w[2], w[3], w[4]
        xc, yc = (x0 + x1) / 2, (y0 + y1) / 2
        if 78 < x0 < 530 and 60 < yc < 730:  # the table area only
            words.append((xc, yc, text))
    bins = defaultdict(list)
    for xc, yc, t in words:
        bins[round(xc / 4) * 4].append((yc, t))

    rows = []  # (kind, row dict or footnote text)
    pending_paren = None
    pending_mark = ""
    for xc in sorted(bins):
        cells = defaultdict(list)
        for yc, t in bins[xc]:
            b = band_of(yc)
            if b:
                cells[b].append((yc, t))
        row = {c: join_words(cells.get(c, [])) for c in COLS}
        nonempty = {c: v for c, v in row.items() if v}
        if row["Case"] == "Case":
            rows.append(("header", row))
            continue
        if rows and rows[-1][0] == "header" and not row["Case"] and not row["Sex"]:
            hdr = rows[-1][1]  # second header line: units / wrapped words
            for c in COLS:
                if row[c]:
                    hdr[c] = (hdr[c] + " " + row[c]).strip()
            continue
        if row["Sex"] == "Mean":
            if pending_paren:
                for c in COLS:
                    if pending_paren.get(c):
                        row[c] = (row[c] + " " + pending_paren[c]).strip()
                pending_paren = None
            rows.append(("mean", row))
            continue
        if row["Case"].isdigit():
            rows.append(("case", row))
            continue
        if nonempty and all(v.startswith("(") for v in nonempty.values()):
            pending_paren = row  # the mean row's parenthetical line
            continue
        if set(nonempty) == {"Cause of death"}:
            prev = rows[-1][1]  # wrapped continuation of the cause cell
            add = row["Cause of death"]
            prev["Cause of death"] = (
                prev["Cause of death"] + add if prev["Cause of death"].endswith("-")
                else prev["Cause of death"] + " " + add)
            continue
        if set(nonempty) == {"Case"} and len(row["Case"]) <= 2:
            pending_mark = row["Case"]  # footnote mark printed apart ("a")
            continue
        line = join_words(list(bins[xc]))
        if pending_mark:
            line = pending_mark + " " + line
            pending_mark = ""
        rows.append(("footnote", line))

    header = next(r for k, r in rows if k == "header")
    cases = [r for k, r in rows if k == "case"]
    mean = next(r for k, r in rows if k == "mean")
    footnotes = [r for k, r in rows if k == "footnote"]

    # Declared repairs (see header). Applied to cells, counted, asserted.
    n_lig = 0
    n_braak = 0
    for r in cases + [mean, header]:
        for c in COLS:
            v = r[c]
            if "ﬁ" in v:
                n_lig += v.count("ﬁ")
                r[c] = v = v.replace("ﬁ", "fi")
            if c == "Braak" and v == "\\3":
                r[c] = "<3"
                n_braak += 1
    assert n_lig == 2, f"ligature repair applied {n_lig}x, expected 2"
    assert n_braak == 1, f"Braak repair applied {n_braak}x, expected 1"

    assert header == {c: c for c in COLS}, f"header mismatch: {header}"
    assert len(cases) == 33, f"{len(cases)} case rows"
    assert [r["Case"] for r in cases] == [str(i) for i in range(1, 34)], "case order"
    assert [r["Sex"] for r in cases] == ["F"] * 16 + ["M"] * 17, "sex order"
    assert len(footnotes) == 3, f"{len(footnotes)} footnote lines"

    out_rows = [[CAPTION] + [""] * (len(COLS) - 1),
                list(COLS)]
    out_rows += [[r[c] for c in COLS] for r in cases]
    out_rows.append([mean[c] for c in COLS])
    out_rows += [[f] + [""] * (len(COLS) - 1) for f in footnotes]

    import io
    buf = io.StringIO()
    w = csv.writer(buf, lineterminator="\n")
    w.writerows(out_rows)
    content = buf.getvalue()
    if OUT.exists():
        if OUT.read_text(encoding="utf-8") != content:
            raise SystemExit(f"refusing to overwrite a differing frozen snapshot: {OUT}")
        print(f"snapshot already frozen, identical: {OUT.name}")
        return
    OUT.write_text(content, encoding="utf-8")
    print(f"wrote {OUT.name}: {len(out_rows)} rows "
          f"(caption, header, 33 cases, mean row, {len(footnotes)} footnotes)")


if __name__ == "__main__":
    main()
