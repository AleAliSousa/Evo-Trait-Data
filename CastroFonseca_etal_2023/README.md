# Castro-Fonseca et al. 2023

Castro-Fonseca, E., Morais, V., da Silva, C. G., Wollner, J., Freitas, J., Mello-Neto, A. F., Oliveira, L. E., de Oliveira, V. C., Leite, R. E. P., Alho, A. T., Rodriguez, R. D., Ferretti-Rebustini, R. E. L., Suemoto, C. K., Jacob-Filho, W., Nitrini, R., Pasqualucci, C. A., Grinberg, L. T., Tovar-Moll, F., & Lent, R. (2023). The influence of age and sex on the absolute cell numbers of the human brain cerebral cortex. *Cerebral Cortex*, *33*(13), 8654–8666. https://doi.org/10.1093/cercor/bhad148 (PMID 37106573; PMC10321098).

**Study.** Isotropic-fractionator counts of the human cerebral cortex (whole cortex and the frontal, parietal, temporal and occipital lobes) in 43 cognitively healthy subjects (32 men, 11 women, aged 25–87) from the Biobank for Aging Studies, University of São Paulo. All cell numbers derive from the left hemisphere, multiplied by 2 (Results, p. 8658). The cortical dissections explicitly exclude the medial temporal lobe (Methods, p. 8657; captions of Figures 3–5).

## Items

| Item | Contents | Rows |
|---|---|---|
| `CastroFonseca_etal_2023_Tables1-2` | Tables 1 and 2: per-subject clinical and demographic variables (one table split by sex) | 43 |
| `CastroFonseca_etal_2023_ResultsText` | Results text and Figure 5: the printed group values (cell numbers, densities, masses, age correlations) | 68 |
| `CastroFonseca_etal_2023_Figure4` | Figure 4: per-subject absolute cell numbers and densities against age, digitized from the figure's pixels under the owner's authorisation (see below) | 1,060 points |

**Figure 4: stopped in the first build, then built under the owner's authorisation. Figure 3 was not duplicated.** Figure 3 is bar charts of the same group means the Results Text item carries. The sequence for Figure 4 (the age scatterplots), kept on the record:

- *Original stoppage (first build, 2026-12-21).* In the publisher PDF (the eScholarship copy, the only publisher PDF obtained), the Figure 4 page (journal p. 8661) holds the figure as a single raster image (1738 × 2450 px) and contains no vector drawing commands — only the page's header rule is vector. Under the repository's rule for figures, digitizing from pixels was not substituted for extraction, so the figure item was stopped. At that point the dataset held no per-case cell numbers for this paper (the paper prints per-subject data only for the demographic/clinical variables, Tables 1–2 item), and the internal check that recomputes group means and age correlations from digitized Figure 4 points could not be run; in its place, `internal_checks/` holds the substituted check of the Results text's printed age and brain-mass statistics against Tables 1–2 (see the Tables 1–2 item README for the outcome: the age statistics reproduce within rounding; the brain-mass statistics do not, because the paper computed them on more cases than the 43 tabulated). That substituted check stays in place.
- *Authorisation and build (2026-12-21).* The owner authorised digitizing Figure 4 from its pixels as a separate step, the same way the Oliveira-Pinto et al. 2016 figures were handled. The item `CastroFonseca_etal_2023_Figure4` was then built by programmatic raster detection with per-panel tick calibration (snapshot script, calibrations file, 158 adjudication rows, replot; see the item README): 1,060 of the at-most 1,290 plotted points were recovered — every series falls short of the 43 subjects where glyphs coincide or are fully occluded in the printed raster. Its internal check (`internal_checks/CastroFonseca_etal_2023_Figure4_internal_check.R`) found: all 30 series means agree with the printed whole-sample values within 10%; all five r values printed in the figure are recovered within |Δr| ≤ 0.15; one P significance verdict differs (panel A non-neuronal cells, absolute numbers: digitized P = 0.086 at n = 35 against printed P = 0.027 at n = 43). The Figure 4 points are unlabelled and do not join to the Tables 1–2 subjects.

## Sources

- **Article PDF** (publisher version, open access via eScholarship; also at PMC10321098): private, in Evo-Trait-Data-sources as `CastroFonseca_etal_2023/CastroFonseca_etal_2023_CerebralCortex.pdf`, registered in `_SOURCE_DISPOSITION/private_source_register.csv`. Scripts reach it only through `evom1_source_file()` / `evom1_verbatim_file()` (`_helpers/`).
- **Supplementary material** (Figures S1–S3, a DOCX offered at the article's OUP page): **not obtained**. The OUP page is reachable but exposes no direct supplement download to this build; the PMC copy's download is gated by a JavaScript proof-of-work page, which was not circumvented. The build therefore rests on the article alone. Nothing in the two items depends on the supplement; the only supplement content referred to is Figure S3, whose values are also printed in the Results text (p. 8660) and are captured there.
- **Verbatim wording** of the Results Text item: private copy of the snapshot in Evo-Trait-Data-sources (same relative path); the public snapshot carries SHA-256 hashes of the wording (see the item README and the redaction piece in `reference_tables/`).

## Provenance

These are the authors' own **primary** isotropic-fractionator counts. The cortical dissections explicitly exclude the medial temporal lobe, so there is no overlap with Oliveira-Pinto et al. 2016's medial temporal lobe values. The subjects come from the same São Paulo biobank cohort family as the 2016 study, and individual subject overlap cannot be determined from the printed data. A 2026 paper from the group re-uses some of the group's cellularity data (for the medial temporal lobe, not the cortex).

## Build state

Built 2026-12-21 (AI assistant); the Figure 4 item was added 2026-12-21 under the owner's authorisation recorded above (snapshot script run and frozen 2026-12-22). Human visual check of snapshots: **Pending human RA** (all three items). Species key row for *Homo sapiens* proposed in `reference_tables/CastroFonseca_etal_2023_species_key_proposed.csv` (the taxon is already in the HerculanoHouzel collection key; adoption into `_keys/` is an owner step).
