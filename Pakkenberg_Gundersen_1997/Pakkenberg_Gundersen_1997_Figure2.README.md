# Pakkenberg_Gundersen_1997_Figure2

Data role: **primary** (Pakkenberg & Gundersen 1997 is the original source of these counts).

Item encoded: `10.1002%2F(SICI)1096-9861(19970728)384%3A2%3C312%3A%3AAID-CNE10%3E3.0.CO%3B2-K_Figure2`
Source: Pakkenberg, B., & Gundersen, H. J. G. (1997). Neocortical neuron number in humans: Effect of sex and age. *Journal of Comparative Neurology*, 384(2), 312–320. Figure 2 (journal p. 314).

Figure 2 plots the individual brains of the study (94 normal brains: 62 males, 32 females): panel a, total neocortical neuron number against age (solid circles = males, open circles = females, with the two regression lines); panel b, neuron number against body height in males; panel c, the same in females. Panels b and c also show the two sexes' bivariate means as printed crosses. Figures 3 (variance pie diagrams) and 4 (three-dimensional plots of the prediction equations) plot no individual values and are not digitized; the prediction equations themselves are in the Results Text item.

## Method

In the publisher PDF the figure is a single 1-bit raster image (2051 × 971 px) with no vector layer, so there are no plotted coordinates to read: the snapshot script (`Pakkenberg_Gundersen_1997_Figure2_snapshot.py`, Python with numpy, scipy and Pillow; the source PDF is reached only through `evom1_source_file()`) extracts the image losslessly (poppler `pdfimages -png`, matched by its exact size) and digitizes it from its pixels:

1. **Panel frames and tick calibration.** Each panel's axis lines are found from the long dark runs in the panel's search band; the printed tick marks are detected as short stubs outside the axes (left of the y axes, below the x axes). Each axis is calibrated by piecewise-linear interpolation through its detected ticks, in the scale the tick spacing proves: **every axis is logarithmic (log10) except panel a's age axis, which is linear**. The caption calls panel a "(linear scale)" — that is its age axis; its neuron axis has the same nonequidistant log spacing as panels b and c, whose caption states "The two axes are in nonequidistant logarithmic scales". Tick positions and the ticks' deviations from a straight line in the transformed scale (at most 0.0015 dex on the log axes; 0.27 years on the age axis) are recorded in `Pakkenberg_Gundersen_1997_Figure2_calibrations.csv`.
2. **Glyph detection.** Glyph centres are local maxima of a ring score — the fraction of dark samples on a circle of the glyphs' outline radius (8.5 px in panel a, 6 px in panels b and c, from the glyphs measured in the figure) — accepted greedily by score with a minimum separation. A regression line crossing a ring adds darkness on a small arc only, so the lines of panel a do not form centres. Filled and open circles are told apart by the darkness of the inner disk.
3. **Structural exclusions.** Two artifact zones are excluded before adjudication: the strip within 18 px right of the y axis of panels b and c (the axis line and its tick stubs form ring maxima at the tick rows; the shortest subject plots at x = 1513 px, clear of the strip), and each panel's letter label, whose bowls are ring-shaped (no subject plots inside the letter boxes: panel a's youngest subject is 18 years old, plotting at x = 341 px; the shortest man plots at x = 1689 px in panel b).
4. **The printed mean crosses** of panels b and c are not data points. Their centres (found by a plus-sign template search, arm score 1.0 at both centres of each panel) are frozen in the snapshot as context rows (`row_type = "mean_cross"`); read through the calibrations they reproduce the printed bivariate means (body heights 175 and 161 cm; neuron numbers 22.8 and 19.3 billion), which independently validates the calibration.
5. **Adjudication.** Every ambiguous candidate was inspected on enlarged crops. The 12 decisions (drops of ring maxima formed by the panel letter, the mean crosses, regression lines and neighbouring glyph edges; the splitting of two merged glyph pairs, one in panel a and one in panel c, into their two fitted centres) are in `Pakkenberg_Gundersen_1997_Figure2_adjudications.csv`, each with its reason, and are applied by the snapshot script; points they add carry detection = 'visual adjudication'.

The snapshot script reproduces the frozen snapshot cell-for-cell; rerunning it reports the outputs unchanged.

## The points

187 points: panel a 94 (62 filled/male, 32 open/female — the full sample), panel b 61 filled, panel c 32 open. 184 by ring detection, 3 by visual adjudication (the added centres of the two split pairs).

