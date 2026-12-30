# Pakkenberg & Gundersen 1997

Pakkenberg, B., & Gundersen, H. J. G. (1997). Neocortical neuron number in humans: Effect of sex and age. *Journal of Comparative Neurology*, *384*(2), 312–320. https://doi.org/10.1002/(SICI)1096-9861(19970728)384:2<312::AID-CNE10>3.0.CO;2-K (PMID 9215725).

**Study.** Optical-disector stereology of 94 normal human brains (62 men, 32 women; ages 18–93) from Danish hospital autopsies: total neocortical neuron number (one hemisphere counted, the result doubled), neuronal density, cortical surface area, volume and thickness, the volumes of the other forebrain components, and brain weight. All continuous variables except age were analysed after logarithmic transformation, so the printed means are **geometric means** and the printed CVs are computed from the log-transformed data (CV = exp(SD(ln x)) − 1). The headline result: men have 22.8 billion neocortical neurons against women's 19.3 billion (a 15.5–16% difference, of which body height explains a part), and neuron number falls by about 9.5% over the adult age span — about 85,000 neurons a day, within a natural range of 14.7–32.0 billion.

## Items

| Item | Contents | Rows |
|---|---|---:|
| `Pakkenberg_Gundersen_1997_Tables1-3` | Tables 1–3: forebrain component statistics by sex (geometric means, CVs, sex differences, age effects), regional neuron numbers, volumes, densities and thicknesses, and the age-corrected correlation matrix | 162 |
| `Pakkenberg_Gundersen_1997_ResultsText` | Quantitative statements of the Materials, Results and Discussion text: the sample, estimator precisions, the neuron numbers by sex, the age effect and loss rate, height correlations, variance contributions, and the three in-vivo prediction equations with their worked examples | 34 |
| `Pakkenberg_Gundersen_1997_Figure2` | Figure 2: the individual brains plotted against age (panel a) and body height (panels b, c), digitized from the figure's pixels | 187 points |

**Cohort overlap.** This 1997 sample is the Pakkenberg group's Danish autopsy series. A later paper from the same group already in the dataset, Karlsen & Pakkenberg 2011 (schizophrenia and controls), drew on the same brain collection programme; whether individual brains overlap between the two papers cannot be determined from the printed data, and no row of these items joins to that paper's subjects. The individual values here are the first per-subject human neocortical neuron counts in the dataset obtained by stereology (the other human per-subject counts are isotropic-fractionator studies).

**Figure 2 digitization.** The figure page of the publisher PDF is a single 1-bit raster image with no vector layer, so the figure was digitized from its pixels by programmatic ring detection with per-panel tick calibration (all axes logarithmic except panel a's age axis — see the item README for the evidence), under the same owner authorisation as the Oliveira-Pinto and Castro-Fonseca figure builds. Yield: panel a carries all 94 brains, panel c all 32 women, panel b 61 of the 62 men — one male glyph is merged into a stack of glyphs and cannot be separated (its neuron number, 19.36 billion, is recovered from panel a; its body height is not). The internal check (`internal_checks/Pakkenberg_Gundersen_1997_Figure2_internal_check.R`) reproduces the paper's printed geometric means within 0.6%, its CVs within 0.003, its range within 0.12 billion, its age effect within 0.2 percentage points, and its sex difference exactly in Table 1's form; the same brains' values agree between panels to at most 0.29 billion. Figures 3 (variance pie diagrams) and 4 (three-dimensional plots of the prediction equations) plot no individual values and were not digitized.

## Sources

- **Article PDF** (publisher version, supplied for this build): private, in Evo-Trait-Data-sources as `Pakkenberg_Gundersen_1997/Pakkenberg-1997-Neocortical_neuron_n.pdf` (194,240 bytes, sha256 b28b754c91c9b98898643cbcf88a17f1f40ea47f08b5bd0b2f972ea376837303), registered in `_SOURCE_DISPOSITION/private_source_register.csv`. Scripts reach it only through `evom1_source_file()` / `evom1_verbatim_file()` (`_helpers/`).
- **Verbatim wording** of the Results Text item: private copy of the snapshot in Evo-Trait-Data-sources (same relative path); the public snapshot carries SHA-256 hashes of the wording (see the item README and the redaction piece in `reference_tables/`).
- No supplementary material exists for this article.

## Provenance

These are the authors' own **primary** stereological counts (optical disector with Cavalieri volume estimation), the reference dataset against which later human neuron counts are usually compared. The paper's group statistics are geometric means; any comparison with arithmetic means from other studies should note the basis.

## Build state

Built 2026-12-27 (AI assistant). Human visual check of snapshots: **Pending human RA** (all three items). Species key row for *Homo sapiens* proposed in `reference_tables/Pakkenberg_Gundersen_1997_species_key_proposed.csv` (the taxon is already keyed in `_keys/General/` and other collections; this paper's team is Pakkenberg, which has no collection key — adoption into `_keys/` is an owner step).
