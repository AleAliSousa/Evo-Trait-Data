# vonBartheld_etal_2016_Table4

von Bartheld, C. S., Bahney, J., & Herculano-Houzel, S. (2016). The search for true numbers of neurons and glial cells in the human brain: A review of 150 years of cell counting. *Journal of Comparative Neurology*, *524*(18), 3865–3895. https://doi.org/10.1002/cne.24040

**Data role: secondary.** Table 4 (printed p. 3875) compiles published estimates of cell numbers in the human cerebellum (both sides together) in five printed sections — Purkinje cells (13 rows), Granule cells (7), Total neurons (5), Glial cells (1), Non-neuronal cells (2): 28 rows. The section of each row is carried as `cell_type`. No row is this review's own measurement. Per-row sources resolve through `reference_tables/vonBartheld_etal_2016_Table4_references.csv` (18 keys; three cited sources — Riedel et al. 1989, Korbo and Andersen 1995, Kiessling et al. 2014 — have no entry in the review's LITERATURE CITED; see the notes in that file).

## Frozen source and reader

The snapshot `vonBartheld_etal_2016_Table4_snapshot.csv` keeps the printed form: title row, header row, the five section header rows and 28 data rows in printed order, and the printed footnote as the last row. The superscript footnote marker on the Kiessling et al. (2014) Purkinje Method cell stays in the snapshot and is exposed as `footnote_1`.

The snapshot was transcribed by an AI assistant (Muse) on 27 Dec 2026 from the publisher PDF (held in Evo-Trait-Data-sources at `vonBartheld_etal_2016/vonBartheld_etal_2016.pdf`) and cross-checked against the PMC XML of the same article (PMC5063692). The printed table spells the method "Isotropic Fractionator" where the XML abbreviates "IF"; the printed form governs.

`vonBartheld_etal_2016_Table4.R` (base R) reads only the snapshot, converts each printed coefficient × 10^6 / 10^9 into million cells (value = midpoint where a range is printed), and writes:

- the analysis CSV `vonBartheld_etal_2016_Table4.csv` (28 rows; the printed cell is kept beside the parsed values);
- the public TSV `__Public/comparative-data/10.1002%2Fcne.24040_Table4.tsv`.

Definitions: `reference_tables/vonBartheld_etal_2016_Table4_definitions.csv`.

**Human visual check of snapshot:** Pending human RA.

Reader: AI assistant (Muse), 27 Dec 2026; R run on the build machine (the `validate_dataset_item()` report could not print there: the R package `fs` is not installed on that machine; the reader warns and continues).
