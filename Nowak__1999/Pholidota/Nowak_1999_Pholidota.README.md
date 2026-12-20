# Nowak_1999_Pholidota — order item

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — PHOLIDOTA, vol. 2, printed
pp. 1239–1242. DOI 10.56021/9780801857898. All rows data_role = secondary.

**Status: assembled for filing on Dec 14, 2026 under FILING_PLAN.md §2
(per-order filing grain, decided Dec 12, 2026), as amended Dec 14, 2026:
filing is AddON-only, so this item is registered by a new row in
`__ReadMeAddON.xlsx` (row 96). Human visual check: Pending human RA.**

**No live item is superseded by this filing.** The order has no live
per-genus registry items: the verified live census of Dec 12, 2026
(FILING_PLAN.md §0/§1) records none, and a column-J census of the
AddON base on Dec 14, 2026 confirms that no `Nowak__1999_Manis` row
stands in the item registry (AddON table). This item is a pure first registration
of the current build; no SUPERSEDED entry is recorded for this order.
(The Manis build README describes that build as a replacement for a
"live PR #175 item"; worklist PR attributions are unreliable —
FILING_PLAN.md §6.4 — and the verified census governs, exactly as the
Perissodactyla filing treated the Dicerorhinus "live PR #164"
attribution and the Scandentia filing treated the Ptilocercus and
Urogale attributions.)

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was applied during concatenation: **no row in
this order carries either `GroupSize` form**, so zero rows were
remapped. (The account's "solitary or sometimes associate in pairs"
statement stands on no row in the build; a single 1–2
`SocialGroupSize` row is named recoverable in the build README in
case merge wants the association statement carried.)

## Assembly

The order's single genus: the Manis account (p. 1239, account
pp. 1239–1242) is the whole of Order PHOLIDOTA in the book — the
single family Manidae with the single Recent genus *Manis* (seven
species in five subgenera). The assembler and checks live in
`Nowak_1999_Pholidota_snapshot.R` and `Nowak_1999_Pholidota.R` beside
this README (re-runnable); the per-genus build remains the audit
layer.

## Verification (all run Dec 14, 2026, and passing)

- **Row total:** 11 built rows = the Manis build's verified count in
  `tally-reconciliation-2026-12-12.csv` (reader check 1).
  FILING_PLAN.md §1 agrees (1 genus, 11 rows).
- **Population-form check:** every one of the 11 rows' qualifiers
  begins with the `population form:` segment — **0 failures**, so no
  §5.2 retrofit was needed. Population form is **wild on all 11 rows**
  under Rule W(ii); captivity unspecified on 10 rows and captive on
  1 (the *M. crassicaudata* longevity, expressly "lived in captivity",
  Rule R8).
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across or within genera
  (reader check 3; analyse.py).
- **Snapshot:** 12 sections; the merged snapshot's section texts are
  token-identical to the per-genus frozen snapshot (2,052 tokens,
  sequence-identical). The snapshot script re-run reports
  "unchanged", and the reader regenerates the item CSV
  byte-identically (md5 across the assembler's output and the reader
  run, recorded in the staging notes).

## Assembly findings

1. **One format variant fired — the item layout.** The Manis build
   stands in a 14-column item layout (`item`, `verbatim_citation`,
   `doi`, `scope`, `species_as_printed`, `variable`,
   `value_as_printed`, `value_low`, `value_high`, `unit_as_printed`,
   `source_page`, `nowak_source`, `qualifier`, `data_role`) — the
   only build in the tree with that header (1 of 861 sampled in
   analyse.py's tree-wide comparison; every other build, and every
   previously filed order item, stands in the standard 11-column
   layout). Assembly projected the build onto the standard 11-column
   order-item layout **by name**: `unit` ← `unit_as_printed`, and the
   three leading provenance columns were dropped — they are per-item
   constants, asserted identical on all 11 rows (`item` =
   Nowak_1999_Manis; `verbatim_citation` = "Nowak (1999)"; `doi` =
   10.56021/9780801857898), i.e. item-level metadata, not row data.
   The build's own definitions file documents exactly the 11 standard
   columns, so the projection also aligns the item CSV with its
   definitions. No row value, qualifier or citation was altered. The
   snapshot (standard section/locator/section_text), species key
   (standard four-column format, 8 rows) and definitions (exemplar
   10-column format, 11 rows, no unquoted-comma repairs needed)
   required no variant handling.