**Panel b carries 61 of the 62 males.** One male glyph is merged into the stack of filled glyphs at figure pixels x 1858–1881, y 230–264: the stack's silhouette is fully explained by the four separated glyphs around it, and no centre of its own can be fitted. Its neuron number is known from panel a (19.36 billion — the one panel a male value with no panel b counterpart in the internal check), but its body height cannot be recovered, so no point is plotted for it in panel b. Every other brain is recovered in both of its panels.

## Internal check

`internal_checks/Pakkenberg_Gundersen_1997_Figure2_internal_check.R` (+ results CSV), 26 checks computed from the digitized points against the paper's printed values (Tables and Results Text items of this paper): point counts; geometric means and log-based CVs of panel a by sex and pooled against Table 1; the printed range; the age effect and sex difference recomputed from the panel a points; the agreement of the neuron values between panels (the same brains plotted twice); the mean crosses against the printed means; and the Tables item against the Results Text item. Outcome: **24 pass, 1 mismatch, 1 note**:

- Geometric means: males 22.71 (printed 22.8), females 19.19 (19.3), all 21.45 (21.5) billion; CVs 0.167 / 0.173 / 0.191 (printed 0.17 / 0.17 / 0.19). Range 14.68–31.88 (printed 14.7–32.0). Age effect over 70 years −9.3% (printed −9.5%); sex difference 15.5% in Table 1's form (printed 15.5%) and 16.4% as the regression coefficient (printed 16%).
- Panels agree: the 32 female values of panel c match panel a's with largest difference 0.22 billion (mean 0.10); the 61 recovered male values of panel b match with largest difference 0.29 (mean 0.08), and exactly one panel a male value (19.36) has no panel b counterpart — the merged-stack subject above, which is the single count mismatch.
- The mean crosses read back at heights 176.0 / 161.2 cm (printed means 175 / 161) and neuron numbers 22.98 / 19.30 billion (printed 22.8 / 19.3).
- The one note: the paper prints the sex difference as 15.5% in Table 1 and as 16% in the text; both are kept as printed in their items.

## Digitization limits

- Values are read to the precision of the printed raster: the cross-panel comparisons put the typical error at about 0.1 billion neurons (largest 0.29), ages to about half a year, heights to about 1 cm.
- Points are unlabelled: no subject identity is claimed. The neuron values of panels b and c can be matched to panel a's values as sorted sets (internal check), but no row of this item asserts which panel a point is which panel b/c point, because age and height are not jointly recovered per subject.
- The two regression lines of panel a are not digitized as data (the regression statistics are in the Results Text item, and the age/sex effects are recomputed in the internal check).

## Replot inspection

`Pakkenberg_Gundersen_1997_Figure2_replot.R` / `_replot.png` (run 2026-12-27): the replot reproduces the published layout (panel a left; panels b and c right, crosses shown), the age range (18–93), the height ranges (males 155–193 cm, females 139–183 cm) and each panel's value range against its printed axis. This supplements the checks above; it is not human signoff.

## Files

- Frozen snapshot: `Pakkenberg_Gundersen_1997_Figure2_snapshot.csv` (187 data rows + 9 context rows: the caption verbatim, one units row per panel, a method row, and the four printed mean crosses), built by `Pakkenberg_Gundersen_1997_Figure2_snapshot.py`.
- Calibration record: `Pakkenberg_Gundersen_1997_Figure2_calibrations.csv`.
- Adjudication record: `Pakkenberg_Gundersen_1997_Figure2_adjudications.csv` (12 rows).
- Reader: `Pakkenberg_Gundersen_1997_Figure2.R` → analysis CSV `Pakkenberg_Gundersen_1997_Figure2.csv` and public TSV `__Public/comparative-data/10.1002%2F(SICI)1096-9861(19970728)384%3A2%3C312%3A%3AAID-CNE10%3E3.0.CO%3B2-K_Figure2.tsv`.
- Definitions: `reference_tables/Pakkenberg_Gundersen_1997_Figure2_definitions.csv`.
- Registry record: `reference_tables/Pakkenberg_Gundersen_1997_Figure2_registry.csv`.
- Internal check: `internal_checks/Pakkenberg_Gundersen_1997_Figure2_internal_check.R` and `..._results.csv`.

Human visual check of snapshot: **Pending human RA**.

Built 2026-12-27 (AI assistant).
