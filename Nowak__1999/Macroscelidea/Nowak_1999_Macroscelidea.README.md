# Nowak_1999_Macroscelidea — order item

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — MACROSCELIDEA, vol. 2 (the order's
genus accounts stand on printed pp. 1741–1745, at the end of the
book's systematic text; the Elephantulus account is the last genus
account of the book). DOI 10.56021/9780801857898. All rows
data_role = secondary.

**Status: assembled for filing on Dec 14, 2026 under FILING_PLAN.md §2
(per-order filing grain, decided Dec 12, 2026), as amended Dec 14, 2026:
filing is AddON-only, so this item is registered by a new row in
`__ReadMeAddON.xlsx` (row 109). All order PRs are held until step 49
(the verbatim-text move) is done; this item is staged locally only.
Human visual check: Pending human RA.**

**No live item is superseded by this filing.** The order has no live
per-genus registry items: the verified live census of Dec 12, 2026
(FILING_PLAN.md §0/§1) records none for Macroscelidea, and a column-J
census of the AddON base on Dec 14, 2026 confirms that no
`Nowak__1999_Rhynchocyon`, `Nowak__1999_Petrodromus`,
`Nowak__1999_Macroscelides` or `Nowak__1999_Elephantulus` item (all
four candidate genus names checked) and no
`Nowak__1999_Macroscelidea` row stands in the item registry (AddON table). This
item is a pure first registration of the current builds; no
SUPERSEDED entry is recorded for this order.

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was applied during concatenation: **no row
needed remapping in this order.** No build carries a `GroupSize` or
`GroupSize_max` row — no genus in this order carries a group-size row
of any form, and no `SocialGroupSize` row stands in the assembled
item. Two builds record pairs/composition statements deliberately
NOT carried as group sizes (Rhynchocyon's "distributed in pairs on
contiguous territories"; Elephantulus's "solitary or occur in pairs"
and the territory pair's "mated pair"): those are build-level
judgement calls, carried unchanged, each with a recoverable
`SocialGroupSize` row named in the build README for merge (see Open
flags). The remap machinery ran and logged zero remaps; the
per-genus audit builds are untouched either way.

## Assembly

Scripted concatenation of the 4 genera's current builds (no genus
in this order is versioned) in the book's printed order — by first
printed page from the snapshot heading locators, no tie arising:

- Rhynchocyon, pp. 1741–1742 — 10 rows.
- Petrodromus, p. 1742 — 4 rows.
- Macroscelides, pp. 1743–1744 — 7 rows.
- Elephantulus, pp. 1744–1745 — 23 rows.

The assembler and checks live in `Nowak_1999_Macroscelidea_snapshot.R`
and `Nowak_1999_Macroscelidea.R` beside this README (re-runnable); the
per-genus builds remain the audit layer.

## Verification (all run Dec 14, 2026, and passing)

- **Row total:** 44 built rows = the sum of the 4 genera's verified
  counts, matched genus by genus, not just in aggregate (reader
  check 1). The total reconciles **exactly** with the Dec 12, 2026
  tally (4 genera, 44 rows), and FILING_PLAN.md §1 agrees; no tally
  adjustment arises in this order.
- **Population-form check:** every one of the 44 rows' qualifiers
  begins with the `population form:` segment — **0 failures in all
  four genera**, so no genus in this order needs the §5.2
  retrofit. Population form: wild 44 (no species in any account has
  a domestic or feral form; Rule W(ii) throughout); captivity:
  unspecified 37, free-ranging 6, captive 1 (the Elephantulus
  *intufi* longevity record, Rule R8).
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader
  check 3), and none repeats within a genus either.
- **Snapshot:** 25 sections (Rhynchocyon 5, Petrodromus 7,
  Macroscelides 5, Elephantulus 8); the merged snapshot's section
  texts are token-identical to the concatenation of the 4 frozen
  per-genus snapshots (2,968 tokens, sequence-identical). The
  snapshot script re-run reports "unchanged", and the reader
  regenerates the item CSV byte-identically (md5
  5e41bc7107bf9ac9c632338ee368392c across the assembler's output
  and the reader run).
- **Scope:** 15 rows at genus scope and 29 at species scope, as
  built (Rhynchocyon 2 genus + 8 species; Petrodromus 4 species —
  monotypic account; Macroscelides 7 species — monotypic account;
  Elephantulus 13 genus + 10 species). All 44 rows
  data_role = secondary.

## Assembly findings

1. **No item-column projection fired.** All four builds stand in
   the standard 11-column item layout (one header variant across
   the order); the by-name projection had nothing to drop or
   rename.
2. **No snapshot-column variant fired.** All four builds carry
   the standard (section, locator, section_text) snapshot layout.
3. **Species keys:** the merged key holds 22 rows (Rhynchocyon 5,
   Petrodromus 1, Macroscelides 4, Elephantulus 12), all in the
   standard four-column format (species_as_printed,
   species_harmonised, match_level, note); no variant-format
   mapping fired.
