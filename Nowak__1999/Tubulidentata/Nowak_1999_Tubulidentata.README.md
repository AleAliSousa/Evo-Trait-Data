# Nowak_1999_Tubulidentata — order item

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — TUBULIDENTATA, vol. 2 (the order's
single genus account stands on printed pp. 1048–1049). DOI
10.56021/9780801857898. All rows data_role = secondary.

**Status: assembled for filing on Dec 14, 2026 under FILING_PLAN.md §2
(per-order filing grain, decided Dec 12, 2026), as amended Dec 14, 2026:
filing is AddON-only, so this item is registered by a new row in
`__ReadMeAddON.xlsx` (row 113). All order PRs are held until step 49
(the verbatim-text move) is done; this item is staged locally only.
Human visual check: Pending human RA.**

**No live item is superseded by this filing.** The order has no live
per-genus registry items: the verified live census of Dec 12, 2026
(FILING_PLAN.md §0/§1) records none for Tubulidentata, and a column-J
census of the AddON base on Dec 14, 2026 confirms that no
`Nowak__1999_Orycteropus` item and no `Nowak__1999_Tubulidentata`
row stands in the item registry (AddON table). This item is a pure first
registration of the current build; no SUPERSEDED entry is recorded
for this order.

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was applied during concatenation: **no row
needed remapping in this order.** The build carries no `GroupSize`
or `GroupSize_max` row — and no `SocialGroupSize` row either, since
"Orycteropus is generally solitary" prints no count — so zero
`SocialGroupSize` rows stand in the assembled item. No build
qualifier argues for a remap the assembly declined, so no
Sirenia-class tension arises at assembly level. The remap machinery
ran and logged zero remaps; the per-genus audit build is untouched
either way.

## Assembly

Scripted concatenation of the order's single genus build (the genus
is not versioned) in the book's printed order — by first printed
page from the snapshot heading locator:

- Orycteropus, pp. 1048–1049 — 11 rows.

The assembler and checks live in `Nowak_1999_Tubulidentata_snapshot.R`
and `Nowak_1999_Tubulidentata.R` beside this README (re-runnable); the
per-genus build remains the audit layer.

## Verification (all run Dec 14, 2026, and passing)

- **Row total:** 11 built rows = the single genus's verified count
  (reader check 1). The total reconciles **exactly** with the
  Dec 12, 2026 tally (1 genus, 11 rows), and FILING_PLAN.md §1
  agrees; no tally adjustment arises in this order.
- **Population-form check:** every one of the 11 rows' qualifiers
  begins with the `population form:` segment — **0 failures**, so
  no §5.2 retrofit is needed. Population form: wild 11 (the
  account's single species has no domestic or feral form in this
  account; Rule W(ii) throughout); captivity: free-ranging 1 (the
  home-range row — a field statement of a named wild population,
  South Africa, Rule R5), unspecified 10 (the compiled figures
  state no conditions; the account's captive material carries no
  extracted figure).
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader
  check 3), and none repeats within the genus either. The two
  `AdultBodyMass_kg` rows are distinct statements (the full adult
  range 40–100 kg and the usual range for most individuals, about
  50 to 70 kg), not duplicates.
