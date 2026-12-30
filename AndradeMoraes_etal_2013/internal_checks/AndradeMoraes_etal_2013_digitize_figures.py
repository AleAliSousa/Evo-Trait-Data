#!/usr/bin/env python3
"""AndradeMoraes_etal_2013_digitize_figures.py -- digitize the bar charts of
Figures 3-6 of Andrade-Moraes et al. (2013) for the internal check.

Andrade-Moraes, C. H., et al. (2013). Cell number changes in Alzheimer's
disease relate to dementia, not to plaques and tangles. Brain, 136(12),
3738-3752. https://doi.org/10.1093/brain/awt273

WHY THIS EXISTS: the paper's group means are built from Supplementary
Tables 1-10 (the SupplementaryTables1-10 item). The same means are drawn
as bar charts in Figures 3-6 (means with SD error bars). This script
digitizes the bars so the internal check can compare the drawn heights
against the printed table means for every overlapping quantity. It is a
check tool only: no figure item is built from it.

SOURCE: the publisher PDF, reached only through evom1_source_file()
(_helpers/sources_root.py); the script stops with PRIVATE SOURCE NOT
MOUNTED where Evo-Trait-Data-sources is absent. The four figure pages
are raster images in the PDF (175 ppi); they are extracted losslessly
with `pdfimages -j` and their pixel sizes are asserted, which pins the
page mapping (Fig. 3 = PDF page 6, 1111x843; Fig. 4 = page 8, 903x1436;
Fig. 5 = page 9, 1111x855; Fig. 6 = page 11, 1111x408).

METHOD (programmatic raster detection, no hand reading):
- Panel frames: horizontal lines are rows with > 300 dark pixels; panel
  x-spans are the dark runs of the bottom frame line (gaps of up to
  80 px bridged against JPEG fading).
- Calibration: gridlines are rows whose mid-grey (90-244) pixel count
  exceeds 55% of the panel width; each panel's labelled tick values are
  assigned to the detected gridlines (counts asserted), and the value
  scale is a robust (median pairwise slope / median intercept) fit
  through the gridlines and the frame baseline (value 0).
- Bars: column runs in the 4 rows above the baseline (white bars appear
  as paired thin outline runs, grey/black bars as single wide runs);
  exactly 9 bars per panel are asserted (3 cell classes x 3 groups).
  Fill class from the median intensity just above the baseline
  (Control white, ASYMAD grey, AD black, as printed in the legends).
  Bar top: for filled bars, the highest row of the contiguous in-class
  run ending at the baseline (>= 80% of inner columns dark for black,
  >= 60% in (25, 250) for grey, which includes the dark top outline);
  for white bars, the highest row of the contiguous dark run in the two
  outline columns. Error-bar endpoint: the cap of the error bar, found
  in the contiguous dark run in the bar's centre columns above the top,
  skipping significance-bracket rows (dark run wider than 25 px in a
  +-8 px window) and stem rows (narrower than 5 px).
- Output: one row per bar with the digitized mean and SD, the bar's
  height in pixels and the panel's worst calibration residual. Bars
  shorter than ~15 px (the neuronal bars of the white-matter panels,
  whose printed means are 0.3-2% of the axis range) cannot be read to
  better than ~10-50% at 175 ppi; the check reports them separately.

Output: AndradeMoraes_etal_2013_figure_digitization.csv (this folder).
"""
import csv
import subprocess
import sys
import tempfile
from pathlib import Path

import numpy as np
from PIL import Image

PAPER = "AndradeMoraes_etal_2013"
PDF_NAME = "Andrade-Moraes-2013-Cell_number_changes_in_Alz.pdf"

PANELS = {
    6: [("3", "A", 1, "absolute", [80, 60, 40, 20]),
        ("3", "B", 1, "density", [800, 600, 400, 200]),
        ("3", "C", 2, "absolute", [2.0, 1.5, 1.0, 0.5]),
        ("3", "D", 2, "density", [80, 60, 40, 20])],
    8: [("4", "A", 3, "absolute", [15, 10, 5]),
        ("4", "B", 3, "density", [80, 60, 40, 20]),
        ("4", "C", 4, "absolute", [20, 15, 10, 5]),
        ("4", "D", 4, "density", [80, 60, 40, 20]),
        ("4", "E", 5, "absolute", [20, 15, 10, 5]),
        ("4", "F", 5, "density", [80, 60, 40, 20]),
        ("4", "G", 6, "absolute", [30, 25, 20, 15, 10, 5]),
        ("4", "H", 6, "density", [100, 75, 50, 25])],
    9: [("5", "A", 7, "absolute", [40, 30, 20, 10]),
        ("5", "B", 7, "density", [80, 60, 40, 20]),
        ("5", "C", 8, "absolute", [40, 30, 20, 10]),
        ("5", "D", 8, "density", [150, 100, 50])],
    11: [("6", "A", 10, "absolute", [200, 150, 100, 50]),
         ("6", "B", 10, "density", [150, 100, 50])],
}
EXPECTED_SIZE = {6: (1111, 843), 8: (903, 1436), 9: (1111, 855), 11: (1111, 408)}
MEASURES = ["Neurons", "NonNeuronalCells", "TotalCells"]
GROUPS = ["Control", "ASYMAD", "AD"]


