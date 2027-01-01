# Smaers_etal_2021_TableS1

Provenance item for Smaers et al. 2021, "The evolution of mammalian brain
size", *Science Advances* 7(18): eabe2101, DOI 10.1126/sciadv.abe2101
(CC BY-NC 4.0).

## Source and frozen input

Supplementary Table S1, supplement p. 5, captioned as the list of sources
from which the data was taken. The frozen input is
`Smaers_etal_2021_TableS1_snapshot.csv`: the 23 printed clade rows transcribed
exactly, including the blank first-column header, the `Source` header,
punctuation and spelling slips, and the caption as the last row. The
publisher supplement PDF itself is lodged in Evo-Trait-Data-sources at
`Smaers_etal_2021/abe2101_sm.pdf` and registered in
`_SOURCE_DISPOSITION/private_source_register.csv`.

## Reader and outputs

`Smaers_etal_2021_TableS1.R` splits each printed Source cell at its
semicolons and parses the parenthesised reference number and any printed
year out of each citation label. It writes `Smaers_etal_2021_TableS1.csv`
(115 clade-source rows) and the public TSV
`__Public/comparative-data/10.1126%2Fsciadv.abe2101_TableS1.tsv`.
Column definitions are in
`reference_tables/Smaers_etal_2021_TableS1_definitions.csv`; full citations
for the 63 cited works (references 2, 17, 18, 53, 54 and 58-115) are in
`reference_tables/Smaers_etal_2021_TableS1_references.csv`, transcribed from
the supplement bibliography (pp. 12-23) with line wraps joined.

## What this table can and cannot support

Table S1 lists literature sources **by clade only**. There is no
per-species, per-trait or brain-versus-body attribution anywhere in the
article or supplement, so a Data S1 row cannot be bound to one cited source
from the paper alone. The list also mixes roles: size-data compilations
(for example Isler & van Schaik 2012, cited for 16 clades, and Tambusso &
Farina 2015, cited for 20 of 23 clades although it is a single-taxon
endocast paper), single-taxon fossil papers, and phylogeny, placement or
geochronology sources. Methods (article p. 7) cite Table S1 both for the
gleaned size data and for fossil placement, without saying which role each
citation played.

This item is provenance metadata, not trait data. Do not merge it as
observations. Its use is to trace Data S1 rows to candidate literature
sources at clade level for counted-once auditing.

## Faults kept as printed

- The Perissodactyla Source cell ends with a trailing semicolon; the reader
  drops the resulting empty part (7 citations). A source may have been
  dropped in production; the paper alone cannot settle it.
- Archer et al. is printed as 1992 although reference 58 is dated 1993 in
  the bibliography.
- Weisbecker & Goswami (18) and Lloyd & Slater (107) are printed without
  years; `source_year_as_printed` is blank for those two rows.
- "Simmons et al., 1996 (102)" cites a single-author reference;
  "Kielan-Jaworska" in the table is "Kielan-Jaworowska" in the bibliography;
  "Farina" is printed without the accent the bibliography carries.
- Several citation labels omit commas before the year (for example
  "Beaudet et al 2016 (77)"); labels are kept exactly as printed.
- Clade labels mix orders, vernacular groups (Marsupials, Elephants,
  Afrosoricids) and the extinct superorder Zalambdalestoidea, and list
  Artiodactyla and Cetacea separately; they do not map one-to-one onto the
  21 orders of the article text. Assigning a Data S1 species to a Table S1
  row requires taxonomic inference.

## Checks

The reader asserts 23 clade rows, 115 citation rows, 63 distinct cited
references, 2 citations without a printed year, and the Primates (25),
Cetacea (11) and Perissodactyla (7) citation counts. The within-paper check
script is `internal_checks/Smaers_etal_2021_DataS1_internal_check.R`, which
also verifies references-lookup coverage.

Human visual check of snapshot: Pending human RA.
