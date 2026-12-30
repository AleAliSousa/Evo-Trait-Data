# AndradeMoraes_etal_2013_SupplementaryTables1-10

Andrade-Moraes, C. H., Oliveira-Pinto, A. V., Castro-Fonseca, E., da Silva, C. G., Guimarães, D. M., Szczupak, D., Parente-Bruno, D. R., Carvalho, L. R. B., Polichiso, L., Gomes, B. V., Oliveira, L. M., Rodriguez, R. D., Leite, R. E. P., Ferretti-Rebustini, R. E. L., Jacob-Filho, W., Pasqualucci, C. A., Grinberg, L. T., & Lent, R. (2013). Cell number changes in Alzheimer's disease relate to dementia, not to plaques and tangles. *Brain*, *136*(12), 3738–3752. https://doi.org/10.1093/brain/awt273

**Data role: primary.** Supplementary Tables 1–10 are the study's quantitative core: the group means (control n = 5, ASYMAD n = 4, demented Alzheimer's disease n = 5; all elderly women) for mass, absolute numbers of neurons, non-neuronal cells and total cells, their percentages and ratio, and the three cell densities, for ten structures — cerebellum (Table 1); hippocampal formation + amygdala (Table 2); frontal lobe grey matter (3); frontal lobe white matter (4); other lobes' grey matter (5); other lobes' white matter (6); entire cerebral cortex, grey matter (7); total subcortical white matter (8); remaining brain regions (9); whole brain (10) — with the printed one-way ANOVA and Tukey post hoc results for the tested rows. All counts are bilateral (left-hemisphere counts × 2, Results preamble, journal p. 3742).

## Frozen source and reader

The frozen source is the publisher's supplementary data file, a legacy Word document holding all ten tables: obtained from Oxford University Press by the owner on 23 Dec 2026 under its original filename `brain-2012-01920-File003.doc`, held in Evo-Trait-Data-sources as `AndradeMoraes_etal_2013/brain-2012-01920-File003.doc` (registered T2_supplement) and reached only through `evom1_source_file()`.

The snapshot script `AndradeMoraes_etal_2013_SupplementaryTables1-10_snapshot.py` (Python, standard library plus LibreOffice in headless mode; Python because the frozen source is a legacy .doc that this build machine's R cannot read — the item reader is R, per house rules) converts the document to HTML with `soffice`, parses the ten tables and their titles (asserting the two-level header shape and the 11 measure rows per table, 10 in Table 10), and writes one snapshot CSV of 159 rows: per table a caption row, the structure row, the three flattened header rows and the measure rows, every cell as printed. One conversion artefact is repaired and declared in the script: LibreOffice renders the second table's title as "Supplementary Table 2." with a space the original does not have. The script refuses to overwrite a differing frozen copy.

`AndradeMoraes_etal_2013_SupplementaryTables1-10.R` (base R) reads only the snapshot and reshapes it to long form — one row per table × measure × group (327 rows) — carrying the printed mean (`value_as_printed`, in the printed unit) and the project-unit value (`value`: billion cells × 1000 = million cells; densities unchanged in million cells/g), the group size, and the printed ANOVA and Tukey results on every row of the measure they belong to. It writes:

- the analysis CSV `AndradeMoraes_etal_2013_SupplementaryTables1-10.csv` (327 rows);
- the public TSV `__Public/comparative-data/10.1093%2Fbrain%2Fawt273_SupplementaryTables1-10.tsv` (Item encoded from the registry record).

Definitions: `reference_tables/AndradeMoraes_etal_2013_SupplementaryTables1-10_definitions.csv`, including the observation-level note: **these are group means only — the paper publishes no per-case cell numbers, so the rows must never be treated as individual observations, and the structure totals must be pooled across groups before any species-level use.** Species key: `reference_tables/AndradeMoraes_etal_2013_species_key_proposed.csv` (*Homo sapiens* is already in the HerculanoHouzel collection key; adoption is an owner step).

## Checks

Internal check in `internal_checks/` (429 checks across the item set; this item is the reference for most of them):

- Every group mean printed in the Results prose agrees with this item within the prose's rounding (65 of 65), and every printed percent comparison recomputes from these means (34 of 34).
- The digitized bar heights of Figures 3–6 agree with these means within 5% for 137 of 162 bars; 19 bars are under 15 px tall (the neuronal bars of the white-matter structures) and cannot be read more closely at 175 ppi; 6 bars differ by 5–8%, among them the demented-AD non-neuronal and total bars of Figure 4C (drawn at 20.0 and 20.4 billion against this item's printed 18.57 and 18.86 — the figure is internally consistent at the higher values, so the difference is in the paper, not in the reading).
- Component sums: Table 7 = Tables 3 + 5 and Table 8 = Tables 4 + 6 reproduce within rounding, as does Table 10 = Tables 1 + 2 + 7 + 8 + 9, with two small exceptions kept as printed: Table 7's ASYMAD total cells print 30.32 against a component sum of 30.30, and Table 10's AD mass prints 1263.80 g against a component sum of 1263.84 g.
- The derived rows are not exactly reproducible from the printed means: the "% Neurons" and "% Non-neuronal cells" rows of Supplementary Tables 2 (control and AD) and 3 (control) do not sum to 100 (99.25, 99.66, 100.08) — each row was evidently computed and rounded independently. The ratio and density rows reproduce within the rounding propagated from the printed means.
- Whole-brain mass: this item's Table 10 means agree with the means of Table 1's per-case masses for control (1291.20 g) and ASYMAD (1267.60 g) exactly, but the AD mean differs (supplement 1263.80 g; Table 1 rows 1255.82 g). See the Table 1 README.

## Notes

- The tables print means only; the standard deviations exist solely as the error bars of Figures 3–6 (digitized values are in `internal_checks/AndradeMoraes_etal_2013_figure_digitization.csv`).
- Table 7 (entire cerebral cortex) is grey matter only — Tables 3 + 5; the prose's "cerebral cortex as a whole" adds Table 8's white matter (see the Results Text item).
- One casing quirk is kept as printed: Table 2 prints "P<0.05" once against "p<0.05" elsewhere.
- Structure names are kept as printed in `structure_as_printed` (Table 1's header names the structure simply "CEREBELLUM"; Table 5's title says "gray matter of the remaining cortex"); the canonical `structure` column uses one consistent naming.

**Human visual check of snapshot:** Pending human RA.

Reader: AI assistant (Muse), 23 Dec 2026 — snapshot script and R reader as above; R run on the build machine (the `validate_dataset_item()` report could not print there: the R package `fs` is not installed on that machine; the reader warns and continues).
