# Kjær et al. 2017

Kjær M, Fabricius K, Sigaard RK, Pakkenberg B. Neocortical Development in
Brain of Young Children — A Stereological Study. *Cerebral Cortex*
27(12):5477–5484. DOI: 10.1093/cercor/bhw314. PMID 27733541.

Primary data: absolute bilateral neocortical neuron and glial-subtype
numbers (astrocytes, oligodendrocytes, microglia) in 10 children aged
newborn to 33 months (4 girls, 6 boys), estimated by unbiased stereology
(optical disectors; bilateral totals by multiplying one hemisphere by 2).
Hemispheres were collected post-mortem at Rigshospitalet, Copenhagen,
1983–1991, and held at the Bispebjerg Hospital Brain Bank.

## One cohort, two structures — read with Sigaard et al. 2016

This paper and Sigaard, Kjær & Pakkenberg 2016 (`Sigaard_etal_2016/`,
white matter) measure **the same brains for two structures**. Sigaard's
9 infants are a subset of these 10 children: cause of death, fixed brain
weight and time in fixative match child by child in the two Table 1s, and
Kjær et al. state that examination of these brains was reported in the
earlier white-matter study. The one Kjær-only child is the 17-month-old
male. The two papers must never be pooled as independent samples. One
neonate was also reported in Larsen et al. 2006. The held adult Copenhagen
papers Pakkenberg_Gundersen_1997 and Pelvig_etal_2008 use disjoint adult
ages, so no subject overlap is expected, but they share Danish brain-bank
provenance. Nykjær_etal_2017 is the held adult white-matter counterpart.

## Individual-level data

Individual cell numbers are **not tabulated**. They are plotted in
Figure 2(a)–(e) (10 children per panel) and, by cortical lobe, in
Figure 3 (9 children); both figures are digitized here. Individual
volumes, surface area, sex and glia/neuron ratios are tabulated in
Table 2; subject characteristics in Table 1.

## Items

| Item | Content | Rows |
|---|---|---:|
| `Kjær_etal_2017_Table1` | Age, cause of death, fixed brain weight, time in fixative | 10 |
| `Kjær_etal_2017_Table2` | Sex, glia/neuron ratio, bilateral volumes and surface area, plus printed Mean/Range/CV | 13 |
| `Kjær_etal_2017_Table3` | Mean neuron/glial numbers by sex group with CV and P | 18 |
| `Kjær_etal_2017_Figure2` | Digitized individual cell numbers, panels (a)–(e), and percent-distribution bars, panel (f) | 90 |
| `Kjær_etal_2017_Figure3` | Digitized lobe neuron numbers (9 children) plus drawn mean/SEM rows | 46 |
| `Kjær_etal_2017_ResultsText` | Cohort, means/ranges/CVs, regressions, counting precision | 30 |

All items are primary, Team Pakkenberg, Taxon Humans, and
**Pending human RA** (no human visual check of the snapshots yet).

Figure 1 (brain photograph, journal p. 5480) carries no quantitative
data and has no item. Discussion values from other studies are not
captured; they belong to their own papers.

## Printed irregularities (errata file)

`reference_tables/Kjær_etal_2017_errata.csv` records, all as proposed:
the Table 2 second row labelled "Newborn" for the 14-day-old female
(E001); Figure 2 symbols drawn reversed against the caption for the four
oldest children (E002) — analysis `sex` follows Tables 1–2 and
`plot_symbol` records the drawing; the Figure 2(b) printed regression
equation disagreeing with the Results text and the plotted points (E003);
the Results sentence placing individual neuron estimates in Table 2,
where they do not appear (E004); the Table 3 female astrocyte mean not
reproduced by Figure 2 digitization (E005); and the Table 2 glia/neuron
ratios at 19 and 33 months (1.25, 1.38) disagreeing with Figure 2
(about 1.07, 1.06) and with the table's own Mean/CV rows (E006).
Printed values are kept as printed throughout.

Figure 3's unsubdivided child is not named in the paper. Symbol counts
(4 open + 5 solid per lobe) and lobe-sum arithmetic identify the
17-month-old male — the Kjær-only child — so Figure 3 covers the nine
Sigaard brains. This is an inference from the printed figures and is
labelled as such in the item.

## Checks

Reader table checks: Table 2, 26 of 28 agree (the two glia/neuron
summary checks fail on E006); Table 3, 12 of 12; ResultsText, 2 of 2.
Internal checks (`internal_checks/`): Figure 2, 107 agree and 4 reported
printed faults of 111; Figure 3, 23 of 23 agree. Replots beside each
figure item were inspected against the source figures on 2027-01-01.

## Sources and provenance

Publisher PDF obtained through the owner's University of Bath access,
2027-01-01: `Kjær_etal_2017/Kjær_etal_2017_article.pdf` in
Evo-Trait-Data-sources, 418,359 bytes, sha256
`9eb5f1a45f4a5f71ea29f64a22aba883846ee57221b267c1eb1a2a3eeb030556`,
listed in `_SOURCE_DISPOSITION/private_source_register.csv`. The
ResultsText snapshot is a redacted twin: verbatim wording stays in the
private snapshot in Evo-Trait-Data-sources; the public file carries
`sha256:<16 hex>` cells, with the redaction piece in `reference_tables/`.
Species-key proposal (paper-named stem, one verbatim *Homo sapiens* row,
collection blank) is in `reference_tables/`; adoption is an owner step.
