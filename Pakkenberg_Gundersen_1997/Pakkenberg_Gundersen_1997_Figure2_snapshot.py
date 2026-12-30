#!/usr/bin/env python3
"""Pakkenberg_Gundersen_1997_Figure2_snapshot.py -- Figure 2 -> frozen snapshot.

Pakkenberg, B., & Gundersen, H. J. G. (1997). Neocortical neuron number in
humans: Effect of sex and age. Journal of Comparative Neurology, 384(2),
312-320. https://doi.org/10.1002/(SICI)1096-9861(19970728)384:2<312::AID-CNE10>3.0.CO;2-K

Figure 2 (journal p. 314) plots the individual brains: panel a, total
neocortical neuron number against age (solid circles = males, open circles
= females, with the two regression lines); panel b, neuron number against
body height in males; panel c, the same in females. Panels b and c also
show the two sexes' bivariate means as printed crosses. In the publisher
PDF the figure is a single 1-bit raster image (2051 x 971 px) with no
vector layer, so there are no plotted coordinates to read: this script
digitizes the figure from its pixels. Python because this build machine's
R has no image packages; the item reader is R.

Method (programmatic raster detection, calibrated per panel):

  * The figure image is extracted losslessly from the publisher PDF
    (reached only through evom1_source_file()): poppler `pdfimages -png`
    writes the embedded image unchanged; the figure is matched by its
    exact size, 2051 x 971 px.
  * Panel frames are located from the axis lines; the printed tick marks
    are detected in the raster (short stubs outside each axis) and each
    axis is calibrated by piecewise-linear interpolation through its
    ticks. The tick spacing proves the scales: every axis is logarithmic
    (log10) except panel a's age axis, which is linear. (The caption
    calls panel a "linear scale" -- that is its age axis; its neuron
    axis has the same nonequidistant log spacing as panels b and c,
    where the caption says "The two axes are in nonequidistant
    logarithmic scales".) Tick positions and the ticks' deviation from
    a straight line in the transformed scale are recorded in
    Pakkenberg_Gundersen_1997_Figure2_calibrations.csv.
  * Glyph centres are local maxima of a ring score: the fraction of dark
    samples on a circle of the glyphs' outline radius (panel a 8.5 px,
    panels b/c 6 px, from the glyphs measured in the figure) around
    each pixel. A regression line crossing a ring adds darkness on a
    small arc only, so the lines do not form centres. Centres are
    accepted greedily by score with a minimum separation.
  * A glyph is classified filled or open by the darkness of its inner
    disk (panel a: filled = male, open = female; panel b is all male,
    panel c all female). Centres whose fill fraction is ambiguous are
    flagged in the snapshot note.
  * The printed mean crosses of panels b and c are not data points.
    Their centres (found by a plus-sign template search, score 1.0)
    are frozen as context rows (row_type "mean_cross"); through the
    calibrations they reproduce the printed bivariate means (body
    heights 175 and 161 cm; neuron numbers 22.8 and 19.3 billion),
    which independently validates the calibration.
  * Points no automatic pass could settle were decided on enlarged
    panel crops; the rows of
    Pakkenberg_Gundersen_1997_Figure2_adjudications.csv (adds and
    drops, each with its reason) are applied last, and those points
    carry detection = 'visual adjudication'.
  * Two artifact zones are excluded structurally, before adjudication:
    the strip within 18 px right of the y axis of panels b and c (the
    axis line and its tick stubs form ring maxima at the tick rows;
    the shortest subject plots at x = 1513 px, clear of the strip),
    and each panel's letter label (the bowls of the letters 'a', 'b'
    and 'c' are ring-shaped; no subject plots inside the letter boxes:
    panel a's youngest subject is 18 years old, plotting at x = 341 px,
    and the shortest man plots at x = 1689 px in panel b).

Outputs (written beside this script; the script refuses to overwrite
differing frozen outputs):
  Pakkenberg_Gundersen_1997_Figure2_snapshot.csv     (figure-matrix format)
  Pakkenberg_Gundersen_1997_Figure2_calibrations.csv

Requires: numpy, PIL, scipy; poppler pdfimages for extraction.
Env: EVOM1_SOURCES must point at the sources mount (or the repo helper
falls back to Evo-Trait-Data-sources beside the public repo).
"""

