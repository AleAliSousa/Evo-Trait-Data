#!/usr/bin/env python3
"""AndradeMoraes_etal_2013_Table1_snapshot.py -- build the frozen snapshot of
Table 1 from the publisher PDF held in the private sources repository.

Andrade-Moraes, C. H., et al. (2013). Cell number changes in Alzheimer's
disease relate to dementia, not to plaques and tangles. Brain, 136(12),
3738-3752. https://doi.org/10.1093/brain/awt273 (PMID 24136825;
PMCID PMC3859218).

Table 1 ("Subjects demographic data", printed p. 3740) lists the 14 female
cases with age, group, brain mass, CDR, IQCODE, Braak stage, CERAD score,
histopathology and cause of death. The frozen source is the publisher's
typeset PDF, supplied by the owner on 23 Dec 2026 and held in
Evo-Trait-Data-sources as
AndradeMoraes_etal_2013/Andrade-Moraes-2013-Cell_number_changes_in_Alz.pdf
(registered T1_pdf). This script reconstructs the printed grid from the
PDF's word layer (poppler `pdftotext -bbox`): printed rows are the word
bands anchored on the Age column, columns are assigned by header geometry,
and wrapped cell lines are joined to their row. No value is typed into
this script.

One declared repair: the two Braak cells for the argyrophilic-grain cases
print "<III" with a footnote asterisk, but the text layer encodes the "<"
glyph as "5" (token "5III*"); the script writes "<III*", asserts that
exactly two such tokens occur, and the reading was confirmed on the
rendered page. (The owner's download stamp, a vertical line at
x ~ 589 pt in the right margin of the printed page, is not part of the
article: the script drops every word with xMin > 560 pt, which removes
exactly the stamp's words and no table word.)

Why Python: this build machine's R has base packages only, so the
extraction cannot be done in R. Python is used for the snapshot only; the
item reader is R, per house rules. Requires poppler's pdftotext.

Output, beside this script: AndradeMoraes_etal_2013_Table1_snapshot.csv
-- caption row, printed headers, the 14 case rows in printed order, and
the two footnote lines. The script refuses to overwrite a differing
frozen output.

Run (EVOM1_SOURCES must point at the sources repository or its stand-in):
  EVOM1_SOURCES=<sources root> python3 AndradeMoraes_etal_2013_Table1_snapshot.py
"""
import csv
import io
import re
import subprocess
import sys
import tempfile
from pathlib import Path

PAPER = "AndradeMoraes_etal_2013"
PDF_NAME = "Andrade-Moraes-2013-Cell_number_changes_in_Alz.pdf"
OUT_NAME = "AndradeMoraes_etal_2013_Table1_snapshot.csv"
TABLE_PDF_PAGE = 3  # PDF page 3 = printed p. 3740


def public_root() -> Path:
    d = Path(__file__).resolve().parent
    while d != d.parent and not (d / "_PUBLIC_ROOT.md").exists():
        d = d.parent
    if not (d / "_PUBLIC_ROOT.md").exists():
        sys.exit("No _PUBLIC_ROOT.md found above " + str(Path(__file__).resolve().parent))
    return d


def words_of(pdf: Path):
    with tempfile.NamedTemporaryFile(suffix=".html", delete=False) as tf:
        tmp = tf.name
    subprocess.run(["pdftotext", "-f", str(TABLE_PDF_PAGE), "-l", str(TABLE_PDF_PAGE),
                    "-bbox", str(pdf), tmp], check=True)
    raw = Path(tmp).read_text(encoding="utf-8")
    Path(tmp).unlink()
    words = []
    for m in re.finditer(r'<word xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" '
                         r'yMax="([\d.]+)">([^<]*)</word>', raw):
        words.append((float(m.group(1)), float(m.group(2)),
                      float(m.group(3)), float(m.group(4)), m.group(5)))
    return words