def bands_from_mask(mask, minlen=1):
    out = []
    for v in np.where(mask)[0]:
        if out and v - out[-1][-1] <= 2:
            out[-1].append(v)
        else:
            out.append([v])
    return [(b[0], b[-1]) for b in out if b[-1] - b[0] + 1 >= minlen]


def find_panels(a):
    dark = a < 128
    lines = bands_from_mask(dark.sum(axis=1) > 300, minlen=2)
    if len(lines) % 2:
        sys.exit("odd number of frame lines: %s" % (lines,))
    panels = []
    for i in range(0, len(lines), 2):
        (t0, t1), (b0, b1) = lines[i], lines[i + 1]
        row = dark[b0:b1 + 1].any(axis=0)
        runs = []
        inrun = False
        for j, v in enumerate(row):
            if v and not inrun:
                s = j; inrun = True
            if not v and inrun:
                runs.append((s, j - 1)); inrun = False
        if inrun:
            runs.append((s, len(row) - 1))
        merged = []
        for r in runs:
            if merged and r[0] - merged[-1][1] - 1 <= 80:
                merged[-1] = (merged[-1][0], r[1])
            else:
                merged.append(r)
        for (x0, x1) in [r for r in merged if r[1] - r[0] + 1 > 200]:
            panels.append(dict(x0=x0, x1=x1, top=(t0, t1), bot=(b0, b1)))
    panels.sort(key=lambda p: (p["top"][0], p["x0"]))
    return panels


def gridlines(a, p):
    x0, x1 = p["x0"] + 3, p["x1"] - 3
    y0, y1 = p["top"][1] + 1, p["bot"][0] - 1
    sub = a[y0:y1 + 1, x0:x1 + 1]
    mid = ((sub >= 90) & (sub <= 244)).sum(axis=1)
    rows = np.where(mid > 0.55 * (x1 - x0 + 1))[0]
    out = []
    for b in bands_from_mask(np.isin(np.arange(len(mid)), rows)):
        m = float(np.mean(b)) + y0
        if m - p["top"][1] <= 3 or p["bot"][0] - m <= 3:
            continue
        out.append(m)
    return out


def calibrate(p, grows, ticks):
    zero_row = (p["bot"][0] + p["bot"][1]) / 2.0
    xs = np.array(grows + [zero_row], dtype=float)
    ys = np.array(list(ticks) + [0.0], dtype=float)
    slopes = [(ys[j] - ys[i]) / (xs[j] - xs[i])
              for i in range(len(xs)) for j in range(i + 1, len(xs))]
    slope = float(np.median(slopes))
    intercept = float(np.median(ys - slope * xs))
    resid = np.abs(slope * xs + intercept - ys)
    return slope, intercept, float(resid.max())


def find_bars(a, p):
    x0, x1 = p["x0"] + 2, p["x1"] - 2
    base_top = p["bot"][0]
    band = a[base_top - 4:base_top, x0:x1 + 1]
    occ = (band < 245).sum(axis=0) >= 3
    runs = []
    inrun = False
    for i, v in enumerate(occ):
        if v and not inrun:
            s = i; inrun = True
        if not v and inrun:
            runs.append((s + x0, i - 1 + x0)); inrun = False
    if inrun:
        runs.append((s + x0, len(occ) - 1 + x0))
    runs = [r for r in runs if r[0] > p["x0"] + 3 and r[1] < p["x1"] - 3]
    bars = []
    i = 0
    while i < len(runs):
        s, e = runs[i]
        if e - s + 1 <= 5 and i + 1 < len(runs):
            s2, e2 = runs[i + 1]
            if e2 - s2 + 1 <= 5 and 15 <= s2 - e <= 45:
                bars.append((s, e2)); i += 2; continue
        bars.append((s, e)); i += 1
    return bars