import csv
import io
import math
import os
import subprocess
import sys
import tempfile

import numpy as np
from PIL import Image
from scipy import ndimage

# ---------------------------------------------------------------- paths
SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
d = SCRIPT_DIR
while os.path.dirname(d) != d and not os.path.exists(os.path.join(d, "_PUBLIC_ROOT.md")):
    d = os.path.dirname(d)
if not os.path.exists(os.path.join(d, "_PUBLIC_ROOT.md")):
    raise SystemExit("repo root (_PUBLIC_ROOT.md) not found above the item folder")
REPO = d
sys.path.insert(0, os.path.join(REPO, "_helpers"))
from sources_root import evom1_source_file  # noqa: E402

ITEM = "Pakkenberg_Gundersen_1997_Figure2"
SNAPSHOT_CSV = os.path.join(SCRIPT_DIR, ITEM + "_snapshot.csv")
CALIB_CSV = os.path.join(SCRIPT_DIR, ITEM + "_calibrations.csv")
ADJ_CSV = os.path.join(SCRIPT_DIR, ITEM + "_adjudications.csv")
SOURCE_PDF = evom1_source_file("Pakkenberg_Gundersen_1997",
                               "Pakkenberg-1997-Neocortical_neuron_n.pdf")

# ---------------------------------------------------------------- image
def load_figure_image():
    """Extract the figure page's raster image losslessly. The figure is
    the PDF's only image of 2051 x 971 px (journal p. 314)."""
    with tempfile.TemporaryDirectory() as td:
        subprocess.run(["pdfimages", "-png", "-f", "3", "-l", "3", SOURCE_PDF,
                        os.path.join(td, "img")], check=True, capture_output=True)
        for fn in sorted(os.listdir(td)):
            p = os.path.join(td, fn)
            try:
                with Image.open(p) as im:
                    if (im.width, im.height) == (2051, 971):
                        return (np.asarray(im.convert("L")) < 128)
            except Exception:
                pass
    raise SystemExit("the 2051 x 971 figure image was not found in the PDF")

DARK = load_figure_image()
DARKF = DARK.astype(float)

# ---------------------------------------------------------------- calibration
def _lsq(pos, vals):
    p = np.array(pos, float); v = np.array(vals, float)
    A = np.vstack([p, np.ones_like(p)]).T
    (b, a), *_ = np.linalg.lstsq(A, v, rcond=None)
    return a, b, a + b * p - v

def make_calibrator(pos, vals):
    """Piecewise-linear interpolation through the tick marks, in the
    (possibly log10-transformed) values given. A segment whose
    pixels-per-unit deviates from the axis median by >40% is not used
    for interpolation. Returns (function, max deviation of the ticks
    from a single straight line, in transformed units)."""
    order = np.argsort(pos)
    p = np.array(pos, float)[order]; v = np.array(vals, float)[order]
    _, _, resid = _lsq(pos, vals)
    max_dev = float(np.abs(resid).max())
    nseg = len(p) - 1
    ppu = [abs(p[i + 1] - p[i]) / abs(v[i + 1] - v[i]) if v[i + 1] != v[i] else np.inf
           for i in range(nseg)]
    med = float(np.median(ppu))
    good = [abs(s - med) <= 0.40 * med for s in ppu]
    def seg_line(i, x):
        s = (v[i + 1] - v[i]) / (p[i + 1] - p[i])
        return v[i] + s * (x - p[i])
    def f(x):
        x = float(x)
        if x <= p[0]: i = 0
        elif x >= p[-1]: i = nseg - 1
        else: i = int(np.searchsorted(p, x) - 1)
        if good[i]: return seg_line(i, x)
        for dd in range(1, nseg):
            for j in (i - dd, i + dd):
                if 0 <= j < nseg and good[j]:
                    return seg_line(j, x)
        return seg_line(i, x)
    return f, max_dev

