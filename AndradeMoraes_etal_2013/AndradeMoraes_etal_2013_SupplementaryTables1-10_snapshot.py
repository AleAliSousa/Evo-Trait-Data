#!/usr/bin/env python3
"""AndradeMoraes_etal_2013_SupplementaryTables1-10_snapshot.py -- build the
frozen snapshot of Supplementary Tables 1-10 from the publisher's
supplementary data file held in the private sources repository.

Andrade-Moraes, C. H., et al. (2013). Cell number changes in Alzheimer's
disease relate to dementia, not to plaques and tangles. Brain, 136(12),
3738-3752. https://doi.org/10.1093/brain/awt273

The supplementary data file (brain-2012-01920-File003.doc, a legacy Word
document of 10 pages, obtained from Oxford University Press by the owner
on 23 Dec 2026 and held in Evo-Trait-Data-sources at the same relative
path, registered T2_supplement) holds Supplementary Tables 1-10: for each
of the ten brain structures, the group means (control / ASYMAD / demented
Alzheimer's disease) of mass, absolute cell numbers, percentages, the
non-neuronal/neuronal ratio and cell densities, with the one-way ANOVA
result and Tukey's multiple comparison results the authors computed.
The means in these tables are the study's group cell-number data; the
paper's text states the means are shown in Supplementary Tables 1-10 and
the standard deviations only in Figures 3-6.

This script converts the .doc with LibreOffice headless (the build
machine's R has no Word reader, and Python has no .doc parser), parses
the ten tables out of the converted HTML, and writes the printed layout:
for each table a caption row (the table's full printed title), the
structure-name row, the three printed header rows (the two-level merged
header flattened onto the 8-column grid), and the measure rows in printed
order. Cell text is whitespace-collapsed (the conversion wraps long
cells); the one spacing artefact of the conversion in the titles
("Supplementary Table 2 .") is written as printed in the document
("Supplementary Table 2."). No value is typed into this script.

Output, beside this script:
AndradeMoraes_etal_2013_SupplementaryTables1-10_snapshot.csv.
The script refuses to overwrite a differing frozen output.

Run (EVOM1_SOURCES must point at the sources repository or its stand-in;
LibreOffice `soffice` must be on PATH):
  EVOM1_SOURCES=<sources root> python3 AndradeMoraes_etal_2013_SupplementaryTables1-10_snapshot.py
"""
import csv
import html as html_mod
import io
import re
import subprocess
import sys
import tempfile
from pathlib import Path

PAPER = "AndradeMoraes_etal_2013"
DOC_NAME = "brain-2012-01920-File003.doc"
OUT_NAME = "AndradeMoraes_etal_2013_SupplementaryTables1-10_snapshot.csv"


def public_root() -> Path:
    d = Path(__file__).resolve().parent
    while d != d.parent and not (d / "_PUBLIC_ROOT.md").exists():
        d = d.parent
    if not (d / "_PUBLIC_ROOT.md").exists():
        sys.exit("No _PUBLIC_ROOT.md found above " + str(Path(__file__).resolve().parent))
    return d


def clean(cell_html: str) -> str:
    s = re.sub(r"<br[^>]*>", " ", cell_html)
    s = html_mod.unescape(re.sub(r"<[^>]+>", "", s))
    return " ".join(s.split())


def main() -> None:
    root = public_root()
    sys.path.insert(0, str(root / "_helpers"))
    from sources_root import evom1_source_file  # noqa: E402

    doc = evom1_source_file(PAPER, DOC_NAME)
    with tempfile.TemporaryDirectory() as td:
        subprocess.run(["soffice", "--headless", "--convert-to",
                        "html:HTML (StarWriter)", str(doc), "--outdir", td],
                       check=True, capture_output=True)
        html_files = list(Path(td).glob("*.html"))
        assert len(html_files) == 1, html_files
        src = html_files[0].read_text(encoding="utf-8", errors="replace")

    # Titles, in document order.
    plain = " ".join(html_mod.unescape(re.sub(r"<[^>]+>", " ", src)).split())
    titles = []
    for m in re.finditer(r"Supplementary Table (\d+)\s*\.\s*(Quantitative data obtained "
                         r"from .*?Demented-Alzheimer\u2019s disease\.)", plain):
        titles.append((int(m.group(1)), f"Supplementary Table {m.group(1)}. {m.group(2)}"))
    assert [n for n, _ in titles] == list(range(1, 11)), titles

    tables = re.findall(r"<table.*?</table>", src, re.S | re.I)
    assert len(tables) == 10, f"expected 10 tables, got {len(tables)}"

    out_rows = []
    for ti, t in enumerate(tables, 1):
        rows = []
        for r in re.findall(r"<tr[^>]*>(.*?)</tr>", t, re.S | re.I):
            rows.append([clean(c) for c in re.findall(r"<td[^>]*>(.*?)</td>", r, re.S | re.I)])
        assert len(rows) >= 4, (ti, len(rows))
        head1, head2, head3, data = rows[0], rows[1], rows[2], rows[3:]
        assert len(head1) == 3 and head1[1] == "Groups" and head1[2] == "Statistical Analysis", (ti, head1)
        assert head2[:3] == ["Control", "ASYMAD", "AD"], (ti, head2)
        assert head2[3] == "One-way ANOVA", (ti, head2)
        assert head2[4] == "Tukey\u2019s Multiple Comparison Test (p value)", (ti, head2)
        assert head3 == ["Control x ASYMAD", "Control x AD", "ASYMAD x AD"], (ti, head3)
        expect = 10 if ti == 10 else 11
        assert len(data) == expect, (ti, len(data), expect)
        assert all(len(r) == 8 for r in data), (ti, [len(r) for r in data])
        assert data[0][0] == "Mass (g)", (ti, data[0])
        assert data[-1][0] == "Total cell density (million cells/gram)", (ti, data[-1])

        out_rows.append([titles[ti - 1][1]] + [""] * 7)
        out_rows.append([head1[0]] + [""] * 7)
        out_rows.append(["", "Groups", "", "", "Statistical Analysis", "", "", ""])
        out_rows.append(["", "Control", "ASYMAD", "AD", "One-way ANOVA",
                         "Tukey\u2019s Multiple Comparison Test (p value)", "", ""])
        out_rows.append(["", "", "", "", "", "Control x ASYMAD", "Control x AD",
                         "ASYMAD x AD"])
        out_rows += data

    buf = io.StringIO()
    w = csv.writer(buf, lineterminator="\n")
    w.writerows(out_rows)
    text = buf.getvalue()

    out_path = Path(__file__).resolve().parent / OUT_NAME
    if out_path.exists():
        existing = out_path.read_text(encoding="utf-8")
        if existing != text:
            sys.exit(f"REFUSING to overwrite differing frozen snapshot: {out_path}")
        print(f"{OUT_NAME}: already frozen, identical (10 tables)")
        return
    out_path.write_text(text, encoding="utf-8")
    print(f"{OUT_NAME}: wrote 10 tables, {sum(1 for r in out_rows)} rows")


if __name__ == "__main__":
    main()
