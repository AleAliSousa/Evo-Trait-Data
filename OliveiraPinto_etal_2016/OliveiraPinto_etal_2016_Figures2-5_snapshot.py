#!/usr/bin/env python3
"""OliveiraPinto_etal_2016_Figures2-5_snapshot.py -- build the frozen
constructed snapshot of Figures 2-5 from the publisher PDF.

Oliveira-Pinto, A. V., et al. (2016). Do age and sex impact on the absolute
cell numbers of human brain regions? Brain Structure and Function, 221,
3547-3559. https://doi.org/10.1007/s00429-015-1118-4

The data figures are native-resolution raster images embedded in the PDF
(1500 px wide; the figure layer is raster, not vector, so no vector route
exists). This script extracts the four images losslessly with PyMuPDF and
digitizes the plotted markers.

Why Python: this machine's R has no PDF or image packages (base R only),
so the extraction cannot be done in R. Python is used for the snapshot
only; the item reader is R, per house rules. Requires PyMuPDF, numpy, PIL.

Calibration: per panel and axis, piecewise-linear interpolation through the
tick marks detected in the raster (tick values from the printed labels),
extrapolating beyond the end ticks with the end segments' slopes. The
calibration table also records each axis's largest tick deviation from a
straight line, because the printed tick spacing in some panels is not
uniform. A segment whose pixels-per-unit deviates from the axis median by
>40% (Fig 2B's compressed bottom segment, whose printed 0 tick is
inconsistent with the panel's own data line) is not used for interpolation;
values in it are extrapolated from the nearest well-behaved segment.

Marker detection (hybrid, per symbol colour):
 1. Connected components of the fill-colour mask. A component of glyph
    size and bounding box is a clean marker (centre = centroid).
 2. A larger or elongated component (overlapping glyphs, or glyphs merged
    with a regression line in Figs 4/5) is searched by template matching
    (FFT correlation with the filled-square and filled-disc templates);
    each template peak is a marker.
 3. Small fragments (glyphs cut by the white mean/SD bars in Figs 2/3, or
    by an overlapping glyph) are joined to the nearest marker of the same
    colour, or paired with a sibling fragment to form a marker whose
    centre is covered.
 4. Remaining shortfalls against the printed group sizes (from the
    Results text / Table 1) were adjudicated on enlarged panel crops;
    those points carry detection = "visual adjudication" (see
    OliveiraPinto_etal_2016_Figures2-5_adjudications.csv beside this
    script, applied when present).
Sex: Figs 2/3 by colour (blue/green = male, magenta/orange = female);
Figs 4/5 orange = female and green = male unconditionally (the ASYMAD
cases of Table 1 are all women, the AGD case is a man), blue/magenta by
symbol shape (square = male, circle = female) from the glyph window's
diagonal sample points. Diagnosis group by fill colour:
blue/magenta = not highlighted, orange = ASYMAD, green = AGD.

Outputs, beside this script: OliveiraPinto_etal_2016_Figures2-5_snapshot.csv
(figure-matrix format) and OliveiraPinto_etal_2016_Figures2-5_calibrations.csv.
The script refuses to overwrite a differing frozen output.

Run (EVOM1_SOURCES must point at the sources repository or its stand-in):
  EVOM1_SOURCES=<sources root> python3 OliveiraPinto_etal_2016_Figures2-5_snapshot.py
"""
import numpy as np, csv, io, os, sys
from PIL import Image
from collections import Counter, deque
from pathlib import Path

HERE = Path(__file__).resolve().parent
_d = HERE
while _d != _d.parent and not (_d / "_PUBLIC_ROOT.md").exists():
    _d = _d.parent
if not (_d / "_PUBLIC_ROOT.md").exists():
    raise SystemExit("repository root (_PUBLIC_ROOT.md) not found above this script")
sys.path.insert(0, str(_d / "_helpers"))
from sources_root import evom1_source_file  # noqa: E402
import fitz  # PyMuPDF  # noqa: E402

