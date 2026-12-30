# CastroFonseca_etal_2023_ResultsText

**Citation.** Castro-Fonseca, E., Morais, V., da Silva, C. G., Wollner, J., Freitas, J., Mello-Neto, A. F., Oliveira, L. E., de Oliveira, V. C., Leite, R. E. P., Alho, A. T., Rodriguez, R. D., Ferretti-Rebustini, R. E. L., Suemoto, C. K., Jacob-Filho, W., Nitrini, R., Pasqualucci, C. A., Grinberg, L. T., Tovar-Moll, F., & Lent, R. (2023). The influence of age and sex on the absolute cell numbers of the human brain cerebral cortex. *Cerebral Cortex*, *33*(13), 8654–8666. https://doi.org/10.1093/cercor/bhad148

**Item.** The group values the paper prints for its own data, captured as a constructed text snapshot of 68 records: from the Results prose (journal pp. 8658–8660) — subject numbers, age ranges and means, brain mass by sex, whole-cortex numbers of neurons, non-neuronal cells and total cells and their densities by sex where printed, the printed age correlations, the cortical distribution percentages, and the prefrontal/precentral subdivision values — and from the Figure 5 summary diagram (p. 8662), which prints mean ± SD mass, neuron and non-neuronal numbers and densities for each lobe and the whole cortex.

**Data role: primary.** Observation level: group summary (a sex group, or all 43 subjects combined). Values are kept in the printed units (billion cells; million cells per gram; grams; years; percent); P values are kept as printed text. All cell numbers derive from left-hemisphere counts multiplied by 2 (Results, p. 8658); the temporal lobe excludes the medial temporal lobe throughout.

**Not captured, deliberately:**
- Per-lobe values by sex: printed only as bars in Figure 3. For those comparisons the item records only the printed P values (occipital neurons P = 0.01; occipital total cells P = 0.02; frontal neuronal density P = 0.02), flagged in `qualifier_as_printed`.
- Values of other studies quoted in the Discussion (e.g. Pakkenberg & Gundersen 1997) — not this paper's data.
- Figure 4: no figure item was built (see the paper README — the figure is a raster image in the publisher PDF).

## Files

- `CastroFonseca_etal_2023_ResultsText_snapshot.csv` — the frozen PUBLIC snapshot. Its `source_wording` column is redacted: each cell is `sha256:` + the first 16 hex digits of the SHA-256 of the verbatim wording. The unredacted snapshot is a verbatim-class file held in the private repository (Evo-Trait-Data-sources, same path); the redaction is registered in the piece beside this item in `reference_tables/`.
- `CastroFonseca_etal_2023_ResultsText_snapshot.py` — writes the public twin from the private snapshot, reached only through `evom1_verbatim_file()` (`_helpers/sources_root.py`); it refuses to overwrite a differing frozen file. Python because the build R (base packages only) has no SHA-256; the reader itself is R.
- `CastroFonseca_etal_2023_ResultsText.R` — the reader; writes the analysis CSV and the public TSV. It refuses to run if any public wording cell is not a hash token.
- `CastroFonseca_etal_2023_ResultsText.csv` — the analysis table (68 rows). The wording (and its hash) is not carried into the analysis table; `record_id` + `journal_page` are the link back to the snapshot.
- Public TSV: `__Public/comparative-data/10.1093%2Fcercor%2Fbhad148_ResultsText.tsv`.
- `reference_tables/CastroFonseca_etal_2023_ResultsText_definitions.csv`, `reference_tables/CastroFonseca_etal_2023_ResultsText_registry.csv`.

## Checks

Table self-checks in the reader (build HOWTO §7a), all 7 agree:
- Figure 5's four lobe values sum to its printed whole-cortex values: mass 196.8 + 104.8 + 103.4 + 80.1 = 485.1 g; neurons 3.5 + 2.2 + 2.1 + 2.4 = 10.2 billion; non-neuronal cells 9.2 + 5.0 + 5.0 + 4.6 = 23.8 billion.
- The whole-cortex values printed in the Results text (p. 8659) agree with the ones printed again in Figure 5 (p. 8662): mass 485.1 ± 111.8 g, neurons 10.2 ± 1.7 billion, neuronal density 21.9 ± 4.5 million/g, non-neuronal density 51.2 ± 12.8 million/g. (Figure 5 also prints the SD of the non-neuronal number, 4.6 billion, which the text omits.)

The printed percentages (shares of neurons and of mass) are the authors', computed from unrounded data; the ratios of the printed rounded means do not reproduce them exactly, so they are reported, not recomputed (see the definitions file).

## Human check

Human visual check of snapshot: **Pending human RA**.
