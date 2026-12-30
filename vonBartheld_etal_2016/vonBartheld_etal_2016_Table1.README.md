# vonBartheld_etal_2016_Table1

von Bartheld, C. S., Bahney, J., & Herculano-Houzel, S. (2016). The search for true numbers of neurons and glial cells in the human brain: A review of 150 years of cell counting. *Journal of Comparative Neurology*, *524*(18), 3865–3895. https://doi.org/10.1002/cne.24040

**Data role: secondary.** Table 1 (printed p. 3870) compiles published estimates of the numbers of neurons (N), non-neurons (nN) and glia (G) in the human cerebral cortex (in billion), from Meynert (1868/1872) to Andrade-Moraes et al. (2013): 33 rows, one per printed row. No row is this review's own measurement. Per-row sources resolve through `reference_tables/vonBartheld_etal_2016_Table1_references.csv` (32 keys; Haug 1959 is cited in the table but has no entry in the review's LITERATURE CITED — see the note in that file).

## Frozen source and reader

The snapshot `vonBartheld_etal_2016_Table1_snapshot.csv` keeps the printed form: title row, header row, the 33 data rows in printed order, and the printed footnote as the last row. Bracketed cells (values that include white matter, per the footnote) stay bracketed in the snapshot; the reader exposes them through the `*_includes_wm` flags. The Pakkenberg & Gundersen (1997) N Total cell prints the sex-specific means with the full range in brackets ("19.3-22.8 [range: 14.7-32.0]"); the bracketed range is carried in `N_total_note` and parsed into `N_total_range_low_bn` / `N_total_range_high_bn`.

The snapshot was transcribed by an AI assistant (Muse) on 27 Dec 2026 from the publisher PDF (held in Evo-Trait-Data-sources at `vonBartheld_etal_2016/vonBartheld_etal_2016.pdf`; register row in `_SOURCE_DISPOSITION/private_source_register.csv`) and cross-checked cell by cell against the PMC XML of the same article (PMC5063692); the two agree for this table. Ranges print tight (hyphen, no spaces).

`vonBartheld_etal_2016_Table1.R` (base R) reads only the snapshot. It parses each printed cell into value/min/max (value = midpoint where a range is printed), an SD where printed (Haug 1985), and the bracket/tilde flags, and writes:

- the analysis CSV `vonBartheld_etal_2016_Table1.csv` (33 rows; every printed cell kept beside its parsed values);
- the public TSV `__Public/comparative-data/10.1002%2Fcne.24040_Table1.tsv`.

Definitions: `reference_tables/vonBartheld_etal_2016_Table1_definitions.csv`.

**Human visual check of snapshot:** Pending human RA.

Reader: AI assistant (Muse), 27 Dec 2026; R run on the build machine (the `validate_dataset_item()` report could not print there: the R package `fs` is not installed on that machine; the reader warns and continues).