PAPER = "OliveiraPinto_etal_2016"
PDF_NAME = "Oliveira-Pinto-2016-Do_age_and_sex_impact_on_t.pdf"
SNAP_OUT = HERE / "OliveiraPinto_etal_2016_Figures2-5_snapshot.csv"
CAL_OUT = HERE / "OliveiraPinto_etal_2016_Figures2-5_calibrations.csv"
ADJ_PATH = HERE / "OliveiraPinto_etal_2016_Figures2-5_adjudications.csv"


def load_figure_images():
    """Extract the four embedded figure rasters from the PDF, keyed by
    figure file stem, asserting the native sizes recorded at build time."""
    pdf = evom1_source_file(PAPER, PDF_NAME)
    doc = fitz.open(pdf)
    want = {(1500, 537): "fig2", (1500, 531): "fig3",
            (1500, 1119): "fig4", (1500, 1074): "fig5"}
    imgs = {}
    for page in doc:
        for xref, *_ in page.get_images(full=True):
            info = doc.extract_image(xref)
            im = Image.open(io.BytesIO(info["image"])).convert("RGB")
            key = want.get(im.size)
            if key is not None:
                assert key not in imgs, f"duplicate image for {key}"
                imgs[key] = np.asarray(im).astype(int)
    assert set(imgs) == {"fig2", "fig3", "fig4", "fig5"}, f"figure images found: {sorted(imgs)}"
    return imgs
FILLS = {"blue": (0, 175, 240), "magenta": (235, 38, 143),
         "orange": (250, 170, 85), "green": (169, 207, 70)}
DIAG = {"blue": "not highlighted", "magenta": "not highlighted",
        "orange": "ASYMAD", "green": "AGD"}

# ---------------- calibration ----------------

def lsq(pos, vals):
    p = np.array(pos, float); v = np.array(vals, float)
    A = np.vstack([p, np.ones_like(p)]).T
    (b, a), *_ = np.linalg.lstsq(A, v, rcond=None)
    return a, b, a + b * p - v

def make_calibrator(pos, vals):
    order = np.argsort(pos)
    p = np.array(pos, float)[order]; v = np.array(vals, float)[order]
    _, _, resid = lsq(pos, vals)
    max_dev = float(np.abs(resid).max())
    # Broken-segment rule: a segment whose pixels-per-unit deviates from the
    # axis median by >40% (signature of Fig 2B's compressed bottom segment,
    # whose printed 0 tick is inconsistent with the panel's own data line)
    # is not used for interpolation; values in it are extrapolated from the
    # nearest well-behaved segment.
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
        if x <= p[0]:
            i = 0
        elif x >= p[-1]:
            i = nseg - 1
        else:
            i = int(np.searchsorted(p, x) - 1)
        if good[i]:
            return seg_line(i, x)
        for d in range(1, nseg):
            for j in (i - d, i + d):
                if 0 <= j < nseg and good[j]:
                    return seg_line(j, x)
        return seg_line(i, x)
    return f, max_dev

def detect_ticks(img, axis_pos, horizontal, lo, hi):
    dark = img.max(axis=2) < 110
    hits = []
    if horizontal:
        strip = dark[lo:hi, axis_pos - 17:axis_pos]
        for i in range(hi - lo):
            tail = strip[i][-8:]
            if tail.sum() >= 5 and tail[-3:].sum() >= 1 and strip[i].sum() >= 6:
                hits.append(i + lo)
    else:
        strip = dark[axis_pos + 1:axis_pos + 18, lo:hi]
        for i in range(hi - lo):
            tail = strip[:8, i]
            if tail.sum() >= 5 and tail[:3].sum() >= 1 and strip[:, i].sum() >= 6:
                hits.append(i + lo)
    groups = []
    for t in hits:
        if groups and t - groups[-1][-1] <= 2:
            groups[-1].append(t)
        else:
            groups.append([t])
    return [float(np.mean(g)) for g in groups]