# ---------------------------------------------------------------- frames and ticks
def find_axis(band_rows, band_cols, orient):
    if orient == "v":
        w = band_cols[1] - band_cols[0]
        sub = DARK[band_rows[0]:band_rows[1], band_cols[0]:band_cols[0] + int(w * 0.4)]
        return band_cols[0] + int(np.argmax(sub.sum(axis=0)))
    h = band_rows[1] - band_rows[0]
    sub = DARK[band_rows[0] + int(h * 0.45):band_rows[1], band_cols[0]:band_cols[1]]
    return band_rows[0] + int(h * 0.45) + int(np.argmax(sub.sum(axis=1)))

def axis_line(ax_row, band_cols):
    """The horizontal axis line: the rows around ax_row that carry a dark
    run of >= 250 px inside the panel band, and the run's extent. (In
    panels b and c the line starts at the first tick, not at the y axis.)"""
    rows = []
    left, right = None, None
    for y in range(ax_row - 3, ax_row + 5):
        idx = np.flatnonzero(DARK[y, band_cols[0]:band_cols[1]])
        if len(idx) == 0:
            continue
        s = idx[0]; p = idx[0]; found = None
        for i in idx[1:]:
            if i > p + 1:
                if p - s + 1 >= 250: found = (s, p)
                s = i
            p = i
        if p - s + 1 >= 250: found = (s, p)
        if found is not None:
            rows.append(y)
            l, r = found[0] + band_cols[0], found[1] + band_cols[0]
            left = l if left is None else min(left, l)
            right = r if right is None else max(right, r)
    assert rows, "no axis line found"
    return rows[0], rows[-1], left, right

def ytick_rows(ax_left, ylo, yhi):
    """Major y tick stubs extend ~15 px left of the axis line; the strip
    sits inside the stub length, clear of the tick labels."""
    strip = DARK[ylo:yhi, ax_left - 13:ax_left - 3]
    rowsum = strip.sum(axis=1)
    groups = []
    in_g = False
    for i, v in enumerate(rowsum):
        if v >= 3 and not in_g: s = i; in_g = True; mx = int(v)
        if in_g: mx = max(mx, int(v))
        if v < 3 and in_g:
            groups.append((s + ylo, i - 1 + ylo, mx)); in_g = False
    return [(a + b) / 2 for a, b, mx in groups if mx >= 4 and b - a <= 7]

def xtick_cols(ax_bottom, xlo, xhi):
    """X tick stubs extend ~5 px below the axis line; tick labels start
    lower and are excluded by the shallow strip."""
    strip = DARK[ax_bottom + 1:ax_bottom + 6, xlo:xhi]
    colsum = strip.sum(axis=0)
    groups = []
    in_g = False
    for i, v in enumerate(colsum):
        if v >= 3 and not in_g: s = i; in_g = True
        if v < 3 and in_g:
            groups.append((s + xlo, i - 1 + xlo)); in_g = False
    return [(a + b) / 2 for a, b in groups if b - a <= 8]

PANELS = {
    # key: (row band, col band, axis-line left offset from the argmax column,
    #       y tick values top->bottom, y scale, x tick values, x scale,
    #       ring radius, inner-disk radius, panel letter, x variable)
    "a": ((0, 880), (100, 1300), 3, [30, 25, 20, 15], "log10",
          [0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100], "linear",
          8.5, 5, "a", "Age"),
    "b": ((0, 440), (1440, 2051), 1, [30, 25, 20, 15], "log10",
          [140, 150, 160, 170, 180, 190], "log10",
          6.0, 3, "b", "Body height"),
    "c": ((440, 880), (1440, 2051), 1, [30, 25, 20, 15], "log10",
          [140, 150, 160, 170, 180, 190], "log10",
          6.0, 3, "c", "Body height"),
}
# Printed mean crosses of panels b and c: pixel centres (row, col) found by a
# plus-sign template search (arm score 1.0 at both centres of each panel).
CROSSES = {"b": [(167, 1895), (249, 1750)], "c": [(605, 1892), (690, 1749)]}

