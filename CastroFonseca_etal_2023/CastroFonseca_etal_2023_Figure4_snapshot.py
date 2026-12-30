#!/usr/bin/env python3
"""CastroFonseca_etal_2023_Figure4_snapshot.py -- Figure 4 -> frozen snapshot.

Castro-Fonseca, E., et al. (2023). The influence of age and sex on the
absolute cell numbers of the human brain cerebral cortex. Cerebral Cortex,
33(13), 8654-8666. https://doi.org/10.1093/cercor/bhad148

Figure 4 (journal p. 8661) is a 5 x 2 grid of scatterplots: rows A) Cortex,
B) Frontal, C) Parietal, D) Temporal (excluding the medial temporal lobe),
E) Occipital; left column absolute cell numbers, right column density;
x axis age in years; symbols (all black) are circles = total cells,
stars = non-neuronal cells, triangles = neurons; one point per subject
(the points are not split by sex). In the publisher PDF the figure page is
a single raster image (1738 x 2450 px, ~300 dpi) with no vector drawing
commands, so there is no vector route: this script digitizes the figure
from its pixels. The build was first stopped for that reason; the
repository owner then authorised raster digitization for this item as a
separate step on 2026-12-21, the same method as the Oliveira-Pinto et al.
2016 figures item. Python because this build machine's R has no PDF/image
packages; the item reader is R.

Method (programmatic raster detection, calibrated per panel):

  * The figure image is extracted losslessly from the publisher PDF
    (reached only through evom1_source_file()): poppler `pdfimages -j`
    writes the embedded JPEG stream unchanged; where poppler is absent,
    PyMuPDF (fitz) returns the same stream -- both routes were verified
    to give identical pixels for this file.
  * Panel frames are located from the axis lines; the printed tick marks
    are detected in the raster (short stubs outside each axis) and each
    axis is calibrated by piecewise-linear interpolation through its
    ticks (Oliveira pattern, including the broken-segment rule; no
    segment of any axis here is broken). Calibrations are written to
    CastroFonseca_etal_2023_Figure4_calibrations.csv.
  * Candidate glyph centres are local maxima of a greyscale opening
    (disk radius 2) of the panel darkness, which removes the 2-3 px
    regression lines and gridlines while keeping glyph cores.
  * Glyph shape is classified with a shrinkage linear discriminant
    (alpha = 0.4) on the patch darkness over the union ink mask of three
    templates. The templates are averages of real glyphs mined from the
    figure itself (isolated disc components for circles; band-pure
    opening candidates of panels A and B, aligned iteratively, for stars
    and triangles); the classifier is trained on mined exemplars of the
    same three kinds (10-fold accuracy 0.95 on isolated glyphs). Each
    candidate is aligned to each class template in turn (masked
    correlation, +/-3 px) and scored on its own class-aligned patch.
  * A matching-pursuit pass then subtracts the accepted glyphs'
    templates (least-squares amplitudes) from the panel and re-runs
    candidate detection on the residual (up to 3 rounds), recovering
    glyphs merged into a neighbour's blob; those points carry
    detection = 'template in merged component'.
  * Points no automatic pass could settle were decided on enlarged
    panel crops; the rows of
    CastroFonseca_etal_2023_Figure4_adjudications.csv (adds and drops,
    each with its reason) are applied last, and those points carry
    detection = 'visual adjudication'.

Outputs (written beside this script; the script refuses to overwrite
differing frozen outputs):
  CastroFonseca_etal_2023_Figure4_snapshot.csv     (figure-matrix format)
  CastroFonseca_etal_2023_Figure4_calibrations.csv

Requires: numpy, PIL, scipy; poppler pdfimages or PyMuPDF for extraction.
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
from collections import deque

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

ITEM = "CastroFonseca_etal_2023_Figure4"
SNAPSHOT_CSV = os.path.join(SCRIPT_DIR, ITEM + "_snapshot.csv")
CALIB_CSV = os.path.join(SCRIPT_DIR, ITEM + "_calibrations.csv")
ADJ_CSV = os.path.join(SCRIPT_DIR, ITEM + "_adjudications.csv")
SOURCE_PDF = evom1_source_file("CastroFonseca_etal_2023",
                               "CastroFonseca_etal_2023_CerebralCortex.pdf")

# ---------------------------------------------------------------- image
def load_figure_image():
    """Extract the figure page's raster image losslessly. The figure is
    the PDF's only image of 1738 x 2450 px (journal p. 8661; the PDF also
    carries other plates, one of them larger in pixel count, so the size
    is matched exactly, not by rank)."""
    with tempfile.TemporaryDirectory() as td:
        try:
            subprocess.run(["pdfimages", "-j", SOURCE_PDF, os.path.join(td, "img")],
                           check=True, capture_output=True)
            for fn in sorted(os.listdir(td)):
                p = os.path.join(td, fn)
                try:
                    with Image.open(p) as im:
                        if (im.width, im.height) == (1738, 2450):
                            return np.asarray(im.convert("RGB"))
                except Exception:
                    pass
        except (subprocess.CalledProcessError, FileNotFoundError):
            pass
    import fitz  # PyMuPDF fallback: same embedded stream, identical pixels
    doc = fitz.open(SOURCE_PDF)
    for page in doc:
        for xref, *_ in page.get_images(full=True):
            info = doc.extract_image(xref)
            if (info["width"], info["height"]) == (1738, 2450):
                return np.asarray(Image.open(io.BytesIO(info["image"])).convert("RGB"))
    raise SystemExit("the 1738 x 2450 figure image was not found in the PDF")

IMG_RGB = load_figure_image()
IMG_GRAY = np.asarray(Image.fromarray(IMG_RGB).convert("L")).astype(float)
DARKNESS = 255.0 - IMG_GRAY
DARK = IMG_RGB.max(axis=2) < 110

# ---------------------------------------------------------------- calibration
def _lsq(pos, vals):
    p = np.array(pos, float); v = np.array(vals, float)
    A = np.vstack([p, np.ones_like(p)]).T
    (b, a), *_ = np.linalg.lstsq(A, v, rcond=None)
    return a, b, a + b * p - v

def make_calibrator(pos, vals):
    """Piecewise-linear interpolation through the tick marks. A segment
    whose pixels-per-unit deviates from the axis median by >40% is not
    used for interpolation (values in it are extrapolated from the
    nearest well-behaved segment). Returns (function, max deviation of
    the ticks from a single straight line, in axis units)."""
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

def axis_right(ax_row, ax_col):
    ext = 0; gap = 0
    for x in range(ax_col, DARK.shape[1]):
        if DARK[ax_row, x] or DARK[ax_row + 1, x]:
            ext += 1; gap = 0
        else:
            gap += 1
            if gap > 3: break
    return ax_col + ext - 1

def ytick_rows(ax_col, ylo, yhi):
    """Major y tick stubs extend left of the axis (~5 px); minor ticks
    are narrower (<=3 px) and are excluded by the width rule."""
    strip = DARK[ylo:yhi, ax_col - 8:ax_col]
    rowsum = strip.sum(axis=1)
    groups = []
    in_g = False
    for i, v in enumerate(rowsum):
        if v >= 3 and not in_g: s = i; in_g = True; mx = int(v)
        if in_g: mx = max(mx, int(v))
        if v < 3 and in_g:
            groups.append((s + ylo, i - 1 + ylo, mx)); in_g = False
    return [(a + b) / 2 for a, b, mx in groups if mx >= 4]

def xtick_cols(ax_row, xlo, xhi):
    """X tick stubs extend ~4 px below the axis; tick labels start lower
    and are excluded by the shallow strip."""
    strip = DARK[ax_row + 1:ax_row + 7, xlo:xhi]
    colsum = strip.sum(axis=0)
    groups = []
    in_g = False
    for i, v in enumerate(colsum):
        if v >= 3 and not in_g: s = i; in_g = True
        if v < 3 and in_g:
            groups.append((s + xlo, i - 1 + xlo)); in_g = False
    return [(a + b) / 2 for a, b in groups]

PANELS = {
    # key: (row band, col band, y tick values top->bottom, panel letter, measure)
    "A_abs": ((40, 490), (150, 760), [50, 40, 30, 20, 10, 0], "A", "Absolute numbers"),
    "A_den": ((40, 490), (960, 1560), [120, 100, 80, 60, 40, 20, 0], "A", "Density"),
    "B_abs": ((540, 990), (150, 760), [20, 18, 16, 14, 12, 10, 8, 6, 4, 2, 0], "B", "Absolute numbers"),
    "B_den": ((540, 990), (960, 1560), [120, 100, 80, 60, 40, 20, 0], "B", "Density"),
    "C_abs": ((1030, 1480), (150, 760), [12, 10, 8, 6, 4, 2, 0], "C", "Absolute numbers"),
    "C_den": ((1030, 1480), (960, 1560), [120, 100, 80, 60, 40, 20, 0], "C", "Density"),
    "D_abs": ((1520, 1970), (140, 740), [12, 10, 8, 6, 4, 2, 0], "D", "Absolute numbers"),
    "D_den": ((1520, 1970), (960, 1560), [140, 120, 100, 80, 60, 40, 20, 0], "D", "Density"),
    "E_abs": ((2010, 2450), (140, 740), [12, 10, 8, 6, 4, 2, 0], "E", "Absolute numbers"),
    "E_den": ((2010, 2450), (990, 1590), [140, 120, 100, 80, 60, 40, 20, 0], "E", "Density"),
}
XTICKS = [0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100]
STRUCTURE = {"A": "Cerebral cortex", "B": "Frontal lobe", "C": "Parietal lobe",
             "D": "Temporal lobe", "E": "Occipital lobe"}
SERIES = {"circle": "Total amount of cells", "star": "Non-neuronal cells",
          "triangle": "Neurons"}

FRAMES = {}
for _name, (rb, cb, yvals, _letter, _measure) in PANELS.items():
    _axc = find_axis(rb, cb, "v")
    _axr = find_axis(rb, cb, "h")
    _axright = axis_right(_axr, _axc)
    _ypos = ytick_rows(_axc, rb[0], _axr - 5)
    assert len(_ypos) == len(yvals) - 1, (_name, "y ticks", _ypos)
    _ypos = _ypos + [float(_axr)]
    _xpos = xtick_cols(_axr, _axc - 6, _axright + 4)
    assert len(_xpos) == 11, (_name, "x ticks", _xpos)
    _calx, _devx = make_calibrator(_xpos, XTICKS)
    _caly, _devy = make_calibrator(_ypos, yvals)
    FRAMES[_name] = dict(ax_col=_axc, ax_row=_axr, ax_right=_axright, top=_ypos[0],
                         calx=_calx, caly=_caly, xpos=_xpos, ypos=_ypos,
                         yvals=yvals, devx=_devx, devy=_devy)

# ---------------------------------------------------------------- glyph machinery
W = 23; H = W // 2

def patch(cy, cx, arr=None):
    a = DARKNESS if arr is None else arr
    p = a[cy - H:cy + H + 1, cx - H:cx + H + 1]
    return p if p.shape == (W, W) else None

def comps(mask, offy, offx):
    pts = set(zip(*[a.tolist() for a in np.nonzero(mask)]))
    out = []
    while pts:
        seed = pts.pop(); q = deque([seed]); ys = [seed[0]]; xs = [seed[1]]
        while q:
            y, x = q.popleft()
            for dy in (-1, 0, 1):
                for dx in (-1, 0, 1):
                    n = (y + dy, x + dx)
                    if n in pts:
                        pts.discard(n); q.append(n); ys.append(n[0]); xs.append(n[1])
        out.append((np.array(ys) + offy, np.array(xs) + offx))
    return out

def _in_range(fr, gy, gx):
    age = fr["calx"](gx); val = fr["caly"](gy)
    vmin, vmax = min(fr["yvals"]), max(fr["yvals"])
    return 12 <= age <= 92 and vmin - 0.07 * (vmax - vmin) <= val <= vmax + 0.07 * (vmax - vmin)

def opening_maxima(arr, fr, thresh):
    y0, y1 = int(fr["top"]) - 4, fr["ax_row"] - 1
    x0, x1 = fr["ax_col"] + 1, fr["ax_right"] + 2
    panel = arr[y0:y1, x0:x1]
    yy, xx = np.mgrid[-2:3, -2:3]
    fp = (yy ** 2 + xx ** 2) <= 5
    opened = ndimage.grey_opening(panel, footprint=fp)
    sm = ndimage.gaussian_filter(opened, 1.0)
    mx = ndimage.maximum_filter(sm, size=7)
    out = []
    for cy, cx in np.argwhere((sm == mx) & (sm > thresh)):
        gy, gx = int(cy) + y0, int(cx) + x0
        if _in_range(fr, gy, gx):
            out.append((gy, gx))
    return out

def masked_ncc(p, t, mask):
    a = p[mask] - p[mask].mean(); b = t[mask] - t[mask].mean()
    den = np.sqrt((a * a).sum() * (b * b).sum())
    return (a * b).sum() / den if den else -2.0

def align_on(arr, cy, cx, template, mask):
    best = (-2.0, 0, 0)
    for dy in range(-3, 4):
        for dx in range(-3, 4):
            p = patch(cy + dy, cx + dx, arr)
            if p is None: continue
            v = masked_ncc(p, template, mask)
            if v > best[0]: best = (v, dy, dx)
    return patch(cy + best[1], cx + best[2], arr), (cy + best[1], cx + best[2])

def _clean_circles():
    """Isolated disc components in every panel (circle exemplars)."""
    out = []
    for name, fr in FRAMES.items():
        sub = DARK[int(fr["top"]) + 2:fr["ax_row"] - 1, fr["ax_col"] + 2:fr["ax_right"] - 1]
        for ys, xs in comps(sub, int(fr["top"]) + 2, fr["ax_col"] + 2):
            h = ys.max() - ys.min() + 1; w = xs.max() - xs.min() + 1; size = len(ys)
            if 6 <= h <= 10 and 6 <= w <= 10 and size / (h * w) >= 0.65 and 28 <= size <= 62:
                p = patch(int(round((ys.min() + ys.max()) / 2)),
                          int(round((xs.min() + xs.max()) / 2)))
                if p is not None: out.append(p)
    return out

def build_templates():
    templates = {"circle": np.mean(_clean_circles(), axis=0)}
    seeds = {"star": [], "triangle": []}
    for (cy, cx) in opening_maxima(DARKNESS, FRAMES["A_abs"], 60):
        if 280 <= cy <= 335: seeds["star"].append((cy, cx))
        elif cy > 345: seeds["triangle"].append((cy, cx))
    for (cy, cx) in opening_maxima(DARKNESS, FRAMES["A_den"], 60):
        if 298 <= cy <= 343: seeds["star"].append((cy, cx))
        elif cy > 365: seeds["triangle"].append((cy, cx))
    for klass, lst in seeds.items():
        patches = [patch(cy, cx) for cy, cx in lst]
        avg = np.mean([p for p in patches if p is not None], axis=0)
        for _ in range(3):
            m = avg > 45
            aligned = []
            for (cy, cx) in lst:
                p, _ = align_on(DARKNESS, cy, cx, avg, m)
                if p is not None: aligned.append(p)
            avg = np.mean(aligned, axis=0)
        templates[klass] = avg
    return templates

TEMPLATES = build_templates()
MASK = np.zeros((W, W), bool)
for _t in TEMPLATES.values():
    MASK |= _t > 45
CLASSES = ("circle", "star", "triangle")

def build_lda():
    train = {"circle": list(_clean_circles()), "star": [], "triangle": []}
    zones = [("A_abs", "star", 280, 335), ("A_abs", "triangle", 346, 424),
             ("A_den", "star", 298, 343), ("A_den", "triangle", 366, 424),
             ("B_abs", "circle", 0, 726), ("B_abs", "star", 786, 843),
             ("B_abs", "triangle", 853, 923), ("E_abs", "triangle", 2332, 2391),
             ("C_abs", "triangle", 1365, 1412)]
    for name, klass, ya, yb in zones:
        for (cy, cx) in opening_maxima(DARKNESS, FRAMES[name], 60):
            if ya <= cy <= yb:
                p, _ = align_on(DARKNESS, cy, cx, TEMPLATES[klass], TEMPLATES[klass] > 45)
                if p is not None: train[klass].append(p)
    X = []; y = []
    for k in CLASSES:
        for p in train[k]:
            X.append(p[MASK]); y.append(k)
    X = np.array(X, float); y = np.array(y)
    mu = {k: X[y == k].mean(axis=0) for k in CLASSES}
    Xc = X - np.array([mu[k] for k in y])
    S = (Xc.T @ Xc) / len(X)
    alpha = 0.4
    S = (1 - alpha) * S + alpha * np.diag(np.diag(S)) + 1e-3 * np.eye(S.shape[0])
    return mu, np.linalg.inv(S)

MU, SINV = build_lda()

def classify_on(arr, cy, cx):
    best = None
    for k in CLASSES:
        p, centre = align_on(arr, cy, cx, TEMPLATES[k], TEMPLATES[k] > 45)
        if p is None: continue
        v = p[MASK]
        sc = {kk: -0.5 * (v - MU[kk]) @ SINV @ (v - MU[kk]) for kk in CLASSES}
        if best is None or sc[k] > best[1]:
            second = max(vv for kk, vv in sc.items() if kk != k)
            best = (k, sc[k], centre, sc[k] - second)
    return best

def amplitude(p, k):
    t = TEMPLATES[k]
    return float((p[MASK] * t[MASK]).sum() / (t[MASK] * t[MASK]).sum())

def detect_panel(name):
    fr = FRAMES[name]
    kept = []
    def accept(cands, arr, det_label):
        res = []
        for (cy, cx) in cands:
            r = classify_on(arr, cy, cx)
            if r is None: continue
            shape, s, centre, margin = r
            res.append({"cy": centre[0], "cx": centre[1], "shape": shape,
                        "score": s, "margin": margin, "detection": det_label})
        res.sort(key=lambda p: -p["score"])
        n = 0
        for p in res:
            if all((p["cy"] - q["cy"]) ** 2 + (p["cx"] - q["cx"]) ** 2 > 36 for q in kept):
                p["amp"] = amplitude(patch(p["cy"], p["cx"]), p["shape"])
                kept.append(p); n += 1
        return n
    accept(opening_maxima(DARKNESS, fr, 60), DARKNESS, "component")
    for _rnd in range(3):
        resid = DARKNESS.copy()
        for q in kept:
            t = TEMPLATES[q["shape"]]
            resid[q["cy"] - H:q["cy"] + H + 1, q["cx"] - H:q["cx"] + H + 1] -= q["amp"] * t
        cands = [(cy, cx) for (cy, cx) in opening_maxima(resid, fr, 50)
                 if all((cy - q["cy"]) ** 2 + (cx - q["cx"]) ** 2 > 36 for q in kept)]
        if not cands or accept(cands, resid, "template in merged component") == 0:
            break
    for p in kept:
        p["age"] = fr["calx"](p["cx"]); p["value"] = fr["caly"](p["cy"])
    return kept

POINTS = {name: detect_panel(name) for name in PANELS}

# ---------------------------------------------------------------- adjudications
def apply_adjudications():
    if not os.path.exists(ADJ_CSV):
        return
    with open(ADJ_CSV, newline="") as f:
        rows = list(csv.DictReader(f))
    key_of = {}
    for name, (rb, cb, yv, letter, measure) in PANELS.items():
        key_of[(letter, measure)] = name
    for row in rows:
        name = key_of[(row["panel"], row["measure"])]
        fr = FRAMES[name]
        pts = POINTS[name]
        x, y, shape = int(row["x_px"]), int(row["y_px"]), row["shape"]
        if row["action"] == "drop":
            best, bd = None, 1e9
            for p in pts:
                if p["shape"] == shape:
                    dd = math.hypot(p["cx"] - x, p["cy"] - y)
                    if dd < bd: bd, best = dd, p
            assert best is not None and bd <= 10.0, (row, bd)
            pts.remove(best)
        elif row["action"] == "add":
            pts.append({"cy": y, "cx": x, "shape": shape,
                        "detection": "visual adjudication",
                        "age": fr["calx"](x), "value": fr["caly"](y),
                        "note": row["reason"]})
        else:
            raise ValueError(row["action"])

apply_adjudications()

# ---------------------------------------------------------------- outputs
CAPTION = ("Absolute cell numbers (left) and density (right) during aging. "
           "Circles: total amount of cells. Stars: non-neuronal cells. "
           "Triangles: neurons. A) Cortex. B) Frontal. C) Parietal. "
           "D) Temporal. E) Occipital. Temporal lobe did not include the "
           "medial temporal lobe. r: coefficient of Pearson, P: P-value. "
           "Dotted lines: nonsignificant linear regression. Continuous "
           "line: significant linear regression.")
METHOD = ("Constructed snapshot: the figure page of the publisher PDF is a single "
          "raster image (1738 x 2450 px) with no vector layer, digitized from the "
          "pixels under the repository owner's authorisation of 2026-12-21. Glyph "
          "centres are local maxima of a greyscale opening of the panel darkness; "
          "shapes are classified by a shrinkage linear discriminant over templates "
          "averaged from glyphs mined in the figure itself; a matching-pursuit pass "
          "on the template-subtracted residual recovers glyphs merged into a "
          "neighbour's blob. Calibration is piecewise-linear through the printed "
          "tick marks detected per panel (see the calibrations file). Points no "
          "automatic pass could settle were adjudicated on enlarged panel crops "
          "(detection = 'visual adjudication'; reasons in the adjudications file). "
          "Points are unlabelled: no subject identity is claimed, and no row joins "
          "to the Tables 1-2 item. The printed regression lines and the r/P callout "
          "boxes are not digitized as data; the printed r/P values are transcribed "
          "in the item README and used in the internal check.")

def units_text(name):
    rb, cb, yvals, letter, measure = PANELS[name]
    st = STRUCTURE[letter]
    if measure == "Absolute numbers":
        return (f"Panel {letter} ({st}), absolute numbers: x axis Age (years), ticks "
                f"0 to 100; y axis Number of cells (10^9), ticks {min(yvals)} to "
                f"{max(yvals)}. Values are read in billions of cells.")
    return (f"Panel {letter} ({st}), density: x axis Age (years), ticks 0 to 100; "
            f"y axis printed 'Number of cells (10^9)/g', ticks {min(yvals)} to "
            f"{max(yvals)}. The plotted scale is million cells per gram, not "
            f"10^9/g: the paper's printed densities (Results text and Figure 5, "
            f"e.g. whole-cortex neuron density 21.9 million/g) sit in this axis's "
            f"plotted band, so the axis label's exponent appears to be a misprint "
            f"and values are recorded in million cells/g (see the item README).")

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
    r = base.copy(); r[0] = nid(); r[1] = "caption"; r[16] = "Figure 4. " + CAPTION
    rows.append(r)
    for name in PANELS:
        r = base.copy(); r[0] = nid(); r[1] = "units"; r[16] = units_text(name)
        rows.append(r)
    r = base.copy(); r[0] = nid(); r[1] = "method"; r[16] = METHOD
    rows.append(r)
    series_order = {"circle": 0, "star": 1, "triangle": 2}
    for name in PANELS:
        rb, cb, yvals, letter, measure = PANELS[name]
        pts = sorted(POINTS[name],
                     key=lambda p: (series_order[p["shape"]], p["age"], p["value"]))
        for p in pts:
            r = base.copy()
            r[0] = nid(); r[1] = "data"; r[2] = "Figure 4"; r[3] = letter
            r[4] = STRUCTURE[letter]; r[5] = measure
            r[6] = SERIES[p["shape"]]; r[7] = "Homo sapiens"
            r[8] = p["shape"]; r[9] = p["detection"]
            r[10] = str(p["cx"]); r[11] = str(p["cy"])
            r[12] = fmt(p["age"], 2); r[13] = "years"
            if measure == "Absolute numbers":
                r[14] = fmt(p["value"], 3); r[15] = "billion cells"
            else:
                r[14] = fmt(p["value"], 2); r[15] = "million cells/g"
            r[16] = p.get("note", "")
            rows.append(r)
    return rows

def build_calib_rows():
    rows = []
    for name in PANELS:
        rb, cb, yvals, letter, measure = PANELS[name]
        fr = FRAMES[name]
        panel_label = f"{letter} ({measure})"
        rows.append(["Figure 4", panel_label, "y",
                     "piecewise linear through detected tick marks",
                     ";".join(fmt(v, 4) for v in yvals),
                     ";".join(fmt(v, 1) for v in fr["ypos"]),
                     fmt(fr["devy"], 4)])
        rows.append(["Figure 4", panel_label, "x",
                     "piecewise linear through detected tick marks",
                     ";".join(str(v) for v in XTICKS),
                     ";".join(fmt(v, 1) for v in fr["xpos"]),
                     fmt(fr["devx"], 4)])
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
    total = sum(len(v) for v in POINTS.values())
    print(f"Figure 4: {total} digitized points in {len(PANELS)} panel-columns")
