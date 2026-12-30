# Pelvig_etal_2008_Table2

**Citation.** Pelvig, D. P., Pakkenberg, H., Stark, A. K., & Pakkenberg, B. (2008). Neocortical glial cell numbers in human brains. *Neurobiology of Aging*, *29*(11), 1754–1762. https://doi.org/10.1016/j.neurobiolaging.2007.04.013

**Item.** Table 2 (journal p. 1760): "Correlation between age and gender for structural quantities" — for each sex, the Pearson correlation with age (r) and its P value for four structural quantities: neocortical thickness, neocortical surface, neocortical volume, and white matter volume. The Results text (p. 1760) refers the reader to this table and prints none of its values, so the table is the only source for them. The analysis table has one row per sex × quantity (8 rows); group sizes (females n = 18, males n = 13) come from the study's Table 1.

**Data role: primary.** Observation level: group summary (a sex group). P values are kept both as numbers and as printed text (the female white-matter P is printed ".00018", without a leading zero).

**The printed header is mis-set.** The snapshot keeps it exactly as printed: "(l)" follows "Neocortical thickness", and the last quantity's header is split as "White matter (r)" / "volume (P)" — the (r) and (P) sub-column markers are displaced in print. Each quantity nevertheless plainly has two columns, a correlation (|r| ≤ 1) and a probability, in that order for all four quantities and both sexes; the reader pairs them on that basis and records each quantity's header text in `quantity_header_as_printed`. No value is changed, and the pairing is the only reading the printed numbers allow.

## Files

- `Pelvig_etal_2008_Table2_snapshot.csv` — the frozen snapshot: the table as printed (caption row, header row, one row per sex), transcribed from a 400-dpi render of journal p. 1760 and cross-checked against the PDF text layer (every value agrees).
- `Pelvig_etal_2008_Table2.R` — the reader; writes the analysis CSV and the public TSV.
- `Pelvig_etal_2008_Table2.csv` — the analysis table (8 rows).
- Public TSV: `__Public/comparative-data/10.1016%2Fj.neurobiolaging.2007.04.013_Table2.tsv`.
- `reference_tables/Pelvig_etal_2008_Table2_definitions.csv`, `reference_tables/Pelvig_etal_2008_Table2_registry.csv`.

## Checks

No table checks (build HOWTO §7a): the table prints no totals or other relation recomputable from its own cells, and the text prints none of its values. The reader verifies only the structural facts the pairing rests on (every first-of-pair value has |r| ≤ 1; every second-of-pair value lies in [0, 1]).

## Human check

Human visual check of snapshot: **Pending human RA**.