2. **BOM:** the build's item CSV and snapshot CSV carry a UTF-8 BOM;
   the species key and definitions do not. Reads were normalised on
   the BOM; outputs follow the repo convention (BOM on the item CSV,
   snapshot and public TSV; none on the key and definitions).

## Judgement calls carried from the per-genus build (not re-litigated)

- **Scope.** Six rows stand at GENUS scope (the p. 1239 measurement
  sentences — weight, head-body length, tail length, mammae count —
  print genus-wide figures for all seven species; and the two
  genus-phrased p. 1241 reproduction figures, newborn weight and
  litter size, name no species). Five rows stand at SPECIES scope,
  all in the p. 1241 reproduction paragraph. No subgenus-scope row
  stands: every subgenus-level statement is qualitative or
  distributional.
- **Weight as printed.** "weight is 2.5–33.0 kg" is printed in
  kilograms and is carried in kilograms on `AdultBodyMass_kg`, not
  converted; the same sentence's "Males are usually larger than
  females" prints no sex-specific figure, so the row stands pooled.
- **Teat number, no pairs doubling.** "Females have two mammae in
  the chest region" is an individual count as printed (two mammae),
  NOT a pairs statement, so `TeatNumber` stands at 2.
- **Two NA-bounds rows stand as printed.** The *M. pentadactyla*
  maturity statement ("reach sexual maturity in their first year",
  Heath 1992) prints no numeric age and is NOT converted to 1 year
  (the Petaurus precedent); the *M. tricuspis* gestation ("about the
  same") is a relative statement printing no figure of its own, and
  the *M. temmincki* 139-day figure it refers to is NOT copied onto
  it. Both stand NA/NA on their established forms
  (`SexualMaturityAge_female_yr`, `GestationLen_d`).
- **Longevity on the plain year form.** "A specimen of
  *M. crassicaudata* lived in captivity for nearly 20 years" stands
  on `MaxLongevity_yr` at 20–20 with the hedge "nearly" in
  `value_as_printed` (the Cebus precedent for plain-year
  longevities; no months printed, so `MaxLongevity_yr_mo` is not
  used) and the captive captivity token under Rule R8. MERGE
  ALIGNMENT recorded in the build: whether merge prefers the
  `MaxLongevityCaptive_yr` form for this row (the Okapia handling)
  is open; aligning it changes only this row's variable name. The
  source, printed in full as "Marvin Jones, Zoological Society of
  San Diego, pers. comm., 1995", is carried in the Cebus /
  Dactylopsila short form "Jones, pers. comm. 1995".
- **Two variable renames inside the build** (against its own
  superseded Dec 2026 build, not at assembly): the newborn weight
  stands on `NeonateBodyMass_g`, not `BirthMass_g`, and the maturity
  statement on `SexualMaturityAge_female_yr`, not
  `FemaleSexualMaturity` — neither superseded form is an established
  form in the guide's variable_map. Both renames are recorded in the
  rows' qualifiers.
- **Citation discipline.** Sentence-level: six rows are cited, five
  uncited. The litter-size row carries its sentence's closing
  citation (Asdell 1964; Kingdon 1971); the Hayssen, Van Tienhoven,
  and Van Tienhoven 1993 citation closes the combined gestation
  sentence and stands on both the tricuspis and crassicaudata
  gestation rows. Kingdon 1971 also governs the burrow-dimensions
  sentence (p. 1240) and the status paragraph, which stand on no
  row, so it appears only on the litter-size row — check-enforced
  in the build.
- **Heading and printed oddities follow the filed transcription.**
  The heading stands as "PHOLIDOTA; Family MANIDAE; Genus MANIS"
  with an "Order Pholidota" line above it and the authority
  "Linnaeus, 1758" on its own line (the superseded snapshot had
  normalised the heading, dropping "Family"); the doubled tongue
  sentence, "behaviorism", the single-final-i epithet *temmincki*
  and the status paragraph's page-break hyphenation are kept
  verbatim. The heading form heads the build's human-RA check list.
- **Figures in print but not extracted** stand in the snapshot only:
  the tongue and burrow dimensions; the *M. pentadactyla* forage
  circumference (not an area — no HomeRange row); the *M. temmincki*
  daily movements (travel distances, not home ranges); the mating
  period and scale-hardening timings; and the status paragraph's
  trade and conservation statistics.

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Manis | manis | p. 1239 | 11 |
| **Total** | **1 genus** |  | **11** |