# Artifact zones excluded before adjudication: (x_lo, x_hi, y_lo, y_hi) boxes
# holding the panel letters, whose bowls are ring-shaped. See the docstring.
LETTER_BOXES = {"a": (205, 280, 290, 385), "b": (1545, 1605, 50, 125),
                "c": (1545, 1605, 480, 560)}

def transform(vals, scale):
    return [math.log10(v) for v in vals] if scale == "log10" else [float(v) for v in vals]

def untransform(t, scale):
    return 10 ** t if scale == "log10" else t

FRAMES = {}
for _name, (rb, cb, aoff, yvals, yscale, xvals, xscale, _R, _ir, _letter, _xv) in PANELS.items():
    _axc = find_axis(rb, cb, "v")
    _axr = find_axis(rb, cb, "h")
    _axleft = _axc - aoff
    _axtop, _axbot, _axl, _axright = axis_line(_axr, cb)
    _ypos = ytick_rows(_axleft, rb[0] + 5, _axr - 5)
    assert len(_ypos) == len(yvals), (_name, "y ticks", _ypos)
    _xpos = xtick_cols(_axbot, _axc - 6, _axright + 4)
    assert len(_xpos) == len(xvals), (_name, "x ticks", _xpos)
    _calx_t, _devx = make_calibrator(_xpos, transform(xvals, xscale))
    _caly_t, _devy = make_calibrator(_ypos, transform(yvals, yscale))
    FRAMES[_name] = dict(ax_col=_axc, ax_row=_axr, ax_left=_axleft, ax_right=_axright,
                         ax_bottom=_axbot, xpos=_xpos, ypos=_ypos, xvals=xvals, yvals=yvals,
                         xscale=xscale, yscale=yscale,
                         calx=lambda px, f=_calx_t, s=xscale: untransform(f(px), s),
                         caly=lambda px, f=_caly_t, s=yscale: untransform(f(px), s),
                         calx_t=_calx_t, caly_t=_caly_t, devx=_devx, devy=_devy)

# ---------------------------------------------------------------- glyph detection
def ring_score_map(y0, y1, x0, x1, R, n=64):
    th = np.linspace(0, 2 * np.pi, n, endpoint=False)
    dys = np.round(R * np.sin(th)).astype(int)
    dxs = np.round(R * np.cos(th)).astype(int)
    score = np.zeros((y1 - y0, x1 - x0))
    for dy, dx in zip(dys, dxs):
        score += np.roll(np.roll(DARKF, -dy, axis=0), -dx, axis=1)[y0:y1, x0:x1]
    return score / n

def inner_fraction(cy, cx, r):
    yy, xx = np.mgrid[cy - r:cy + r + 1, cx - r:cx + r + 1]
    m = (yy - cy) ** 2 + (xx - cx) ** 2 <= r * r
    return float(DARKF[yy[m], xx[m]].mean())

