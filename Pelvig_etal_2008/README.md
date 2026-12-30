# Pelvig_etal_2008

Pelvig, D. P., Pakkenberg, H., Stark, A. K., & Pakkenberg, B. (2008). Neocortical glial cell numbers in human brains. *Neurobiology of Aging*, 29(11), 1754–1762. https://doi.org/10.1016/j.neurobiolaging.2007.04.013 (PMID 17544173).

Optical-disector stereology study of the neocortex of 31 normal individuals (18 females, mean age 65.1 years, range 18–93; 13 males, mean age 57.4 years, range 19–87) from a Danish brain bank: total numbers of neurons and of the three glial cell types (oligodendrocytes, astrocytes, microglia), in total and by lobe, by sex and over age.

## Cohort note (read before combining with Pakkenberg & Gundersen 1997)

The 31 subjects are from the **same Danish brain-bank cohort as Pakkenberg & Gundersen (1997)**, "Neocortical neuron number in humans: effect of sex and age" (*Journal of Comparative Neurology* 384(2):312–320), and the two studies' subjects overlap. The neuron values shared with that paper (its per-sex neuron counts and the subjects' ages) are **the same observations, counted once**: do not treat the two papers as independent samples of the same quantities. This paper adds the glial cell types, the per-lobe values, and the per-subject values plotted in its figures.

## Items

| Item | Encoded | Content | Rows |
|---|---|---|---:|
| Table 1 | `10.1016%2Fj.neurobiolaging.2007.04.013_Table1` | Clinical data of the 31 subjects (sex, age, height, weight, total brain weight, cause of death), journal p. 1755 | 31 |
| Table 2 | `10.1016%2Fj.neurobiolaging.2007.04.013_Table2` | Correlations of neocortical thickness, surface, volume and white-matter volume with age, by sex, journal p. 1760 | 8 |
| Results Text | `10.1016%2Fj.neurobiolaging.2007.04.013_ResultsText` | Quantitative statements of the prose (group means by sex, shares, correlations, ratios, cohort and methods values), journal pp. 1758–1761 | 51 |
| Figures 2-5 | `10.1016%2Fj.neurobiolaging.2007.04.013_Figures2-5` | Per-subject values digitized from the figures: oligodendrocytes by lobe over age (Fig. 2), cell types over age (Fig. 3), oligodendrocytes against neurons (Fig. 4), glia/neuron ratio over age (Fig. 5), journal pp. 1759–1760 | 305 |

Figure 1 (cell morphology micrographs, journal p. 1757) carries no quantitative data and has no item.

## Sources and provenance

- Publisher PDF (Elsevier), 9 pages = journal pp. 1754–1762, references complete: 483,333 bytes, sha256 `5dd101387ef79c9aa9fb9ee0c2bbbfa76fa61fd22c3d2faeb745448ffb8f4255`. Supplied by the project owner on 2026-12-27 (the article is closed access; no open copy exists). Held in Evo-Trait-Data-sources as `Pelvig_etal_2008/Pelvig_etal_2008_article.pdf` and registered in `_SOURCE_DISPOSITION/private_source_register.csv`; scripts reach it only through `evom1_source_file()`.
- The Results Text item's unredacted snapshot is held privately at the same path in the sources repository; the public snapshot is its redacted twin (source wording hashed, per the repository's text rules).
- Data role: **primary** throughout. All items are "Pending human RA" (registry records).
- Internal checks live in `internal_checks/` (Table 1 ages against the printed group statistics, and the Figures 2-5 digitization checks against the printed means, correlations and cross-figure values).
- The species-key row for *Homo sapiens* (NCBI 9606) is proposed in `reference_tables/Pelvig_etal_2008_species_key_proposed.csv`; the taxon already stands in `_keys/HerculanoHouzel/species_key.csv`, and adoption is an owner step.

## Printed irregularities kept as printed

- Table 1 cause-of-death misprints ("Exsanguinatio (homocidium)", "Institua cordis", "pulmomalis"/"pulmomales", "CO poisening") and its footnote's "infarctation" are kept as printed; the printed dash means "unknown".
- Table 2's printed header is mis-set (the (r)/(P) sub-column markers are displaced); the snapshot keeps it exactly as printed and the reader pairs the columns as (r, P) on the values' own ranges.
- The Results text's printed female glial shares sum to 99.4%, and the printed cell-type means fall 0.3 × 10⁹ short of the printed total glia in both sexes; both are kept as printed (see the Results Text item).
- Figure 2's per-subject lobe values sum to only about 55% of the same subjects' Figure 3 total oligodendrocyte values; a property of the printed figures, recorded as printed and not rescaled (see the Figures 2-5 item README).
