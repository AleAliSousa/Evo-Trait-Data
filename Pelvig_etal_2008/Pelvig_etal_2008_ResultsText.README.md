# Pelvig_etal_2008_ResultsText

**Citation.** Pelvig, D. P., Pakkenberg, H., Stark, A. K., & Pakkenberg, B. (2008). Neocortical glial cell numbers in human brains. *Neurobiology of Aging*, *29*(11), 1754–1762. https://doi.org/10.1016/j.neurobiolaging.2007.04.013

**Item.** The group values the paper prints for its own data, captured as a constructed text snapshot of 51 records from the article prose: the cohort (31 subjects; mean ages and ranges by sex; postmortem interval; Materials), the volumetric shrinkage and the coefficients of error of the estimates (Methods), the mean neocortical numbers of oligodendrocytes, astrocytes, microglia, total glial cells, neurons and all cells by sex, the glial distribution percentages, and the correlations with age, neuron number and neocortical volume (Results), and the glia/neuron ratios, the percentage sex differences and the 27% oligodendrocyte decrease over adult life (Discussion).

**Data role: primary.** Observation level: group summary (a sex group, or all 31 subjects). Values are kept in the printed units (billion cells; percent; years; hours); P values are kept as numbers and as printed text. Each value is captured once: the totals restated in the Discussion and in the conclusions are the Results values and are not duplicated. The means are not corrected for age (the female group is older: mean 65.1 vs 57.4 years).

**Not captured, deliberately:**
- Per-individual values: printed only in Figures 2–5 — the `Pelvig_etal_2008_Figures2-5` item.
- The r and P of the astrocyte and microglia age correlations: the text reports their significance only (astrocytes not significant in either sex; microglia significant in females only) and the values are printed only in Figure 3. The two records carry that qualifier, with no invented numbers.
- Values of other studies quoted in the Introduction and Discussion (e.g. Pakkenberg & Gundersen 1997) — not this paper's data.

## Files

- `Pelvig_etal_2008_ResultsText_snapshot.csv` — the frozen PUBLIC snapshot. Its `source_wording` column is redacted: each cell is `sha256:` + the first 16 hex digits of the SHA-256 of the verbatim wording. The unredacted snapshot is a verbatim-class file held in the private repository (Evo-Trait-Data-sources, same path); the redaction is registered in the piece beside this item in `reference_tables/`.
- `Pelvig_etal_2008_ResultsText_snapshot.py` — writes the public twin from the private snapshot, reached only through `evom1_verbatim_file()` (`_helpers/sources_root.py`); it refuses to overwrite a differing frozen file. Python because the build R (base packages only) has no SHA-256; the reader itself is R.
- `Pelvig_etal_2008_ResultsText.R` — the reader; writes the analysis CSV and the public TSV. It refuses to run if any public wording cell is not a hash token.
- `Pelvig_etal_2008_ResultsText.csv` — the analysis table (51 rows). The wording (and its hash) is not carried into the analysis table; `record_id` + `journal_page` are the link back to the snapshot.
- Public TSV: `__Public/comparative-data/10.1016%2Fj.neurobiolaging.2007.04.013_ResultsText.tsv`.
- `reference_tables/Pelvig_etal_2008_ResultsText_definitions.csv`, `reference_tables/Pelvig_etal_2008_ResultsText_registry.csv`, `reference_tables/Pelvig_etal_2008_ResultsText_redaction.csv`.

## Checks

Table self-checks in the reader (build HOWTO §7a) on the printed values — 4 of 8 agree; the four that flag are small inconsistencies in the printed values themselves, kept as printed:
- Glia + neurons reproduce the printed totals exactly in both sexes (27.9 + 21.4 = 49.3; 38.9 + 26.3 = 65.2), and the male glia/neuron ratio and the male glial shares check out (38.9/26.3 = 1.479 against the printed 1.49; shares sum to 100.0).
- The three printed cell-type means fall 0.3 billion short of the printed total glial cells in both sexes (females 21.0 + 4.8 + 1.8 = 27.6 against 27.9; males 28.8 + 7.8 + 2.0 = 38.6 against 38.9) — more than the rounding of four values printed to 0.1 can explain (0.2); the components and the totals were evidently rounded from unrounded data separately.
- The printed female glia/neuron ratio (1.32) is not the ratio of the printed totals (27.9/21.4 = 1.30); the authors computed it from unrounded data.
- The printed female glial shares sum to 99.4, not 100 (75.6 + 17.3 + 6.5).

## Human check

Human visual check of snapshot: **Pending human RA**.