def detect_panel(name):
    rb, cb, aoff, yvals, yscale, xvals, xscale, R, ir, letter, xvar = PANELS[name]
    fr = FRAMES[name]
    y0 = max(rb[0], int(min(fr["ypos"])) - 320)
    y1 = fr["ax_row"] - 1
    x0 = fr["ax_col"] + 2
    x1 = min(DARK.shape[1], fr["ax_right"] + 30)
    score = ring_score_map(y0, y1, x0, x1, R)
    mx = ndimage.maximum_filter(score, size=int(2 * R) + 1)
    cand = [(int(p[0]) + y0, int(p[1]) + x0, float(score[p[0], p[1]]))
            for p in np.argwhere((score == mx) & (score >= 0.50))]
    cand.sort(key=lambda c: -c[2])
    minsep = 2 * R - 5
    kept = []
    for cy, cx, s in cand:
        if all((cy - q["cy"]) ** 2 + (cx - q["cx"]) ** 2 > minsep ** 2 for q in kept):
            kept.append({"cy": cy, "cx": cx, "score": s})
    # data-range filter, in transformed space, ticks extended by 12%
    xt = [fr["calx_t"](p) for p in fr["xpos"]]; yt = [fr["caly_t"](p) for p in fr["ypos"]]
    xlo_t, xhi_t = min(xt) - 0.12 * (max(xt) - min(xt)), max(xt) + 0.12 * (max(xt) - min(xt))
    ylo_t, yhi_t = min(yt) - 0.12 * (max(yt) - min(yt)), max(yt) + 0.12 * (max(yt) - min(yt))
    lx0, lx1, ly0, ly1 = LETTER_BOXES[name]
    out = []
    for p in kept:
        xv_t, yv_t = fr["calx_t"](p["cx"]), fr["caly_t"](p["cy"])
        if not (xlo_t <= xv_t <= xhi_t and ylo_t <= yv_t <= yhi_t):
            continue
        if name in ("b", "c") and p["cx"] < fr["ax_col"] + 18:
            continue  # axis-line / tick-stub artifact strip
        if lx0 <= p["cx"] <= lx1 and ly0 <= p["cy"] <= ly1:
            continue  # panel letter
        fill = inner_fraction(p["cy"], p["cx"], ir)
        p["fill"] = fill
        p["symbol"] = "filled circle" if fill >= 0.5 else "open circle"
        p["detection"] = "ring detection"
        if 0.25 < fill < 0.5:
            p["note"] = "ambiguous fill fraction %.2f; classified by the nearer bound, see adjudication review" % fill
        p["x_value"] = fr["calx"](p["cx"]); p["y_value"] = fr["caly"](p["cy"])
        out.append(p)
    return out

POINTS = {name: detect_panel(name) for name in PANELS}

# ---------------------------------------------------------------- crosses
def plus_score(cy, cx):
    h = DARKF[cy, cx - 12:cx - 3].mean() + DARKF[cy, cx + 4:cx + 13].mean()
    v = DARKF[cy - 12:cy - 3, cx].mean() + DARKF[cy + 4:cy + 13, cx].mean()
    diag = 0.0
    for dy, dx in [(-8, -8), (-8, 8), (8, -8), (8, 8)]:
        diag += DARKF[cy + dy - 2:cy + dy + 3, cx + dx - 2:cx + dx + 3].mean()
    return (h + v) / 2 - diag / 4

CROSS_ROWS = []
for _name, centres in CROSSES.items():
    _fr = FRAMES[_name]
    for (cy, cx) in centres:
        s = plus_score(cy, cx)
        assert s >= 0.85, (_name, cy, cx, s)
        xv, yv = _fr["calx"](cx), _fr["caly"](cy)
        sex = "Male" if abs(xv - 175) < abs(xv - 161) else "Female"
        CROSS_ROWS.append(dict(panel=_name, cy=cy, cx=cx, x_value=xv, y_value=yv, sex=sex))

# ---------------------------------------------------------------- adjudications
def apply_adjudications():
    if not os.path.exists(ADJ_CSV):
        return
    with open(ADJ_CSV, newline="") as f:
        rows = list(csv.DictReader(f))
    for row in rows:
        pts = POINTS[row["panel"]]
        fr = FRAMES[row["panel"]]
        x, y = int(row["x_px"]), int(row["y_px"])
        if row["action"] == "drop":
            best, bd = None, 1e9
            for p in pts:
                if p["symbol"] == row["symbol"]:
                    dd = math.hypot(p["cx"] - x, p["cy"] - y)
                    if dd < bd: bd, best = dd, p
            assert best is not None and bd <= 10.0, (row, bd)
            pts.remove(best)
        elif row["action"] == "add":
            fill = inner_fraction(y, x, PANELS[row["panel"]][8])
            pts.append({"cy": y, "cx": x, "symbol": row["symbol"],
                        "detection": "visual adjudication", "fill": fill,
                        "x_value": fr["calx"](x), "y_value": fr["caly"](y),
                        "note": row["reason"]})
        else:
            raise ValueError(row["action"])

