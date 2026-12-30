# AndradeMoraes_etal_2013_Table1

Andrade-Moraes, C. H., Oliveira-Pinto, A. V., Castro-Fonseca, E., da Silva, C. G., Guimarães, D. M., Szczupak, D., Parente-Bruno, D. R., Carvalho, L. R. B., Polichiso, L., Gomes, B. V., Oliveira, L. M., Rodriguez, R. D., Leite, R. E. P., Ferretti-Rebustini, R. E. L., Jacob-Filho, W., Pasqualucci, C. A., Grinberg, L. T., & Lent, R. (2013). Cell number changes in Alzheimer's disease relate to dementia, not to plaques and tangles. *Brain*, *136*(12), 3738–3752. https://doi.org/10.1093/brain/awt273

**Data role: primary.** Table 1 ("Subjects demographic data") is the case record of the study: the 14 elderly women of the Brazilian Brain Bank of the Aging Brain Study Group sample (5 cognitively normal controls, 4 asymptomatic Alzheimer's disease cases, 5 demented Alzheimer's disease cases) with age, group, brain mass, CDR, IQCODE, Braak stage, CERAD score, histopathology and cause of death.

## Frozen source and reader

The frozen source is the publisher's typeset PDF of the article (Brain 2013: 136; 3738–3752), obtained from Oxford University Press by the owner on 23 Dec 2026 and held in Evo-Trait-Data-sources as `AndradeMoraes_etal_2013/Andrade-Moraes-2013-Cell_number_changes_in_Alz.pdf` (registered T1_pdf), reached only through `evom1_source_file()`. Table 1 is on journal p. 3740. (Earlier in the build, before the owner supplied the PDF, the table was captured from the publisher's PMC full-text HTML; the two captures agree cell for cell on all 14 rows, and the PMC capture was then retired — the build's final snapshot derives from the PDF alone. The article's citation, title, author list and pagination were verified against the PDF's first page and PubMed, PMID 24136825: the title is "Cell number changes in Alzheimer's disease relate to dementia, not to plaques and tangles", and the author list has 18 names; the PDF prints "Lays M. Oliveira" among them.)

The snapshot script `AndradeMoraes_etal_2013_Table1_snapshot.py` (Python, standard library plus poppler's `pdftotext`; Python because it must parse the PDF's word geometry — the item reader is R, per house rules) reads the table's words with their positions (`pdftotext -bbox`), groups them into the printed rows (bands anchored on the Age column; wrapped cell lines joined; the owner's vertical download stamp in the page margin filtered by position) and writes `AndradeMoraes_etal_2013_Table1_snapshot.csv` — caption row, printed headers, the 14 case rows in printed order, and the two footnote lines ("*Argyrophilic grain disease." and the CDR/CERAD abbreviations line). No value is typed into the script. One declared repair: the PDF text layer renders two Braak cells as the token "5III*"; the rendered page prints "<III*", and the script asserts exactly two such tokens and repairs them to "<III*". The script refuses to overwrite a differing frozen copy.

`AndradeMoraes_etal_2013_Table1.R` (base R) reads only the snapshot. It parses age and mass to numbers, keeps the clinical columns exactly as printed, adds the species name and sex (the sample is all female; the table prints no sex column) on every row, adds the paper's own short group labels (Control / ASYMAD / AD, as in the figure legends) beside the printed group names, and writes:

- the analysis CSV `AndradeMoraes_etal_2013_Table1.csv` (14 rows);
- the public TSV `__Public/comparative-data/10.1093%2Fbrain%2Fawt273_Table1.tsv` (Item encoded from the registry record).

Definitions: `reference_tables/AndradeMoraes_etal_2013_Table1_definitions.csv`. Species key: a *Homo sapiens* row for this paper is proposed in `reference_tables/AndradeMoraes_etal_2013_species_key_proposed.csv` (the taxon is already in the HerculanoHouzel collection key; adoption into `_keys/` is an owner step).

## Checks

The table prints no totals or mean row, so there are no §7a table checks. The internal check (`internal_checks/`) compares the group means of this table's masses with Supplementary Table 10's printed whole-brain mass means: control 1291.20 g and ASYMAD 1267.60 g agree exactly, but the demented Alzheimer's disease mean of these rows is 1255.82 g against the supplement's printed 1263.80 g — a difference of 7.98 g (equivalent to one AD case's mass differing by about 39.9 g between the two printings; which case cannot be identified). All values are kept as printed in both items; see the internal check results.

## Notes

- Mass is printed to varying precision (1403.2, 1289.32, 1332.0); kept as printed.
- The two control cases with Braak "<III*" had mild argyrophilic grain disease, so the Braak stage could not be reliably assessed in the hippocampus, although no tangles were found outside the hippocampal formation (Subjects and methods).

**Human visual check of snapshot:** Pending human RA (the build's machine cross-check of the PDF capture against the PMC rendering is recorded above; it is not the human signoff).

Reader: AI assistant (Muse), 22–23 Dec 2026 — snapshot script and R reader as above; R run on the build machine (the `validate_dataset_item()` report could not print there: the R package `fs` is not installed on that machine; the reader warns and continues).
