# Azevedo_etal_2009_ResultsText

Azevedo, F. A. C., et al. (2009). Equal numbers of neuronal and nonneuronal cells make the human brain an isometrically scaled-up primate brain. *Journal of Comparative Neurology*, *513*(5), 532–541. https://doi.org/10.1002/cne.21974

**Data role: primary.** The quantitative statements of the Results text (printed p. 535) about the human sample (four male brains, from men aged 50, 51, 54 and 71 years): per structure (whole brain, cerebral cortex, cerebellum, rest of brain) the printed mean ± SD of mass, total cells, neurons and non-neuronal cells where the text prints them, the printed percentages and nonneuronal/neuronal ratios, the cortical white-matter sub-analysis, and the printed range of whole-brain neuron numbers — 21 observations. This item complements `Azevedo_etal_2009_Table1` in the same folder: the text carries the SDs Table 1 omits, and more precise (unrounded) means.

## Frozen source and reader

The snapshot is a constructed matrix, `Azevedo_etal_2009_ResultsText_snapshot.csv`: one row per observation in source order, with the printed value and unit, SD, range and percentage where printed, a qualifier, the printed page and paragraph, and the verbatim source wording of the supporting passage. The wording is publisher text, so the public snapshot is the **redacted twin**: its `source_wording` column carries `sha256:<16 hex>` tokens, and the unredacted snapshot is in Evo-Trait-Data-sources at the same relative path. The twin's register row is the piece `reference_tables/Azevedo_etal_2009_ResultsText_redaction.csv` (class WORDING_COLUMNS), written with `_tools/registry/add_redaction_row.py`.

The snapshot was constructed by an AI assistant (Muse) on 25 Dec 2026 from the publisher PDF (`Azevedo_etal_2009/Azevedo-2009-Equal numbers of neu.pdf`, held in the private source repository; its register row in `_SOURCE_DISPOSITION/private_source_register.csv` predates this item and is not duplicated): the two-column Results layout of p. 535 was reconstructed in reading order from the text layer, and every value was checked against the reconciliation targets in the Table 1 item's README cross-checks (all agree; see the internal check).

`Azevedo_etal_2009_ResultsText.R` (base R) reads only the snapshot. It converts cell numbers to millions (billion × 1000, SD likewise) and writes:

- the analysis CSV `Azevedo_etal_2009_ResultsText.csv` (21 rows; printed value and unit kept beside the converted `value`/`unit`);
- the public TSV `__Public/comparative-data/10.1002%2Fcne.21974_ResultsText.tsv`.

Definitions: `reference_tables/Azevedo_etal_2009_ResultsText_definitions.csv`.

## The printed range of whole-brain neuron numbers

Printed on p. 535, Results, second paragraph, in the sentence that spans the two columns of the page (it begins at the foot of the left column, "Overall, the nonneuronal/neuronal ratio in the whole human brain is close to 1 (Fig. 2), insofar as half of the cells in the…", and continues at the head of the right column): half of the cells in the human brain, or 86.06 ± 8.12 billion, are neurons, with the range given parenthetically as 78.82–95.40 billion neurons. The range is carried on the whole-brain Neurons row of the snapshot and CSV (`range_low_as_printed` / `range_high_as_printed`); the four individual values are not printed by Azevedo et al. and are not data rows of this item.

The printed mean, SD and range at n = 4 jointly determine the four individual values. Goriely (2025, *Brain*, 148, 689–691) published that reconstitution; the internal check verifies its arithmetic against the printed statistics, but the reconstituted values are derived, not printed, and are not entered here as data.

## What the text does not print

- No per-structure mass means: only the whole-brain mass (1,508.91 ± 299.14 g) and the mass percentages (cerebral cortex 82%, cerebellum 10%) are printed. Table 1's rounded structure masses are not imported.
- No RoB neuron mean: the text prints only that fewer than 1% of all brain neurons are in the RoB (carried as a `NeuronsPercent` row). The mean (0.69 billion) is in Table 1.
- No numeric cell densities: the text states only that the neuronal and nonneuronal densities fall in the range observed in nonhuman primates (Herculano-Houzel et al., 2007). Densities appear in the paper's figures, which are not this item.
- The scaling-rules paragraph's expected values (a primate brain of 1,508 g expected to have 94 billion neurons, etc.) are predictions from Herculano-Houzel et al. (2007), not this paper's data — the same Expected/Observed distinction as the Table 1 item — and are not captured.

## Internal checks

`internal_checks/Azevedo_etal_2009_ResultsText_internal_check.R` writes `internal_checks/Azevedo_etal_2009_ResultsText_internal_check.csv`: (1) the text means against the Table 1 item's observed values (agreement within rounding, including the cerebellar total 85.08 in the text vs 85.07 as the sum of Table 1's printed parts, a 0.01 rounding difference the Table 1 README already notes); (2) the consistency of the printed range endpoints with the printed mean ± SD at n = 4, with the arithmetic shown in the check file.

**Human visual check of snapshot:** Pending human RA.

Reader: AI assistant (Muse), 25 Dec 2026; R run on the build machine (the `validate_dataset_item()` report could not print there: the R package `fs` is not installed on that machine; the reader warns and continues).
