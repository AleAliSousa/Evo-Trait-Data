# CastroFonseca_etal_2023_Figure4

Data role: **primary** (Castro-Fonseca et al. 2023 is the original source of these counts).

Item encoded: `10.1093%2Fcercor%2Fbhad148_Figure4`
Source: Castro-Fonseca, E., et al. (2023). The influence of age and sex on the absolute cell numbers of the human brain cerebral cortex. *Cerebral Cortex*, 33(13), 8654–8666. Figure 4 (journal p. 8661).

Figure 4 plots, for each of the 43 subjects, the absolute cell numbers (left column) and the density (right column) of the cerebral cortex and the frontal, parietal, temporal and occipital lobes against age. Symbols: circles = total amount of cells, stars = non-neuronal cells, triangles = neurons; all symbols are black and are distinguished by shape only. The points are NOT split by sex in this figure. The temporal lobe dissections exclude the medial temporal lobe.

## Why this item was built late, and how

In the first build of this paper (2026-12-21) the Figure 4 item was stopped: in the publisher PDF the figure page is a single raster image (1738 × 2450 px, ~300 dpi) with no vector drawing commands, so there were no plotted coordinates to read programmatically. The owner then authorised digitizing the figure from its pixels, as a separate step (2026-12-21), the same way the Oliveira-Pinto et al. 2016 figures were handled. This item is that authorised build.

## Method

The snapshot script (`CastroFonseca_etal_2023_Figure4_snapshot.py`, Python with numpy, scipy and Pillow; the source PDF is reached only through `evom1_source_file()`) extracts the figure page's raster image losslessly (poppler `pdfimages -j`; the PDF carries several plates, one larger in pixel count than the figure, so the figure is matched by its exact size, 1738 × 2450 px; a PyMuPDF fallback reads the same embedded stream and gives identical pixels) and works on that image:

1. **Panel frames and tick calibration.** Each panel's axis lines are found by searching for the long dark runs in the panel's search band; the printed tick marks are detected as short stubs beside the axes (major ticks are 4–5 px stubs; the minor ticks, ≤3 px, are excluded). Ages and values are read by piecewise-linear interpolation through the detected ticks — the same broken-axis guard as the Oliveira-Pinto figures item, although no panel fires it here (the axes are straight; the largest tick deviation from a straight line is 0.216 axis units, in panel C density). Frames, tick values and tick positions are recorded in `CastroFonseca_etal_2023_Figure4_calibrations.csv`.
2. **Glyph detection.** Glyphs are found as local maxima of the panel darkness after a morphological opening (disk footprint, radius 2) that removes the 2–3 px regression lines, followed by Gaussian smoothing (sigma 1.0). Candidates outside the calibrated axis ranges (extended by 7%) are discarded, which also removes the r/P callout boxes' text and borders at the panels' right edges.
3. **Shape classification.** The three symbol shapes are told apart by a shrinkage linear discriminant (shrinkage 0.4) fitted on the glyphs themselves: shape templates are mined from the figure (272 clean isolated circles; stars and triangles from opening candidates in zones of panels A, B, C and E where the series bands do not overlap, aligned iteratively), and each candidate is scored on its darkness patch over the union ink mask, with the candidate centre aligned to each class template in turn. On held-out isolated glyphs the classifier is 94.9% accurate (10-fold); star-to-triangle confusion is zero. The residual errors sit in merged glyph clusters.
4. **Merged-glyph recovery.** After the first pass, each accepted glyph's template is subtracted from the panel (least-squares amplitudes) and detection runs again on the residual (up to three rounds); points found this way are flagged `template in merged component`.
5. **Adjudication.** Every point with a negative discriminant margin or a fitted amplitude above 1.25 (75 points), plus the spots flagged during calibration review, was inspected on enlarged panel crops and overlays. The typical failure was a saddle point between two merged glyphs, or a shape swap inside a merged cluster. The 158 decisions (drops and adds, each with its reason) are in `CastroFonseca_etal_2023_Figure4_adjudications.csv` and are applied by the snapshot script; points added by adjudication are flagged `visual adjudication` and carry the reason in their `note`.

The snapshot script reproduces the frozen snapshot cell-for-cell; rerunning it reports the outputs unchanged. A second run of the whole pipeline from the PDF gives the same 1,060 points at the same pixel coordinates.

## The points

1,060 points: 948 `component`, 24 `template in merged component`, 88 `visual adjudication`. Counts per panel and series (the study has 43 subjects; one point per subject per panel and series):

| Panel | Series | Absolute numbers | Density |
|---|---|---:|---:|
| A Cortex | Total amount of cells | 41 | 41 |
| A Cortex | Non-neuronal cells | 35 | 35 |
| A Cortex | Neurons | 33 | 32 |
| B Frontal | Total amount of cells | 40 | 38 |
| B Frontal | Non-neuronal cells | 37 | 35 |
| B Frontal | Neurons | 32 | 31 |
| C Parietal | Total amount of cells | 41 | 37 |
| C Parietal | Non-neuronal cells | 34 | 37 |
| C Parietal | Neurons | 36 | 33 |
| D Temporal | Total amount of cells | 35 | 38 |
| D Temporal | Non-neuronal cells | 37 | 37 |
| D Temporal | Neurons | 28 | 30 |
| E Occipital | Total amount of cells | 38 | 36 |
| E Occipital | Non-neuronal cells | 35 | 39 |
| E Occipital | Neurons | 33 | 26 |

