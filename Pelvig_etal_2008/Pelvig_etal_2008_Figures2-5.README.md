# Pelvig_etal_2008_Figures2-5

Data role: **primary** (Pelvig et al. 2008 is the original source of these counts).

Item encoded: `10.1016%2Fj.neurobiolaging.2007.04.013_Figures2-5`
Source: Pelvig, D. P., Pakkenberg, H., Stark, A. K., & Pakkenberg, B. (2008). Neocortical glial cell numbers in human brains. *Neurobiology of Aging*, 29(11), 1754–1762. Figures 2 and 3 (journal p. 1759), Figures 4 and 5 (journal p. 1760).

The four figures plot, for each of the study's 31 subjects (18 females, 13 males), the per-subject values the paper's tables do not print:

- **Figure 2** — number of oligodendrocytes in the four lobes over age: (a) frontal (y 0–25 × 10⁹), (b) temporal (y 0–2.0 × 10⁹), (c) parietal (y 0–3.5 × 10⁹), (d) occipital (y 0–3.5 × 10⁹). Solid symbols: females; open symbols: males.
- **Figure 3** — neocortical cell numbers over age (y 0–50 × 10⁹): (a) males (open symbols), (b) females (solid symbols). Squares: astrocytes; circles: oligodendrocytes; triangles: neurons; crosses: microglia.
- **Figure 4** — number of oligodendrocytes (y 0–50 × 10⁹) against number of neurons (x 0–35 × 10⁹). Solid circles: females (printed regression y = 0.68x + 2.19, R² = 0.49); open circles: males (y = 0.92x + 4.79, R² = 0.33).
- **Figure 5** — glia/neuron ratio (y 0–2.0) over age. Solid circles: females; open circles: males.

The printed regression lines are not digitized; only the plotted points are.

## Method

In the publisher PDF each figure is a 1-bit (CCITT) raster image with no vector drawing commands, so there is no vector route: the snapshot script (`Pelvig_etal_2008_Figures2-5_snapshot.py`, Python with numpy, scipy and Pillow; the source PDF is reached only through `evom1_source_file()`) extracts the embedded images losslessly with poppler `pdfimages -png`, matched by exact pixel size (Figure 2: 5282 × 3270; Figure 3: 2514 × 3055; Figure 4: 2532 × 1547; Figure 5: 2493 × 1518), and digitizes them by programmatic raster detection:

