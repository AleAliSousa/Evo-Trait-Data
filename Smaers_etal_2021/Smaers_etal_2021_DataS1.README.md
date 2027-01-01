# Smaers_etal_2021_DataS1

Data S1 of Smaers et al. 2021, "The evolution of mammalian brain size",
*Science Advances* 7(18): eabe2101, DOI 10.1126/sciadv.abe2101
(CC BY-NC 4.0): "All data used in the analysis" (supplement p. 11).

## Source and frozen input

The frozen input is `Smaers_etal_2021_DataS1_snapshot.txt` beside this
README, the authors' born-digital Data S1 file (original filename
`abe2101_data_s1.txt`) kept byte-for-byte
(81,038 bytes, sha256
`f1737fd8347459f215458f7aad9cf457efa045c24f63d55a8e4c9c67ce83b362`).
It is tab-delimited with quoted fields and header `Species`, `Body`,
`Brain`: 1,418 data rows, no duplicates, no missing values. The same file,
the article PDF, the Supplementary Materials PDF and the Data S2 phylogeny
PDF are lodged in Evo-Trait-Data-sources under `Smaers_etal_2021/` and
registered in `_SOURCE_DISPOSITION/private_source_register.csv`.

## Reader and outputs

`Smaers_etal_2021_DataS1.R` reads only the frozen file and writes
`Smaers_etal_2021_DataS1.csv` (1,418 rows) and the public TSV
`__Public/comparative-data/10.1126%2Fsciadv.abe2101_DataS1.tsv`.
`species_label_as_published` is verbatim, including underscores and any
`Fossil_` prefix; `taxon_as_published` removes only that prefix and turns
underscores into spaces. No name is harmonised in the reader.
Column definitions are in
`reference_tables/Smaers_etal_2021_DataS1_definitions.csv`.

## Units and transformation

Data S1 and its legend print no units. The article's Figure 2 axis labels
(p. 4) state the analysed quantities as ln brain mass (g) and ln body mass
(g), and the file values are exactly that: natural logs of mass in grams.
Exponentiation returns round gram masses across the file, for example
*Homo sapiens* 65,000 g body and 1,330 g brain, *Burramys parvus* brain
exactly 1 g, *Suncus etruscus* 2.07 g body and 0.06 g brain, and
*Balaenoptera musculus* 50,904,000 g body and 3,640 g brain. The reader
keeps the published log values (`Body_ln_g`, `Brain_ln_g`, with the
as-published character forms beside them) and derives `Body_Mass.g`,
`Brain_Mass.g` and `Brain_Mass.mg` by exponentiation. Derived masses carry
the full precision of that operation; they are not rounded back to the
source values.

