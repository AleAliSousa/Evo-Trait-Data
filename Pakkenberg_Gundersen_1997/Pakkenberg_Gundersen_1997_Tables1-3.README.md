# Pakkenberg_Gundersen_1997_Tables1-3

Pakkenberg, B., & Gundersen, H. J. G. (1997). Neocortical neuron number in humans: Effect of sex and age. *Journal of Comparative Neurology*, *384*(2), 312–320. https://doi.org/10.1002/(SICI)1096-9861(19970728)384:2<312::AID-CNE10>3.0.CO;2-K

**Data role: primary.** The paper's three printed tables, for the 94 normal Danish brains (62 men, 32 women) counted with the optical disector:

- **Table 1** (p. 315), *Major Structural Components of the Human Forebrain*: for each of ten variables, the geometric mean and CV in all brains and by sex, the sex difference (%) and the age effect (%). The headline values: total neocortical neurons 21.5 × 10⁹ in all brains, 22.8 × 10⁹ in men, 19.3 × 10⁹ in women (CV 0.19 / 0.17 / 0.17); neuronal density 44.0 × 10⁶/cm³ with no sex or age effect.
- **Table 2** (p. 315), *Sex-Related Differences in the Four Major Neocortical Regions*: geometric mean (CV) of regional neuron number, volume, numerical density Nᵥ and thickness t for frontal, temporal, parietal and occipital regions by sex.
- **Table 3** (p. 316), *Simple Bivariate Correlations*: the correlation matrix of sex, body height and the major structural quantities, corrected for age dependency. Only coefficients more extreme than |r| = 0.20 are printed; the other cells carry a printed dash and the diagonal is blank — both are preserved in the snapshot and appear as empty values with the printed token kept in `value_as_printed`.

## Frozen sources and reader

Three snapshots, one per table (`Pakkenberg_Gundersen_1997_Tables1-3_Table1_snapshot.csv`, `..._Table2_snapshot.csv`, `..._Table3_snapshot.csv`), each in the printed layout: caption row, header row, data rows as printed (Table 1's variable heading rows and All/M/F rows; Table 2's region printed once per pair of rows; Table 3's full matrix), footnote row. They were hand-transcribed (snapshot HOWTO method 5) by the AI assistant on 2026-12-27 from 300-dpi renders of journal pp. 315–316 of the publisher PDF supplied by the owner, and cross-checked cell by cell against the PDF text layer. The text layer misreads the printed minus signs (Table 1's ventricular age-effect −50.1; Table 3's −0.22 and −0.26 entries) and cannot distinguish the not-shown dashes; those cells were read from the page images. The publisher PDF itself is private (Evo-Trait-Data-sources; see the paper README).

`Pakkenberg_Gundersen_1997_Tables1-3.R` (base R) reads only the three snapshots. It converts neuron numbers to millions (printed 10⁹ × 1000) and writes:

- the analysis CSV `Pakkenberg_Gundersen_1997_Tables1-3.csv` (162 rows: Table 1: 30, Table 2: 32, Table 3: 100);
- the public TSV `__Public/comparative-data/10.1002%2F(SICI)1096-9861(19970728)384%3A2%3C312%3A%3AAID-CNE10%3E3.0.CO%3B2-K_Tables1-3.tsv`.

Definitions: `reference_tables/Pakkenberg_Gundersen_1997_Tables1-3_definitions.csv`.

## Table checks (reader, build HOWTO §7a)

Table 1's footnote defines the sex difference as (male − female)/male, so the reader recomputes it from the printed group means for the seven variables whose printed sex difference is numeric (the other three are printed NS): all seven agree with the printed percentages within 0.91 percentage points (largest: brain weight, 11.89 recomputed vs 12.8 printed). The printed values were computed independent of age from unrounded values, so exact agreement is not expected; the printed values are kept as printed. The results are in the reader's `table_checks` frame.

## Notes on the printed values

- All reported means are **geometric means**: every continuous variable except age was analysed after logarithmic transformation, and the CV is computed from the log-transformed data as exp(SD(ln x)) − 1 (Statistical design, p. 314).
- Table 1's sex difference for neuron number is 15.5%, while the Results text (p. 315) and abstract state 16% — the text rounds the table value; both are kept where they are printed (see the Results Text item).
- Table 1's age-effect sign convention: a loss is printed positive (neuron number 9.5); the ventricular volume's −50.1 is an *increase* of about 50% with age, as the Results text describes ("a large increase in the ventricular system").
- The four regional neuron numbers of Table 2 do not sum to Table 1's totals: the regions exclude the archicortex, and geometric means are not additive. Kept as printed.

**Human visual check of snapshot:** Pending human RA.

Reader: AI assistant (Muse), 27 Dec 2026; R run on the build machine (the `validate_dataset_item()` report could not print there: the R package `fs` is not installed on that machine; the reader warns and continues).