1. **Panel frames and calibration.** Axis lines are found as long straight runs. Each axis is calibrated by piecewise-linear interpolation through its printed tick positions (the detected gridline rows for the y axes; the frame endpoints for the x axes — Figure 3's two panels were drawn separately and their right spines differ, 2472.5 vs 2452.5 px, and are calibrated separately). Calibrations are in `Pelvig_etal_2008_Figures2-5_calibrations.csv`.
2. **Glyph detection.** With gridlines and frame lines zeroed, candidate glyphs are the connected ink components in the printed symbols' size window. Circle glyphs are classified filled (disc = female) vs open (ring = male) from the ink at the component's centre, its edge profile and ink spread. Filled discs hidden under gridlines or regression lines are also recovered as local maxima (radius ≥ 8 px) of the panel's distance transform.
3. **Figure 3 shapes.** The four symbols are told apart by component geometry (fill, ink density in the top and bottom three rows, corner ink, centre ink), cross-checked against the printed group means' value bands (microglia below ~4.5 × 10⁹, astrocytes below ~12 × 10⁹, oligodendrocytes and neurons above ~10.5 × 10⁹ in panel (b)).
4. **Adjudication.** Points no automatic pass could settle were decided on enlarged panel crops. The 88 decisions (adds, drops and the three duplicates for the overplotted 44-year-old males, each with its reason) are in `Pelvig_etal_2008_Figures2-5_adjudications.csv` and are applied by the snapshot script; those points carry `detection = "visual adjudication"`.
5. **Subject matching.** Each point's subject is the Table 1 subject of the same sex whose age is nearest the digitized age (the figures plot one point per subject per panel and series); claims are reconciled within each panel and series so each subject is claimed once. The match is recorded in the row's note. Figure 4 points carry no age match (their x axis is the neuron number).

The snapshot script reproduces the frozen snapshot cell-for-cell; rerunning it reports the outputs unchanged.

## The points

305 points: 225 `component`, 7 `distance transform in merged component`, 73 `visual adjudication`. Counts per figure, panel and series (the study has 31 subjects; one point per subject per panel and series):

| Figure | Panel / series | Points | Plotted |
|---|---|---:|---:|
| 2 | (a) Frontal, females / males | 18 / 13 | 18 / 13 |
| 2 | (b) Temporal, females / males | 17 / 13 | 17 / 13 |
| 2 | (c) Parietal, females / males | 18 / 13 | 18 / 13 |
| 2 | (d) Occipital, females / males | 18 / 13 | 18 / 13 |
| 3 | (a) Males: oligodendrocytes / neurons / astrocytes / microglia | 13 / 13 / 13 / 11 | 13 / 13 / 13 / 11 |
| 3 | (b) Females: oligodendrocytes / neurons / astrocytes / microglia | 17 / 17 / 18 / 18 | 17 / 17 / 18 / 18 |
| 4 | Females / males | 18 / 13 | 18 / 13 |
| 5 | Females / males | 18 / 13 | 18 / 13 |

## Limits (as printed, not repaired)

- **Figure 2(b):** the 39-year-old female's temporal-lobe point is not plotted (no glyph exists at her age in the panel, verified on the raster). The panel therefore carries 17 of the 18 females.
- **Figure 2(a), (b), (d):** the two 44-year-old males overplot as a single ring; both subjects are recorded at the plotted position, so their shared value is the plotted value for each of them. In panel (c) their rings are separate.
- **Figure 3(a):** the two 44-year-old males' microglia crosses are not separately visible (only dash fragments of the regression line survive at their position); the series carries 11 of 13 males.
- **Figure 3(b):** the 85-year-old female's oligodendrocyte and neuron points are not plotted (her astrocyte square and microglia cross are plotted); the two series carry 17 of 18 females. Her Figure 4 point is plotted and is in this item, so her neuron and oligodendrocyte values are recoverable from Figure 4 (as digitized: 25.73 × 10⁹ neurons, 27.24 × 10⁹ oligodendrocytes).
- **Figure 2 vs Figure 3 (reported, not a digitization error):** the per-subject sums of the four Figure 2 lobe values come to only about 55% of the same subjects' Figure 3 total oligodendrocyte values (females 0.525, males 0.579, as a fraction of the mean). The axis scales were verified against the printed tick labels by direct image read and every point's age matches its Table 1 subject, so the shortfall is a property of the printed figures. The values are recorded as printed and are **not** rescaled; see `internal_checks/Pelvig_etal_2008_Figures2-5_internal_check.R`.

## Internal check

`internal_checks/Pelvig_etal_2008_Figures2-5_internal_check.R` (results in the CSV beside it): all 20 count checks agree; the eight Figure 3 series means agree with the Results text's printed group means within 0.2 × 10⁹ in both sexes; the Figure 4 correlations reproduce the printed r (females 0.71 vs 0.70; males 0.569 vs 0.57); Figure 4's per-subject values match Figure 3's for the 29 matchable subjects (mean |difference| 0.08 × 10⁹ neurons, 0.52 × 10⁹ oligodendrocytes); Figure 5's per-subject ratios match the Figure 3-derived ratios (mean |difference| 0.022 over 28 subjects) and its sex means match the printed ratios within 0.011; the Table 1 age statistics reproduce the printed group values.

## Replot

`Pelvig_etal_2008_Figures2-5_replot.R` redraws the eight panels from the analysis CSV (points only, no regression lines); `Pelvig_etal_2008_Figures2-5_replot.png` was inspected against the printed figures: panel shapes, series bands and the Figure 4 correlation match the source. This is a digitization self-check, not the human visual check of the snapshot, which remains "Pending human RA" in the registry record.

## Files

- `Pelvig_etal_2008_Figures2-5_snapshot.py` — digitization script (frozen).
- `Pelvig_etal_2008_Figures2-5_snapshot.csv` — frozen snapshot (figure-matrix format; caption and units rows, then 305 data rows).
- `Pelvig_etal_2008_Figures2-5_calibrations.csv` — per-panel axis calibrations.
- `Pelvig_etal_2008_Figures2-5_adjudications.csv` — the 88 adjudication decisions with reasons.
- `Pelvig_etal_2008_Figures2-5.R` — reader: snapshot → analysis CSV + public TSV.
- `Pelvig_etal_2008_Figures2-5.csv` — analysis CSV (305 rows).
- `Pelvig_etal_2008_Figures2-5_replot.R` / `.png` — replot check.
- `reference_tables/Pelvig_etal_2008_Figures2-5_registry.csv`, `reference_tables/Pelvig_etal_2008_Figures2-5_definitions.csv`.
- `internal_checks/Pelvig_etal_2008_Figures2-5_internal_check.R` + results CSV.
