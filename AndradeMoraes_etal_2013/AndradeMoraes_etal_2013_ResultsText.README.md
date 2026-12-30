# AndradeMoraes_etal_2013_ResultsText

Andrade-Moraes, C. H., Oliveira-Pinto, A. V., Castro-Fonseca, E., da Silva, C. G., Guimarães, D. M., Szczupak, D., Parente-Bruno, D. R., Carvalho, L. R. B., Polichiso, L., Gomes, B. V., Oliveira, L. M., Rodriguez, R. D., Leite, R. E. P., Ferretti-Rebustini, R. E. L., Jacob-Filho, W., Pasqualucci, C. A., Grinberg, L. T., & Lent, R. (2013). Cell number changes in Alzheimer's disease relate to dementia, not to plaques and tangles. *Brain*, *136*(12), 3738–3752. https://doi.org/10.1093/brain/awt273

**Data role: primary.** The group values the paper prints in its Results prose (journal pp. 3742–3747): 104 records — the group means stated in the text (most also appear, at fuller precision, in Supplementary Tables 1–10), the printed percent comparisons between groups, and the prose-only aggregates (the cerebellar shares and the control "cerebral cortex as a whole" totals). NOT captured: values of other studies quoted in the Discussion; the significance stars of Figures 3–6 (the printed ANOVA/Tukey results are in the Supplementary Tables item).

## Frozen source and reader

This is a constructed text snapshot (snapshot HOWTO method 5). The unredacted snapshot — one row per printed observation, with the verbatim supporting sentence in `source_wording` — is a verbatim-class file held in Evo-Trait-Data-sources at the same path (`AndradeMoraes_etal_2013/AndradeMoraes_etal_2013_ResultsText_snapshot.csv`); every wording cell was verified against the publisher PDF's text (token-sequence containment per journal page) when the snapshot was constructed. The public snapshot beside this item is its redacted twin, written by `AndradeMoraes_etal_2013_ResultsText_snapshot.py` (Python; it derives the twin by hashing the wording column, which base R on the build machine cannot do): each `source_wording` cell is replaced by `sha256:<first 16 hex digits of the SHA-256 of the wording>`, and the script refuses to overwrite a differing frozen copy. The twin's register piece is `reference_tables/AndradeMoraes_etal_2013_ResultsText_redaction.csv`.

`AndradeMoraes_etal_2013_ResultsText.R` (base R) reads only the public snapshot, checks that every wording cell is a hash token, and writes the analysis table with canonical structure, group and measure codes beside the printed forms, the value as printed and in project units (billion cells × 1000 = million cells), the group size, and the source locator (Results, journal page). Following the Castro-Fonseca et al. 2023 Results Text item, the analysis table does not carry the wording hash column: the snapshot is the wording's home, and `record_id` + `journal_page` are the link. It writes:

- the analysis CSV `AndradeMoraes_etal_2013_ResultsText.csv` (104 rows);
- the public TSV `__Public/comparative-data/10.1093%2Fbrain%2Fawt273_ResultsText.tsv` (Item encoded from the registry record).

Definitions: `reference_tables/AndradeMoraes_etal_2013_ResultsText_definitions.csv`. Species key: `reference_tables/AndradeMoraes_etal_2013_species_key_proposed.csv`.

## Checks

Internal check in `internal_checks/`:

- All 65 prose group means that have a Supplementary Tables 1–10 counterpart agree with the supplement within the prose's rounding, and all 34 printed percent comparisons recompute from the supplement means within 1.6 percentage points (most within 0.5).
- The prose-only aggregates check out against the supplement: the control "cerebral cortex as a whole" totals (neurons 12.7 billion, non-neuronal 54.9 billion, ∼82% of brain mass, 19% / 81% shares) are the sums of Supplementary Tables 7 + 8, and the cerebellar mass share range (8.1–9.1%) matches Supplementary Table 1's "% Total brain mass" row.
- One wording point is flagged, not corrected: the cerebellum paragraph says the cerebellum contains "77.5% to 79.8% of all brain neurons", but that range matches Supplementary Table 1's "% Neurons" row — neurons as a share of *cerebellar* cells (77.55–79.76%). The cerebellum's computed share of *whole-brain* neurons (Tables 1 and 10) is 79.5–85.8%. The sentence is kept as printed; the record's qualifier carries the note.

## Notes

- The other-lobes white-matter density sentence is split by the figure pages: it begins on journal p. 3744 and resumes on p. 3746, where the ASYMAD value (78.17 million/g) falls; the affected records say so in their qualifiers, and each keeps the wording of its own page.
- The prose rounds a few supplement values (e.g. whole-brain non-neuronal cells 78.6 / 81.9 / 96.8 billion for the supplement's 78.59 / 81.95 / 96.80); both printings are kept, in their own items.

**Human visual check of snapshot:** Pending human RA.

Reader: AI assistant (Muse), 23 Dec 2026 — snapshot construction, twin script and R reader as above; R run on the build machine (the `validate_dataset_item()` report could not print there: the R package `fs` is not installed on that machine; the reader warns and continues).
