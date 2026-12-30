# AndradeMoraes_etal_2013

Andrade-Moraes, C. H., Oliveira-Pinto, A. V., Castro-Fonseca, E., da Silva, C. G., Guimarães, D. M., Szczupak, D., Parente-Bruno, D. R., Carvalho, L. R. B., Polichiso, L., Gomes, B. V., Oliveira, L. M., Rodriguez, R. D., Leite, R. E. P., Ferretti-Rebustini, R. E. L., Jacob-Filho, W., Pasqualucci, C. A., Grinberg, L. T., & Lent, R. (2013). Cell number changes in Alzheimer's disease relate to dementia, not to plaques and tangles. *Brain*, *136*(12), 3738–3752. https://doi.org/10.1093/brain/awt273

Isotropic-fractionator absolute cell numbers in the brains of 14 elderly women from the Brazilian Brain Bank of the Aging Brain Study Group (University of São Paulo): 5 cognitively normal controls, 4 asymptomatic Alzheimer's disease cases (ASYMAD: CDR 0 with Braak IV–VI pathology) and 5 demented Alzheimer's disease cases (CDR 3). Each left hemisphere was dissected into seven regions (cerebellum; hippocampal formation with amygdala; frontal lobe grey matter; frontal lobe white matter; grey matter of the other lobes; white matter of the other lobes; remaining regions), and counts are bilateral (left-hemisphere counts × 2).

## Items

| Item | Encoded | Content |
|---|---|---|
| `AndradeMoraes_etal_2013_Table1` | `10.1093%2Fbrain%2Fawt273_Table1` | Table 1: the 14 cases (age, group, brain mass, CDR, IQCODE, Braak, CERAD, histopathology, cause of death). 14 rows. |
| `AndradeMoraes_etal_2013_SupplementaryTables1-10` | `10.1093%2Fbrain%2Fawt273_SupplementaryTables1-10` | Supplementary Tables 1–10: group means (mass, absolute cell numbers, percentages, ratio, densities) for ten structures, with the printed ANOVA/Tukey results. 327 rows. |
| `AndradeMoraes_etal_2013_ResultsText` | `10.1093%2Fbrain%2Fawt273_ResultsText` | The group values and percent comparisons printed in the Results prose, incl. the prose-only aggregates. 104 records (redacted twin; wording in Evo-Trait-Data-sources). |

All three items: Data role **primary**; Human visual check of snapshot **Pending human RA**.

`internal_checks/` holds the item set's internal check (429 checks: Results prose vs supplementary tables vs digitized Figures 3–6 bar heights; component sums; Table 1 masses vs Supplementary Table 10), its digitization script and the digitized values. No figure item was built: Figures 3–6 draw the same means as Supplementary Tables 1–10, so the bars serve as check evidence only.

## Sources

Publisher originals live only in Evo-Trait-Data-sources (registered in `_SOURCE_DISPOSITION/private_source_register.csv`):

- the publisher's typeset PDF of the article (T1_pdf), and
- the supplementary data file `brain-2012-01920-File003.doc` (legacy Word, all of Supplementary Tables 1–10; T2_supplement),

both obtained from Oxford University Press by the owner on 23 Dec 2026. Earlier open routes to both files were tried and failed without circumvention (PMC file downloads sit behind a JavaScript proof-of-work page; Europe PMC declares the article not open access; the OUP article page denies access) — the build waited for the owner's copies rather than working around any gate. The unredacted Results Text snapshot is likewise in Evo-Trait-Data-sources at the item's path.

## Provenance and use notes

- **Primary data**: the authors' own isotropic-fractionator counts, published here for the first time; no database deposit exists — the article and its supplement are the only published form.
- **The female elderly counterpart to Azevedo et al. 2009.** Azevedo's human row in this dataset is a pooled value over four men (aged 50–71); this study is 14 women (aged 71–88). Together they are the collection's sex-specific elderly anchors, but they are not a matched design.
- **Group means only.** No per-case cell numbers are published for this study — cell numbers exist solely as group means in Supplementary Tables 1–10 (per-case data exist only for age and brain mass, in Table 1). The study therefore contributes no points to a per-case age plot, and its rows must never be pooled as if they were individuals.
- **Medial-temporal dissections differ between papers.** This study's "hippocampal formation" is the hippocampal formation **with amygdala only**; Oliveira-Pinto et al. 2016's medial temporal lobe adds the parahippocampal gyrus. The two papers' medial-temporal numbers are therefore **not directly comparable**.
- **Later re-use.** Castro-Fonseca et al. 2026 (Brain Structure and Function) state that a subset of their cellularity data was previously reported in this study, Oliveira-Pinto et al. 2016 and Morais et al. 2023; count this study's values once, from here.

Folder README: AI assistant (Muse), 23 Dec 2026.