def find_axis(img, band_rows, band_cols, orient):
    dark = img.max(axis=2) < 110
    if orient == "v":
        w = band_cols[1] - band_cols[0]
        sub = dark[band_rows[0]:band_rows[1], band_cols[0]:band_cols[0] + int(w * 0.4)]
        prof = sub.sum(axis=0)
        return band_cols[0] + int(np.argmax(prof))
    else:
        h = band_rows[1] - band_rows[0]
        sub = dark[band_rows[0] + int(h * 0.45):band_rows[1], band_cols[0]:band_cols[1]]
        prof = sub.sum(axis=1)
        return band_rows[0] + int(h * 0.45) + int(np.argmax(prof))

# ---------------- marker detection ----------------

def label_components(mask):
    pts = set(zip(*[a.tolist() for a in np.nonzero(mask)]))
    comps = []
    while pts:
        seed = pts.pop(); q = deque([seed]); cy, cx = [seed[0]], [seed[1]]
        while q:
            y, x = q.popleft()
            for dy in (-1, 0, 1):
                for dx in (-1, 0, 1):
                    n = (y + dy, x + dx)
                    if n in pts:
                        pts.discard(n); q.append(n); cy.append(n[0]); cx.append(n[1])
        comps.append((np.array(cy), np.array(cx)))
    return comps

def correlate(mask, template):
    H, W = mask.shape
    th, tw = template.shape
    fh, fw = H + th, W + tw
    F = np.fft.rfft2(mask, (fh, fw))
    T = np.fft.rfft2(template[::-1, ::-1], (fh, fw))
    conv = np.fft.irfft2(F * T, (fh, fw))
    cy, cx = th // 2, tw // 2
    return conv[th - 1 - cy: th - 1 - cy + H, tw - 1 - cx: tw - 1 - cx + W] / template.sum()

def chamfer_dt(mask):
    h, w = mask.shape
    INF = 1e6
    d = np.where(mask, INF, 0.0)
    for i in range(h):
        row = d[i]
        if i > 0:
            up = d[i - 1]
            row = np.minimum(row, up + 3)
            row[1:] = np.minimum(row[1:], up[:-1] + 4)
            row[:-1] = np.minimum(row[:-1], up[1:] + 4)
        row[1:] = np.minimum(row[1:], row[:-1] + 3)
        d[i] = row
    for i in range(h - 1, -1, -1):
        row = d[i]
        if i < h - 1:
            dn = d[i + 1]
            row = np.minimum(row, dn + 3)
            row[1:] = np.minimum(row[1:], dn[:-1] + 4)
            row[:-1] = np.minimum(row[:-1], dn[1:] + 4)
        row[:-1] = np.minimum(row[:-1], row[1:] + 3)
        d[i] = row
    return d / 3.0

