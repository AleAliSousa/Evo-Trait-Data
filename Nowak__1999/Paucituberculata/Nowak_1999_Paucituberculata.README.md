# Nowak_1999_Paucituberculata — order item

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — PAUCITUBERCULATA, vol. 1 (the order's
genus accounts stand on printed pp. 36–38). DOI
10.56021/9780801857898. All rows data_role = secondary.

**Status: assembled for filing on Dec 14, 2026 under FILING_PLAN.md §2
(per-order filing grain, decided Dec 12, 2026), as amended Dec 14, 2026:
filing is AddON-only, so this item is registered by a new row in
`__ReadMeAddON.xlsx` (row 110). All order PRs are held until step 49
(the verbatim-text move) is done; this item is staged locally only.
Human visual check: Pending human RA.**

**No live item is superseded by this filing.** The order has no live
per-genus registry items: the verified live census of Dec 12, 2026
(FILING_PLAN.md §0/§1) records none for Paucituberculata, and a column-J
census of the AddON base on Dec 14, 2026 confirms that no
`Nowak__1999_Caenolestes` or `Nowak__1999_Rhyncholestes` item (both
candidate genus names checked) and no `Nowak__1999_Paucituberculata`
row stands in the item registry (AddON table). This item is a pure first
registration of the current builds; no SUPERSEDED entry is recorded
for this order.

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was applied during concatenation: **no row
needed remapping in this order.** No build carries a `GroupSize` or
`GroupSize_max` row — neither account prints a group-size figure of
any form, and no `SocialGroupSize` row stands in the assembled item.
No build qualifier argues for a remap the assembly declined, so no
Sirenia-class tension arises at assembly level. The remap machinery
ran and logged zero remaps; the per-genus audit builds are untouched
either way.

## Assembly

Scripted concatenation of the 2 genera's current builds (no genus
in this order is versioned) in the book's printed order — by first
printed page from the snapshot heading locators, no tie arising:

- Caenolestes, pp. 36–37 — 5 rows.
- Rhyncholestes, pp. 37–38 — 4 rows.

The assembler and checks live in `Nowak_1999_Paucituberculata_snapshot.R`
and `Nowak_1999_Paucituberculata.R` beside this README (re-runnable); the
per-genus builds remain the audit layer.

## Verification (all run Dec 14, 2026, and passing)

- **Row total:** 9 built rows = the sum of the 2 genera's verified
  counts, matched genus by genus, not just in aggregate (reader
  check 1). The total reconciles **exactly** with the Dec 12, 2026
  tally (2 genera, 9 rows), and FILING_PLAN.md §1 agrees; no tally
  adjustment arises in this order.
- **Population-form check:** every one of the 9 rows' qualifiers
  begins with the `population form:` segment — **0 failures in both
  genera**, so no genus in this order needs the §5.2 retrofit.
  Population form: wild 9 (no species in either account has a
  domestic or feral form; Rule W(ii) throughout); captivity:
  free-ranging 3 (the two Caenolestes sexed-weight rows, Rule R5;
  the Rhyncholestes specimen-weight row, a specimen "taken" i.e.
  collected in the wild), unspecified 6.
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader
  check 3), and none repeats within a genus either.