def bar_top_and_class(a, bar, p):
    s, e = bar
    base_top = p["bot"][0]
    med = np.median(a[base_top - 5:base_top - 1, s + 4:e - 3])
    cls = "black" if med < 110 else ("grey" if med <= 225 else "white")
    top_limit = p["top"][1] + 2
    if cls == "white":
        cols = list(range(s, s + 2)) + list(range(e - 1, e + 1))
        darkfrac = (a[top_limit:base_top, cols] < 245).mean(axis=1)
        r = base_top - 1
        while r > top_limit and darkfrac[r - top_limit] >= 0.5:
            r -= 1
        top = r + 1
    else:
        sub = a[top_limit:base_top, s + 3:e - 2]
        if cls == "black":
            frac = (sub < 170).mean(axis=1); thresh = 0.8
        else:
            frac = ((sub > 25) & (sub < 250)).mean(axis=1); thresh = 0.6
        r = base_top - 1
        while r > top_limit and frac[r - top_limit] >= thresh:
            r -= 1
        top = r + 1
    return top, cls


def error_top(a, bar, top, p):
    s, e = bar
    c = (s + e) // 2
    cols = a[:, c - 1:c + 2]
    top_limit = p["top"][1] + 2
    run_rows = []
    r = top - 1
    gap = 0
    last_dark = None
    while r > top_limit:
        if (cols[r] < 170).any():
            run_rows.append(r); last_dark = r; gap = 0
        else:
            gap += 1
            if gap > 2:
                break
        r -= 1
    if last_dark is None:
        return None
    for rr in sorted(run_rows):
        w = (a[rr, c - 8:c + 9] < 170).sum()
        if 5 <= w <= 25:
            return rr
    return last_dark


def main():
    here = Path(__file__).resolve()
    d = here.parent
    while d != d.parent and not (d / "_PUBLIC_ROOT.md").exists():
        d = d.parent
    if not (d / "_PUBLIC_ROOT.md").exists():
        sys.exit("No _PUBLIC_ROOT.md found above " + str(here.parent))
    sys.path.insert(0, str(d / "_helpers"))
    from sources_root import evom1_source_file
    pdf = evom1_source_file(PAPER, PDF_NAME)

    rows_out = []
    with tempfile.TemporaryDirectory() as td:
        for page, plist in PANELS.items():
            prefix = str(Path(td) / ("fig_p%d" % page))
            subprocess.run(["pdfimages", "-j", "-f", str(page), "-l", str(page),
                            str(pdf), prefix], check=True)
            imgs = sorted(Path(td).glob("fig_p%d-*.jpg" % page))
            if len(imgs) != 1:
                sys.exit("expected one image on PDF page %d, found %s" % (page, imgs))
            im = Image.open(imgs[0])
            if im.size != EXPECTED_SIZE[page]:
                sys.exit("page %d image size %s != expected %s"
                         % (page, im.size, EXPECTED_SIZE[page]))
            a = np.asarray(im.convert("L")).astype(int)
            panels = find_panels(a)
            if len(panels) != len(plist):
                sys.exit("page %d: found %d panels, expected %d"
                         % (page, len(panels), len(plist)))
            for p, (fig, letter, tab, kind, ticks) in zip(panels, plist):
                g = gridlines(a, p)
                if len(g) != len(ticks):
                    sys.exit("Fig %s%s: %d gridlines, expected %d"
                             % (fig, letter, len(g), len(ticks)))
                slope, intercept, maxres = calibrate(p, g, ticks)
                val = lambda r: slope * r + intercept
                zero_row = -intercept / slope
                bars = find_bars(a, p)
                if len(bars) != 9:
                    sys.exit("Fig %s%s: found %d bars, expected 9"
                             % (fig, letter, len(bars)))
                for k, bar in enumerate(bars):
                    top, cls = bar_top_and_class(a, bar, p)
                    et = error_top(a, bar, top, p)
                    mean_v = val(top)
                    rows_out.append(dict(
                        figure=fig, panel=letter, table_no=tab, kind=kind,
                        structure_table="Supplementary Table %d" % tab,
                        measure=MEASURES[k // 3], diagnosis_group=GROUPS[k % 3],
                        fill_class=cls, bar_height_px=round(zero_row - top, 1),
                        mean_digitized=round(mean_v, 4),
                        sd_digitized=(round(val(et) - mean_v, 4)
                                      if et is not None else ""),
                        calibration_max_resid_units=round(maxres, 4),
                        unit=("billion cells" if kind == "absolute"
                              else "million cells/g")))
    out = here.parent / "AndradeMoraes_etal_2013_figure_digitization.csv"
    with open(out, "w", newline="") as fh:
        w = csv.DictWriter(fh, fieldnames=list(rows_out[0].keys()), lineterminator="\n")
        w.writeheader(); w.writerows(rows_out)
    print("wrote %s (%d bars)" % (out, len(rows_out)))


if __name__ == "__main__":
    main()
