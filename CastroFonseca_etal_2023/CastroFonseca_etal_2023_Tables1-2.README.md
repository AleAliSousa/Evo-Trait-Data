# CastroFonseca_etal_2023_Tables1-2

**Citation.** Castro-Fonseca, E., Morais, V., da Silva, C. G., Wollner, J., Freitas, J., Mello-Neto, A. F., Oliveira, L. E., de Oliveira, V. C., Leite, R. E. P., Alho, A. T., Rodriguez, R. D., Ferretti-Rebustini, R. E. L., Suemoto, C. K., Jacob-Filho, W., Nitrini, R., Pasqualucci, C. A., Grinberg, L. T., Tovar-Moll, F., & Lent, R. (2023). The influence of age and sex on the absolute cell numbers of the human brain cerebral cortex. *Cerebral Cortex*, *33*(13), 8654–8666. https://doi.org/10.1093/cercor/bhad148

**Item.** Tables 1 and 2 — the per-subject clinical and demographic variables of the study's 43 included subjects: Table 1 (journal p. 8658) lists the 32 male subjects, Table 2 (journal p. 8659) the 11 female subjects, with identical columns. One item for the two tables, because they are one table split by sex (the same arrangement as the Armstrong__1979_Tables1-9 item: one item, one snapshot file per table).

**Data role: primary.** These are the authors' own subject data. Observation level: individual subject (one row per subject). Species: *Homo sapiens* throughout (named in the title and Methods; the tables print no species column).

## Files

- `CastroFonseca_etal_2023_Tables1-2_Table1_snapshot.csv`, `CastroFonseca_etal_2023_Tables1-2_Table2_snapshot.csv` — the frozen snapshots: each table exactly as printed (caption row, header row, one row per subject, footnote row).
- `CastroFonseca_etal_2023_Tables1-2.R` — the reader; writes the analysis CSV and the public TSV.
- `CastroFonseca_etal_2023_Tables1-2.csv` — the analysis table (43 rows).
- Public TSV: `__Public/comparative-data/10.1093%2Fcercor%2Fbhad148_Tables1-2.tsv`.
- `reference_tables/CastroFonseca_etal_2023_Tables1-2_definitions.csv` — the column/variable definitions.
- `reference_tables/CastroFonseca_etal_2023_Tables1-2_registry.csv` — the registry record.
- `../internal_checks/` — the internal check of these tables against the Results text (see below).

## Source and capture

The publisher PDF is private (Evo-Trait-Data-sources; open-access publisher copy at eScholarship, also PMC10321098). The tables were transcribed by the AI assistant on 2026-12-21 from 200-dpi renders of journal pp. 8658–8659 (snapshot HOWTO method 5, manual entry), and every cell was then cross-checked against the born-digital PDF's text layer by positional extraction: the two agree everywhere, so no cell rests on the text layer alone or on the image alone. Headings, row order, units and the footnotes are preserved as printed; brain mass keeps its printed thousands comma in the snapshots (the reader strips it); "NA" cells are printed tokens (not available) and are kept as printed text.

## Checks

- The reader prints no table checks of its own (build HOWTO §7a): the tables contain no totals or other relation recomputable from their own cells.
- **Internal check** (`../internal_checks/CastroFonseca_etal_2023_Tables1-2_internal_check.R` + results CSV): the Results text's printed group statistics recomputed from these tables. 12 of 19 checks agree, and every disagreement is explained by the paper itself:
  - Subject numbers (32 men, 11 women), age ranges (men 29–85, women 25–87), mean ± SD ages (men 56.6 ± 11.7, women 63.3 ± 20.7) and the age comparison's P (recomputed 0.326 vs printed 0.33) all reproduce within rounding — the transcription and the printed text agree.
  - The brain-mass statistics do **not** reproduce: recomputed from the 43 tabulated subjects, men are 1320.8 ± 147.5 g and women 1128.2 ± 98.4 g, against the printed 1304 ± 120 g and 1135 ± 104 g. The paper says why (Results, p. 8658): "For brain mass comparison, we included more cases because of data availability" — the printed brain-mass statistics were computed on more cases than the 43 in the tables. The sex difference itself agrees (recomputed P = 0.00005, printed P < 0.001).
  - The brain-mass/age correlation: raw Pearson r over the 43 subjects is −0.38; the sex-partial correlation (the paper includes sex as a covariate in its correlation tests, Methods p. 8657) is −0.33, against the printed −0.31 (P = 0.02; recomputed P = 0.031 for the partial r). The residual difference is consistent with the same larger brain-mass case set.

## Human check

Human visual check of snapshot: **Pending human RA**.