4. **Definitions:** three genera carry definitions in the
   exemplar 10-column format; the merged definitions file holds
   33 rows (11 per genus from Rhynchocyon, Macroscelides and
   Elephantulus; the rows are genus-specific in their Source
   Notes, so no de-duplication overlap arose). **Petrodromus is
   excluded from the merged definitions**: its definitions file
   stands in a variant column-documentation format (column,
   meaning, unit_or_type, source, transformation,
   missing_value_rule, scope_rule, allowed_values, example,
   notes), not the exemplar format, and stays in the audit layer
   only. No unquoted-comma recovery fired in this order.
5. **BOM:** all four snapshot CSVs carry a UTF-8 BOM, as does the
   Macroscelides item CSV; the other three item CSVs and all keys
   and definitions files carry none. Reads normalised on the BOM;
   outputs follow the repo convention (BOM on the item CSV,
   snapshot and public TSV; none on the key and definitions).

## Open flags carried from the builds (not resolved by this assembly)

- **Rhynchocyon — the lifespan on `MaxLongevityWild_yr` (the
  build's most contestable call).** "once it does, it may live
  4–5 years" is not labelled an average in print and stands on
  `MaxLongevityWild_yr` at 4–5 (the Reithrodontomys handling).
  The contrary discipline — an unlabelled life-span statement
  standing on no row, as in the Cratogeomys / Oryzomys cases —
  is recorded in the build README for merge: if merge rules
  otherwise, exactly this row is struck.
- **Rhynchocyon — citation attribution beyond the sentence.**
  Three rows rest on attribution beyond their own sentence, each
  disclosed on its row: the territory size under Rathbun 1973
  (its sentence prints no citation but stands immediately on
  Rathbun's territory finding), and the litter size and lifespan
  under Rathbun 1979 (the passage the reproduction sentence
  opens). The stricter sentence-level alternatives — those
  three rows uncited — are recorded in the build README for
  merge; adopting them changes only those rows' `nowak_source`.
- **Rhynchocyon — the pairs statement yields no group-size row.**
  "Distributed in pairs on contiguous territories" is a statement
  of spacing on territories, and the genus is elsewhere "observed
  both alone and in small groups", so no fixed group size is
  printed. One `SocialGroupSize` row at 2 is named in the build
  README as recoverable if merge reads the pairs statement as a
  group size. (No density is derived from the *R. chrysopygus*
  population estimate either: about 20,000 individuals in
  372 sq km is a regional total, not a study-area count; the raw
  figures stand in the snapshot for merge.)
- **Petrodromus — the reversed tail range.** "about 130–80 mm"
  is a misprint kept exactly as printed; read literally it
  closes no ascending bound, so the tail row stands at NA/NA and
  no reading is conjectured (the Cerdocyon precedent). The
  compressed reading 130–180 is named in the build README for
  merge only; a table check enforces that no 130–180 row stands.
  Confirming the printed form against the page image heads the
  build's human-RA list.
- **Petrodromus — the embryo statements are not extracted.**
  Three embryo/pregnancy statements print in the reproduction
  paragraph; embryo counts are not litter size and EmbryoCount
  is not among the guide's target variables, so no row stands.
  Two embryo-count statements (1; 2) are recoverable if merge
  authorises the form (the open EmbryoCount merge ruling).
- **Petrodromus — monotypic species scope.** The account is
  monotypic ("The single species, P. tetradactylus"), so all
  four rows stand at species scope; if merge prefers the
  genus-scope handling used for some other monotypic genera,
  all four rows move together. The same handling stands in
  Macroscelides (all seven rows at species scope under
  *M. proboscideus*).
- **Macroscelides — gestation cited through its pronoun
  (headline call).** "He estimated the gestation period as
  56–61 days" carries no citation in its own sentence, but its
  pronoun refers to Rosenthal (1975a), named in the immediately
  preceding sentence, so the row is cited to Rosenthal 1975a;
  the placement is recorded in the qualifier and enforced by a
  table check on the joined sentence pair.
- **Macroscelides — the independence age not extracted.** "They
  leave their initial shelter after 18–36 days" is printed in
  days; the variable map carries IndependenceAge in months,
  weeks and years only, no `IndependenceAge_d` form is
  pre-authorised and none was coined (the Conilurus /
  Mastacomys / Pseudomys discipline). One row at 18–36 days is
  recoverable if merge authorises the form (the open
  IndependenceAge_d merge question; the Muscardinus build
  coined the form — the two handlings are on record for merge
  alignment).
- **Macroscelides and Elephantulus — the scans' text layers
  contain matter not in the printed book.** On the Macroscelides
  pages the text layer contains a whole fabricated paragraph
  (beginning "October to January (Rosenthal 1975a; Smithers
  1971)…"); on the Elephantulus pages it contains alternative
  measurement, habitat and foot descriptions and a caption
  ("Elephantulus myurus, photo by Lenny McDonald") that are not
  in the printed book. The filed transcriptions exclude all of
  it — the page image governs — and table checks enforce the
  exclusions.
- **Elephantulus — the rufescens life-history run at GENUS scope
  (the headline call).** The run's eight genus-phrased figures
  (estrous cycle, interbirth intervals, gestation, litter size,
  neonate mass, weaning, maturity) stand inside the Koontz and
  Roeper 1983 *E. rufescens* study passage, but Nowak frames the
  passage as the genus' general pattern ("Generally in
  Elephantulus, breeding appears to be continuous…"), so the
  eight rows stand at genus scope, each carrying Koontz and
  Roeper 1983 as a disclosed paragraph-level attribution. The
  *rufescens*-scope alternative is recorded in the build README
  for merge: it would re-scope exactly these eight rows to
  *Elephantulus rufescens* and change no value. The same
  passage's territory figure (0.34 ha) stands at species scope
  under *E. rufescens*, its sentence naming the study's animals
  directly.
- **Elephantulus — the coined week form.** The *myurus*
  statement "females attain sexual maturity at 5–6 weeks"
  stands on `SexualMaturityAge_female_wk`, a sex-specific week
  form coined following the guide's grammar (no week form
  existed); the coinage is recorded in the build README so
  merge can align it. Exactly one row is affected.
- **Elephantulus — the two longevity statements stand
  unmerged.** The *myurus* "natural longevity is usually about
  13 months" (Smithers 1983) stands on `MaxLongevity_yr` at
  1.0833 — a natural life-span statement on the maximum form
  (the Reithrodontomys handling), named for the open
  average-longevity merge ruling. The *intufi* record (8 years
  9 months, Jones 1982) stands on `MaxLongevity_yr_mo` at 8.75,
  captivity captive under Rule R8.
- **Elephantulus — page stamps (Tamias-class caveat).** The
  filed transcription carries no marker at the internal
  p. 1744/1745 turn inside the natural-history paragraph, so
  all 23 rows are stamped p. 1744 as filed; the status
  paragraph stands on p. 1745 and carries no row. Pinning the
  turn heads the build's human-RA check list.

## Judgement calls carried from the per-genus builds (not re-litigated)

Each genus's own README (in its build folder, the audit layer)
records its judgement calls, merge-alignment divergences and
human-check lists in full; assembly carries them into this item
unchanged. The headline calls: Rhynchocyon — the pooled genus
measurements at genus scope; the territory on `TerritorySize_ha`,
not `HomeRange_ha` (the account's own word, defended); the
territory's average-with-range on the plain form at 1.4–2.0 with
the average named in `value_as_printed`; the printed mean
interbirth interval on the plain form at 81. Petrodromus — the
mammae at 4 with NO pairs conversion (an individual count as
printed); the measurements citation (Smithers 1983) attaching to
the weight row only. Macroscelides — the mammae at 6 as printed,
no conversion; the undefended home range on `HomeRange_km2`
(expressly undefended, so no TerritorySize row); litter size
"usually two, occasionally one" as the range 1–2 on the plain
form, no mean and no derived rate. Elephantulus — the mammae
converted FROM pairs ("three pairs" → TeatNumber 6, the printed
form in `value_as_printed`); the modal estrous cycle on the plain
`EstrousCycle_d`; the estrus duration one-sided (NA–12 h, the
build's only NA bound); the pooled maturity on
`SexualMaturityAge_mo` at 1.6427 (50 days converted, no day form
coined); paired figures in one clause as two rows, never merged
(the *rozeti* and *brachyrhynchus* clauses); the southern-African
litter statement at its full printed span 1–3 on the plain form,
the usual count 2 in the qualifier. The only order-level
decisions are the §6.3 standardisation check (no remap arose) and
the exclusion of Petrodromus's variant-format definitions from
the merged definitions (Assembly findings 4); no same-page
sequence call arises in this order.

Checklist annotations owed at filing (from the build READMEs, for
the §4 annotation pass): Rhynchocyon — fill the checklist's blank
volume and account-pages fields (vol. 2, pp. 1741–1742);
Petrodromus — fill the checklist's blank volume and account-pages
fields (vol. 2, p. 1742). Macroscelides and Elephantulus stand
CLEAN with no annotation owed. No family discrepancy arises in
any of the four accounts.

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Rhynchocyon | rhynchocyon | p. 1741 | 10 |
| Petrodromus | petrodromus | p. 1742 | 4 |
| Macroscelides | macroscelides | p. 1743 | 7 |
| Elephantulus | elephantulus | p. 1744 | 23 |
| **Total** | **4 genera** |  | **44** |

## Files

- `Nowak_1999_Macroscelidea.csv` — the item table (44 rows).
- `Nowak_1999_Macroscelidea_snapshot.csv` — the merged snapshot
  (25 sections).
- `Nowak_1999_Macroscelidea.R` — the order reader (regenerates the
  item table from the per-genus builds; in-memory checks 1–3).
- `Nowak_1999_Macroscelidea_snapshot.R` — the order snapshot script.
- `reference_tables/Nowak_1999_Macroscelidea_definitions.csv` — 33
  merged definitions rows (Rhynchocyon, Macroscelides and
  Elephantulus, exemplar format; Petrodromus's variant-format
  definitions stay in the audit layer).
- `reference_tables/Nowak_1999_Macroscelidea_species_key_proposed.csv`
  — the merged species key (22 rows).
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Macroscelidea.tsv`
  — a tab-delimited rendering of the identical table (parsed
  tables verified identical).
