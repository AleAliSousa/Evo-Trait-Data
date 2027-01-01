# Kjær_etal_2017_Figure2

Item encoded: `10.1093%2Fcercor%2Fbhw314_Figure2`. Data role: primary. Team Pakkenberg,
Taxon Humans. Human visual check of snapshot: **Pending human RA**.

Source locator: Figure 2, journal p. 5481, in the publisher PDF held in
Evo-Trait-Data-sources (see the paper README for bytes and sha256).

## Content

Digitized individual bilateral neocortical cell numbers: panels (a) neurons, (b) total glia, (c) oligodendrocytes, (d) astrocytes, (e) microglia, 10 children each, plus panel (f) percent-distribution stacked bars, 40 segment rows. 90 data rows. This figure is the only source of individual cell numbers in the paper.

## Method and checks

The publisher PDF holds the figure as a 1346×1695 grayscale raster; `Kjær_etal_2017_Figure2_snapshot.py` extracts it losslessly via the private source and calibrates each axis through its printed ticks (`_calibrations.csv`); overlapping newborn/14-day markers and panel (f) boundaries are adjudicated in `_adjudications.csv`. Caption symbols (open female, solid male) are drawn reversed for the four oldest children in every scatter panel: `sex` follows Tables 1–2, `plot_symbol` records the drawing (errata E002). The panel (b) printed regression equation disagrees with the Results text and the points (errata E003). Internal check: 107 agree, 4 reported printed faults, of 111. Replot: `LC_ALL=C.UTF-8 Rscript --vanilla Kjær_etal_2017/Kjær_etal_2017_Figure2_replot.R` from the repository root; regression lines/bands are not extracted data and are omitted. Symbols in the replot follow the drawing, so the reversal is visible.

Files: `Kjær_etal_2017_Figure2_snapshot.csv` (frozen representation), `Kjær_etal_2017_Figure2.R`
(reader), `Kjær_etal_2017_Figure2.csv` (analysis table),
`reference_tables/Kjær_etal_2017_Figure2_definitions.csv`,
`reference_tables/Kjær_etal_2017_Figure2_registry.csv`, and the public TSV
`__Public/comparative-data/10.1093%2Fcercor%2Fbhw314_Figure2.tsv`. Printed values are kept
exactly as printed; faults are recorded in
`reference_tables/Kjær_etal_2017_errata.csv`, never silently repaired.
Cohort pairing: Kjær et al. 2017 and Sigaard et al. 2016 measure the
same brains for neocortex and white matter; never pool them as
independent samples (paper README).
