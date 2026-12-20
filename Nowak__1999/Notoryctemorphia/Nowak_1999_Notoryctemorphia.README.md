# Nowak_1999_Notoryctemorphia — order item

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — NOTORYCTEMORPHIA, vol. 1 (the order's
single genus account stands on printed pp. 82–83). DOI
10.56021/9780801857898. All rows data_role = secondary.

**Status: assembled for filing on Dec 14, 2026 under FILING_PLAN.md §2
(per-order filing grain, decided Dec 12, 2026), as amended Dec 14, 2026:
filing is AddON-only, so this item is registered by a new row in
`__ReadMeAddON.xlsx` (row 112). All order PRs are held until step 49
(the verbatim-text move) is done; this item is staged locally only.
Human visual check: Pending human RA.**

**No live item is superseded by this filing.** The order has no live
per-genus registry items: the verified live census of Dec 12, 2026
(FILING_PLAN.md §0/§1) records none for Notoryctemorphia, and a column-J
census of the AddON base on Dec 14, 2026 confirms that no
`Nowak__1999_Notoryctes` item and no `Nowak__1999_Notoryctemorphia`
row stands in the item registry (AddON table). This item is a pure first
registration of the current build; no SUPERSEDED entry is recorded
for this order.

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was applied during concatenation: **no row
needed remapping in this order.** The build carries no `GroupSize`
or `GroupSize_max` row — its one social statement, "apparently
solitary" (Collins 1973), already stands on `SocialGroupSize` as
built, so exactly one `SocialGroupSize` row stands in the assembled
item. No build qualifier argues for a remap the assembly declined,
so no Sirenia-class tension arises at assembly level. The remap
machinery ran and logged zero remaps; the per-genus audit build is
untouched either way.

## Assembly

Scripted concatenation of the order's single genus build (the genus
is not versioned) in the book's printed order — by first printed
page from the snapshot heading locator:

- Notoryctes, pp. 82–83 — 6 rows.

The assembler and checks live in `Nowak_1999_Notoryctemorphia_snapshot.R`
and `Nowak_1999_Notoryctemorphia.R` beside this README (re-runnable); the
per-genus build remains the audit layer.

## Verification (all run Dec 14, 2026, and passing)

- **Row total:** 6 built rows = the single genus's verified count
  (reader check 1). The total reconciles **exactly** with the
  Dec 12, 2026 tally (1 genus, 6 rows), and FILING_PLAN.md §1
  agrees; no tally adjustment arises in this order.
- **Population-form check:** every one of the 6 rows' qualifiers
  begins with the `population form:` segment — **0 failures**, so
  no §5.2 retrofit is needed. Population form: wild 6 (the genus
  has no domestic or feral form in this account; Rule W(ii)
  throughout); captivity: free-ranging 1 (the solitary statement,
  a report of the animal's behaviour in the wild, Rule W(iii)),
  unspecified 5 (the compiled figures state no observation
  conditions, and the two weighed specimens state no collecting
  provenance).
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader
  check 3), and none repeats within the genus either.
