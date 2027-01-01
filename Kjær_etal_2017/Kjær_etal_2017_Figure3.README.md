# Kjær_etal_2017_Figure3

Item encoded: `10.1093%2Fcercor%2Fbhw314_Figure3`. Data role: primary. Team Pakkenberg,
Taxon Humans. Human visual check of snapshot: **Pending human RA**.

Source locator: Figure 3, journal p. 5482, in the publisher PDF held in
Evo-Trait-Data-sources (see the paper README for bytes and sha256).

## Content

Digitized bilateral neuron numbers by cortical lobe (frontal, temporal, parietal, occipital) for 9 children, 36 points, plus 10 drawn mean/SEM summary rows. Frontal SEM caps were not separately legible and are not recorded.

## Method and checks

Raster digitization as for Figure 2 (645×448 image; calibrations beside the item). The paper does not name the unsubdivided child ("#10"); symbol counts (4 open + 5 solid per lobe) and lobe-sum matching against Figure 2(a) identify the 17-month-old male, the Kjær-only child, so these 9 are the Sigaard brains — an inference, labelled in the data notes. Within-sex subject matching minimises squared difference from each child Figure 2(a) total; every lobe sum agrees within 0.09×10⁹. Internal check: 23 of 23 agree. Replot: `LC_ALL=C.UTF-8 Rscript --vanilla Kjær_etal_2017/Kjær_etal_2017_Figure3_replot.R`; points are jittered horizontally for legibility, mean/SEM from the extracted summary rows.

Files: `Kjær_etal_2017_Figure3_snapshot.csv` (frozen representation), `Kjær_etal_2017_Figure3.R`
(reader), `Kjær_etal_2017_Figure3.csv` (analysis table),
`reference_tables/Kjær_etal_2017_Figure3_definitions.csv`,
`reference_tables/Kjær_etal_2017_Figure3_registry.csv`, and the public TSV
`__Public/comparative-data/10.1093%2Fcercor%2Fbhw314_Figure3.tsv`. Printed values are kept
exactly as printed; faults are recorded in
`reference_tables/Kjær_etal_2017_errata.csv`, never silently repaired.
Cohort pairing: Kjær et al. 2017 and Sigaard et al. 2016 measure the
same brains for neocortex and white matter; never pool them as
independent samples (paper README).
