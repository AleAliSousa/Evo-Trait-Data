# Pelvig_etal_2008_Table1

**Citation.** Pelvig, D. P., Pakkenberg, H., Stark, A. K., & Pakkenberg, B. (2008). Neocortical glial cell numbers in human brains. *Neurobiology of Aging*, *29*(11), 1754–1762. https://doi.org/10.1016/j.neurobiolaging.2007.04.013

**Item.** Table 1 (journal p. 1755): the clinical data of the study's 31 subjects — sex, age, height, body weight, total weight of brain, and cause of death — one row per subject, in the printed order (the 18 females first, then the 13 males, each sex by increasing age). The table prints no subject identifiers.

**Data role: primary.** Observation level: individual subject. Values are kept in the printed units (years; cm; kg; g). The printed dash (–) means "unknown" (the table's footnote): it becomes NA in the numeric columns and is kept as printed text in the cause-of-death column. Causes of death keep the printed spellings, including the misprints "Exsanguinatio", "Institua cordis", "pulmomalis"/"pulmomales" and "poisening", and the footnote's "infarctation".

## Files

- `Pelvig_etal_2008_Table1_snapshot.csv` — the frozen snapshot: the table as printed (caption row, header row, one row per subject, footnote row), transcribed from a 400-dpi render of journal p. 1755 and cross-checked cell by cell against the PDF text layer (every token agrees).
- `Pelvig_etal_2008_Table1.R` — the reader; writes the analysis CSV and the public TSV.
- `Pelvig_etal_2008_Table1.csv` — the analysis table (31 rows).
- Public TSV: `__Public/comparative-data/10.1016%2Fj.neurobiolaging.2007.04.013_Table1.tsv`.
- `reference_tables/Pelvig_etal_2008_Table1_definitions.csv`, `reference_tables/Pelvig_etal_2008_Table1_registry.csv`.

## Checks

No table checks (build HOWTO §7a): the table prints no totals or other relation recomputable from its own cells. The paper's printed group age statistics are checked against this table in `internal_checks/` (§7b): the female ages give mean 65.11 years, range 18–93 (n = 18) and the male ages mean 57.38 years, range 19–87 (n = 13), against the printed 65.1 years (18–93) and 57.4 years (19–87) of the abstract and Materials — agreement within rounding.

## Human check

Human visual check of snapshot: **Pending human RA**.