- **Snapshot:** 9 sections; the merged snapshot's section texts are
  token-identical to the build's frozen snapshot (1,264 tokens —
  1,237 account tokens plus the 27 caption tokens —
  sequence-identical). The snapshot script re-run reports
  "unchanged", and the reader regenerates the item CSV
  byte-identically (md5 a7ba02e849d4c151b0e8db949755289c across the
  assembler's output and the reader run).
- **Scope:** all 6 rows at genus scope and none at species scope,
  as built — the account's statements are phrased for the genus
  and the account itself keeps the one-species/two-species
  question open (see the headline call below). All 6 rows
  data_role = secondary.

## Assembly findings

1. **No projection fired.** The build's item CSV carries the
   standard 11 columns in the standard order-item order
   (source_page ahead of nowak_source), so the assembler's by-name
   projection had nothing to align. Nothing was dropped or renamed
   and no value, qualifier or citation was altered.
2. **No snapshot-column variant fired.** The build carries the
   standard (section, locator, section_text) snapshot layout.
3. **Species key:** the merged key holds the build's 7 rows, all
   in the standard four-column format (species_as_printed,
   species_harmonised, match_level, note); no variant format and
   no recovery parse arose.
4. **Definitions: the build's file is excluded under the merge
   rule.** The build's definitions file uses the per-column
   10-column schema (column / description / unit_or_type /
   source_in_item / extraction_rule / population_form_note /
   cross_item_comparability / known_issues /
   comparable_dataset_forms / notes), not the exemplar format
   (Code / Definition / Structure / Measure / Stat / role / taxon /
   Reference / Note / Source Note), so — as in Didelphimorphia,
   Dasyuromorphia and Microbiotheria, where non-exemplar genera
   were likewise excluded — it does not enter the merged
   definitions, which therefore carry the exemplar header and no
   data rows. The build's own definitions (11 rows, one per item
   column) remain in the audit layer and document this item's
   columns in full.
5. **BOM:** the build's snapshot CSV carries a UTF-8 BOM; its
   item CSV, species key and definitions do not. Reads normalised
   on the BOM; outputs follow the repo convention (BOM on the
   item CSV, snapshot and public TSV; none on the key and
   definitions).

## Open flags carried from the build (not resolved by this assembly)