apply_adjudications()

# ---------------------------------------------------------------- outputs
CAPTION = ("The number of neocortical neurons in the human brain. a: Total neuron "
           "number as a function of age (linear scale) in males (solid circles) and "
           "females (open circles). The two regression lines are indicated. "
           "b: Neuron number in relation to body height in males. c: Neuron number "
           "in relation to body height in females. The mean values (crosses) for "
           "each sex are shown in both b and c. The distance between the bivariate "
           "means indicates the concomitant sex differences in neuron number and "
           "body height. The two axes are in nonequidistant logarithmic scales.")
METHOD = ("Constructed snapshot: the figure page of the publisher PDF is a single "
          "1-bit raster image (2051 x 971 px) with no vector layer, digitized from "
          "the pixels. Glyph centres are local maxima of a ring score (the fraction "
          "of dark samples on a circle of the glyphs' outline radius: 8.5 px in "
          "panel a, 6 px in panels b and c); filled and open circles are told apart "
          "by the darkness of the inner disk. Calibration is piecewise-linear "
          "through the printed tick marks detected per panel, in log10 for every "
          "axis except panel a's age axis, which is linear (see the calibrations "
          "file; the tick spacing proves the scales). The printed regression lines "
          "of panel a are not digitized. The printed mean crosses of panels b and c "
          "are frozen as context rows (row_type 'mean_cross'), not as data points. "
          "Points are unlabelled: no subject identity is claimed; each brain's "
          "neuron number appears once in panel a and once in panel b or c.")

def units_text(name):
    rb, cb, aoff, yvals, yscale, xvals, xscale, R, ir, letter, xvar = PANELS[name]
    if letter == "a":
        return ("Panel a: x axis Age (years), linear scale, ticks 0 to 100; "
                "y axis Neocortical Neurons, 10^9, logarithmic scale, ticks "
                "15, 20, 25, 30 (nonequidistant spacing as printed). Solid "
                "circles are males, open circles are females.")
    sex = "males" if letter == "b" else "females"
    return (f"Panel {letter} ({sex}): x axis Body Height, cm, logarithmic scale, "
            f"ticks 140 to 190; y axis Neocortical Neurons, 10^9, logarithmic "
            f"scale, ticks 15, 20, 25, 30. The two crosses are the printed "
            f"bivariate means of the two sexes (frozen as context rows).")

def fmt(v, nd):
    s = f"{round(float(v), nd):.{nd}f}".rstrip("0").rstrip(".")
    return s if s else "0"