- **Snapshot:** 12 sections; the merged snapshot's section texts are
  token-identical to the build's frozen snapshot (1,679 tokens,
  sequence-identical). The snapshot script re-run reports
  "unchanged", and the reader regenerates the item CSV
  byte-identically (md5 0a0013cb9b506f57e4f87f479462bc39 across the
  assembler's output and the reader run).
- **Scope:** all 11 rows at species scope and none at genus scope,
  as built — the account is monotypic (see the headline call
  below). All 11 rows data_role = secondary.

## Assembly findings

1. **No projection fired.** The build's item CSV carries the
   standard 11 columns in the standard order-item order
   (source_page ahead of nowak_source), so the assembler's by-name
   projection had nothing to align. Nothing was dropped or renamed
   and no value, qualifier or citation was altered.
2. **No snapshot-column variant fired.** The build carries the
   standard (section, locator, section_text) snapshot layout.
3. **Species key:** the merged key holds the build's single row,
   in the standard four-column format (species_as_printed,
   species_harmonised, match_level, note). The build's key carries
   its note unquoted, so the note's commas parse as overflow fields;
   the assembler rejoined them into the note exactly (a
   note-overflow recovery, logged).
4. **Definitions:** the build's definitions file stands in the
   exemplar 10-column format (Code / Definition / Structure /
   Measure / Stat / role / taxon / Reference / Note / Source Note),
   so its 11 rows (one per variable, plus the population-form /
   captivity qualifier row) enter the merged definitions in full.
   Four of the build's rows carry unquoted commas inside the Note
   (the printed thousands separator in '1,000–1,580 mm', 'usually a
   single offspring, occasionally two', and similar) and were
   rejoined exactly by the assembler's recovery parse; the
   qualifier row's overflow sits in its Source Note itself (its
   Note field is empty) and was rejoined into the Source Note.
   The build's Source Notes are the short form ("Nowak 1999
   p. 1048" / "p. 1049"), not the "Genus X account" form; they are
   carried as printed.
5. **BOM:** all four build files (item CSV, snapshot, species key,
   definitions) carry a UTF-8 BOM. Reads normalised on the BOM;
   outputs follow the repo convention (BOM on the item CSV,
   snapshot and public TSV; none on the key and definitions).

## Open flags carried from the build (not resolved by this assembly)

- **Orycteropus — the monotypic scope call (the build's headline
  call).** The account is monotypic ("the single living genus and
  species *Orycteropus afer*") and states all its figures
  genus-phrased, so all eleven rows stand at **species scope**
  under *Orycteropus afer* (the Phenacomys / Mystromys /
  Lorentzimys / Kerodon handling for genus-phrased statements in a
  monotypic account). The only other species-group name in the
  account is the fossil genus *Palaeorycteropus*, named in the
  geological-range paragraph; no figure attaches to it and it
  stands in the snapshot only.
- **Orycteropus — placement and the checklist annotation owed.**
  Placement is CLEAN Tier 2: the master checklist, the 527-genus
  worklist and the capture inventory all agree (Tubulidentata,
  Orycteropodidae, vol. 2, pp. 1048–1049) with the printed heading,
  so no family discrepancy arises. The checklist's account-pages
  field is blank, so an annotation limited to filling
  pp. 1048–1049 is owed at filing.
- **Orycteropus — transcription history.** The account was
  transcribed from the BookReader page images by a
  verification-grade strict re-read (2026-12-09) after a first
  pass with invented paragraphs was **rejected**; the page image
  governs over the OCR layer. The frozen snapshot is
  token-compared against the filed transcription:
  sequence-identical (1,679 tokens). Human visual check of the
  snapshot is Pending human RA.
- **Orycteropus — the two mass rows.** "Adults weigh 40–100 kg,
  though most individuals weigh from about 50 to 70 kg" carries
  two `AdultBodyMass_kg` rows — the full adult range and the
  usual range for most individuals (the Vulpes usual-weight
  handling); the usual range stands on the plain form, not a
  mean form. "Males are slightly larger than females" prints no
  sexed figure, so there is no sexed mass row.
- **Orycteropus — teats in pairs.** "One pair of inguinal and one
  pair of abdominal mammae" prints two pairs; the value is
  normalised to 4 individual teats under the variable map's pairs
  rule (pairs × 2, the Sus precedent), the printed form preserved
  in `value_as_printed`.
- **Orycteropus — the home range.** The stated average (3.5 sq km,
  both sexes, South Africa; Skinner and Smithers 1990) is carried
  as a point on the plain `HomeRange_km2` form (the Pogonomys
  average-as-point handling); the account calls the areas home
  ranges, not defended territories, so no `TerritorySize_ha` row
  stands.
- **Orycteropus — pooled maturity.** "Sexual maturity is attained
  at about 2 years" pools the sexes and no sex-specific figure is
  printed anywhere in the account, so the row stands on the pooled
  year form. The same sentence's "adult size is reached at about
  12 months" is age at adult size, not a target variable (the
  Kerodon precedent), and carries no row.
- **Orycteropus — citation discipline.** Sentence-level: three
  rows are cited, each to its own sentence's citation (home range
  to Skinner and Smithers 1990; gestation to Hayssen, Van
  Tienhoven, and Van Tienhoven 1993; maturity to Shoshani,
  Goldman, and Thewissen 1988); eight are uncited. Dorst and
  Dandelot (1969) opens the reproduction paragraph as a
  place-attachment statement, not a figure source; the stricter
  paragraph-level alternative (crediting every figure in the
  paragraph to it) is **not** taken and is flagged in the build
  README for merge. Meester 1977, Kingdon 1971, Smithers 1971,
  Smithers 1983 and Rahm (in Grzimek 1990) stand on no row.
