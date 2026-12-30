# vonBartheld_etal_2016_ResultsText

von Bartheld, C. S., Bahney, J., & Herculano-Houzel, S. (2016). The search for true numbers of neurons and glial cells in the human brain: A review of 150 years of cell counting. *Journal of Comparative Neurology*, *524*(18), 3865–3895. https://doi.org/10.1002/cne.24040

**Data role: secondary and derived.** This item holds the review's own quantitative conclusions in its text (15 observations): the abstract's verdict that the isotropic fractionator demonstrates a whole-brain glia:neuron ratio of less than 1:1 and fewer than 100 billion glial cells, and that histological data always supported a 1:1 ratio and a 40–130 billion glial range; the cortical conclusions (most studies put total cortical neurons at 10–20 billion; the gray-matter GNR of 1.5 was confirmed by numerous investigations); the cerebellar conclusions (50–70 billion granule cells as the most plausible range; GNR about 0.05; about 3 billion glial cells; a maximal GNR of 0.23; cortex and cerebellum together 0.8–0.9); a whole-brain GNR of at most 4 without the cerebellum; the fractionator neuron range of 67–86 billion; total glia well below 85 billion; and the survey result that 20 of 23 authors give neuron numbers between 10 and 100 billion. The refuted historical claims (100 billion neurons, one trillion glia, a 10:1 GNR) are not conclusions; they are compiled rows of the Table 6 item.

## Frozen source and reader

The snapshot is a constructed matrix (one row per observation, with the printed value, unit, range, qualifier and the source wording of the supporting passage), authored by an AI assistant (Muse) on 27 Dec 2026 from the publisher PDF (held in Evo-Trait-Data-sources at `vonBartheld_etal_2016/vonBartheld_etal_2016.pdf`); every passage was verified against the PDF text layer. The unredacted snapshot is in Evo-Trait-Data-sources at the same path; the public snapshot here is the redacted twin (the `source_wording` column is hashed; redaction piece: `reference_tables/vonBartheld_etal_2016_ResultsText_redaction.csv`).

`vonBartheld_etal_2016_ResultsText.R` (base R) reads only the snapshot, converts cell numbers to million (ratios unchanged), and writes:

- the analysis CSV `vonBartheld_etal_2016_ResultsText.csv` (15 rows);
- the public TSV `__Public/comparative-data/10.1002%2Fcne.24040_ResultsText.tsv`.

Definitions: `reference_tables/vonBartheld_etal_2016_ResultsText_definitions.csv`.

**Human visual check of snapshot:** Pending human RA.

Reader: AI assistant (Muse), 27 Dec 2026; R run on the build machine (the `validate_dataset_item()` report could not print there: the R package `fs` is not installed on that machine; the reader warns and continues).
