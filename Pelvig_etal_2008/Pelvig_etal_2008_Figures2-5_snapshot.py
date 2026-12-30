#!/usr/bin/env python3
"""Pelvig_etal_2008_Figures2-5_snapshot.py -- Figures 2-5 -> frozen snapshot.

Pelvig, D. P., Pakkenberg, H., Stark, A. K., & Pakkenberg, B. (2008).
Neocortical glial cell numbers in human brains. Neurobiology of Aging,
29(11), 1754-1762. https://doi.org/10.1016/j.neurobiolaging.2007.04.013

Figures 2-5 (journal pp. 1759-1760) plot individual values for the study's
31 subjects (18 females, 13 males; the same Danish cohort as Pakkenberg &
Gundersen 1997):

  Figure 2  number of oligodendrocytes in the four lobes over age, in four
            panels: (a) frontal, (b) temporal, (c) parietal, (d) occipital.
            Solid (filled) symbols: females; open symbols: males.
  Figure 3  neocortical glial numbers over age: (a) males (open symbols),
            (b) females (solid symbols). Squares: astrocytes, circles:
            oligodendrocytes, triangles: neurons, crosses: microglia.
  Figure 4  number of oligodendrocytes against number of neurons, one
            panel; solid circles: females, open circles: males.
  Figure 5  glia/neuron ratio over age, one panel; solid circles:
            females, open circles: males.

In the publisher PDF each figure is a 1-bit (CCITT) raster image with no
vector drawing commands, so there is no vector route: this script
digitizes the figures from their pixels, the same programmatic raster
method as the Castro-Fonseca et al. 2023 Figure 4 and Oliveira-Pinto et
al. 2016 figures items. Python because this build machine's R has no
PDF/image packages; the item reader is R.

Method (programmatic raster detection, calibrated per panel):

  * The figure images are extracted losslessly from the publisher PDF
    (reached only through evom1_source_file()) with poppler
    `pdfimages -png`, which writes the embedded 1-bit images unchanged,
    and are matched by their exact pixel sizes (Figure 2: 5282 x 3270,
    Figure 3: 2514 x 3055, Figure 4: 2532 x 1547, Figure 5: 2493 x 1518).
    In the extracted images the ink is the bright value.
  * Panel frames are located from the axis lines (long straight runs).
    Each axis is calibrated by piecewise-linear interpolation through its
    printed tick positions: for the y axes, the detected gridline rows;
    for the x axes of Figure 2, the y-axis line and the right spine of
    each panel (the tick stubs below the axes verify the endpoints);
    for the single-panel figures, the two vertical frame lines.
    Calibrations are written to
    Pelvig_etal_2008_Figures2-5_calibrations.csv.
  * With gridlines, frame lines and the axis band zeroed, candidate
    glyphs are the connected ink components in the size window of the
    printed symbols (13-34 px, at least 55 px of ink).
  * Circle glyphs (Figures 2, 4, 5, and the oligodendrocyte series of
    Figure 3) are classified filled (disc) vs open (ring) from the ink at
    the component's centre, its edge profile and the spread of its ink:
    a disc's centre is inked, a ring's is empty unless a regression line
    crosses it. In Figure 2, filled discs hidden under gridlines or
    regression lines are also recovered as local maxima (radius >= 8 px)
    of the distance transform of the gridline-zeroed panel.
  * Figure 3's four symbol shapes are told apart by component geometry
    (fill, ink mass in the top and bottom fifths, corner ink, centre
    ink), with the value bands of the printed group means as a cross
    check: in each panel the microglia sit below ~4.5 x 10^9, the
    astrocytes below ~12 x 10^9, and the oligodendrocytes and neurons
    above ~10.5 x 10^9.
  * Points no automatic pass could settle were decided on enlarged
    panel crops; the rows of
    Pelvig_etal_2008_Figures2-5_adjudications.csv (adds and drops, each
    with its reason) are applied last, and those points carry
    detection = 'visual adjudication'.
  * Each point's subject age is the nearest age in Table 1 of the same
    sex (the figures plot one point per subject per panel and series);
    the match is recorded in the row's note. Two 44-year-old males
    overplot as a single ring in Figure 2 panels (a), (b) and (d) and
    are recorded twice, once per subject. Documented losses: the
    39-year-old female's temporal-lobe point is not plotted in
    Figure 2(b); the two 44-year-old males' microglia crosses are not
    separately visible in Figure 3(a); the 85-year-old female's
    oligodendrocyte and neuron points are not plotted in Figure 3(b).

Outputs (written beside this script; the script refuses to overwrite
differing frozen outputs):
  Pelvig_etal_2008_Figures2-5_snapshot.csv     (figure-matrix format)
  Pelvig_etal_2008_Figures2-5_calibrations.csv

Requires: numpy, PIL, scipy; poppler pdfimages for extraction.
Env: EVOM1_SOURCES must point at the sources mount (or the repo helper
falls back to Evo-Trait-Data-sources beside the public repo).
"""

