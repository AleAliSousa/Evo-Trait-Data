# vonBartheld_etal_2016_Table6

von Bartheld, C. S., Bahney, J., & Herculano-Houzel, S. (2016). The search for true numbers of neurons and glial cells in the human brain: A review of 150 years of cell counting. *Journal of Comparative Neurology*, *524*(18), 3865–3895. https://doi.org/10.1002/cne.24040

**Data role: both (primary and secondary, per row).** Table 6 (printed p. 3881) compiles 63 reports (1895–2015) of glia-neuron ratios (GNRs) and of numbers of total cells, glia and neurons in the human brain — the review's catalogue of the field's historical claims, from Donaldson's 3 billion neurons to the isotropic-fractionator counts. Rows shaded in gray in print are based on the cited author's own data (printed footnote; 5 rows: Blinkov & Glezer 1968, Szentagothai 1983, Haug 1986, Azevedo et al. 2009, Andrade-Moraes et al. 2013); the reader carries the shading, read from the publisher PDF page render on 27 Dec 2026, as `primary_data_shaded` and as the per-row `data_role`. Bracketed numbers are implied, not stated explicitly (printed footnote), and are flagged per column. Per-row sources resolve through `reference_tables/vonBartheld_etal_2016_Table6_references.csv` (63 keys; three cited sources — Stevens 1979, Damask & Swenberg 1984, Levitan & Kaczmarek 2002 — have no entry in the review's LITERATURE CITED; see the notes in that file).

**Count once.** The Azevedo et al. (2009) and Andrade-Moraes et al. (2013) rows compile the same observations held in this dataset as the Azevedo et al. 2009 and Andrade-Moraes et al. 2013 items; do not count them twice.

## Frozen source and reader

The snapshot `vonBartheld_etal_2016_Table6_snapshot.csv` keeps the printed form: title row, header row, the 63 data rows in printed order, and the printed footnote as the last row. Many GNR cells are verbatim claims rather than numbers; the printed cell is the record and the parsed ratio is empty there.

The snapshot was transcribed by an AI assistant (Muse) on 27 Dec 2026 from the publisher PDF (held in Evo-Trait-Data-sources at `vonBartheld_etal_2016/vonBartheld_etal_2016.pdf`). The PMC XML of the same article (PMC5063692) was used as a cross-check for cell strings, but it omits empty interior cells and shifts values between columns, so column placement was verified against the PDF text layer's word coordinates. One placement anomaly is the paper's own: Wittrock (1977)'s "20-200 bn" prints in the Neuron # column (the XML places it under Glia #); the printed placement governs and the value is carried as a neuron number.

`vonBartheld_etal_2016_Table6.R` (base R) reads only the snapshot, parses the leading ratio of each GNR cell and each number cell into billion (trillions ×1000; value = midpoint where a range or two alternatives are printed), with the printed cell, bounds, tilde/bracket flags and trailing notes kept, and writes:

- the analysis CSV `vonBartheld_etal_2016_Table6.csv` (63 rows);
- the public TSV `__Public/comparative-data/10.1002%2Fcne.24040_Table6.tsv`.

Definitions: `reference_tables/vonBartheld_etal_2016_Table6_definitions.csv`.

**Human visual check of snapshot:** Pending human RA.

Reader: AI assistant (Muse), 27 Dec 2026; R run on the build machine (the `validate_dataset_item()` report could not print there: the R package `fs` is not installed on that machine; the reader warns and continues).
