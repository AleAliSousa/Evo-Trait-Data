# vonBartheld_etal_2016_Table2

von Bartheld, C. S., Bahney, J., & Herculano-Houzel, S. (2016). The search for true numbers of neurons and glial cells in the human brain: A review of 150 years of cell counting. *Journal of Comparative Neurology*, *524*(18), 3865–3895. https://doi.org/10.1002/cne.24040

**Data role: secondary.** Table 2 (printed p. 3872) compiles published glia-neuron ratios (GNRs) and non-neuron-neuron ratios (nNNRs) for human cerebral cortex, gray matter only unless the Comments cell says otherwise: 22 rows, one per printed row. No row is this review's own measurement. Per-row sources resolve through `reference_tables/vonBartheld_etal_2016_Table2_references.csv` (19 keys).

## Frozen source and reader

The snapshot `vonBartheld_etal_2016_Table2_snapshot.csv` keeps the printed form: title row, header row, the 22 data rows in printed order, and the two printed footnote rows last. The superscript footnote markers on the two Leuba & Garey GNR cells stay in the snapshot and are exposed as `footnote_1`.

The snapshot was transcribed by an AI assistant (Muse) on 27 Dec 2026 from the publisher PDF (held in Evo-Trait-Data-sources at `vonBartheld_etal_2016/vonBartheld_etal_2016.pdf`) and cross-checked against the PMC XML of the same article (PMC5063692). Two XML artifacts were corrected against the PDF: the XML carries a stray "_" row under the header, and it places the Hyden & Pigon (1960) "No primary data or reference provided" text as a footnote where the printed table puts it in the Comments column (the GNR 10 itself prints in the table).

`vonBartheld_etal_2016_Table2.R` (base R) reads only the snapshot, parses each ratio cell into value/min/max (value = midpoint where a range is printed; printed ranges descend where females precede males — the printed cell is kept beside the parsed values), and writes:

- the analysis CSV `vonBartheld_etal_2016_Table2.csv` (22 rows);
- the public TSV `__Public/comparative-data/10.1002%2Fcne.24040_Table2.tsv`.

Definitions: `reference_tables/vonBartheld_etal_2016_Table2_definitions.csv`.

**Human visual check of snapshot:** Pending human RA.

Reader: AI assistant (Muse), 27 Dec 2026; R run on the build machine (the `validate_dataset_item()` report could not print there: the R package `fs` is not installed on that machine; the reader warns and continues).
