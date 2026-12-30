# vonBartheld_etal_2016_Table3

von Bartheld, C. S., Bahney, J., & Herculano-Houzel, S. (2016). The search for true numbers of neurons and glial cells in the human brain: A review of 150 years of cell counting. *Journal of Comparative Neurology*, *524*(18), 3865–3895. https://doi.org/10.1002/cne.24040

**Data role: both (primary and secondary, per row).** Table 3 (printed p. 3874) compiles the types of glial cells contributing to the total number of glia in the human brain — percentages of oligodendrocytes, astrocytes and microglia — in 23 study entries. Rows shaded in gray in print report the cited study's own primary data (printed footnote); the reader carries the shading, read from the publisher PDF page render on 27 Dec 2026, as `primary_data_shaded` and as the per-row `data_role` (14 primary rows, 9 secondary rows). Per-row sources resolve through `reference_tables/vonBartheld_etal_2016_Table3_references.csv` (15 keys).

## Frozen source and reader

The snapshot `vonBartheld_etal_2016_Table3_snapshot.csv` keeps the printed form: title row, header row, the 24 body rows in printed order (including the continuation line of the Glees 1955 entry, which the reader merges into that entry's Comments), and the three printed footnote rows last. Superscript footnote markers on percentage cells stay in the snapshot and are exposed as `footnote_1` / `footnote_2`.

The snapshot was transcribed by an AI assistant (Muse) on 27 Dec 2026 from the publisher PDF (held in Evo-Trait-Data-sources at `vonBartheld_etal_2016/vonBartheld_etal_2016.pdf`) and cross-checked against the PMC XML of the same article (PMC5063692). Two XML errors were corrected against the PDF: the XML prints a microglia value (6%) for Pelvig et al. (2003) that the printed table leaves blank, and it merges the Comments and Authors cells of the Pelvig et al. (2008) row.

`vonBartheld_etal_2016_Table3.R` (base R) reads only the snapshot, parses each percentage cell into value/min/max (value = midpoint where a range is printed) with its printed bound, and writes:

- the analysis CSV `vonBartheld_etal_2016_Table3.csv` (23 rows);
- the public TSV `__Public/comparative-data/10.1002%2Fcne.24040_Table3.tsv`.

Definitions: `reference_tables/vonBartheld_etal_2016_Table3_definitions.csv`.

**Human visual check of snapshot:** Pending human RA.

Reader: AI assistant (Muse), 27 Dec 2026; R run on the build machine (the `validate_dataset_item()` report could not print there: the R package `fs` is not installed on that machine; the reader warns and continues).