Brain size in this compilation pools brain tissue mass with
endocranial-volume proxy estimates from fossil skulls, treated as
numerically interchangeable (grams and cubic centimetres 1:1; the
supplement's group means are quoted in cc). No conversion factor and no
per-taxon indication of which measure was used is published. Do not
describe every `Brain` value as directly measured brain tissue mass.
Fossil body masses are likewise literature estimates, unflagged as such in
the file.

## Provenance and counted-once rule

**Every row is secondary.** Brain and body size were gleaned from the
literature (article p. 7); no row is a new measurement by Smaers et al.
2021, including the fossil rows. Supplementary Table S1 (built here as
`Smaers_etal_2021_TableS1`) lists the candidate sources by clade only:
23 clades, 115 citations, 63 distinct works. There is no per-species,
per-trait or brain-versus-body attribution, so no Data S1 row can be bound
to one cited source from the paper alone, and some Table S1 citations are
phylogeny or placement sources rather than size data. At least some data
also arrived by personal sharing (Ashwell's marsupial data are thanked in
the Acknowledgments, article p. 10).

Recommendation: do not merge these rows as new primary observations. Count
each value once against its primary or intermediate source. The item's
value is breadth (1,311 extant taxa across 21 orders) and fossil coverage
(107 extinct taxa) in one consistent ln(grams) compilation, plus provenance
auditing against the Table S1 source list. Detailed cross-paper value
comparisons belong in Evo-Trait-Data-restricted, not in this repository.

Overlap audit against held datasets (aggregate counts; names normalised
without synonym resolution, so overlap is a lower bound; Smaers values
back-transformed with exp(); a held value matches within 1% relative
difference). Against held copies of the Table S1 sources themselves
(Isler & van Schaik 2012, Isler et al. 2008, Baron et al. 1996,
Weisbecker & Goswami 2010, Herculano-Houzel et al. 2011, Pirlot & Kamiya
1982), 732 of the 1,311 extant species name-match at least one, and 654
agree within 1% on body and/or brain mass. Provenance signals are
clade-specific: primate values are near-identical to Isler et al. 2008
(173-175 of 176 overlapping species within 1%, endocranial volume in cc
treated as grams); bat body masses are Baron et al. 1996 verbatim
(197 of 211 within 0.1%) with brains rounded to 0.01 g; marsupial brain
masses are Weisbecker & Goswami verbatim (48 of 48) while their body
masses were not used (0 of 48). Isler & van Schaik 2012 accounts exactly
for about half of its 378 overlapping species. The other near-ubiquitous
Table S1 source, Tambusso & Farina 2015 (cited for 20 of 23 clades), is
not held in this repository, and neither is AnAge; the 579 extant species
not name-matched to a held direct source, and values disagreeing with held
sources, are therefore untraced, not new, and are expected to derive
mainly from Tambusso & Farina and other unheld Table S1 sources or to
differ by synonymy. Body-mass-only mega-compilations held here (PanTHERIA,
EltonTraits, PHYLACINE, Smith et al. 2003, Ernest 2003, Myhrvold et al.
2015) cover 91-98% of the extant species by name but agree on body mass
within 1% for only about 200-323 species each (median difference about
8-14%): Smaers body masses did not come from them, and name overlap alone
is not duplication of values. In short, no row is a demonstrably new
measurement; the additive content is the assembled extant-plus-fossil
pairing and the untraced values, held as a secondary compilation.

For the fossil rows, only 9 of 107 name-match held late-Quaternary
body-mass compilations (PHYLACINE; 8 in Smith et al. 2003), and no held
compilation checked carries their brain values; 43 of the 107 fossil taxa
already appear elsewhere in this repository under printed or resolved
names, so 64 fossil labels are new names here, including eight of the nine
genus/family-level labels.

## Taxa

1,311 extant rows and 107 extinct rows, the extinct ones carrying the
`Fossil_` label prefix; the counts match the article text exactly. No
fossil taxon label overlaps an extant label. Nine fossil labels are not
binomials: eight genus-level (*Argyrocetus*, *Patriocetus*, *Xenorophus*,
*Archaeonycteris*, *Icaronycteris*, *Paleochiropteryx*, *Hassianycteris*,
*Glyptodon*) and one family-level (*Agorophiidae*);
`taxon_rank_as_published` records the rank implied by each label's form.
No geological age, locality or specimen information is published in
Data S1, and none is invented here.

Of the 1,418 taxon labels, 911 already appear as `variant_name` in
`_keys/General/species_key.csv`. The remaining 507 are proposed in
`reference_tables/Smaers_etal_2021_species_key_proposed.csv` with the
as-published form as the proposed accepted name, collection blank and no
NCBI taxid asserted, for owner adoption. The paper-named stem follows the
December 2026 builds; the naming guide's item-named stem is the alternative
if the owner prefers it.

## Faults and ambiguities kept as published

- Methods "Data" (article p. 7) cites "table S1 and data S2" for the
  gleaned size data; Data S2 is the phylogeny and the data file is Data S1,
  which the article text never cites by name. Read as a typo for Data S1.
- Units and log base are stated only in the Figure 2 axis labels; the
  Data S1 file and legend are silent (see above).
- Brain tissue mass and endocranial volume are pooled as "mass" with no
  per-taxon flag (see above).
- Table S1's Perissodactyla row ends with a trailing semicolon, and
  several Table S1 citation labels carry slips; see the TableS1 README.
- The phylogeny (Data S2) is a labelled figure, not a machine-readable
  tree, so tip placement and branch lengths cannot be machine-checked
  against Data S1 from the supplement alone.

## Checks

The reader asserts the header, 1,418 rows, complete numeric Body and Brain
values, no duplicated labels, the 1,311/107 extant/extinct split, nine
non-binomial fossil labels, and the *Homo sapiens* exponentiation anchor.
`internal_checks/Smaers_etal_2021_DataS1_internal_check.R` re-verifies
these against the written analysis files, plus Table S1 counts,
references-lookup coverage and species-key coverage: 17 checks, all pass.

Human visual check of snapshot: Pending human RA.
