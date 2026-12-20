# Nowak_1999_Diprotodontia — order item

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — DIPROTODONTIA, vol. 1, printed
pp. 84–146. DOI 10.56021/9780801857898. All rows data_role = secondary.

**Status: assembled for filing on Dec 12, 2026 under FILING_PLAN.md §2
(per-order filing grain, decided Dec 12, 2026). This order is the
retirement rehearsal (§3 step 2): its PR is the first to retire live
per-genus items into an order item. Human visual check: Pending
human RA.**

**Live items superseded.** This item supersedes the order's five live
per-genus registry items, which are retired **by removal** from
the item registry (main table) in the same PR (mechanism decided Dec 12, 2026,
§6.1), each retirement logged in `_SOURCE_DISPOSITION_REGISTER.md`:
Nowak__1999_Dendrolagus (Sheet1 row 981), Nowak__1999_Macropus (row
999), Nowak__1999_Petaurus (row 1010), Nowak__1999_Phalanger (row
1011), Nowak__1999_Thylogale (row 1023) — rows as enumerated in the
fresh `__ReadMe.xlsx` pulled from main on Dec 12, 2026. Four of the
five live items (Dendrolagus, Petaurus, Phalanger, Thylogale) were
built from a different edition's text; Macropus is correct-edition.
The order item is assembled from the verified per-genus builds, never
from the live items' data. The retired items' repo folders and public
TSVs are removed in the same PR (see DELETIONS.md in the staging
notes).

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was applied during concatenation: **11 rows
remapped** — `GroupSize` → `SocialGroupSize` in Bettongia (1),
Lagorchestes (1), Macropus (4), Cercartetus (1), Pseudocheirus (1),
Petropseudes (1), Dactylopsila (1), and `GroupSize_max` →
`SocialGroupSize_max` in Lagorchestes (1). The assembled item carries
43 `SocialGroupSize` rows and 1 `SocialGroupSize_max` row and no
`GroupSize` form. The per-genus audit builds keep the as-built forms;
no row's values, qualifiers or citations were altered. `EmbryoCount`
stands as built in the genera that carry it.

## Assembly

Scripted concatenation of the 40 genera's current builds (highest
`-vN` folder per genus; no Diprotodontia genus is versioned) in the
book's printed order — by first printed page from the snapshot heading
locators, with the two same-page sequences as they stand in the book:
Aepyprymnus before Caloprymnus (p. 102), Hemibelideus before
Petauroides (p. 136). Six builds (Dactylopsila, Dendrolagus,
Distoechurus, Dorcopsis, Pseudochirops, Pseudochirulus) exist in both
the single-underscore and two-underscore trees; all were counted from
the **two-underscore** tree, per the Dec 12, 2026 recount (see
Verification). The assembler and checks live in
`Nowak_1999_Diprotodontia_snapshot.R` and
`Nowak_1999_Diprotodontia.R` beside this README (re-runnable); the
per-genus builds remain the audit layer.

## Verification (all run Dec 12, 2026, and passing)

- **Row total:** 624 built rows = the sum of the 40 genera's verified
  counts in `tally-reconciliation-2026-12-12.csv`, matched genus by
  genus, not just in aggregate (reader check 1). The tally's notes flag
  disagreeing candidate counts for five dual-tree genera; reconciled
  from the counted files themselves, the **tally's `current_rows`
  governed in all five** — the counted two-underscore files carry
  exactly Dactylopsila 11, Dendrolagus 9, Distoechurus 5,
  Pseudochirops 5, Pseudochirulus 8 rows, and the disagreeing figures
  (9, 21, 7, 4, 7) are the superseded single-underscore candidates,
  which were not used. Dorcopsis's two candidates agree at 9 rows;
  the two-underscore file was counted.
- **Population-form check:** every one of the 624 rows' qualifiers
  begins with the `population form:` segment — **0 failures in all 40
  genera**, so no genus in this order needs the §5.2 retrofit.
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera, and none within
  a genus, before or after the GroupSize standardisation (reader
  check 3).
