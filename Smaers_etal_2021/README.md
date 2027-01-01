# Smaers_etal_2021

Smaers, J. B., Rothman, R. S., Hudson, D. R., Balanoff, A. M., Beatty, B.,
Dechmann, D. K. N., de Vries, D., Dunn, J. C., Fleagle, J. G., Gilbert,
C. C., Goswami, A., Iwaniuk, A. N., Jungers, W. L., Kerney, M., Ksepka,
D. T., Manger, P. R., Mongle, C. S., Rohlf, F. J., Smith, N. A., Soligo,
C., Weisbecker, V., & Safi, K. (2021). The evolution of mammalian brain
size. *Science Advances*, 7(18), eabe2101.
https://doi.org/10.1126/sciadv.abe2101 (CC BY-NC 4.0).

A literature compilation of brain and body mass for 1,311 extant and 107
extinct mammal taxa (1,418 rows), analysed for grade shifts in brain-body
allometry. Every value is secondary: brain and body size, both quantified
as mass, were gleaned from the literature (article p. 7). Nothing in this
folder is a new primary measurement by Smaers et al.

## Items

- `Smaers_etal_2021_DataS1` — the analysis dataset (Data S1, "All data used
  in the analysis"): one row per taxon, Body and Brain as published
  (ln mass in grams; see the item README), with derived gram columns.
- `Smaers_etal_2021_TableS1` — provenance: Supplementary Table S1, the
  clade-level list of literature sources (23 clades, 115 citations, 63
  distinct works). Metadata, not trait observations.

## Not itemised, and why

- Article Table 1 and Supplementary Tables S2-S5 are pGLS grade-model
  results (parameters, AIC comparisons, grade mean/variance contrasts), not
  species observations.
- Figure 1-3 and Fig. S1 plot the Data S1 values and model grades; the
  underlying observations are Data S1 itself.
- Data S2 is the phylogeny as a single labelled figure PDF, not a
  machine-readable tree; it is lodged as an original (below) and not
  itemised. The consensus tree derives from Smaers et al. 2018 (reference
  38) and the Faurby & Svenning 2015 supertree (reference 50); fossil
  placement followed the Table S1 literature (article p. 7).
- Supplementary Results (supplement pp. 2-4) narrate grade trajectories
  from the same model; no additional species observations.

## Originals

Publisher originals are lodged in Evo-Trait-Data-sources under
`Smaers_etal_2021/` and registered in
`_SOURCE_DISPOSITION/private_source_register.csv`: the article PDF
(`sciadv.abe2101.pdf`), the Supplementary Materials PDF (`abe2101_sm.pdf`),
the Data S2 phylogeny PDF (`abe2101_data_s2.pdf`) and the Data S1 text file
(`abe2101_data_s1.txt`). The Data S1 file is also the frozen input beside
its item (`Smaers_etal_2021_DataS1_snapshot.txt`), byte-identical to the
download, because it is born-digital data under an open licence.

## Counted-once warning

Data S1 re-compiles published values. Rows must be counted once against
their primary or intermediate sources, never pooled with held compilations
or primaries as independent observations. The fossil rows add breadth that
is new to this database, but they are still literature values, not new
measurements. See `Smaers_etal_2021_DataS1.README.md` for the overlap audit
summary and the provenance limits (clade-level sources only; brain tissue
mass and endocranial-volume proxy estimates pooled without a per-taxon
flag).

Human visual check of snapshot for both items: Pending human RA.