- **Orycteropus — deliberate absences (check-enforced in the
  build).** No longevity row (no maximum longevity is stated; the
  male that "sired 18 offspring by age 24" is an individual
  anecdote, not a lifespan); no LittersPerYear row (the captive
  female's 11 young in 16 years is one individual's output; no
  rate is derived); no weaning row (no weaning statement exists);
  no independence row (the 2-week burrow departure and the
  6-month self-digging are milestones, not printed independence
  ages); no density row (the "60 entrances in 300 by 100 meters"
  record counts burrow entrances, not animals); no
  SocialGroupSize row ("generally solitary" prints no count); no
  activity row ("mainly nocturnal" stands as snapshot prose per
  programme practice); and the ear length, nostril hairs, tongue
  extension, dental formula, burrow lengths and nightly movements
  are not target variables. No NA bounds and no misprint handling
  arose.

## Judgement calls carried from the per-genus build (not re-litigated)

The genus's own README (in its build folder, the audit layer)
records its judgement calls, merge alternatives and human-check
lists in full; assembly carries them into this item unchanged.
The headline calls: species scope throughout under the monotypic
handling (above); the thousands separator preserved in
`value_as_printed` with plain bounds; the two mass rows with no
sexed row; the teats normalised from pairs to 4; the home-range
average as a point; pooled maturity; and sentence-level citation
discipline — three rows cited, each to its own sentence's
citation, and eight uncited, the neonate-mass row in particular
not given the preceding sentence's Skinner and Smithers (1990)
citation (which governs the southern-African birth-season
records, not the weight). The only order-level decision is the
§6.3 standardisation check (no remap arose); no same-page
sequence call arises in this order.

Checklist annotations owed at filing (from the build README, for
the §4 annotation pass): filling the checklist's blank
account-pages field with pp. 1048–1049. No family discrepancy
arises, and no other annotation is owed.

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Orycteropus | orycteropus | p. 1048 | 11 |
| **Total** | **1 genus** |  | **11** |

## Files

- `Nowak_1999_Tubulidentata.csv` — the item table (11 rows).
- `Nowak_1999_Tubulidentata_snapshot.csv` — the merged snapshot
  (12 sections).
- `Nowak_1999_Tubulidentata.R` — the order reader (regenerates the
  item table from the per-genus build; in-memory checks 1–3).
- `Nowak_1999_Tubulidentata_snapshot.R` — the order snapshot script.
- `reference_tables/Nowak_1999_Tubulidentata_definitions.csv` — the
  merged definitions (11 rows; the build's exemplar-format file,
  with four rows rejoined by the recovery parse — see Assembly
  findings, item 4).
- `reference_tables/Nowak_1999_Tubulidentata_species_key_proposed.csv`
  — the merged species key (1 row).
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Tubulidentata.tsv`
  — a tab-delimited rendering of the identical table (parsed
  tables verified identical).