def build_snapshot_rows():
    rows = []
    rid = [0]
    def nid():
        rid[0] += 1
        return f"r{rid[0]:04d}"
    base = [""] * 17
    r = base.copy(); r[0] = nid(); r[1] = "caption"; r[16] = "Figure 2. " + CAPTION
    rows.append(r)
    for name in PANELS:
        r = base.copy(); r[0] = nid(); r[1] = "units"; r[16] = units_text(name)
        rows.append(r)
    r = base.copy(); r[0] = nid(); r[1] = "method"; r[16] = METHOD
    rows.append(r)
    for cr in CROSS_ROWS:
        rb, cb, aoff, yvals, yscale, xvals, xscale, R, ir, letter, xvar = PANELS[cr["panel"]]
        r = base.copy()
        r[0] = nid(); r[1] = "mean_cross"; r[2] = "Figure 2"; r[3] = letter
        r[4] = "Neocortex"; r[5] = "Neuron number vs body height"
        r[6] = cr["sex"] + " mean (printed cross)"; r[7] = "Homo sapiens"
        r[8] = "cross"; r[9] = "printed mean cross"
        r[10] = str(cr["cx"]); r[11] = str(cr["cy"])
        r[12] = fmt(cr["x_value"], 2); r[13] = "cm"
        r[14] = fmt(cr["y_value"], 3); r[15] = "billion cells"
        r[16] = "printed bivariate mean of the %s sample; not a data point" % cr["sex"].lower()
        rows.append(r)
    series_order = {"filled circle": 0, "open circle": 1}
    for name in PANELS:
        rb, cb, aoff, yvals, yscale, xvals, xscale, R, ir, letter, xvar = PANELS[name]
        pts = sorted(POINTS[name],
                     key=lambda p: (series_order[p["symbol"]], p["x_value"], p["y_value"]))
        for p in pts:
            if letter == "a":
                series = "Males" if p["symbol"] == "filled circle" else "Females"
            else:
                series = "Males" if letter == "b" else "Females"
            r = base.copy()
            r[0] = nid(); r[1] = "data"; r[2] = "Figure 2"; r[3] = letter
            r[4] = "Neocortex"; r[5] = "Neuron number vs " + ("age" if letter == "a" else "body height")
            r[6] = series; r[7] = "Homo sapiens"
            r[8] = p["symbol"]; r[9] = p["detection"]
            r[10] = str(p["cx"]); r[11] = str(p["cy"])
            r[12] = fmt(p["x_value"], 2); r[13] = "years" if letter == "a" else "cm"
            r[14] = fmt(p["y_value"], 3); r[15] = "billion cells"
            r[16] = p.get("note", "")
            rows.append(r)
    return rows

def build_calib_rows():
    rows = []
    for name in PANELS:
        rb, cb, aoff, yvals, yscale, xvals, xscale, R, ir, letter, xvar = PANELS[name]
        fr = FRAMES[name]
        for axis, vals, pos, scale, dev in (
                ("y", yvals, fr["ypos"], yscale, fr["devy"]),
                ("x", xvals, fr["xpos"], xscale, fr["devx"])):
            rows.append(["Figure 2", letter, axis,
                         "piecewise linear through detected tick marks (%s scale)"
                         % ("log10" if scale == "log10" else "linear"),
                         ";".join(str(v) for v in vals),
                         ";".join(fmt(v, 1) for v in pos),
                         fmt(dev, 4)])
    return rows

def write_frozen(path, header, rows):
    buf = io.StringIO()
    w = csv.writer(buf, lineterminator="\n")
    w.writerow(header)
    w.writerows(rows)
    content = buf.getvalue()
    if os.path.exists(path):
        with open(path, newline="") as f:
            if f.read() == content:
                print(f"{os.path.basename(path)}: unchanged, already frozen")
                return
        raise SystemExit(f"{path} exists and differs -- refusing to overwrite a frozen output")
    with open(path, "w", newline="") as f:
        f.write(content)
    print(f"{os.path.basename(path)}: wrote {len(rows)} rows")

if __name__ == "__main__":
    write_frozen(SNAPSHOT_CSV,
                 ["record_id", "row_type", "figure", "panel", "structure", "measure",
                  "series_as_printed", "species_as_published", "plot_symbol", "detection",
                  "source_x_px", "source_y_px", "x_value", "x_unit", "y_value", "y_unit",
                  "note"],
                 build_snapshot_rows())
    write_frozen(CALIB_CSV,
                 ["figure", "panel", "axis", "method", "tick_values", "tick_positions_px",
                  "max_tick_deviation_from_straight_line_units"],
                 build_calib_rows())
    for name in PANELS:
        nf = sum(1 for p in POINTS[name] if p["symbol"] == "filled circle")
        no = sum(1 for p in POINTS[name] if p["symbol"] == "open circle")
        print(f"Figure 2 panel {name}: {len(POINTS[name])} points ({nf} filled, {no} open)")
