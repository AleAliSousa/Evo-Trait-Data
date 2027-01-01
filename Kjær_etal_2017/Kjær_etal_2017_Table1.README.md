# Kjær_etal_2017_Table1

Item encoded: `10.1093%2Fcercor%2Fbhw314_Table1`. Data role: primary. Team Pakkenberg,
Taxon Humans. Human visual check of snapshot: **Pending human RA**.

Source locator: Table 1, journal p. 5478, in the publisher PDF held in
Evo-Trait-Data-sources (see the paper README for bytes and sha256).

## Content

Age, cause of death, fixed brain weight and time in fixative for the 10 children, exactly as printed. Table 1 prints no sex column, so the analysis table has none; sex is in Table 2 and is not copied across items. `age_months` is derived (newborn 0, 14 days 0.46).

## Method and checks

Snapshot transcribed as printed; reader `Kjær_etal_2017_Table1.R` writes the analysis CSV and public TSV. Cohort pairing with Sigaard et al. 2016 is stated in the paper README; the matching Table 1 values are the evidence.

Files: `Kjær_etal_2017_Table1_snapshot.csv` (frozen representation), `Kjær_etal_2017_Table1.R`
(reader), `Kjær_etal_2017_Table1.csv` (analysis table),
`reference_tables/Kjær_etal_2017_Table1_definitions.csv`,
`reference_tables/Kjær_etal_2017_Table1_registry.csv`, and the public TSV
`__Public/comparative-data/10.1093%2Fcercor%2Fbhw314_Table1.tsv`. Printed values are kept
exactly as printed; faults are recorded in
`reference_tables/Kjær_etal_2017_errata.csv`, never silently repaired.
Cohort pairing: Kjær et al. 2017 and Sigaard et al. 2016 measure the
same brains for neocortex and white matter; never pool them as
independent samples (paper README).
