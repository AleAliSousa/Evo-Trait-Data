# Pakkenberg_Gundersen_1997_ResultsText

Pakkenberg, B., & Gundersen, H. J. G. (1997). Neocortical neuron number in humans: Effect of sex and age. *Journal of Comparative Neurology*, *384*(2), 312–320. https://doi.org/10.1002/(SICI)1096-9861(19970728)384:2<312::AID-CNE10>3.0.CO;2-K

**Data role: primary.** The quantitative statements of the paper's prose about its own sample and measurements — 34 observations:

- **Materials and Methods** (pp. 313–314): the sample (62 male brains, average age 52 years, range 19–87; 32 female brains, average age 64, range 18–93; body height and weight by sex; the hemisphere studied, left in 49 cases and right in 45) and the estimator precisions (CE 3% for total cortical volume, CE 7% for neuron number; average tissue swelling 5.5%, uncorrected; an average of 340 neurons counted per brain).
- **Results** (pp. 314–315): neocortical neuron numbers of 19.3 billion in females and 22.8 billion in males (geometric means; the text's sex difference is 16%); 186 million more neurons in the left than the right hemisphere; the 9.5% age difference over 70 years and the derived loss of about 85,000 neurons per day; the range of the 94 individual values, 14.7–32.0 billion; the correlations of neuron number with body height (r = 0.39, P = 0.0001; r = 0.30 with age removed; r = 0.10, P = 0.35, with sex and age removed); and the variance contributions (sex 21%, age 2.4%, hemisphere 1.7%, unexplained biological variability no more than 26%).
- **Discussion** (pp. 318–319): the absolute masculine surplus of approximately 3.5 billion neurons, and the *In vivo prediction* section — the baseline prediction (21.5 billion, 95% tolerance ±38%), the sex-and-age prediction equation (tolerance ±33%) with its two worked examples (a 47-year-old female: 19.7 billion; a 53-year-old male: 22.7 billion), and the full equation using sex, age, neocortical volume and surface (tolerance ±24%).

## Frozen source and reader

The snapshot is a constructed matrix, `Pakkenberg_Gundersen_1997_ResultsText_snapshot.csv`: one row per observation in source order, with the printed value and unit, range and P value where printed, a qualifier, the printed page and section, a paragraph locator, and the verbatim source wording of the supporting passage. The wording is publisher text, so the public snapshot is the **redacted twin**: its `source_wording` column carries `sha256:<16 hex>` tokens, and the unredacted snapshot is in Evo-Trait-Data-sources at the same relative path. The twin's register row is the piece `reference_tables/Pakkenberg_Gundersen_1997_ResultsText_redaction.csv` (class WORDING_COLUMNS), written with `_tools/registry/add_redaction_row.py`; the twin is written by `Pakkenberg_Gundersen_1997_ResultsText_snapshot.py` from the private snapshot.

The snapshot was constructed by an AI assistant (Muse) on 27 Dec 2026 from the publisher PDF supplied by the owner (`Pakkenberg_Gundersen_1997/Pakkenberg-1997-Neocortical_neuron_n.pdf`, held in the private source repository; see the paper README). The two-column prose was reconstructed in reading order from the text layer; every value, and both display equations (whose symbols the text layer garbles), was verified against the rendered pages. In the full prediction equation's wording, an ellipsis marks where the printed display equation interrupts the sentence; the equation itself is carried in `equation_as_printed`.

`Pakkenberg_Gundersen_1997_ResultsText.R` (base R) reads only the snapshot. It converts cell numbers to millions (billion × 1000) and writes:

- the analysis CSV `Pakkenberg_Gundersen_1997_ResultsText.csv` (34 rows; printed value and unit kept beside the converted `value`/`unit`);
- the public TSV `__Public/comparative-data/10.1002%2F(SICI)1096-9861(19970728)384%3A2%3C312%3A%3AAID-CNE10%3E3.0.CO%3B2-K_ResultsText.tsv`.

Definitions: `reference_tables/Pakkenberg_Gundersen_1997_ResultsText_definitions.csv`.

## What the item does not capture

- The **abstract's** rounded values (19 billion in female brains, 23 billion in male brains, a 16% difference, approximately 10% of neurons lost over the life span) are the same observations as the Results values and are not captured twice.
- The Discussion's **statistical-methods exposition** (the long explanation of the hierarchical regression analyses, with its worked neocortical-thickness example: volumes predicting 38% of thickness variance, and so on) is methodological commentary, not a measurement of this sample, and is not captured; the variance contributions *to neuron number* from that analysis are captured, as are both prediction equations.
- Statements about **other studies'** results in the Discussion (Haug 1987's density findings; the Alzheimer and AIDS neuron-loss figures of Regeur et al. 1994 and Oster et al. 1995) are not this paper's data and are not captured.

## Notes

- The text's sex difference (16%) and Table 1's (15.5%) differ because the table value was computed independent of age from unrounded values; both are kept where they are printed, and the row carries the note.
- The CE sentence for cortical volume prints "coefficient of error (CE) = S.E.M./mean = CE of 3%" — the doubled "CE" is in the original and is kept verbatim in the private snapshot, with a note in the qualifier.

**Human visual check of snapshot:** Pending human RA.

Reader: AI assistant (Muse), 27 Dec 2026; R run on the build machine (the `validate_dataset_item()` report could not print there: the R package `fs` is not installed on that machine; the reader warns and continues).