- **Notoryctes — the scope call (the build's headline call).**
  The account's opening sentence calls the genus "the single
  known genus and species *Notoryctes typhlops*", which in a
  cleanly monotypic account would put every row at species scope
  (the sibling handling: Sarcophilus, Myrmecobius, Dasykaluta).
  This account is not cleanly monotypic: the same paragraph
  reports *N. caurinus* as accepted by Walton (in Bannister et
  al. 1988) and Groves (in Wilson and Reeder 1993), Johnson and
  Walton (1989) found "no substantive basis for synonymy", and
  the status paragraph records that the IUCN recognises both
  species. Every extracted statement is moreover phrased for the
  genus, so all six rows stand at **genus scope** under
  *Notoryctes* (no genus figure is fanned out to a species — the
  Vulpes scope rule). **Named alternative for merge:** treat the
  account as monotypic and move all six rows to *N. typhlops*;
  nothing else in the rows changes. Confirming the call heads the
  build's human-RA list.
- **Notoryctes — no LitterSize row (deliberate absence,
  check-enforced).** The account's only reproduction statement
  reports two individual observations ("the pouch of one
  contained a single young"; "a museum specimen with two
  sucklings", Collins 1973; Johnson and Walton 1989; Ride 1970),
  which are audit-only under the Vulpes individual-observed-litter
  discipline. **Recoverable reading named for merge:** the two
  observations bound litter size at 1–2 under the sentence's
  joint citation; adopting it adds exactly one row. The "give
  birth about November" clause is breeding-season prose.
- **Notoryctes — the two text-layer paragraphs (check-enforced
  exclusion).** Two paragraphs of the viewer's text layer
  (beginning "The fur is short, soft, and pale yellowish white"
  and "The marsupial 'mole' may be distinguished from all other
  marsupials") are **not in the printed book**, were excluded at
  capture, and stand nowhere in the snapshot; a table check
  enforces their absence, and no extracted figure comes from
  either passage. Confirming the exclusion against the page
  images is first on the build's human-RA list.
- **Notoryctes — Tier 3 (AnAge) checklist provenance.** The item
  is Tier 3 (AnAge) on the master checklist: the checklist's
  order/family (Notoryctemorphia / Notoryctidae, taken from AnAge
  and not verified against the book when the checklist was made)
  **agree** with the printed heading, so no family discrepancy
  arises; but the checklist note records that AnAge entries for
  this genus cite Nowak 1999 (BIBLIOID 434), so **an AnAge
  cross-check for double-counting is owed at filing**, as for
  every Tier 3 item. The checklist gives the account page as
  p. 82; the verified span is **pp. 82–83** (heading p. 82, the
  account closing on p. 83) — a pages annotation is owed at
  filing. The genus is not on the 527-genus worklist and not in
  the capture inventory.
- **Notoryctes — the masses and the specimen length.** The two
  masses stand in grams as printed, sexed as printed: the
  female's "approximately 66 grams" on `AdultBodyMass_female_g`
  and the unsexed specimen's "40.5 grams" (Howe 1975) on
  `AdultBodyMass_g`, both points, no kilogram conversion (the
  unit follows the printed value). The female's parenthetical
  head-and-body length (114 mm) identifies the specimen and
  stands on no row (check-enforced); it is one animal's length,
  inside the printed 90–180 mm range.
- **Notoryctes — "apparently solitary".** The hedged report
  (Collins 1973) stands on `SocialGroupSize` at 1 (the Georychus /
  Thylacinus solitary handling), the hedge and the report wording
  kept in the qualifier. **Named alternative for merge:** treat
  the hedged report as no group-size statement at all; adopting
  it removes exactly this one row.
- **Notoryctes — deliberate absences (check-enforced).** The
  burrowing depths (about 8 cm; exceeding 2.5 m), the eye
  diameter (1 mm), the dental formula (40–44), the diet sample
  (10 specimens), the status/trade/collection figures (the 50
  percent decline, the pelt prices, about 5–15 specimens every
  10 years) and the activity category ("both diurnal and
  nocturnal" — account text only, the Myrmecobius handling) stand
  on no row; no gestation, weaning, maturity, longevity,
  home-range or density figure is stated in the account.

## Judgement calls carried from the per-genus build (not re-litigated)

The genus's own README (in its build folder, the audit layer)
records its judgement calls, merge alternatives and human-check
lists in full; assembly carries them into this item unchanged.
The headline calls: genus scope throughout (above); the masses in
grams as printed on their sexed/unsexed forms; the mammae at 2 as
an individual count as printed, with no pairs-to-teats conversion;
"apparently solitary" on `SocialGroupSize` at 1; and sentence-level
citation discipline — two rows cited, each to its own sentence's
citation (the unsexed specimen's weight to Howe 1975; the solitary
statement to Collins 1973), and four uncited (the two lengths, the
female's weight, the mammae), the female-weight row in particular
not given the following sentence's Howe 1975 citation (the Kerodon
handling). The only order-level decision is the §6.3
standardisation check (no remap arose); no same-page sequence call
arises in this order.

Checklist annotations owed at filing (from the build README, for
the §4 annotation pass): the pages annotation (the checklist's
p. 82 against the verified span pp. 82–83) and the Tier 3 AnAge
cross-check for double-counting. No family discrepancy arises,
and no other annotation is owed.

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Notoryctes | notoryctes | p. 82 | 6 |
| **Total** | **1 genus** |  | **6** |

## Files

- `Nowak_1999_Notoryctemorphia.csv` — the item table (6 rows).
- `Nowak_1999_Notoryctemorphia_snapshot.csv` — the merged snapshot
  (9 sections).
- `Nowak_1999_Notoryctemorphia.R` — the order reader (regenerates the
  item table from the per-genus build; in-memory checks 1–3).
- `Nowak_1999_Notoryctemorphia_snapshot.R` — the order snapshot script.
- `reference_tables/Nowak_1999_Notoryctemorphia_definitions.csv` — the
  exemplar header only (0 merged rows; the build's definitions use
  the per-column schema and remain in the audit layer — see
  Assembly findings, item 4).
- `reference_tables/Nowak_1999_Notoryctemorphia_species_key_proposed.csv`
  — the merged species key (7 rows).
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Notoryctemorphia.tsv`
  — a tab-delimited rendering of the identical table (parsed
  tables verified identical).