def main() -> None:
    root = public_root()
    sys.path.insert(0, str(root / "_helpers"))
    from sources_root import evom1_source_file  # noqa: E402

    pdf = evom1_source_file(PAPER, PDF_NAME)
    words = [w for w in words_of(pdf) if w[0] <= 560]  # drop the download stamp

    # Caption: the word line above the header ("Table 1 Subjects demographic data").
    caption_words = sorted([w for w in words if 50 < w[1] < 70], key=lambda w: w[0])
    caption = " ".join(w[4] for w in caption_words)
    assert caption == "Table 1 Subjects demographic data", caption

    # Header line (y ~ 78) and second header line (y ~ 89): assemble per column.
    header_line = [w for w in words if 72 < w[1] < 84]
    sub_line = [w for w in words if 84 < w[1] < 96]
    hdr = {w[4]: w for w in header_line}
    for name in ("Age", "Group", "Mass", "CDR", "IQCODE", "Braak", "CERAD",
                 "Histopathology", "Cause"):
        assert name in hdr, f"header word missing: {name}"
    sub = " ".join(w[4] for w in sorted(sub_line, key=lambda w: w[0]))
    hdr_text = " ".join(w[4] for w in sorted(header_line, key=lambda w: w[0]))
    assert sub == "(years)", sub            # only the Age header wraps
    assert "(g)" in hdr_text and "of" in hdr_text and "death" in hdr_text, hdr_text
    headers = ["Age (years)", "Group", "Mass (g)", "CDR", "IQCODE", "Braak",
               "CERAD", "Histopathology", "Cause of death"]

    # Column left edges from the header words; a word belongs to the last
    # column whose left edge it has passed. Histopathology/Cause are split
    # by the closed printed value set of the Histopathology column instead
    # (their x ranges overlap): handled after banding, below.
    edges = [hdr["Age"][0], hdr["Group"][0], hdr["Mass"][0], hdr["CDR"][0],
             hdr["IQCODE"][0], hdr["Braak"][0], hdr["CERAD"][0],
             hdr["Histopathology"][0], hdr["Cause"][0]]

    def column_of(w):
        c = 0
        for i, e in enumerate(edges):
            if w[0] >= e - 2:
                c = i
        return c

    # Row anchors: Age-column words (2-digit ages) below the header.
    anchors = sorted([w for w in words if 96 < w[1] < 260 and w[0] < edges[1] - 2
                      and re.fullmatch(r"\d{2}", w[4])], key=lambda w: w[1])
    assert len(anchors) == 14, f"expected 14 case rows, got {len(anchors)}"
    anchor_y = [w[1] for w in anchors]

    body = [w for w in words if 96 < w[1] < 262]
    row_words = [[] for _ in anchors]
    for w in body:
        # nearest anchor within 8 pt (wrapped cell lines sit ~5.5 pt below)
        dists = [abs(w[1] - ay) for ay in anchor_y]
        k = min(range(len(dists)), key=lambda i: dists[i])
        if dists[k] <= 8:
            row_words[k].append(w)

    cases = []
    n_repair = 0
    for ws in row_words:
        cells = [[] for _ in range(9)]
        for w in sorted(ws, key=lambda w: (column_of(w), w[1], w[0])):
            cells[column_of(w)].append(w[4])
        row = [" ".join(c) for c in cells]
        # Histopathology takes the leading 'Normal' or 'Alzheimer's disease'
        # words of the merged tail; the rest is Cause of death.
        tail = (row[7] + " " + row[8]).split()
        if tail[:1] == ["Normal"]:
            row[7], row[8] = "Normal", " ".join(tail[1:])
        elif tail[:2] == ["Alzheimer\u2019s", "disease"]:
            row[7], row[8] = "Alzheimer\u2019s disease", " ".join(tail[2:])
        else:
            raise AssertionError(f"unexpected Histopathology tail: {tail}")
        if row[5] == "5III*":
            row[5] = "<III*"
            n_repair += 1
        cases.append(row)
    assert n_repair == 2, f"expected 2 repaired Braak cells, got {n_repair}"
    groups = [r[1] for r in cases]
    assert groups[:5] == ["Control"] * 5, groups
    assert all(g == "Asymptomatic Alzheimer\u2019s disease" for g in groups[5:9]), groups
    assert all(g == "Demented Alzheimer\u2019s disease" for g in groups[9:]), groups

    # Footnotes: word lines below the last row, left part of the page.
    foot_words = [w for w in words if 262 < w[1] < 292 and w[0] < 560]
    lines = {}
    for w in foot_words:
        lines.setdefault(round(w[1] / 5), []).append(w)
    foot_text = [" ".join(w[4] for w in sorted(v, key=lambda w: w[0]))
                 for _, v in sorted(lines.items())]
    footnotes = [" ".join(foot_text[:1]),
                 " ".join(foot_text[1:])]
    assert footnotes[0] == "*Argyrophilic grain disease.", footnotes
    assert footnotes[1] == ("CDR = Clinical Dementia Rating scale; CERAD = Consortium "
                            "to Establish a Registry for Alzheimer\u2019s Disease."), footnotes

    out_rows = [[caption] + [""] * 8, headers]
    out_rows += cases
    out_rows += [[f] + [""] * 8 for f in footnotes]

    buf = io.StringIO()
    w = csv.writer(buf, lineterminator="\n")
    w.writerows(out_rows)
    text = buf.getvalue()

    out_path = Path(__file__).resolve().parent / OUT_NAME
    if out_path.exists():
        existing = out_path.read_text(encoding="utf-8")
        if existing != text:
            sys.exit(f"REFUSING to overwrite differing frozen snapshot: {out_path}")
        print(f"{OUT_NAME}: already frozen, identical ({len(cases)} case rows)")
        return
    out_path.write_text(text, encoding="utf-8")
    print(f"{OUT_NAME}: wrote {len(cases)} case rows + header + 2 footnote lines")


if __name__ == "__main__":
    main()
