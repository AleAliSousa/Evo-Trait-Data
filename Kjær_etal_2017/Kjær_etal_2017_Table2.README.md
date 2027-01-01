# Kjær_etal_2017_Table2

Item encoded: `10.1093%2Fcercor%2Fbhw314_Table2`. Data role: primary. Team Pakkenberg,
Taxon Humans. Human visual check of snapshot: **Pending human RA**.

Source locator: Table 2, journal p. 5479, in the publisher PDF held in
Evo-Trait-Data-sources (see the paper README for bytes and sha256).

## Content

Sex, glia/neuron ratio, bilateral neocortex/archicortex/white-matter/central-gray/ventricular volumes and neocortical surface area for the 10 children, plus the printed Mean, Range and CV rows (13 rows). Range-row measure cells are blank; printed ranges sit in `*_range_as_printed` columns. Volumes are kept in printed cm³ with mm³ conversions added. Volumes and surface area are shrinkage-affected; total cell numbers are not, per the paper.

## Method and checks

The first two child rows are both printed "Newborn" (both Female); by Table 1 order the second is the 14-day-old female. `age_as_printed` keeps the label and `subject_age_months` records 0.46 (errata E001). The printed glia/neuron ratios at 19 and 33 months disagree with Figure 2 and with the table Mean/CV rows (errata E006); reader checks recompute every Mean/Range/CV cell: 26 of 28 agree, the two failures being that ratio summary.

Files: `Kjær_etal_2017_Table2_snapshot.csv` (frozen representation), `Kjær_etal_2017_Table2.R`
(reader), `Kjær_etal_2017_Table2.csv` (analysis table),
`reference_tables/Kjær_etal_2017_Table2_definitions.csv`,
`reference_tables/Kjær_etal_2017_Table2_registry.csv`, and the public TSV
`__Public/comparative-data/10.1093%2Fcercor%2Fbhw314_Table2.tsv`. Printed values are kept
exactly as printed; faults are recorded in
`reference_tables/Kjær_etal_2017_errata.csv`, never silently repaired.
Cohort pairing: Kjær et al. 2017 and Sigaard et al. 2016 measure the
same brains for neocortex and white matter; never pool them as
independent samples (paper README).