def make_templates(g):
    yy, xx = np.mgrid[-(g // 2):g // 2 + 1, -(g // 2):g // 2 + 1]
    return {"square": np.ones((g, g)),
            "circle": ((yy ** 2 + xx ** 2) <= (g // 2) ** 2).astype(float)}

def template_peaks(mask, glyph, min_score=0.58, nms_radius=7.0):
    templates = make_templates(glyph)
    s_sq = correlate(mask.astype(float), templates["square"])
    s_ci = correlate(mask.astype(float), templates["circle"])
    best = np.maximum(s_sq, s_ci)
    cand = []
    ys, xs = np.nonzero(best >= min_score)
    for y, x in zip(ys, xs):
        win = best[max(0, y - 2):y + 3, max(0, x - 2):x + 3]
        if best[y, x] < win.max() - 1e-9:
            continue
        cand.append((float(best[y, x]), y, x))
    cand.sort(key=lambda c: -c[0])
    kept = []
    for s, y, x in cand:
        if all((y - ky) ** 2 + (x - kx) ** 2 > nms_radius ** 2 for _, ky, kx in kept):
            kept.append((s, y, x))
    return kept

def diagonal_shape(img_sub, cy, cx, glyph):
    """Shape from the four diagonal sample points of the glyph window:
    a square's corners reach them (fill or outline), a disc's do not
    (white background), even when a regression line or a neighbouring
    glyph covers part of the symbol. Falls back to the corner-fill
    fraction when the vote is tied."""
    d = glyph // 2 + 1
    H, W = img_sub.shape[:2]
    pts = [(cy - d, cx - d), (cy - d, cx + d), (cy + d, cx - d), (cy + d, cx + d)]
    nonwhite = 0
    for py, px in pts:
        if 0 <= py < H and 0 <= px < W:
            pxv = img_sub[py, px].astype(int)
            if pxv.max() < 240 or (pxv.max() - pxv.min()) > 30:
                nonwhite += 1
    if nonwhite >= 3:
        return "square"
    if nonwhite <= 1:
        return "circle"
    return "square" if nonwhite == 2 and glyph == 17 else "circle"

def detect_markers(img, region, color, glyph, scatter=False):
    """Hybrid detection for one colour in one panel region.
    Returns list of dicts: cy, cx (full-image px), shape, detection, score."""
    y0, y1, x0, x1 = region
    sub = img[y0:y1, x0:x1]
    mask = np.abs(sub - np.array(FILLS[color])).sum(axis=2) < 60
    max_size = 480 if glyph == 17 else 400
    max_box = 22 if glyph == 17 else 20
    comps = []
    for cy, cx in label_components(mask):
        size = len(cy)
        if size < 8:
            continue
        h = int(cy.max() - cy.min()) + 1; w = int(cx.max() - cx.min()) + 1
        comps.append({"ys": cy, "xs": cx, "size": size, "h": h, "w": w,
                      "cy": float(cy.mean()), "cx": float(cx.mean())})
    clean_sizes = [c["size"] for c in comps if c["size"] <= max_size and c["h"] <= max_box and c["w"] <= max_box]
    typical = float(np.median(clean_sizes)) if len(clean_sizes) >= 3 else (
        300.0 if glyph == 17 else 230.0)
    markers, fragments, merged = [], [], []
    for comp in comps:
        if comp["size"] <= max_size and comp["h"] <= max_box and comp["w"] <= max_box:
            if scatter and (comp["size"] < 0.8 * typical or comp["h"] < 0.8 * glyph or comp["w"] < 0.8 * glyph):
                fragments.append(comp)
            else:
                markers.append({**comp, "detection": "component", "score": 1.0})
        elif comp["size"] < 100:
            fragments.append(comp)
        else:
            merged.append(comp)
    # template search inside merged components
    for comp in merged:
        yy0, yy1 = max(0, comp["ys"].min() - 3), min(mask.shape[0], comp["ys"].max() + 4)
        xx0, xx1 = max(0, comp["xs"].min() - 3), min(mask.shape[1], comp["xs"].max() + 4)
        crop = mask[yy0:yy1, xx0:xx1]
        peaks = template_peaks(crop, glyph)
        dt = chamfer_dt(crop) if scatter else None
        # distance of every crop pixel to the component's own pixels
        comp_mask = np.zeros_like(crop)
        comp_mask[comp["ys"] - yy0, comp["xs"] - xx0] = True
        used = False
        for s, py, px in peaks:
            if scatter and dt[py, px] < 5.0:
                continue
            if scatter and not comp_mask[max(0, py - 2):py + 3, max(0, px - 2):px + 3].any():
                continue
            if not scatter and not comp_mask[max(0, py - 3):py + 4, max(0, px - 3):px + 4].any():
                continue
            gy, gx = py + yy0, px + xx0
            markers.append({"ys": np.array([gy]), "xs": np.array([gx]), "size": 0,
                            "h": glyph, "w": glyph, "cy": float(gy), "cx": float(gx),
                            "detection": "template in merged component", "score": s})
            used = True
        if not used and not scatter:
            markers.append({**comp, "detection": "merged component centroid (fallback)",
                            "score": 0.0})
    # fragments: join nearest marker within 18 px (recompute centre), else
    # pair with a sibling fragment, else keep as an occluded-marker candidate
    markers.sort(key=lambda m: -m["size"])
    leftovers = []
    for frag in fragments:
        best_i, best_d = None, 1e9
        for i, m in enumerate(markers):
            d = (m["cy"] - frag["cy"]) ** 2 + (m["cx"] - frag["cx"]) ** 2
            if d < best_d:
                best_d, best_i = d, i
        if best_i is not None and best_d <= 18 ** 2:
            m = markers[best_i]
            ys = np.concatenate([m["ys"], frag["ys"]]); xs = np.concatenate([m["xs"], frag["xs"]])
            m["ys"], m["xs"] = ys, xs
            m["cy"], m["cx"] = float(ys.mean()), float(xs.mean())
            m["size"] = len(ys)
            if m["detection"] == "component":
                m["detection"] = "component + joined fragment"
        else:
            leftovers.append(frag)
    changed = True
    while changed:
        changed = False
        for i in range(len(leftovers)):
            for j in range(i + 1, len(leftovers)):
                a, b = leftovers[i], leftovers[j]
                if abs(a["cy"] - b["cy"]) <= 16 and abs(a["cx"] - b["cx"]) <= 7:
                    ys = np.concatenate([a["ys"], b["ys"]]); xs = np.concatenate([a["xs"], b["xs"]])
                    markers.append({"ys": ys, "xs": xs, "size": len(ys), "h": glyph, "w": glyph,
                                    "cy": float(ys.mean()), "cx": float(xs.mean()),
                                    "detection": "fragment pair", "score": 0.5})
                    del leftovers[j]; del leftovers[i]; changed = True; break
            if changed: break
    for frag in leftovers:
        if frag["size"] >= 40:
            markers.append({**frag, "detection": "fragment (occluded marker)", "score": 0.4})
    out = []
    for m in markers:
        out.append({"cy": m["cy"] + y0, "cx": m["cx"] + x0,
                    "shape": diagonal_shape(sub, int(round(m["cy"])), int(round(m["cx"])), glyph),
                    "detection": m["detection"], "score": m["score"]})
    # dedupe: two markers of one colour within 7 px are one glyph seen
    # twice (e.g. a clean component and a template peak in a neighbouring
    # merged component); keep the stronger detection
    prio = {"component": 0, "component + joined fragment": 1,
            "template in merged component": 2, "fragment pair": 3,
            "fragment (occluded marker)": 4, "merged component centroid (fallback)": 5}
    out.sort(key=lambda m: (prio.get(m["detection"], 9), -m["score"]))
    kept = []
    for m in out:
        if all((m["cy"] - k["cy"]) ** 2 + (m["cx"] - k["cx"]) ** 2 > 49 for k in kept):
            kept.append(m)
    return kept

# ---------------- panels ----------------

RESULTS, CALIBS = [], []

def add_calib(fig, panel, axis, vals, pos, max_dev):
    CALIBS.append({"figure": fig, "panel": panel, "axis": axis,
                   "method": "piecewise linear through detected tick marks",
                   "tick_values": ";".join(str(v) for v in vals),
                   "tick_positions_px": ";".join(f"{p:.1f}" for p in pos),
                   "max_tick_deviation_from_straight_line_units": f"{max_dev:.4f}"})

ADJ = {}
if ADJ_PATH.exists():
    for row in csv.DictReader(open(ADJ_PATH)):
        ADJ.setdefault((row["figure"], row["panel"]), []).append(row)

def apply_adjudications(figure, panel, markers):
    """markers: list of dicts with color key. Adjudication rows either add a
    point (action=add, with figure px coords) or drop the nearest detected
    point of a colour within 10 px (action=drop)."""
    for row in ADJ.get((figure, panel), []):
        if row["action"] == "add":
            markers.append({"cy": float(row["y_px"]), "cx": float(row["x_px"]),
                            "shape": row["shape"], "detection": "visual adjudication",
                            "score": 0.0, "color": row["color"]})
        elif row["action"] == "drop":
            ty, tx = float(row["y_px"]), float(row["x_px"])
            cand = [(abs(m["cy"] - ty) + abs(m["cx"] - tx), i) for i, m in enumerate(markers)
                    if m["color"] == row["color"]]
            if cand:
                d, i = min(cand)
                if d <= 20:
                    del markers[i]
    return markers

def process_fig2like(figfile, figure, panels):
    img = IMAGES[figfile]
    for panel, cfg in panels.items():
        x0, x1, y0, y1 = cfg["frame"]
        tlo, thi = cfg.get("tick_range", (y0 - 2, y1 + 2))
        tpos = detect_ticks(img, x0, True, tlo, thi)
        assert len(tpos) == len(cfg["yticks"]), (figure, panel, tpos, cfg["yticks"])
        cal, max_dev = make_calibrator(tpos, cfg["yticks"])
        add_calib(figure, panel, "y", cfg["yticks"], tpos, max_dev)
        region = (y0 + 2, y1 - 2, x0 + 2, x1 - 2)
        markers = []
        for color in FILLS:
            for c in detect_markers(img, region, color, glyph=17):
                markers.append({**c, "color": color})
        markers = apply_adjudications(figure, panel, markers)
        for m in markers:
            m["sex"] = "Male" if m["color"] in ("blue", "green") else "Female"
        if len(cfg["categories"]) > 1:
            for sex in ("Male", "Female"):
                grp = sorted([m for m in markers if m["sex"] == sex], key=lambda m: m["cx"])
                sx = [m["cx"] for m in grp]
                gaps = sorted(((sx[i + 1] - sx[i], i) for i in range(len(sx) - 1)), reverse=True)
                cuts = sorted(g[1] for g in gaps[:len(cfg["categories"]) - 1])
                bounds = [-1e9] + [(sx[i] + sx[i + 1]) / 2 for i in cuts] + [1e9]
                for m in grp:
                    k = next(i for i in range(len(bounds) - 1) if bounds[i] <= m["cx"] < bounds[i + 1])
                    m["series"] = cfg["categories"][k]
        else:
            for m in markers:
                m["series"] = cfg["categories"][0]
        for m in markers:
            RESULTS.append({"figure": figure, "panel": panel, "series": m["series"],
                            "sex": m["sex"], "diagnosis_group": DIAG[m["color"]],
                            "symbol_fill": m["color"], "symbol_shape": m["shape"],
                            "detection": m["detection"],
                            "x_px": f"{m['cx']:.1f}", "y_px": f"{m['cy']:.1f}",
                            "x_value": "", "y_value": f"{cal(m['cy']):.4f}"})

def process_fig4like(figfile, figure, panels):
    img = IMAGES[figfile]
    dark = img.max(axis=2) < 110
    for panel, cfg in panels.items():
        rb, cb = cfg["band_rows"], cfg["band_cols"]
        ax_col = find_axis(img, rb, cb, "v")
        ax_row = find_axis(img, rb, cb, "h")
        ext_x = 0; gap = 0
        for x in range(ax_col, img.shape[1]):
            if dark[ax_row, x] or dark[ax_row + 1, x]: ext_x += 1; gap = 0
            else:
                gap += 1
                if gap > 3: break
        ext_y = 0; gap = 0
        for y in range(ax_row, -1, -1):
            if dark[y, ax_col] or dark[y, ax_col + 1]: ext_y += 1; gap = 0
            else:
                gap += 1
                if gap > 3: break
        tpos_y = detect_ticks(img, ax_col, True, ax_row - ext_y - 2, ax_row + 2)
        assert len(tpos_y) == len(cfg["yticks"]), (figure, panel, "y", tpos_y, cfg["yticks"])
        caly, devy = make_calibrator(tpos_y, cfg["yticks"])
        add_calib(figure, panel, "y", cfg["yticks"], tpos_y, devy)
        tpos_x = detect_ticks(img, ax_row, False, ax_col + 15, ax_col + ext_x - 10)
        assert len(tpos_x) == len(cfg["xticks"]), (figure, panel, "x", tpos_x, cfg["xticks"])
        calx, devx = make_calibrator(tpos_x, cfg["xticks"])
        add_calib(figure, panel, "x", cfg["xticks"], tpos_x, devx)
        region = (ax_row - ext_y + 3, ax_row - 2, ax_col + 2, ax_col + ext_x - 3)
        markers = []
        for color in FILLS:
            for c in detect_markers(img, region, color, glyph=15, scatter=True):
                markers.append({**c, "color": color})
        markers = apply_adjudications(figure, panel, markers)
        for m in markers:
            # ASYMAD cases (orange) are Table 1 cases 11, 13, 14, 16 -- all
            # women; the AGD case (green) is case 30, a man. Colour therefore
            # fixes sex for orange/green; blue/magenta use the shape test.
            if m["color"] == "orange":
                sex = "Female"
            elif m["color"] == "green":
                sex = "Male"
            else:
                sex = "Male" if m["shape"] == "square" else "Female"
            RESULTS.append({"figure": figure, "panel": panel, "series": cfg["series"],
                            "sex": sex,
                            "diagnosis_group": DIAG[m["color"]],
                            "symbol_fill": m["color"], "symbol_shape": m["shape"],
                            "detection": m["detection"],
                            "x_px": f"{m['cx']:.1f}", "y_px": f"{m['cy']:.1f}",
                            "x_value": f"{calx(m['cx']):.4f}",
                            "y_value": f"{caly(m['cy']):.4f}"})

IMAGES = load_figure_images()

process_fig2like("fig2", "Figure 2", {
    "A": {"frame": (142, 812, 15, 475), "yticks": [3.0, 2.0, 1.0, 0.0],
          "categories": ["Neurons", "Non-neuronal cells", "Total cells"]},
    "B": {"frame": (1007, 1497, 14, 474), "yticks": [50, 40, 30, 20, 0],
          "categories": ["Mass"]},
})
process_fig2like("fig3", "Figure 3", {
    "A": {"frame": (122, 848, 13, 468), "yticks": [150, 100, 50, 0],
          "categories": ["Neurons", "Non-neuronal cells", "Total cells"]},
    "B": {"frame": (1031, 1497, 13, 511), "yticks": [180, 120, 60],
          "tick_range": (11, 420), "categories": ["Mass"]},
})
process_fig4like("fig4", "Figure 4", {
    "A": {"band_rows": (0, 560), "band_cols": (60, 750), "yticks": [2.5, 2.0, 1.5, 1.0, 0.5, 0.0], "xticks": [20, 40, 60, 80], "series": "Total cells"},
    "B": {"band_rows": (0, 560), "band_cols": (820, 1500), "yticks": [2.5, 2.0, 1.5, 1.0, 0.5, 0.0], "xticks": [20, 40, 60, 80], "series": "Neurons"},
    "C": {"band_rows": (560, 1119), "band_cols": (60, 750), "yticks": [2.5, 2.0, 1.5, 1.0, 0.5, 0.0], "xticks": [20, 40, 60, 80], "series": "Non-neuronal cells"},
    "D": {"band_rows": (560, 1119), "band_cols": (820, 1500), "yticks": [45, 30, 15, 0], "xticks": [20, 40, 60, 80], "series": "Mass"},
})
process_fig4like("fig5", "Figure 5", {
    "A": {"band_rows": (0, 500), "band_cols": (60, 750), "yticks": [120, 80, 40, 0], "xticks": [20, 40, 60, 80], "series": "Total cells"},
    "B": {"band_rows": (0, 500), "band_cols": (830, 1500), "yticks": [120, 80, 40, 0], "xticks": [20, 40, 60, 80], "series": "Neurons"},
    "C": {"band_rows": (500, 1074), "band_cols": (60, 750), "yticks": [120, 80, 40, 0], "xticks": [20, 40, 60, 80], "series": "Non-neuronal cells"},
    "D": {"band_rows": (500, 1074), "band_cols": (830, 1500), "yticks": [180, 150, 120, 90], "xticks": [20, 40, 60, 80], "series": "Mass"},
})

# ---------------- snapshot output (figure-matrix format) ----------------

ADJ_REASON = {}
if ADJ_PATH.exists():
    for row in csv.DictReader(open(ADJ_PATH)):
        if row["action"] == "add":
            ADJ_REASON[(row["figure"], row["panel"],
                        f"{float(row['x_px']):.1f}", f"{float(row['y_px']):.1f}")] = row["reason"]

FIELDS = ["record_id", "row_type", "figure", "panel", "series_as_printed",
          "species_as_published", "sex", "diagnosis_group", "plot_symbol",
          "detection", "source_x_px", "source_y_px", "x_value", "x_unit",
          "y_value", "y_unit", "note"]

CONTEXT = [
    ("caption", "Figures 2-5 of Oliveira-Pinto et al. (2016): number of cells and mass of the "
                "medial temporal lobe (Figs. 2 and 4) and of the cerebellum (Figs. 3 and 5), "
                "by sex (Figs. 2-3) and against age (Figs. 4-5). Blue squares are male cases, "
                "magenta circles female cases; orange symbols are ASYMAD cases and the green "
                "symbol the AGD case (figure captions). White bars in Figs. 2-3 are the printed "
                "group means and standard deviations; they are not digitized (the group means "
                "are in the Results text item). Fitted curves in Figs. 4-5 are not digitized."),
    ("units", "Cell numbers are read on the printed axes in billions of cells (Fig. 5 panels "
              "A-C share a 0-120 billion scale); mass in grams; age in years. Fig. 3B has an "
              "explicit axis break (ticks 180/120/60 above the break, 0 below it); the Fig. 5D "
              "axis starts at 90 g. Figs. 2-3 have a categorical x axis (no x_value)."),
    ("method", "Constructed snapshot: markers detected programmatically from the native-"
               "resolution raster images embedded in the publisher PDF (1500 px wide), "
               "calibrated per panel and axis by piecewise-linear interpolation through the "
               "printed tick marks (see the calibrations file). Points that no automatic "
               "detection could settle were adjudicated on enlarged panel crops; they carry "
               "detection = 'visual adjudication' and their reasons are in "
               "OliveiraPinto_etal_2016_Figures2-5_adjudications.csv. Points are unlabelled: "
               "no case identity is claimed between figures."),
]

snap_rows = []
for i, (rt, text) in enumerate(CONTEXT, start=1):
    r = {f: "" for f in FIELDS}
    r["record_id"] = f"r{i:04d}"; r["row_type"] = rt; r["note"] = text
    snap_rows.append(r)
for j, m in enumerate(RESULTS, start=len(CONTEXT) + 1):
    r = {f: "" for f in FIELDS}
    r["record_id"] = f"r{j:04d}"
    r["row_type"] = "data"
    r["figure"] = m["figure"]; r["panel"] = m["panel"]
    r["series_as_printed"] = m["series"]
    r["species_as_published"] = "Homo sapiens"
    r["sex"] = m["sex"]; r["diagnosis_group"] = m["diagnosis_group"]
    r["plot_symbol"] = f"{m['symbol_fill']} {m['symbol_shape']}"
    r["detection"] = m["detection"]
    r["source_x_px"] = m["x_px"]; r["source_y_px"] = m["y_px"]
    r["x_value"] = m["x_value"]
    r["x_unit"] = "years" if m["figure"] in ("Figure 4", "Figure 5") else ""
    r["y_value"] = m["y_value"]
    r["y_unit"] = "g" if m["series"] == "Mass" else "billion cells"
    if m["detection"] == "visual adjudication":
        r["note"] = ADJ_REASON.get((m["figure"], m["panel"], m["x_px"], m["y_px"]),
                                   "visual adjudication; see the adjudications file")
    snap_rows.append(r)


def write_frozen(path, fieldnames, rows):
    buf = io.StringIO()
    w = csv.DictWriter(buf, fieldnames=fieldnames, lineterminator="\n")
    w.writeheader(); w.writerows(rows)
    content = buf.getvalue()
    if path.exists():
        if path.read_text(encoding="utf-8") != content:
            raise SystemExit(f"refusing to overwrite a differing frozen output: {path}")
        print(f"already frozen, identical: {path.name}")
        return
    path.write_text(content, encoding="utf-8")
    print(f"wrote {path.name}: {len(rows)} rows")


write_frozen(SNAP_OUT, FIELDS, snap_rows)
write_frozen(CAL_OUT, list(CALIBS[0].keys()), CALIBS)

cnt = Counter((r["figure"], r["panel"], r["series"], r["sex"]) for r in RESULTS)
print(f"total points: {len(RESULTS)}")
for k in sorted(cnt): print(k, cnt[k])
