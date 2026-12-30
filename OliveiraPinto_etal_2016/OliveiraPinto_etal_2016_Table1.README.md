# OliveiraPinto_etal_2016_Table1

Oliveira-Pinto, A. V., et al. (2016). Do age and sex impact on the absolute cell numbers of human brain regions? *Brain Structure and Function*, *221*, 3547–3559. https://doi.org/10.1007/s00429-015-1118-4

**Data role: primary.** Table 1 (printed p. 3549) is the case record of the study: the 33 postmortem cases (16 women, cases 1–16; 17 men, cases 17–33) with age, brain weight, cerebellum (Cbl) weight, medial temporal lobe (MTL) weight, CDR, IQCODE, Braak stage, CERAD, the Alzheimer/argyrophilic-grain diagnostic category, time from death to fixation with tissue pH, and cause of death, plus the printed mean row at the foot of the table.

## Frozen source and reader

The source is the publisher PDF, held in Evo-Trait-Data-sources (the scripts reach it only through `evom1_source_file()`). Table 1 is a rotated (landscape) printed table. The snapshot script `OliveiraPinto_etal_2016_Table1_snapshot.py` (Python + PyMuPDF; Python because this build machine's R has no PDF packages — the item reader is R, per house rules) reconstructs the printed grid from the PDF word layer geometrically: printed rows run down the page (word x-centre), printed columns across it (y-centre bands fixed from the header geometry). No value is typed into the script. It writes `OliveiraPinto_etal_2016_Table1_snapshot.csv` — caption row, printed headers, the 33 case rows in printed order, the mean row, and the three footnote lines — and refuses to overwrite a differing frozen copy.

Two declared repairs are applied by the script, each asserted to apply: (1) the U+FB01 ligature in the header word "fixation" (2 occurrences) is written "fi", as printed; (2) case 23's Braak cell, whose text-layer token is the symbol-font garble `\3`, is written `<3` — read from the rendered page image at 600 dpi (22 Dec 2026) and confirmed there.

Every cell of the snapshot was verified against the rendered page during the build (200-dpi page render plus 400–600-dpi zooms of the garbled cells), including the cells the text layer merges or wraps: case 33 and the mean row, case 21's wrapped cause of death ("Bilateral caseous broncho-pneumonia"), case 4's missing Cbl weight ("NA") and time "15 h (NA)", case 14's Cbl "NA", case 20's MTL "NA", and the time cells of cases 5 and 15, which print no "min".

`OliveiraPinto_etal_2016_Table1.R` (base R) reads only the snapshot. It parses age and the three weights to numbers (printed "NA" becomes NA), keeps the clinical columns exactly as printed, adds the species name on every row, and writes:

- the analysis CSV `OliveiraPinto_etal_2016_Table1.csv` (34 rows: 33 cases + the printed mean row, flagged `row_type = printed_mean`, its cells quoted in `printed_mean_note`);
- the public TSV `__Public/comparative-data/10.1007%2Fs00429-015-1118-4_Table1.tsv` (Item encoded from the registry record).

Definitions: `reference_tables/OliveiraPinto_etal_2016_Table1_definitions.csv`. Species key: a *Homo sapiens* row for this paper was added to `_keys/HerculanoHouzel/species_key.csv`.

## Table checks

The table prints its own mean row, so the reader checks it (HOWTO §7a; results stay in the reader's `table_checks`, values never changed). Tolerance is half a unit of the last printed decimal (1.0 min for the time mean: cell rounding plus printed-mean rounding). **9 checks: 7 pass, 2 mismatch.**

- Means of the printed cells vs the printed mean row: brain weight 1197.91 vs 1197.9 (pass), Cbl weight 126.38 vs 126.4 (pass, n = 31 — cases 4 and 14 print NA), MTL weight 12.48 vs 12.5 (pass, n = 32 — case 20 prints NA), mean time 770.7 vs 770 min (pass).
- **Age mean mismatch:** the 33 printed ages average **64.88**, the mean row prints **65.4** (difference −0.52). The four group age means in the Results text (66.2 / 64.4 / 65.4 / 64.6) all reproduce exactly from the printed case ages, so the case rows are consistent with the text; the table's overall age mean is not. (65.4 is also the cerebellum men's group mean; whether that is the slip's source cannot be told from the paper.)
- **The parenthetical values are SEMs, not the SD the footnote names.** Footnote a reads "Standard deviation between parenthesis after the mean", but the parentheses match the standard error of the mean: brain weight SEM 25.63 vs printed 25.6, Cbl 3.16 vs 3.2, MTL 0.46 vs 0.5 (all pass at tolerance). The age parenthesis does not match either way consistently: sample-SD SEM is 3.00 vs printed 2.96 (mismatch at the 0.005 tolerance); with the population SD the SEM would be 2.96. No single rule reproduces all four parentheses together with the printed means; all values are kept as printed.
- The mean row's time parenthesis "(0.13)2" is not checked: its unit is not stated and it carries superscript "2" as printed, not the footnote mark "a". It is kept as printed in `printed_mean_note`.

## Notes

- Table 1's MTL weight column is the single dissected (left) side. The Results text MTL mass means (27.4 g men / 22.5 g women) are bilateral (left × 2) and are a different quantity; the cerebellum was processed whole.
- Case 10's cause of death prints "Stroke pulmonary"; kept as printed.
- The mean row's CDR, IQCODE, Braak, CERAD and AP cells are blank in print; the analysis CSV leaves them empty on the `printed_mean` row.

**Human visual check of snapshot:** Pending human RA (the build's machine verification against the page images is recorded above; it is not the human signoff).

Reader: AI assistant (Muse), 22 Dec 2026 — snapshot script and R reader as above; R run on the build machine (the `validate_dataset_item()` report could not print there: the R package `fs` is not installed on that machine; the reader warns and continues).
