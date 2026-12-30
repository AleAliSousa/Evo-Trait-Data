# OliveiraPinto_etal_2016_ResultsText

Oliveira-Pinto, A. V., et al. (2016). Do age and sex impact on the absolute cell numbers of human brain regions? *Brain Structure and Function*, *221*, 3547–3559. https://doi.org/10.1007/s00429-015-1118-4

**Data role: primary.** The sex-group values reported in the Results text (printed pp. 3551–3553): for the medial temporal lobe (MTL) and the cerebellum, the group means of total cells, neurons, non-neuronal cells, mass, and total / neuronal / non-neuronal density for men and women, each with its group n and the printed p-value of the sex comparison — 28 observations (2 regions × 2 sexes × 7 measures) — plus the 4 group age rows (mean ± SD and range) from the Results' opening paragraph.

## Frozen source and reader

The snapshot is a constructed matrix, `OliveiraPinto_etal_2016_ResultsText_snapshot.csv`: one row per observation in source order, with the printed value and unit, n, SD and range where printed, the p-value, a basis qualifier, the printed page and section, and the verbatim source wording of the supporting passage. The wording is publisher text, so the public snapshot is the **redacted twin**: its `source_wording` column carries `sha256:<16 hex>` tokens, and the unredacted snapshot is in Evo-Trait-Data-sources at the same relative path. The twin's register row is the piece `reference_tables/OliveiraPinto_etal_2016_ResultsText_redaction.csv` (class WORDING_COLUMNS, 32 cells redacted), written with `_tools/registry/add_redaction_row.py`.

The snapshot was constructed by an AI assistant (Muse) on 22 Dec 2026 from the publisher PDF: the two-column Results layout was reconstructed in reading order from the text layer, and every value was verified against the rendered page images (the checklist of 14 sex comparisons and the 4 age rows was checked value by value, including the cerebellar density paragraph on p. 3553).

`OliveiraPinto_etal_2016_ResultsText.R` (base R) reads only the snapshot. It converts cell numbers to millions (billion × 1000) and writes:

- the analysis CSV `OliveiraPinto_etal_2016_ResultsText.csv` (32 rows; printed value and unit kept beside the converted `value`/`unit`);
- the public TSV `__Public/comparative-data/10.1007%2Fs00429-015-1118-4_ResultsText.tsv`.

Definitions: `reference_tables/OliveiraPinto_etal_2016_ResultsText_definitions.csv`. The printed p-value of each sex comparison is carried on both sex rows of the pair (see the definitions note).

## Basis

Per the Methods, the MTL counts are left-hemisphere values multiplied by 2, and the text MTL mass means are likewise bilateral; Table 1's MTL weight column is the single dissected side. The cerebellum was processed whole. Densities are ratios and are unaffected by the doubling. The qualifier column of the snapshot and CSV carries the ×2 note on the MTL count and mass rows.

## Reported, not corrected (Discussion inconsistencies)

- The Discussion gives men's cerebellar non-neuronal cells as **12.2 billion**; the Results (this item) print **11.6 billion**. The Results value stands.
- The Discussion describes the cerebellum age analysis as "**16 women 25–84**"; the sample is **14 women aged 25–82** (Results and Table 1). The Results values stand.

**Human visual check of snapshot:** Pending human RA.

Reader: AI assistant (Muse), 22 Dec 2026; R run on the build machine (the `validate_dataset_item()` report could not print there: the R package `fs` is not installed on that machine; the reader warns and continues).
