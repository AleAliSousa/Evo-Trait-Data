# OliveiraPinto_etal_2016_Figures2-5

Oliveira-Pinto, A. V., et al. (2016). Do age and sex impact on the absolute cell numbers of human brain regions? *Brain Structure and Function*, *221*, 3547–3559. https://doi.org/10.1007/s00429-015-1118-4

**Data role: primary.** Figures 2–5 (printed pp. 3552–3555) digitized: the per-case plotted values of the medial temporal lobe (MTL; Figs. 2 and 4) and the cerebellum (Figs. 3 and 5) — total cells, neurons and non-neuronal cells (panels A of Figs. 2–3; panels A–C of Figs. 4–5) and mass (panel B of Figs. 2–3; panel D of Figs. 4–5) — by sex (Figs. 2–3) and against age (Figs. 4–5). **502 points.** Every row is a figure-digitized estimate, flagged as such by the `detection` column and the item's method fields. Points are unlabelled in print: no case identity is claimed between figures, and no row joins to Table 1. Symbols: squares = male, circles = female; orange symbols = ASYMAD cases, green = the AGD case (captions).

## Frozen source and reader

The data figures are raster images embedded in the publisher PDF (1500 px wide; there is no vector layer, so no vector route exists). `OliveiraPinto_etal_2016_Figures2-5_snapshot.py` (Python + PyMuPDF/numpy/PIL; Python because this build machine's R has no image packages — the item reader is R) extracts the four images losslessly through `evom1_source_file()` and digitizes the markers:

- **Detection**, per symbol colour: connected components of the fill mask (clean glyph = one marker, centre = centroid); template matching (filled square/disc, FFT) inside larger merged components; fragments joined to the nearest same-colour marker, paired with a sibling fragment, or kept as occluded-marker candidates; deduplication within 7 px by detection priority.
- **Sex**: Figs. 2–3 by colour (blue/green = male, magenta/orange = female); Figs. 4–5 orange = female and green = male unconditionally (Table 1: the ASYMAD cases are all women, the AGD case is a man), blue/magenta by the diagonal shape test on the glyph window.
- **Calibration**: per panel and axis, piecewise-linear interpolation through the tick marks detected in the raster (tick values from the printed labels), recorded in `OliveiraPinto_etal_2016_Figures2-5_calibrations.csv`. A segment whose pixels-per-unit deviates from the axis median by >40% is not used for interpolation (values in it are extrapolated from the nearest well-behaved segment; this fires only on Fig. 2B's bottom segment, below).
- **Adjudications**: points no automatic detection could settle were decided on enlarged panel crops; the 63 rows of `OliveiraPinto_etal_2016_Figures2-5_adjudications.csv` (adds and drops, each with its reason) are applied by the script, and those points carry `detection = visual adjudication`.

The script writes `OliveiraPinto_etal_2016_Figures2-5_snapshot.csv` (505 rows: caption/units/method context rows + 502 data rows, figure-matrix format) and the calibrations file, and refuses to overwrite differing frozen outputs. `OliveiraPinto_etal_2016_Figures2-5.R` (base R) reads only the snapshot, converts cell numbers to millions, and writes the analysis CSV `OliveiraPinto_etal_2016_Figures2-5.csv` (502 rows) and the public TSV `__Public/comparative-data/10.1007%2Fs00429-015-1118-4_Figures2-5.tsv`. Definitions: `reference_tables/OliveiraPinto_etal_2016_Figures2-5_definitions.csv`.

**Replot.** `OliveiraPinto_etal_2016_Figures2-5_replot.R` (run: `Rscript OliveiraPinto_etal_2016/OliveiraPinto_etal_2016_Figures2-5_replot.R`) reads the analysis CSV and saves `OliveiraPinto_etal_2016_Figures2-5_replot.png` (16 frames in the published arrangement). It was run and inspected during the build: panel shapes, symbol colours/shapes and value ranges match the published figures. Not digitized: the white mean/SD bars of Figs. 2–3 (the group means are the Results text item) and the fitted curves of Figs. 4–5.

## Internal check: digitized points vs the printed Results means

`internal_checks/OliveiraPinto_etal_2016_Figures2-5_internal_check.R` recomputes the sex-group mean of the digitized points for every figure × series × sex and compares it with the printed Results mean (tolerance 3% of the printed mean). **32 checks: 24 pass, 8 mismatch.** The results CSV is committed beside the script.

- **Figs. 2, 3B, 4D and 5 — all 20 checks pass**, differences between −2.5% and +2.6% (e.g. Fig. 2A total cells: men −0.1%, women +2.6%; Fig. 5D mass: men +0.5%, women −0.3%; Fig. 4D mass: +0.1% / −0.2%, and Fig. 4D also matches Table 1 point-for-point after the ×2 doubling, 16/16 per sex).
- **Fig. 3A non-neuronal cells — mismatch, explained (−4.7% men, −10.8% women).** The series piles at the bottom of the panel; several glyphs are fully occluded (counts below) and the recovered fragment centroids sit low. A digitization artefact of a crowded panel, kept as read.
- **Fig. 4 panels A–C — mismatch, a property of the printed figure (−16.4% to +14.2%).** The three MTL cell-count panels all carry printed y-axes of 0–2.5 billion, but their data layers do not sit consistently on those axes: panel A reads ≈ ×0.83 of the Fig. 2 values, panel B reads high at low values, panel C reads ≈ ×0.90 — three different distortions, so no single rescaling is defensible. Fig. 4D (mass) and Fig. 5 (all panels), digitized the same way from the same axes' tick marks, agree with Table 1 and the Results text, which rules out a calibration error on our side. The points were digitized strictly by the printed axes and the disagreement is reported here, not corrected and not excluded.

## Axis notes

- **Fig. 2B**: the printed ticks 50/40/30/20 are mutually consistent (~11.2 px/g), but the printed 0 tick implies 5.9 px/g for the bottom segment — the axis's bottom segment is broken in print. The broken-segment rule (above) reads that segment from the neighbouring segment's slope. A residual ≈ +2% bias of the panel's means against Table 1/Fig. 4D remains (its printed ticks sit ~5–7 px off its own data line); calibration comes from the printed axis, not the data, so it is documented, not corrected.
- **Fig. 3B** has an explicit axis break (ticks 180/120/60 above the break, 0 below it) and keeps plain piecewise calibration; its means sit −2.2% / −1.5% against the text, within tolerance.
- **Fig. 5D**'s printed axis starts at 90 g (ticks 180/150/120/90).

## Point counts vs the printed group sizes

Digitized n / printed group n (MTL groups: 16 men, 16 women; cerebellum: 17 men, 14 women). Shortfalls are glyphs fully occluded or exactly coincident in print; excesses are pile fragments counted as points in the densest piles. Each case is recorded in the adjudications file or was verified on enlarged crops during the build.

| Panel | Total cells | Neurons | Non-neuronal | Mass |
|---|---|---|---|---|
| Fig. 2A/B | 18/16 M, 17/16 F | 13/16 M (3 occluded), 16/16 F | 19/16 M, 16/16 F | 17/16 M (1 unresolved extra), 16/16 F |
| Fig. 3A/B | 19/17 M, 15/14 F | 18/17 M, 15/14 F | 15/17 M, 13/14 F (occluded) | 18/17 M, 14/14 F |
| Fig. 4A–D | 17/16 M (one glyph printed twice, kept as drawn), 14/16 F | 14/16 M, 14/16 F (glyphs absorbed by the fitted curve) | 16/16 M, 15/16 F | 16/16 M, 16/16 F |
| Fig. 5A–D | 16/17 M (one coincident), 14/14 F | 17/17 M, 14/14 F | 17/17 M, 13/14 F (one coincident) | 17/17 M, 13/14 F (one hidden behind a near-identical point) |

## Reported, not corrected

- **Fig. 4D colour swap.** The glyph at case 15's exact position (age 82, mass 25.0 g = her Table 1 MTL weight 12.5 × 2) is drawn **orange** although Table 1 calls case 15 Normal, and the glyph at case 16's position (82, 21.8 g) is drawn **magenta** although Table 1 calls case 16 ASYMAD. In Fig. 5D the same two cases carry the correct colours. Colours are recorded as drawn; diagnosis groups in Fig. 4D therefore follow the drawing, not Table 1.
- **Case 30 across figures.** The AGD man's cerebellar non-neuronal value reads 16.51 billion in Fig. 3A and 19.95 billion in Fig. 5C (both clean, verified glyphs; his age reads 80.0 in Fig. 5C). Both stand as plotted; the discrepancy is in the printed figures.
- **Fig. 4A duplicated glyph.** Three fully-outlined squares at x ≈ 515 px (values 1.69 / 1.61 / 1.40 billion) stand for the two subjects aged 65/66; one glyph is duplicated in print and is kept as drawn.

**Human visual check of snapshot:** Pending human RA (the replot was inspected by the AI assistant during the build; that is not the human signoff).

Reader: AI assistant (Muse), 22 Dec 2026 — snapshot script, R reader, replot and internal check as above; R run on the build machine (the `validate_dataset_item()` report could not print there: the R package `fs` is not installed on that machine; the reader warns and continues).
