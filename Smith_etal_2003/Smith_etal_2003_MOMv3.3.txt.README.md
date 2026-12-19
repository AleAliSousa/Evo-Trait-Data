# Smith_etal_2003_MOMv3.3.txt

Smith, F. A., Lyons, S. K., Ernest, S. K. M., Jones, K. E., Kaufman, D. M., Dayan, T.,
Marquet, P. A., Brown, J. H., & Haskell, J. P. (2003). Body mass of late Quaternary
mammals. *Ecology*, 84(12), 3403. Ecological Archives E084-094 (MOM v3.3).
https://doi.org/10.1890/02-9003

## Source

The MOM v3.3 data file of the Ecological Archives supplement E084-094
(https://esapubs.org/archive/ecol/E084/094/), downloaded 2026-12-19, with its
companion `metadata.htm` (variable definitions, authentication procedures and the
numbered reference list, Section C). The data set compiles adult body masses of
extant, historical, introduced and late Quaternary extinct mammals, one row per
species-by-continent record (5,731 records).

## Snapshot

Digital-native source: the untouched download is the frozen input.

- `Smith_etal_2003_MOMv3.3.txt_snapshot.tsv` = `MOMv3.3.txt`, copy-renamed, bytes
  unchanged (SHA-256 `3231cc7da1b5dc7cbed3ce16746fe1a71bc89536271b5ee84095ce87df7089fe`).
  Tab-delimited ASCII, no header row, CR line endings; the 9 fields are the ones
  metadata.htm Class IV lists (Continent, Status, Order, Family, Genus, Species,
  Log Mass, Combined Mass, Reference).
- `metadata.htm` is a publisher web page: it belongs in the private repository
  `Evo-Trait-Data-sources` at `Smith_etal_2003/metadata.htm` and is read only
  through `evom1_source_file()`. **That lodge is outstanding** (2026-12-19): the
  obtained copy (SHA-256 `994a20251e7b37e2295b1d6afb268446baf268f81da2eca523cf157bb31f8baa`,
  retrieved with the data file) is what the references table below was generated
  from, and a run of the references script against the lodged copy reproduces it
  unchanged. There is no snapshot transcription to inspect, so the registry
  record carries `Not applicable: tabulated and digital already` for the human
  visual check.

## Data readable

- `Smith_etal_2003_MOMv3.3.txt.R` (the reader) reads only the frozen data file:
  it assigns the metadata field names, runs the authentication checks (below),
  trims stray blanks from the printed names, builds `Species_Smith2003` (the
  printed binomial, never harmonised here), converts `-999` to NA, rewrites the
  Reference field's mixed printed separators (`63, 70`, `68; 154`, `39. 43`) as
  the house `"; "` separator over the printed keys in order, and writes the
  analysis CSV and the public TSV (`10.1890%2F02-9003_MOMv3.3.txt.tsv`, the
  `Item encoded` taken from this item's registry record through
  `_helpers/item_registry.R`).
- `Smith_etal_2003_MOMv3.3.txt.csv` — 5,731 rows: 4,889 distinct printed
  binomials, 4,359 rows with a mass. Definitions:
  `reference_tables/Smith_etal_2003_MOMv3.3.txt_definitions.csv`.
- `Smith_etal_2003_MOMv3.3.txt_references.R` reads `metadata.htm` through
  `evom1_source_file()` and writes
  `reference_tables/Smith_etal_2003_MOMv3.3.txt_references.csv`: the 161 numbered
  works of Section C, keyed as the data cite them. 156 distinct keys are cited
  by the data rows; 6 listed works are cited by no row (noted in the table).
  The reader who carried the values from the source into these files is the
  build session of 2026-12-19 (AI assistant, base R 4.3.3), working from the
  downloads of the same date; the extraction is scripted end to end, and the
  table checks below are its verification.

## Table checks

metadata.htm publishes authentication sums (its Class IV A), excluding the
`-999` missing codes. The reader recomputes them from the frozen file into
`table_checks`; all 9 pass (run of 2026-12-19):

- Log Mass total: computed 10,828.711 vs printed 10,828.71 (tolerance 0.05).
- Combined Mass total: computed 879,113,621.3 vs printed 879,113,624
  (difference −2.7 g; tolerance 5 g — the printed total is an integer over
  one-decimal gram values).
- Log Mass by continent (AF, AUS, EA, Insular, NA, Oceanic, SA): every sum
  matches the printed value to ≤ 0.001 (tolerance 0.05).

## Notes and omissions

- `-999` stands in both mass columns in exactly the same 1,372 records: those
  records carry status and references but no mass estimate. Both columns become
  NA together; the reader asserts the two sets coincide.
- One cited key has no bibliography entry: the *Sousa chinensis* record cites
  `106, 655`, but Section C ends at 161. The key stands as printed in the data;
  the references table carries a row for 655 with an empty citation and the
  fact in its note (cited-but-absent, never silently corrected).
- One record's Continent is printed `Af` (*Kerivoula cuprosa*, masses `-999`);
  kept as printed.
- The file's taxonomy stands as printed (including Insectivora and the fossil
  orders Notoungulata, Litopterna, Bibymalagasia). No record lacks an Order,
  so the taxonomy ladder (NCBI → MDD → GBIF/ITIS → Paleobiology Database) had
  no unresolved name to resolve in this build; no `species_key` rows were added
  (same treatment as Ernest 2003, Jones et al. 2009 and AnAge).
- Data role is **secondary**: MOM is a compilation. Its Reference column is the
  provenance route to the primary sources; several of those are themselves
  items of this database — most directly Ernest (2003), whose author is a
  co-author here and whose item cites this data set in return (its ref 18 was
  used for body masses). Nothing in this item is merged as primary.
- Outstanding: the lodge of `metadata.htm` in `Evo-Trait-Data-sources`
  (above). Until it is made, the references script stops with
  `PRIVATE SOURCE NOT MOUNTED: Smith_etal_2003/metadata.htm` — verified
  2026-12-19; the committed references table is unaffected.