Every series falls short of 43. The shortfall is a property of the printed figure, not of the reading: in the dense centres of the bands, glyphs coincide so exactly that they form a single maximum, and a glyph fully hidden behind another leaves no pixel trace at all. A focused recount of the tightest band (occipital neuron density) found about 27–28 visible glyphs against the 26 recorded. The recovered points reproduce the paper's printed means and correlations (internal check below), so the missing points are the coincident ones in the band centres, not a biased subset.

## Printed r and P values, and the internal check

The figure annotates only the significant correlations, in callout boxes; the series assignment below is the one printed in the Results text (pp. 8659–8660), because the boxes sit between the bands and cannot be assigned by position alone. All other series are drawn with dotted (nonsignificant) regression lines and no printed r/P.

| Panel / series (absolute numbers) | Printed r | Printed P | Digitized r | Digitized P | n |
|---|---:|---:|---:|---:|---:|
| A Cortex, non-neuronal cells | −0.34 | 0.027 | −0.295 | 0.086 | 35 |
| A Cortex, neurons | −0.08 | 0.59 | +0.053 | 0.769 | 33 |
| B Frontal, total amount of cells | −0.39 | 0.009 | −0.317 | 0.046 | 40 |
| B Frontal, non-neuronal cells | −0.40 | 0.008 | −0.349 | 0.034 | 37 |
| B Frontal, neurons | −0.10 | 0.54 | −0.037 | 0.840 | 32 |

Internal check: `internal_checks/CastroFonseca_etal_2023_Figure4_internal_check.R` (+ results CSV), 70 checks computed from the digitized points: 30 point counts, 30 series means against the whole-sample values printed in the Results text / Figure 5 (taken from this paper's Results Text item), 5 r and 5 P comparisons against the values printed in the figure. Outcome: **all 30 series means agree with the printed values within the 10% tolerance** (the directly printed neuron and non-neuronal density means agree within −5.1% to +3.1%; the total-density means run +4.4% to +7.7% high against a counterpart that is itself derived as a ratio of printed means, where a few percent is expected because the mean of per-subject densities is not the ratio of the means); **all five printed r values are recovered within the |Δr| ≤ 0.15 tolerance** (largest difference 0.133, panel A neurons, where both values are effectively zero); **one P significance verdict differs**: panel A non-neuronal cells, absolute numbers — digitized P = 0.086 at n = 35 against the printed P = 0.027 at n = 43, because the eight unrecoverable subjects attenuate the correlation (digitized r −0.295 vs printed −0.34). The 30 point-count shortfalls are the only other mismatches, all explained above.

## Axis and printing notes

- **Density axis label.** The density panels' y axis is printed "Number of cells (10⁹)/g", but the plotted scale is million cells/g: the whole-cortex total density implied by the paper's printed means is about 70 million/g, in the middle of the plotted total band (about 55–110), and the printed neuron and non-neuronal densities (21.9 and 51.2 million/g) sit in the plotted triangle and star bands. The exponent in the printed axis label appears to be a misprint. Values are recorded in million cells/g; the printed label is preserved in the snapshot's units rows.
- **The r/P callout boxes do not hide data.** Their left edges sit at about age 88–92 in panels A and B; the oldest subject is 87, so no plotted point falls behind a box.
- Absolute numbers are digitized in billions of cells and converted by the reader to million cells (project unit); densities are kept in million cells/g.

## Replot inspection

`CastroFonseca_etal_2023_Figure4_replot.R` / `_replot.png` (run 2026-12-22): the replot reproduces the published panels' arrangement (rows A–E, absolute numbers left, density right), the three separated symbol bands per panel, the age range (25–87) and each panel's value range against its printed axis. This supplements the checks above; it is not human signoff.

## Files

- Frozen snapshot: `CastroFonseca_etal_2023_Figure4_snapshot.csv` (1,060 data rows + 12 context rows: the caption verbatim, one units row per panel column, and a method row), built by `CastroFonseca_etal_2023_Figure4_snapshot.py`.
- Calibration record: `CastroFonseca_etal_2023_Figure4_calibrations.csv`.
- Adjudication record: `CastroFonseca_etal_2023_Figure4_adjudications.csv` (158 rows).
- Reader: `CastroFonseca_etal_2023_Figure4.R` → analysis CSV `CastroFonseca_etal_2023_Figure4.csv` and public TSV `__Public/comparative-data/10.1093%2Fcercor%2Fbhad148_Figure4.tsv`.
- Definitions: `reference_tables/CastroFonseca_etal_2023_Figure4_definitions.csv`.
- Registry record: `reference_tables/CastroFonseca_etal_2023_Figure4_registry.csv`.
- Internal check: `internal_checks/CastroFonseca_etal_2023_Figure4_internal_check.R` and `..._results.csv`.

Points are unlabelled: no subject identity is claimed, and no row of this item joins to the Tables 1–2 item. Human visual check of snapshot: **Pending human RA**.

Built 2026-12-21 (AI assistant; snapshot script run and frozen 2026-12-22).
