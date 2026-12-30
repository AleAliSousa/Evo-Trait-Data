# Oliveira-Pinto et al. 2016 (Brain Struct Funct 221:3547–3559): paper folder notes

Oliveira-Pinto, A. V., Andrade-Moraes, C. H., Oliveira, L. M., Coutinho, R. A., Parente-Bruno, D. R., Santos, R. M., Alho, A. T. L., Leite, R. E. P., Suemoto, C. K., Grinberg, L. T., Lent, R., Pasqualucci, C. A., & Jacob-Filho, W. (2016). Do age and sex impact on the absolute cell numbers of human brain regions? *Brain Structure and Function*, *221*, 3547–3559. https://doi.org/10.1007/s00429-015-1118-4

The paper reports absolute cell numbers (isotropic fractionator) for the medial temporal lobe (MTL) and the cerebellum of 33 cognitively healthy postmortem human cases from the Brazilian Brain Bank (16 women, 17 men; MTL studied in 32, cerebella in 31). All three items here are **primary**: the values are the authors' own counts, and the paper re-reports no other study's measurements.

**Provenance.** No database deposit exists for this paper: no Figshare, Zenodo, Dryad or OSF record, no supplementary material and no data-availability statement. The article is the sole published form of the numbers. The publisher PDF lives in Evo-Trait-Data-sources (register row in `_SOURCE_DISPOSITION/private_source_register.csv`: 1,257,010 bytes, sha256 `525cd54a8b0782129f2c27a0ee4a36da0a6bb249c075c780d85fd15289508580`, tier T1_pdf); scripts reach it only through `evom1_source_file()`.

## What is here

| Item | What it is |
|---|---|
| `OliveiraPinto_etal_2016_Table1.*` | Table 1 (printed p. 3549): the 33 cases — age, sex, brain/cerebellum/MTL weights, CDR, IQCODE, Braak, CERAD, diagnostic category, time from death to fixation (pH), cause of death — plus the printed mean row. Snapshot built from the PDF word geometry by `OliveiraPinto_etal_2016_Table1_snapshot.py`. |
| `OliveiraPinto_etal_2016_ResultsText.*` | The sex-group means of the Results text (printed pp. 3551–3553): 28 observations (2 regions × 2 sexes × 7 measures) plus the 4 group age rows. Constructed snapshot; the public file is the redacted twin (source wording hashed), the unredacted snapshot is in Evo-Trait-Data-sources at the same path. |
| `OliveiraPinto_etal_2016_Figures2-5.*` | Figures 2–5 digitized: 502 per-case plotted values (cell numbers and mass by sex, Figs. 2–3; against age, Figs. 4–5). Snapshot script, calibrations file and adjudications file beside the item; replot (`_replot.R` / `_replot.png`) for the visual check. |
| `reference_tables/` | one registry record and one definitions file per item; the ResultsText redaction piece |
| `internal_checks/` | `OliveiraPinto_etal_2016_Figures2-5_internal_check.R` + results CSV: sex-group means recomputed from the digitized figure points against the printed Results means (32 checks, 24 pass, 8 mismatch — all 8 documented in the Figures item README) |

Each item has a base-R reader (`.R`), an analysis CSV and a public TSV in `__Public/comparative-data/` named by its Item encoded. Built 22 Dec 2026 by an AI assistant (Muse); every value was verified against the rendered page images during the build (see the item READMEs). All three items are **Pending human RA**: no human has yet done the side-by-side snapshot check.

## Provenance and overlap

- **Andrade-Moraes et al. 2013** (Brain 136:3738–3752) is an earlier, different study by the same group: 14 elderly female brains, and its medial-temporal dissection was the hippocampal formation with amygdala only, not the whole MTL dissected here. No donor can be matched between the two papers from the printed data, and its values are not the 2016 values.
- **Later papers re-use this cohort.** Morais et al. 2023 (Brain Sciences 13(1):104) re-analysed the MTL counts of the men by education; Castro-Fonseca et al. 2023 (Cerebral Cortex 33:8654–8666) counted cortex in 43 cognitively healthy subjects from the same biobank; Castro-Fonseca et al. 2026 (Brain Struct Funct 231(9):167) quantified MTL cell numbers in an expanded 54-donor cohort. Count-once consequence: these observations are counted from the 2016 paper, not from the later re-analyses.
- **Open provenance point.** Oliveira-Pinto's UFRJ doctorate (Ciências Morfológicas, supervisor Lent) is documented, and her thesis work produced the group's 2014 olfactory-bulb paper. Whether the thesis prints the MTL/cerebellum tables could not be verified; it is recorded here as an open point, not as a fact either way.

## Basis shared by the items

Counts are left-hemisphere values multiplied by 2, per the Methods (no discernible hemispheric asymmetry is assumed). The Results text MTL mass means are likewise bilateral, while Table 1's MTL weight column is the single dissected (left) side. The cerebellum was processed whole, so no doubling applies there. The MTL dissection unit is the hippocampal formation + amygdala + parahippocampal gyrus.

## Open checks (owner)

- [ ] Human visual check of the three snapshots against the article (all records say "Pending human RA").
- [ ] Lodge the publisher PDF and the unredacted ResultsText snapshot in the real Evo-Trait-Data-sources repository (both were lodged in a local stand-in for this build; the register row for the PDF is already in this branch).
- [ ] `validate_dataset_item()` could not complete on the build machine (its report printing needs the R package `fs`, which the build VM does not have); the readers catch that failure and warn. Run one reader on a machine with the full package set to confirm the 7 invariants.
- [ ] Two Discussion inconsistencies and the Table 1 mean-row findings are reported in the item READMEs, not corrected; an errata decision is the owner's.
