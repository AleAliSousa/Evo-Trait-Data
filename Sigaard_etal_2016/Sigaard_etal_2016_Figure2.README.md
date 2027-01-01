# Sigaard_etal_2016_Figure2

Item encoded: `10.1093%2Fcercor%2Fbhu178_Figure2`. Data role: primary. Team Pakkenberg,
Taxon Humans. Human visual check of snapshot: **Pending human RA**.

Source locator: Figure 2, journal p. 92, in the publisher PDF held in
Evo-Trait-Data-sources (see the paper README for bytes and sha256).

## Content

Digitized individual bilateral white-matter cell numbers: panels (a) neurons, (b) microglia, (c) oligodendrocytes, (d) astrocytes, 9 infants each, 36 rows. This figure is the only source of individual cell numbers in the paper. The gray symbol in panel (b) is the 23-month-old meningitis case.

## Method and checks

The publisher PDF holds the figure as an 878×750 grayscale raster; `Sigaard_etal_2016_Figure2_snapshot.py` extracts it losslessly via the private source and calibrates each axis through its printed ticks; overlapping newborn/14-day markers are adjudicated in `_adjudications.csv`. Printed microglia summaries exclude the gray point unstated (errata E001); the plotted point is kept. Internal check: 26 agree, 1 reported printed fault, of 27. Replot: `LC_ALL=C.UTF-8 Rscript --vanilla Sigaard_etal_2016/Sigaard_etal_2016_Figure2_replot.R`; regression lines/bands omitted as not extracted data; the meningitis point is drawn gray.

Files: `Sigaard_etal_2016_Figure2_snapshot.csv` (frozen representation), `Sigaard_etal_2016_Figure2.R`
(reader), `Sigaard_etal_2016_Figure2.csv` (analysis table),
`reference_tables/Sigaard_etal_2016_Figure2_definitions.csv`,
`reference_tables/Sigaard_etal_2016_Figure2_registry.csv`, and the public TSV
`__Public/comparative-data/10.1093%2Fcercor%2Fbhu178_Figure2.tsv`. Printed values are kept
exactly as printed; faults are recorded in
`reference_tables/Sigaard_etal_2016_errata.csv`, never silently repaired.
Cohort pairing: Kjær et al. 2017 and Sigaard et al. 2016 measure the
same brains for neocortex and white matter; never pool them as
independent samples (paper README).
