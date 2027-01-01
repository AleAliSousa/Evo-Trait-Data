# Sigaard, Kjær & Pakkenberg 2016

Sigaard RK, Kjær M, Pakkenberg B. Development of the Cell Population in
the Brain White Matter of Young Children. *Cerebral Cortex*
26(1):89–95. DOI: 10.1093/cercor/bhu178. PMID 25122465.

Primary data: absolute bilateral white-matter cell numbers (neurons,
oligodendrocytes, astrocytes, microglia) in 9 infants aged newborn to
33 months (4 female, 5 male), estimated by unbiased stereology in one
systematically sampled hemisphere per brain (5 left, 4 right; individual
sides not printed), multiplied by 2. The white-matter region includes
subcortical white matter, corpus callosum, internal and external
capsules, and the anterior and posterior commissures. Hemispheres were
collected post-mortem at Rigshospitalet, Copenhagen, 1983–1991, and held
at the Bispebjerg Hospital Brain Bank.

## One cohort, two structures — read with Kjær et al. 2017

These 9 infants are a subset of the 10 children in Kjær et al. 2017
(`Kjær_etal_2017/`, neocortex): cause of death, fixed brain weight and
time in fixative match child by child in the two Table 1s. The one
Kjær-only child is the 17-month-old male. The two papers measure the
same brains for two structures and must never be pooled as independent
samples. The held adult Copenhagen papers Pakkenberg_Gundersen_1997 and
Pelvig_etal_2008 use disjoint adult ages, so no subject overlap is
expected, but they share Danish brain-bank provenance.
Nykjær_etal_2017 is the held adult white-matter counterpart.

The 23-month-old male died with meningococcal meningitis (bleeding
diathesis) and is plotted as a gray symbol in Figure 2(b); his microglia
count is a large outlier. See the errata note below.

## Individual-level data

Individual cell numbers are **not tabulated**. They are plotted in
Figure 2(a)–(d) (9 infants per panel), digitized here; Figure 3 prints
exact legend percentages for 4 infants. Subject characteristics are
tabulated in Table 1.

## Items

| Item | Content | Rows |
|---|---|---:|
| `Sigaard_etal_2016_Table1` | Age, sex, cause of death, fixed brain weight, time in fixative | 9 |
| `Sigaard_etal_2016_Figure2` | Digitized individual white-matter cell numbers, panels (a)–(d) | 36 |
| `Sigaard_etal_2016_Figure3` | Printed legend percentages for 4 infants | 20 |
| `Sigaard_etal_2016_ResultsText` | Cohort, means/ranges/CVs, regressions, counted-cell distribution, counting precision | 31 |

All items are primary, Team Pakkenberg, Taxon Humans, and
**Pending human RA** (no human visual check of the snapshots yet).

Figure 1 (microscopy and brain images, journal p. 91) carries no
quantitative data and has no item. The Discussion's adult white-matter
comparison values are explicitly unpublished data from 3 adults in their
70s; they are **not captured** as primary records here, by builder
judgement, and are flagged in the PR summary for the owner's call.

## Printed irregularities (errata file)

`reference_tables/Sigaard_etal_2016_errata.csv` records, all as
proposed: the Results microglia mean, CV and range excluding the gray
meningitis point without stating the exclusion (E001) — digitized
summaries excluding that point reproduce the printed values, including
it they do not; the printed total mean (23.6×10⁹) exceeding printed
neurons + total glia (23.48×10⁹) beyond rounding, with unidentified
cells a possible unstated contributor (E002); and Figure 3 legend
percentages being the distribution of counted cells rather than shares
of estimated totals (E003). Printed values are kept as printed.

## Checks

Reader table checks: ResultsText, 1 of 3 agree; the two failures are
the E002 total-sum difference and the counted-cell shares summing to
99.7% as printed. Internal checks (`internal_checks/`): Figure 2,
26 agree and 1 reported printed fault of 27; Figure 3, 20 of 20 agree.
Replots beside each figure item were inspected against the source
figures on 2027-01-01.

## Sources and provenance

Publisher PDF obtained through the owner's University of Bath access,
2027-01-01: `Sigaard_etal_2016/Sigaard_etal_2016_article.pdf` in
Evo-Trait-Data-sources, 382,534 bytes, sha256
`562d1cf47d19b1b0a7b281126c22b961b238d2791682d6f4217d7ab01d7e8b8c`,
listed in `_SOURCE_DISPOSITION/private_source_register.csv`. The
ResultsText snapshot is a redacted twin: verbatim wording stays in the
private snapshot in Evo-Trait-Data-sources; the public file carries
`sha256:<16 hex>` cells, with the redaction piece in `reference_tables/`.
Species-key proposal (paper-named stem, one verbatim *Homo sapiens* row,
collection blank) is in `reference_tables/`; adoption is an owner step.