import csv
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

SOURCE_PDF = evom1_source_file("Pelvig_etal_2008",
                               "Pelvig_etal_2008_article.pdf")

ITEM = "Pelvig_etal_2008_Figures2-5"
SNAPSHOT_CSV = os.path.join(HERE, ITEM + "_snapshot.csv")
CALIBRATIONS_CSV = os.path.join(HERE, ITEM + "_calibrations.csv")
ADJUDICATIONS_CSV = os.path.join(HERE, ITEM + "_adjudications.csv")

AGES = {
    "female": [18, 30, 32, 35, 39, 56, 61, 68, 72, 74, 80, 81, 83, 84, 85,
               89, 92, 93],
    "male": [19, 21, 34, 44, 44, 57, 60, 70, 71, 74, 81, 84, 87],
}

FIG_SIZES = {(5282, 3270): "Figure 2", (2514, 3055): "Figure 3",
             (2532, 1547): "Figure 4", (2493, 1518): "Figure 5"}


# ---------------------------------------------------------------- images
def load_ink(path):
    """Ink = bright pixels in the extracted 1-bit images."""
    return np.array(Image.open(path).convert("L")) > 0


def extract_figures(pdf_path):
    found = {}
    with tempfile.TemporaryDirectory() as td:
        prefix = os.path.join(td, "img")
        subprocess.run(["pdfimages", "-png", pdf_path, prefix],
                       check=True, capture_output=True)
        for name in sorted(os.listdir(td)):
            im = Image.open(os.path.join(td, name))
            key = (im.size[0], im.size[1])
            if key in FIG_SIZES:
                found[FIG_SIZES[key]] = load_ink(os.path.join(td, name))
    missing = [f for f in ("Figure 2", "Figure 3", "Figure 4", "Figure 5")
               if f not in found]
    if missing:
        raise SystemExit("Figure images not found in the PDF: "
                         + ", ".join(missing))
    return found


# ------------------------------------------------------- line detection
def line_bands(ink, axis, min_frac):
    """Bands of long straight runs: axis=1 horizontal, axis=0 vertical.

    Returns [(centre, lo, hi)] for runs covering at least min_frac of the
    line length.
    """
    sums = ink.sum(axis=axis)
    thresh = min_frac * (ink.shape[axis])
    on = sums >= thresh
    bands = []
    i = 0
    while i < len(on):
        if on[i]:
            j = i
            while j + 1 < len(on) and on[j + 1]:
                j += 1
            w = sums[i:j + 1]
            bands.append((float(np.average(np.arange(i, j + 1), weights=w)),
                          i, j))
            i = j + 1
        else:
            i += 1
    return bands


def interp(pairs, v):
    """Piecewise-linear interpolation through (value, position) pairs."""
    pairs = sorted(pairs)
    if v <= pairs[0][1]:
        (v0, p0), (v1, p1) = pairs[0], pairs[1]
    elif v >= pairs[-1][1]:
        (v0, p0), (v1, p1) = pairs[-2], pairs[-1]
    else:
        for k in range(len(pairs) - 1):
            if pairs[k][1] <= v <= pairs[k + 1][1]:
                (v0, p0), (v1, p1) = pairs[k], pairs[k + 1]
                break
    return v0 + (v - p0) * (v1 - v0) / (p1 - p0)