- **Snapshot:** 285 sections; the merged snapshot's section texts are
  token-identical to the concatenation of the 40 frozen per-genus
  snapshots (37,965 tokens, sequence-identical). The snapshot script
  re-run reports "unchanged", and the reader regenerates the item CSV
  byte-identically (md5 bf7c5c8e1e377c8a2adf9ee13776f2cd across the
  assembler's output and two reader runs; the 14 December 2026 name cleanup
  rewrote the old project name in one note cell (line 60 of the CSV), so the
  file's current md5 is 4b3ce29bb7204415bd26595750c6ae63).

## Assembly findings

1. **One build freezes its snapshot in a variant layout**
   (Pseudocheirus: section, source_locator, text). Its locator and
   text columns were mapped onto the standard (section, locator,
   section_text) layout at assembly; no text was altered.
2. **Phascolarctos names two item columns differently**
   (taxonomic_scope for scope, nowak_page for source_page, in a
   different column order), and Petauroides and Wallabia carry scope
   as the first column. All were mapped onto the standard 11-column
   item layout by column name at assembly; the reader applies the
   same mapping, so regeneration is byte-identical.
3. **Four species keys use variant formats** and were mapped onto the
   standard four columns (species_as_printed, species_harmonised,
   match_level, note), preserving every row's note verbatim:
   Petauroides, Petaurus and Wallabia (name_as_printed, rank,
   standing, note — harmonised name set to the printed name, which is
   the key those builds use; match_level carries the build's
   `standing` value; the `rank` column is not carried, its content
   being recoverable from the name and standing) and Thylogale
   (printed_name, proposed_key, match_status, pantheria_match, note —
   `pantheria_match` is empty on all 10 rows, so nothing was dropped).
   The merged key holds 244 rows.
4. **Definitions:** only 17 of the 40 genera carry definitions in the
   exemplar 10-column format; the merged definitions file holds 187
   de-duplicated rows from those 17. The other 23 genera's definitions
   files use other schemas (17 in an alternate 10-column
   column/description schema; Petauroides, Petaurus and Wallabia in a
   2-column term/definition schema; Pseudochirulus in an alternate
   10-column schema; Spilocuscus in a near-variant of the
   column/description schema; Wyulda in a 6-column schema) and are
   excluded from the merge, remaining in the audit layer (conversions
   owed there). Eighteen definitions rows across 8 genera
   (Aepyprymnus ×11, Phascolarctos, Cercartetus, Burramys,
   Pseudocheirus, Gymnobelideus, Dactylopsila, Distoechurus) carry
   **unquoted commas in the Note and/or Source Note fields** in the
   source files and were reconstructed at the merge (fields 1–8 as
   parsed; the Source Note recovered as the trailing field run
   beginning "Genus … account"; the middle rejoined as the Note) and
   properly quoted in the merged file. Phascolarctos's Source Note is
   worded differently ("Frozen snapshot
   (Nowak_1999_Phascolarctos_snapshot.csv) of the genus account.") and
   stands as printed in its build.
5. **Inherited build quirk, carried as built:** one Dactylopsila
   `SocialGroupSize` row ("probably solitary", 1–1 individuals) stands
   with an empty species_as_printed in the genus build. Assembly does
   not alter rows; the quirk is recorded here for the human RA.
6. **BOM:** 10 of 40 item CSVs and all 40 snapshot CSVs carry a UTF-8
   BOM (keys and definitions carry none). Reads normalised on the
   BOM; outputs follow the repo convention (BOM on the item CSV,
   snapshot and public TSV; none on the key and definitions).

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Phascolarctos | phascolarctos | p. 84 | 18 |
| Vombatus | vombatus | p. 87 | 12 |
| Lasiorhinus | lasiorhinus | p. 88 | 15 |
| Ailurops | ailurops | p. 90 | 8 |
| Strigocuscus | strigocuscus | p. 91 | 7 |
| Trichosurus | trichosurus | p. 92 | 42 |
| Wyulda | wyulda | p. 94 | 9 |
| Spilocuscus | spilocuscus | p. 95 | 6 |
| Phalanger | phalanger | p. 96 | 8 |
| Hypsiprymnodon | hypsiprymnodon | p. 98 | 8 |
| Potorous | potorous | p. 99 | 18 |
| Bettongia | bettongia | p. 100 | 19 |
| Aepyprymnus | aepyprymnus | p. 102 | 15 |
| Caloprymnus | caloprymnus | p. 102 | 4 |
| Lagostrophus | lagostrophus | p. 105 | 8 |
| Dorcopsis | dorcopsis | p. 106 | 9 |
| Dorcopsulus | dorcopsulus | p. 107 | 4 |
| Dendrolagus | dendrolagus | p. 108 | 9 |
| Setonix | setonix | p. 110 | 17 |
| Thylogale | thylogale | p. 111 | 19 |
| Petrogale | petrogale | p. 112 | 17 |
| Peradorcas | peradorcas | p. 114 | 10 |
| Lagorchestes | lagorchestes | p. 115 | 14 |
| Onychogalea | onychogalea | p. 116 | 6 |
| Wallabia | wallabia | p. 117 | 16 |
| Macropus | macropus | p. 118 | 124 |
| Cercartetus | cercartetus | p. 129 | 24 |
| Burramys | burramys | p. 130 | 13 |
| Pseudochirulus | pseudochirulus | p. 132 | 8 |
| Pseudocheirus | pseudocheirus | p. 133 | 21 |
| Pseudochirops | pseudochirops | p. 134 | 5 |
| Petropseudes | petropseudes | p. 135 | 7 |
| Hemibelideus | hemibelideus | p. 136 | 3 |
| Petauroides | petauroides | p. 136 | 13 |
| Petaurus | petaurus | p. 139 | 32 |
| Gymnobelideus | gymnobelideus | p. 140 | 13 |
| Dactylopsila | dactylopsila | p. 142 | 11 |
| Tarsipes | tarsipes | p. 143 | 13 |
| Distoechurus | distoechurus | p. 144 | 5 |
| Acrobates | acrobates | p. 145 | 14 |
| **Total** | **40 genera** |  | **624** |
