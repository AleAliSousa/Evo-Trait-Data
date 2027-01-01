# Sigaard_etal_2016_Figure3

Item encoded: `10.1093%2Fcercor%2Fbhu178_Figure3`. Data role: primary. Team Pakkenberg,
Taxon Humans. Human visual check of snapshot: **Pending human RA**.

Source locator: Figure 3, journal p. 93, in the publisher PDF held in
Evo-Trait-Data-sources (see the paper README for bytes and sha256).

## Content

Exact printed legend percentages (neurons, oligodendrocytes, astrocytes, microglia, unidentified) for the newborn, 8-month, 19-month and 33-month infants, 20 rows. These are the distribution of counted cells, not shares of estimated totals (errata E003); slice angles were not digitized.

## Method and checks

Snapshot script records the legend values and calibrations note; reader writes the analysis CSV and public TSV. Internal check against Figure 2 shares and legend sums: 20 of 20 agree. Replot: `LC_ALL=C.UTF-8 Rscript --vanilla Sigaard_etal_2016/Sigaard_etal_2016_Figure3_replot.R`; pies are drawn from the printed percentages.

Files: `Sigaard_etal_2016_Figure3_snapshot.csv` (frozen representation), `Sigaard_etal_2016_Figure3.R`
(reader), `Sigaard_etal_2016_Figure3.csv` (analysis table),
`reference_tables/Sigaard_etal_2016_Figure3_definitions.csv`,
`reference_tables/Sigaard_etal_2016_Figure3_registry.csv`, and the public TSV
`__Public/comparative-data/10.1093%2Fcercor%2Fbhu178_Figure3.tsv`. Printed values are kept
exactly as printed; faults are recorded in
`reference_tables/Sigaard_etal_2016_errata.csv`, never silently repaired.
Cohort pairing: Kjær et al. 2017 and Sigaard et al. 2016 measure the
same brains for neocortex and white matter; never pool them as
independent samples (paper README).