- **Snapshot:** 14 sections (Caenolestes 9, Rhyncholestes 5); the
  merged snapshot's section texts are token-identical to the
  concatenation of the 2 frozen per-genus snapshots (1,080 tokens,
  sequence-identical). The snapshot script re-run reports
  "unchanged", and the reader regenerates the item CSV
  byte-identically (md5 8650a3448968bc879883cc1388bb1066 across the
  assembler's output and the reader run).
- **Scope:** all 9 rows at genus scope and none at species scope,
  as built — every figured statement in both accounts is
  genus-phrased. All 9 rows data_role = secondary.

## Assembly findings

1. **No item-column projection fired.** Both builds stand in the
   standard 11-column item layout (one header variant across the
   order); the by-name projection had nothing to drop or rename.
2. **No snapshot-column variant fired.** Both builds carry the
   standard (section, locator, section_text) snapshot layout.
3. **Species keys:** the merged key holds 14 rows (Caenolestes 10,
   Rhyncholestes 4), all in the standard four-column format
   (species_as_printed, species_harmonised, match_level, note);
   no variant-format mapping fired.
4. **Definitions:** both genera carry definitions in the exemplar
   10-column format; the merged definitions file holds 22 rows
   (11 per genus; the rows are genus-specific in their Source
   Notes, so no de-duplication overlap arose). No genus is
   excluded, and no unquoted-comma recovery fired in this order.
5. **BOM:** both snapshot CSVs carry a UTF-8 BOM; neither item CSV
   and no key or definitions file carries one. Reads normalised
   on the BOM; outputs follow the repo convention (BOM on the
   item CSV, snapshot and public TSV; none on the key and
   definitions).

## Open flags carried from the builds (not resolved by this assembly)

- **Rhyncholestes — the compressed head-body range (the build's
  headline call).** The account prints "Head and body length is
  110–28 mm", checked at maximum zoom in the transcription and
  printed exactly that way. Read literally, the range closes no
  bound (28 < 110), so both bounds stand NA, `value_as_printed`
  keeps "110–28 mm" exactly, and the obvious expansion
  (110–128 mm) is named in the qualifier for the merge step but
  NOT carried — the Cerdocyon precedent for a printed range that
  closes no bound. This deliberately diverges from the Vulpes
  *pallida* / Macropus handling, where compressed ranges were
  carried with expanded bounds; the divergence is recorded in
  the build README so the merge step can align the two
  handlings. Striking the call changes exactly this one row's
  bounds. Confirming the printed form on p. 37 heads the build's
  human-RA list.
- **Rhyncholestes — the specimen weight's captivity token.** The
  21 g specimen was "taken" (collected in the wild) by Pine,
  Miller, and Schamberger 1979, so the row stands free-ranging
  on the captivity axis (POPULATION_FORM_SPEC.md §3); the
  stricter reading (captivity unspecified, on the ground that
  the weighing's own conditions are not stated) is recorded in
  the build README for merge alignment — adopting it changes
  only that row's captivity token.
- **Both genera — Tier 4 screening-only provenance.** Caenolestes
  and Rhyncholestes stand on the master checklist only as Tier 4
  screening-only scaffold rows (PanTHERIA / MSW3 provenance,
  "NOT verified against Nowak 1999"), absent from the 527-genus
  worklist and the capture inventory; the book prints full
  separate accounts for both, so the items are built as printed
  (the Dusicyon precedent) against those rows. The checklist
  family (Caenolestidae) agrees with both printed headings, so
  no family discrepancy arises in either account.
- **Caenolestes — Lestoros is treated inside this account.** The
  account states that its last two species "are sometimes put in
  the genus Lestoros Oehser, 1934", records that Bublitz (1987)
  placed *Lestoros* in the synonymy of *Caenolestes*, and that
  Gardner (in Wilson and Reeder 1993) retained *Lestoros* as a
  full genus but treated *gracilis* as a synonym of *C. inca*.
  No separate Lestoros account is printed and no separate
  Lestoros item is built: the master checklist's Tier 4
  screening-only Lestoros row (account p. 37) is answered by the
  Caenolestes item, and **the annotation is owed at filing**.
  Since every row stands at genus scope under Caenolestes and
  no figure attaches to *C. inca* or *C. gracilis* individually,
  no row moves under either treatment.
- **Caenolestes — deliberate absences (check-enforced).** No
  `LitterSize` row is derived from the reproduction paragraph's
  inference that enlarged mammae suggest "a litter size as great
  or greater than the mother's capacity to suckle" — an
  inference from mammae, not a stated litter size. The Barnett
  (1991) record of a pregnant *C. caniventer* with two fetuses
  stands on no row: a fetus count is an embryo count, and
  embryo counts are not among the target variables and are not
  litter size (the open EmbryoCount position). The altitudinal
  range "about 1,500–4,000 meters" is an elevation, not a target
  variable. The account prints no gestation, litters-per-year,
  neonate, weaning, maturity, longevity, density, home-range or
  group-size figure; the absences are the account's.

## Judgement calls carried from the per-genus builds (not re-litigated)

Each genus's own README (in its build folder, the audit layer)
records its judgement calls, merge-alignment divergences and
human-check lists in full; assembly carries them into this item
unchanged. The headline calls: Caenolestes — all five rows at
genus scope, no figure fanned out to the account's five species;
the sexed weights on the sexed gram forms (`AdultBodyMass_male_g`
25.0–40.8, `AdultBodyMass_female_g` 16.5–25.4, Kirsch and Waller
1979), not carried down to any species and not pooled into a
single `AdultBodyMass_g` row; the mammae at 4 with NO pairs
conversion (the account prints the count of individual mammae,
the Vulpes genus handling); sentence-level citation discipline
(only the sexed-weight sentence is cited). Rhyncholestes — genus
scope throughout over the account's two species (Gardner's
*continentalis* synonymy moves no data, no row standing under
either species name); the mammae at 7 with NO pairs conversion
("seven mammae, the seventh being in a medial position"); the
specimen weight on `AdultBodyMass_g` at 21–21 with no
gram-to-kilogram conversion; sentence-level citation discipline.
The only order-level decision is the §6.3 standardisation check
(no remap arose); no same-page sequence call arises in this
order.

Checklist annotations owed at filing (from the build READMEs, for
the §4 annotation pass): Caenolestes — the Lestoros annotation
(the Tier 4 Lestoros row is answered by the Caenolestes item).
Rhyncholestes stands with no annotation owed beyond its Tier 4
provenance, which its build README records. No family
discrepancy arises in either account.

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Caenolestes | caenolestes | p. 36 | 5 |
| Rhyncholestes | rhyncholestes | p. 37 | 4 |
| **Total** | **2 genera** |  | **9** |

## Files

- `Nowak_1999_Paucituberculata.csv` — the item table (9 rows).
- `Nowak_1999_Paucituberculata_snapshot.csv` — the merged snapshot
  (14 sections).
- `Nowak_1999_Paucituberculata.R` — the order reader (regenerates the
  item table from the per-genus builds; in-memory checks 1–3).
- `Nowak_1999_Paucituberculata_snapshot.R` — the order snapshot script.
- `reference_tables/Nowak_1999_Paucituberculata_definitions.csv` — 22
  merged definitions rows (both genera, exemplar format).
- `reference_tables/Nowak_1999_Paucituberculata_species_key_proposed.csv`
  — the merged species key (14 rows).
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Paucituberculata.tsv`
  — a tab-delimited rendering of the identical table (parsed
  tables verified identical).
