# vonBartheld_etal_2016

von Bartheld, C. S., Bahney, J., & Herculano-Houzel, S. (2016). The search for true numbers of neurons and glial cells in the human brain: A review of 150 years of cell counting. *Journal of Comparative Neurology*, *524*(18), 3865–3895. https://doi.org/10.1002/cne.24040

A review and compilation: its tables assemble published human neuron and glial cell numbers study by study, from the 19th century to the isotropic-fractionator era. In this dataset it serves as the index for older human work. Every value in the table items is tied to the study and method attribution the table itself prints, and each item's per-row sources resolve through its `reference_tables/<Item>_references.csv`.

## Items

| Item | Content | Rows |
|---|---|---|
| `vonBartheld_etal_2016_Table1` | Estimates of neurons (N), non-neurons (nN) and glia (G) in human cerebral cortex (billion), 1868–2013. Secondary. | 33 |
| `vonBartheld_etal_2016_Table2` | Glia-neuron ratios (GNRs) and non-neuron-neuron ratios (nNNRs) in human cerebral cortex. Secondary. | 22 |
| `vonBartheld_etal_2016_Table3` | Glial cell type percentages (oligodendrocytes, astrocytes, microglia). Per-row roles from the printed shading: 14 primary, 9 secondary. | 23 |
| `vonBartheld_etal_2016_Table4` | Cell number estimates for the human cerebellum, in five printed sections. Secondary. | 28 |
| `vonBartheld_etal_2016_Table6` | Historical reports of GNRs and of total cell, glia and neuron numbers for the human brain, 1895–2015. Per-row roles from the printed shading: 5 primary, 58 secondary. | 63 |
| `vonBartheld_etal_2016_ResultsText` | The review's own quantitative conclusions (15 observations, redacted twin). | 15 |

**Table 5 is not itemised.** It documents the history of a mis-quotation (the Nansen claim) through extended verbatim quotations and carries no cell-number observations; the paper's quantitative content is fully covered by the items above.

**Count once.** The Azevedo et al. (2009) and Andrade-Moraes et al. (2013) values compiled in Tables 1, 2, 4 and 6 are the same observations held in this dataset as those papers' own items; do not count them twice.

## Source

The publisher PDF was supplied by the project owner and is held in Evo-Trait-Data-sources at `vonBartheld_etal_2016/vonBartheld_etal_2016.pdf` (884,687 bytes; SHA-256 `149338f7f6b0615e2cf29937aa9025593b4b0afb0686d33cde33706fb30eab6c`; register row in `_SOURCE_DISPOSITION/private_source_register.csv`). The article is open access (PMC5063692); the PMC XML was used as a transcription cross-check only — where the two differ, the PDF governs. Differences resolved for the PDF include: a spurious "_" row and a misplaced comment in Table 2; a microglia value for Pelvig et al. (2003) that the XML prints and the PDF leaves blank in Table 3; the method spelled "Isotropic Fractionator" in Table 4; and Table 6's column placement, which the XML shifts by omitting empty interior cells (verified against the PDF text layer's word coordinates — including Wittrock 1977's "20-200 bn", which prints in the Neuron # column).

Row shading in Tables 3 and 6 (studies reporting their own primary data) was read from the publisher PDF page renders on 27 Dec 2026 and is carried by the readers as `primary_data_shaded` and the per-row `data_role`; the item-level registry Data role is "both" for those two items.

## Checks

`internal_checks/vonBartheld_etal_2016_ResultsText_internal_check.R` compares table values with the values the text quotes for the same studies (9 checks: 7 agree, 2 flagged as printed — the Table 4 components for Azevedo et al. 2009 sum to 85 billion cerebellar cells against the text's 55–70 billion range for the IF studies, and the Pakkenberg et al. 2003 cortical GNR's lower bound differs between Table 2 as printed, 1.56, and the value implied by Table 1, 1.71). Cross-paper checks against other held items belong to a different programme and are not done here.

## Species key

`reference_tables/vonBartheld_etal_2016_species_key_proposed.csv` proposes the *Homo sapiens* row (the paper's only taxon, collection General) for the owner's adoption into `_keys/`.

All items are "Pending human RA". Built 27 Dec 2026 by an AI assistant (Muse) under step 52c1 rules: source → frozen representation → analysis CSV/TSV, one base-R reader per item.