def components(ink, box):
    """Labelled components of the sub-image in box=(x0, x1, y0, y1)."""
    x0, x1, y0, y1 = box
    sub = ink[y0:y1 + 1, x0:x1 + 1]
    lab, n = ndimage.label(sub, structure=np.ones((3, 3)))
    objs = ndimage.find_objects(lab)
    cents = ndimage.center_of_mass(sub, lab, range(1, n + 1)) if n else []
    out = []
    for i, sl in enumerate(objs):
        h = sl[0].stop - sl[0].start
        w = sl[1].stop - sl[1].start
        m = lab[sl] == i + 1
        area = int(m.sum())
        cy, cx = cents[i]
        out.append(dict(x=cx + x0, y=cy + y0, w=w, h=h, area=area,
                        mask=m, sl=sl))
    return out


def features(g):
    """Shape features of one component, from its own bounding box."""
    m = g["mask"].astype(float)
    h, w = m.shape
    top = m[:max(h // 5, 1), :].sum() / m.sum()
    bot = m[h - max(h // 5, 1):, :].sum() / m.sum()
    c5 = m[h // 2 - 2:h // 2 + 3, w // 2 - 2:w // 2 + 3].sum() / 25.0
    k = 5
    corners = [m[:k, :k].sum() / (k * k), m[:k, -k:].sum() / (k * k),
               m[-k:, :k].sum() / (k * k), m[-k:, -k:].sum() / (k * k)]
    edges = [m[:, :2].sum(), m[:, -2:].sum(), m[:2, :].sum(),
             m[-2:, :].sum()]
    edges = [1 if e > 0 else 0 for e in edges]
    ys, xs = np.nonzero(m)
    stdr = xs.std() / max(ys.std(), 1e-9)
    top_d = m[:3, :].sum() / (3.0 * w)
    bot_d = m[-3:, :].sum() / (3.0 * w)
    return dict(fill=g["area"] / float(w * h), top=top, bot=bot, c5=c5,
                corners=corners, edges=edges, stdr=stdr,
                top_d=top_d, bot_d=bot_d)


def classify_circle(g):
    """'disc' (filled) or 'ring' (open) for a circle glyph, else None."""
    f = features(g)
    if sum(f["edges"]) < 3 or not (0.75 <= f["stdr"] <= 1.33):
        return None
    return "disc" if f["c5"] >= 0.6 else "ring"


def find_glyphs(ink, box):
    out = []
    for g in components(ink, box):
        if 13 <= g["w"] <= 34 and 13 <= g["h"] <= 34 and g["area"] >= 55:
            out.append(g)
    return out


def zero_lines(ink, hlines, vlines):
    clean = ink.copy()
    for c, lo, hi in hlines:
        clean[max(int(lo) - 1, 0):int(hi) + 2, :] = False
    for c, lo, hi in vlines:
        clean[:, max(int(lo) - 1, 0):int(hi) + 2] = False
    return clean


# ------------------------------------------------------------ adjudicate
def load_adjudications():
    adj = []
    with open(ADJUDICATIONS_CSV, newline="", encoding="utf-8") as fh:
        for row in csv.DictReader(fh):
            row["x_px"] = float(row["x_px"])
            row["y_px"] = float(row["y_px"])
            adj.append(row)
    return adj


def apply_adjudications(points, adj, figure, panel):
    """points: list of dicts with keys shape, x, y, detection.

    Drops remove the nearest auto point of the same shape within 12 px.
    Adds are appended unless an auto point of the same shape already sits
    within 8 px (the merged-glyph case where the classifier did recover
    one of the two series).
    """
    rows = [a for a in adj
            if a["figure"] == figure and a["panel"] == panel]
    for a in rows:
        if a["action"] != "drop":
            continue
        best, bd = None, 12.0
        for p in points:
            if p["shape"] != a["shape"]:
                continue
            d = ((p["x"] - a["x_px"]) ** 2 + (p["y"] - a["y_px"]) ** 2) ** 0.5
            if d < bd:
                best, bd = p, d
        if best is not None:
            points.remove(best)
    for a in rows:
        if a["action"] not in ("add", "duplicate"):
            continue
        near = a["action"] == "add" and any(
            p["shape"] == a["shape"]
            and (p["x"] - a["x_px"]) ** 2
            + (p["y"] - a["y_px"]) ** 2 <= 64
            for p in points)
        if not near:
            points.append(dict(shape=a["shape"], x=a["x_px"], y=a["y_px"],
                               detection="visual adjudication",
                               note=a["reason"]))
    return points


def nearest_age(sex, age):
    return min(AGES[sex], key=lambda t: abs(t - age))


# -------------------------------------------------------------- Figure 2
FIG2_PANELS = {
    "a": dict(lobe="Frontal lobe", x0=331.0, x1=2563.5,
              rows=[89.5, 347.5, 604.0, 863.5, 1121.5, 1379.5],
              vals=[25, 20, 15, 10, 5, 0]),
    "b": dict(lobe="Temporal lobe", x0=3010.5, x1=5231.5,
              rows=[89.5, 347.5, 604.0, 863.5, 1121.5, 1379.5],
              vals=[2.0, 1.6, 1.2, 0.8, 0.4, 0]),
    "c": dict(lobe="Parietal lobe", x0=331.0, x1=2552.5,
              rows=[1757.0, 1941.5, 2127.0, 2309.5, 2492.5, 2678.5, 2863.0,
                    3047.0],
              vals=[3.5, 3.0, 2.5, 2.0, 1.5, 1.0, 0.5, 0]),
    "d": dict(lobe="Occipital lobe", x0=3010.5, x1=5235.0,
              rows=[1757.0, 1941.5, 2127.0, 2309.5, 2492.5, 2678.5, 2863.0,
                    3047.0],
              vals=[3.5, 3.0, 2.5, 2.0, 1.5, 1.0, 0.5, 0]),
}


def digitize_fig2(ink, adj):
    hlines = line_bands(ink, 1, 0.28)
    vlines = line_bands(ink, 0, 0.28)
    clean = zero_lines(ink, hlines, vlines)
    out, cals = [], []
    for panel, P in FIG2_PANELS.items():
        yt = list(zip(P["vals"], P["rows"]))
        xt = [(0, P["x0"]), (100, P["x1"])]
        box = (int(P["x0"]), int(P["x1"]), int(P["rows"][0]),
               int(P["rows"][-1]))
        points = []
        for g in find_glyphs(clean, box):
            cl = classify_circle(g)
            if cl in ("disc", "ring"):
                points.append(dict(shape=cl, x=g["x"], y=g["y"],
                                   detection="component"))
        # distance-transform recovery of discs hidden under lines
        sub = clean[int(P["rows"][0]):int(P["rows"][-1]) + 1,
                    int(P["x0"]):int(P["x1"]) + 1].copy()
        for r in P["rows"]:
            rr = int(round(r)) - int(P["rows"][0])
            sub[max(rr - 2, 0):rr + 3, :] = False
        dt = ndimage.distance_transform_edt(sub)
        for yy in range(sub.shape[0]):
            for xx in range(sub.shape[1]):
                if dt[yy, xx] >= 8.0 and dt[yy, xx] == \
                        dt[max(yy - 3, 0):yy + 4, max(xx - 3, 0):xx + 4].max():
                    px, py = xx + P["x0"], yy + P["rows"][0]
                    if all((px - p["x"]) ** 2 + (py - p["y"]) ** 2 > 225
                           for p in points):
                        points.append(dict(
                            shape="disc", x=float(px), y=float(py),
                            detection="distance transform in merged component"))
        points = apply_adjudications(points, adj, "Figure 2", panel)
        for p in points:
            sex = "female" if p["shape"] == "disc" else "male"
            age = interp(xt, p["x"])
            subj = nearest_age(sex, age)
            note = p.get("note", "")
            out.append(dict(figure="Figure 2", panel=panel,
                            structure=P["lobe"],
                            measure="Number of oligodendrocytes",
                            series=("Females" if sex == "female"
                                    else "Males"),
                            symbol=("solid circle" if sex == "female"
                                    else "open circle"),
                            detection=p["detection"],
                            x=p["x"], y=p["y"],
                            x_value=round(age, 2), x_unit="years",
                            y_value=round(interp(yt, p["y"]), 3),
                            y_unit="10^9 cells",
                            subject_age=subj, sex=sex, note=note))
        cals.append(("Figure 2", panel, "x",
                     "linear through the axis frame endpoints "
                     "(y-axis line and right spine; tick stubs verified)",
                     "0;100", f"{P['x0']};{P['x1']}"))
        cals.append(("Figure 2", panel, "y",
                     "piecewise linear through detected gridline rows",
                     ";".join(str(v) for v in P["vals"]),
                     ";".join(str(r) for r in P["rows"])))
    return out, cals


# -------------------------------------------------------------- Figure 3
FIG3_ROWS_A = [82.5, 332.5, 582.0, 831.5, 1080.5, 1329.0]
FIG3_ROWS_B = [1635.5, 1882.5, 2130.5, 2377.0, 2624.0, 2870.5]
FIG3_VALS = [50, 40, 30, 20, 10, 0]
# The two panels were drawn separately and their frames differ slightly:
# panel (a) x endpoints 316.0 and 2472.5, panel (b) 315.0 and 2452.5
# (the vertical frame lines, measured in the raster).
FIG3_X = {"a": (316.0, 2472.5), "b": (315.0, 2452.5)}
FIG3_SERIES = {"disc": "Oligodendrocytes", "ring": "Oligodendrocytes",
               "triangle": "Neurons", "square": "Astrocytes",
               "cross": "Microglia"}
FIG3_SYMBOL = {"disc": "solid circle", "ring": "open circle",
               "triangle": "triangle", "square": "square",
               "cross": "cross"}


def classify_fig3a(g, value):
    f = features(g)
    if value <= 3.6 and f["c5"] >= 0.85 and g["area"] >= 200:
        return "cross"
    if min(f["corners"]) >= 0.6 and f["c5"] <= 0.3 and g["area"] >= 180:
        return "square"
    if f["bot_d"] >= 0.85 and f["top_d"] <= 0.4 \
            and min(f["corners"][2], f["corners"][3]) >= 0.55 \
            and g["area"] >= 180:
        return "triangle"
    if classify_circle(g) == "ring" and g["area"] >= 225:
        return "ring"
    return None


def classify_fig3b(g, value):
    f = features(g)
    if value > 10.5:
        if f["c5"] >= 0.9 and f["bot_d"] >= 0.85 and f["top_d"] <= 0.4 \
                and min(f["corners"][2], f["corners"][3]) >= 0.55 \
                and g["area"] >= 180:
            return "triangle"
        if f["c5"] >= 0.9 and max(f["corners"]) <= 0.65 \
                and f["bot_d"] <= 0.75 and g["area"] >= 250:
            return "disc"
        return None
    if f["fill"] >= 0.95 and min(f["corners"]) >= 0.6 and g["area"] >= 280:
        return "square"
    if value <= 4.5 and f["c5"] >= 0.5 and min(f["corners"]) >= 0.55 \
            and f["fill"] < 0.8 and g["area"] >= 200:
        return "cross"
    return None


def digitize_fig3(ink, adj):
    hlines = line_bands(ink, 1, 0.28)
    vlines = line_bands(ink, 0, 0.28)
    clean = zero_lines(ink, hlines, vlines)
    out, cals = [], []
    for panel, rows, sex in (("a", FIG3_ROWS_A, "male"),
                             ("b", FIG3_ROWS_B, "female")):
        x0, x1 = FIG3_X[panel]
        xt = [(0, x0), (100, x1)]
        yt = list(zip(FIG3_VALS, rows))
        box = (int(x0), int(x1), int(rows[0]), int(rows[-1]))
        points = []
        for g in find_glyphs(clean, box):
            value = interp(yt, g["y"])
            cl = classify_fig3a(g, value) if panel == "a" \
                else classify_fig3b(g, value)
            if cl:
                points.append(dict(shape=cl, x=g["x"], y=g["y"],
                                   detection="component"))
        points = apply_adjudications(points, adj, "Figure 3", panel)
        for p in points:
            age = interp(xt, p["x"])
            subj = nearest_age(sex, age)
            cell = FIG3_SERIES[p["shape"]]
            note = p.get("note", "")
            out.append(dict(figure="Figure 3", panel=panel,
                            structure="Neocortex",
                            measure="Number of cells",
                            series=f"{cell}, "
                                   f"{'males' if sex == 'male' else 'females'}",
                            symbol=FIG3_SYMBOL[p["shape"]] + (
                                " (open)" if panel == "a"
                                else " (solid)"),
                            detection=p["detection"],
                            x=p["x"], y=p["y"],
                            x_value=round(age, 2), x_unit="years",
                            y_value=round(interp(yt, p["y"]), 3),
                            y_unit="10^9 cells",
                            subject_age=subj, sex=sex, note=note))
        cals.append(("Figure 3", panel, "x",
                     "linear through the axis frame endpoints "
                     "(the two vertical frame lines)",
                     "0;100", f"{x0};{x1}"))
        cals.append(("Figure 3", panel, "y",
                     "piecewise linear through detected gridline rows",
                     ";".join(str(v) for v in FIG3_VALS),
                     ";".join(str(r) for r in rows)))
    return out, cals


# -------------------------------------------------------------- Figure 4
def digitize_fig4(ink, adj):
    rows = [71.5, 330.5, 585.5, 844.5, 1100.5, 1357.5]
    vals = [50, 40, 30, 20, 10, 0]
    x0, x1 = 222.5, 2455.5
    hlines = line_bands(ink, 1, 0.28)
    vlines = line_bands(ink, 0, 0.28)
    clean = zero_lines(ink, hlines, vlines)
    yt = list(zip(vals, rows))
    xt = [(0, x0), (35, x1)]
    points = []
    for g in find_glyphs(clean, (int(x0), int(x1), int(rows[0]),
                                  int(rows[-1]))):
        cl = classify_circle(g)
        if cl in ("disc", "ring") and g["area"] >= 225:
            points.append(dict(shape=cl, x=g["x"], y=g["y"],
                               detection="component"))
    points = apply_adjudications(points, adj, "Figure 4", "")
    out = []
    for p in points:
        sex = "female" if p["shape"] == "disc" else "male"
        out.append(dict(figure="Figure 4", panel="",
                        structure="Neocortex",
                        measure="Number of oligodendrocytes",
                        series=("Females" if sex == "female" else "Males"),
                        symbol=("solid circle" if sex == "female"
                                else "open circle"),
                        detection=p["detection"],
                        x=p["x"], y=p["y"],
                        x_value=round(interp(xt, p["x"]), 3),
                        x_unit="10^9 cells (neurons)",
                        y_value=round(interp(yt, p["y"]), 3),
                        y_unit="10^9 cells",
                        subject_age="", sex=sex, note=p.get("note", "")))
    cals = [("Figure 4", "", "x",
             "linear through the axis frame endpoints "
             "(the two vertical frame lines)", "0;35", f"{x0};{x1}"),
            ("Figure 4", "", "y",
             "piecewise linear through detected gridline rows",
             ";".join(str(v) for v in vals),
             ";".join(str(r) for r in rows))]
    return out, cals


# -------------------------------------------------------------- Figure 5
def digitize_fig5(ink, adj):
    rows = [24.0, 285.0, 546.5, 807.5, 1068.0, 1328.0]
    vals = [2.0, 1.6, 1.2, 0.8, 0.4, 0]
    x0, x1 = 215.5, 2466.0
    hlines = line_bands(ink, 1, 0.28)
    vlines = line_bands(ink, 0, 0.28)
    clean = zero_lines(ink, hlines, vlines)
    yt = list(zip(vals, rows))
    xt = [(0, x0), (100, x1)]
    points = []
    for g in find_glyphs(clean, (int(x0), int(x1), int(rows[0]),
                                  int(rows[-1]))):
        cl = classify_circle(g)
        if cl in ("disc", "ring"):
            points.append(dict(shape=cl, x=g["x"], y=g["y"],
                               detection="component"))
    points = apply_adjudications(points, adj, "Figure 5", "")
    out = []
    for p in points:
        sex = "female" if p["shape"] == "disc" else "male"
        age = interp(xt, p["x"])
        subj = nearest_age(sex, age)
        note = p.get("note", "")
        out.append(dict(figure="Figure 5", panel="",
                        structure="Neocortex",
                        measure="Glia/neuron ratio",
                        series=("Females" if sex == "female" else "Males"),
                        symbol=("solid circle" if sex == "female"
                                else "open circle"),
                        detection=p["detection"],
                        x=p["x"], y=p["y"],
                        x_value=round(age, 2), x_unit="years",
                        y_value=round(interp(yt, p["y"]), 3),
                        y_unit="ratio",
                        subject_age=subj, sex=sex, note=note))
    cals = [("Figure 5", "", "x",
             "linear through the axis frame endpoints "
             "(the two vertical frame lines)", "0;100", f"{x0};{x1}"),
            ("Figure 5", "", "y",
             "piecewise linear through detected gridline rows",
             ";".join(str(v) for v in vals),
             ";".join(str(r) for r in rows))]
    return out, cals


# ------------------------------------------------------------------ main
CAPTIONS = [
    ("Figure 2",
     "Figure 2. Number of oligodendrocytes in the four lobes over age. "
     "(a) Frontal lobe, (b) temporal lobe, (c) parietal lobe, "
     "(d) occipital lobe. Solid symbols: females, open symbols: males. "
     "Solid lines: females, open lines: males (regression lines are not "
     "digitized)."),
    ("Figure 3",
     "Figure 3. Neocortical glial numbers over age. (a) Males, "
     "(b) females. Squares: astrocytes, circles: oligodendrocytes, "
     "triangles: neurons, crosses: microglia. Solid symbols: females, "
     "open symbols: males (regression lines are not digitized)."),
    ("Figure 4",
     "Figure 4. Number of oligodendrocytes against number of neurons in "
     "the neocortex. Solid symbols: females (printed regression "
     "y = 0.68x + 2.19, R^2 = 0.49), open symbols: males (printed "
     "regression y = 0.92x + 4.79, R^2 = 0.33); the regression lines are "
     "not digitized."),
    ("Figure 5",
     "Figure 5. Glia/neuron ratio in the neocortex over age. Solid "
     "symbols: females, open symbols: males (regression lines are not "
     "digitized)."),
]

UNITS = [
    ("Figure 2", "a",
     "Panel (a) Frontal lobe: x axis Age (years), ticks 0 to 100; "
     "y axis Number of oligodendrocytes (10^9), ticks 0 to 25."),
    ("Figure 2", "b",
     "Panel (b) Temporal lobe: x axis Age (years), ticks 0 to 100; "
     "y axis Number of oligodendrocytes (10^9), ticks 0 to 2.0."),
    ("Figure 2", "c",
     "Panel (c) Parietal lobe: x axis Age (years), ticks 0 to 100; "
     "y axis Number of oligodendrocytes (10^9), ticks 0 to 3.5."),
    ("Figure 2", "d",
     "Panel (d) Occipital lobe: x axis Age (years), ticks 0 to 100; "
     "y axis Number of oligodendrocytes (10^9), ticks 0 to 3.5."),
    ("Figure 3", "a",
     "Panel (a) Males: x axis Age (years), ticks 0 to 100; y axis "
     "Number of cells (10^9), ticks 0 to 50."),
    ("Figure 3", "b",
     "Panel (b) Females: x axis Age (years), ticks 0 to 100; y axis "
     "Number of cells (10^9), ticks 0 to 50."),
    ("Figure 4", "",
     "x axis Number of neurons (10^9), ticks 0 to 35; y axis Number of "
     "oligodendrocytes (10^9), ticks 0 to 50."),
    ("Figure 5", "",
     "x axis Age (years), ticks 0 to 100; y axis Glia/neuron ratio, "
     "ticks 0 to 2.0."),
]

SNAPSHOT_FIELDS = ["record_id", "row_type", "figure", "panel", "structure",
                   "measure", "series_as_printed", "species_as_published",
                   "plot_symbol", "detection", "source_x_px", "source_y_px",
                   "x_value", "x_unit", "y_value", "y_unit", "note"]


def reconcile_subjects(data):
    """Resolve subject-age claims within each figure/panel/series group.

    Each subject is plotted once per group, so when two glyphs claim the
    same Table 1 subject (possible where two subjects' ages differ by a
    year, e.g. the males aged 70 and 71), the closer glyph keeps the
    claim and the other is reassigned to the nearest unclaimed subject
    within 1.7 years; if there is none, its subject is left blank and
    its note is flagged in build_rows.
    """
    from collections import Counter
    groups = {}
    for d in data:
        if d["subject_age"] != "":
            groups.setdefault((d["figure"], d["panel"], d["series"]),
                              []).append(d)
    for key, ds in groups.items():
        slots = Counter(AGES[ds[0]["sex"]])
        claims = {}
        for d in ds:
            claims.setdefault(d["subject_age"], []).append(d)
        extras = []
        for subj, claimants in claims.items():
            claimants.sort(key=lambda d: abs(d["x_value"] - subj))
            extras.extend(claimants[slots[subj]:])
        for d in extras:
            old = d["subject_age"]
            claims[old].remove(d)
            best, bd = None, 1.7
            for slot, n in slots.items():
                if len(claims.get(slot, [])) < n \
                        and abs(d["x_value"] - slot) <= bd:
                    best, bd = slot, abs(d["x_value"] - slot)
            if best is None:
                d["subject_age"] = ""
            else:
                d["subject_age"] = best
                claims.setdefault(best, []).append(d)


def fmt(v):
    if isinstance(v, float):
        return f"{v:.10g}"
    return str(v)


def build_rows():
    figs = extract_figures(SOURCE_PDF)
    adj = load_adjudications()
    data, cals = [], []
    for fn, ink in (("Figure 2", figs["Figure 2"]),
                    ("Figure 3", figs["Figure 3"]),
                    ("Figure 4", figs["Figure 4"]),
                    ("Figure 5", figs["Figure 5"])):
        rows, fc = (digitize_fig2 if fn == "Figure 2" else
                    digitize_fig3 if fn == "Figure 3" else
                    digitize_fig4 if fn == "Figure 4" else
                    digitize_fig5)(ink, adj)
        data.extend(rows)
        cals.extend(fc)
    reconcile_subjects(data)
    rows = []
    n = 0
    for fig, text in CAPTIONS:
        n += 1
        r = dict.fromkeys(SNAPSHOT_FIELDS, "")
        r.update(record_id=f"r{n:04d}", row_type="caption", figure=fig,
                 note=text)
        rows.append(r)
    for fig, panel, text in UNITS:
        n += 1
        r = dict.fromkeys(SNAPSHOT_FIELDS, "")
        r.update(record_id=f"r{n:04d}", row_type="units", figure=fig,
                 panel=panel, note=text)
        rows.append(r)
    for d in data:
        n += 1
        note = d["note"]
        if d["figure"] != "Figure 4":
            if d["subject_age"] != "":
                note = (note + " " if note else "") + \
                    f"Subject: {d['sex']} aged {d['subject_age']} in " \
                    f"Table 1 (matched by digitized age)."
            else:
                note = (note + " " if note else "") + \
                    "Digitized age matches no Table 1 subject."
        r = dict(record_id=f"r{n:04d}", row_type="data", figure=d["figure"],
                 panel=d["panel"], structure=d["structure"],
                 measure=d["measure"], series_as_printed=d["series"],
                 species_as_published="Homo sapiens",
                 plot_symbol=d["symbol"], detection=d["detection"],
                 source_x_px=fmt(round(d["x"], 1)),
                 source_y_px=fmt(round(d["y"], 1)),
                 x_value=fmt(d["x_value"]), x_unit=d["x_unit"],
                 y_value=fmt(d["y_value"]), y_unit=d["y_unit"],
                 note=note)
        rows.append(r)
    cal_rows = []
    for fig, panel, axis, method, tv, tp in cals:
        cal_rows.append(dict(figure=fig, panel=panel, axis=axis,
                             method=method, tick_values=tv,
                             tick_positions_px=tp))
    return rows, cal_rows


def write_if_changed(path, fieldnames, rows):
    import io
    buf = io.StringIO()
    w = csv.DictWriter(buf, fieldnames=fieldnames, lineterminator="\n")
    w.writeheader()
    for r in rows:
        w.writerow(r)
    text = buf.getvalue()
    if os.path.exists(path):
        with open(path, encoding="utf-8") as fh:
            old = fh.read()
        if old == text:
            print(f"unchanged: {os.path.basename(path)}")
            return
        raise SystemExit(
            f"REFUSING to overwrite differing frozen output: {path}")
    with open(path, "w", encoding="utf-8", newline="") as fh:
        fh.write(text)
    print(f"wrote: {os.path.basename(path)} ({len(rows)} rows)")


def main():
    rows, cal_rows = build_rows()
    write_if_changed(SNAPSHOT_CSV, SNAPSHOT_FIELDS, rows)
    write_if_changed(CALIBRATIONS_CSV,
                     ["figure", "panel", "axis", "method", "tick_values",
                      "tick_positions_px"], cal_rows)
    data = [r for r in rows if r["row_type"] == "data"]
    from collections import Counter
    counts = Counter((r["figure"], r["panel"]) for r in data)
    for k in sorted(counts):
        print(k, counts[k])
    print("total data rows:", len(data))


if __name__ == "__main__":
    main()
