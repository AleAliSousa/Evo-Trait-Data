# Nowak_1999_Didelphimorphia — order item

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — DIDELPHIMORPHIA, vol. 1, printed
pp. 19–35. DOI 10.56021/9780801857898. All rows data_role = secondary.

**Status: assembled for filing on Dec 14, 2026 under FILING_PLAN.md §2
(per-order filing grain, decided Dec 12, 2026), as amended Dec 14, 2026:
filing is AddON-only, so this item is registered by a new row in
`__ReadMeAddON.xlsx` (row 104). All order PRs are held until step 49
(the verbatim-text move) is done; this item is staged locally only.
Human visual check: Pending human RA.**

**No live item is superseded by this filing.** The order has no live
per-genus registry items: the verified live census of Dec 12, 2026
(FILING_PLAN.md §0/§1) records none for Didelphimorphia, and a column-J
census of the AddON base on Dec 14, 2026 confirms that no
Didelphimorphia-genus row (all fifteen built genus names checked, and
Tlacuatzin besides) and no `Nowak__1999_Didelphimorphia` row stands
in the item registry (AddON table). This item is a pure first registration of the
current builds; no SUPERSEDED entry is recorded for this order.

**Tlacuatzin is not part of this item and is not a gap.** The genus
was confirmed during capture to be genuinely absent from Nowak 1999
(a post-1999 split, treated in the book inside Marmosa); it has no
account, no build and no rows here.

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was checked during concatenation: **no row in
this order carries the `GroupSize` form, so nothing is remapped**;
`SocialGroupSize` stands at 1 row as built (Lutreolina, "one male and
two females"); no `GroupSize`, `GroupSize_max` or
`SocialGroupSize_max` row stands. The per-genus audit builds keep
their as-built forms in any case.

## Assembly

Scripted concatenation of the 15 genera's current builds (no genus
in this order is versioned) in the book's printed order — by first
printed page from the snapshot heading locators, with the one
same-page sequence resolved from the builds' own layout records:

- **p. 23 — Thylamys before Lestodelphys.** Thylamys's heading stands
  in the left-hand column of p. 23 and its account ends in the
  right-hand column "immediately before LESTODELPHYS";
  Lestodelphys's account stands in the right-hand column of p. 23
  and ends in the right-hand column of p. 24, immediately before
  Metachirus.

No judgement call was needed: the sequence is settled by layout
records in the builds themselves. The assembler and checks live in
`Nowak_1999_Didelphimorphia_snapshot.R` and
`Nowak_1999_Didelphimorphia.R` beside this README (re-runnable); the
per-genus builds remain the audit layer.

## Verification (all run Dec 14, 2026, and passing)

- **Row total:** 170 built rows = the sum of the 15 genera's verified
  counts, matched genus by genus, not just in aggregate (reader
  check 1). The total reconciles **exactly** with the Dec 12, 2026
  tally (15 genera, 170 rows), and FILING_PLAN.md §1 agrees; no
  tally adjustment arises in this order.
- **Population-form check:** every one of the 170 rows' qualifiers
  begins with the `population form:` segment — **0 failures in all
  15 genera**, so no genus in this order needs the §5.2 retrofit.
  Population form: wild 168, unspecified 2 (the two MaxLongevity
  rows: *Metachirus nudicaudatus* and *Caluromys philander*);
  captivity: unspecified 105, free-ranging 31, captive 34.
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader
  check 3), and none repeats within a genus.
- **Snapshot:** 94 sections; the merged snapshot's section texts are
  token-identical to the concatenation of the 15 frozen per-genus
  snapshots (10,461 tokens, sequence-identical). The snapshot script
  re-run reports "unchanged", and the reader regenerates the item
  CSV byte-identically (md5 5215d5a6cdf629c77037de5c2cefe84f across
  the assembler's output and the reader run).
- **Scope:** 134 rows at species scope, 35 at genus scope and 1 at
  subgenus scope, as built. All 170 rows data_role = secondary.

## Assembly findings

1. **No item-column variant fired.** All 15 builds stand in the
   standard 11-column item layout, so the assembler's by-name
   projection (the Manis case in the Pholidota filing) did not fire
   and no columns were dropped or renamed.
2. **No snapshot-column variant fired.** All 15 builds carry the
   standard (section, locator, section_text) snapshot layout.
3. **Species keys:** all 15 keys stand in the standard four-column
   format (species_as_printed, species_harmonised, match_level,
   note); the merged key holds 109 rows. No key row needed the
   unquoted-comma recovery.
4. **Definitions:** 3 of the 15 genera (Gracilinanus, Marmosa,
   Didelphis) carry definitions in the exemplar 10-column format;
   the merged definitions file holds 33 de-duplicated rows from
   those 3. The other 12 genera's definitions files use a six-column
   schema (Reference / Field / Definition / Values or units /
   Who extracted / dated / Source Note) and are excluded from the
   merge, remaining in the audit layer. No definitions row needed
   the unquoted-comma recovery parse.
5. **The Monodelphis subgenus row.** One row stands at subgenus
   scope with species_as_printed empty: the LitterSize statement
   ("5 to 14") the account makes for the subgenus Monodelphis as a
   whole, keyed to the twelve species the account lists under that
   subgenus and not fanned out to them or to the three Minuania
   species (the Bubalus Anoa handling), exactly as built and
   documented in the row's qualifier.
6. **BOM:** all 15 snapshot CSVs carry a UTF-8 BOM, as do 12 of the
   15 item CSVs (the Didelphis, Gracilinanus and Marmosa item CSVs
   carry none); the species keys and definitions files carry none.
   Reads normalised on the BOM; outputs follow the repo convention
   (BOM on the item CSV, snapshot and public TSV; none on the key
   and definitions).

## Open flags carried from the builds (not resolved by this assembly)

- **Family discrepancies — checklist annotations owed.** Eleven of
  the fifteen builds record that the printed family heading differs
  from the master checklist's Didelphidae: the Marmosidae genera
  (Gracilinanus, Marmosops, Marmosa, Micoureus, Thylamys,
  Lestodelphys, Metachirus, Monodelphis), the Caluromyidae genera
  (Caluromys, Caluromysiops) and Glironia (Glironiidae). Every item
  is filed as printed, under the order folder Didelphimorphia, with
  the printed family keyed in the species key; the checklist
  annotations are owed in the §4 annotation pass (the plan's seed
  list names exactly this Marmosidae/Caluromyidae/Glironiidae
  group). Family agrees for Philander, Didelphis, Chironectes and
  Lutreolina. Page discrepancies or pages annotations are likewise
  recorded in the Marmosops, Micoureus, Metachirus, Monodelphis,
  Caluromys, Caluromysiops, Philander and Chironectes builds.
- **Tier 4 scaffolds built as printed.** Micoureus, Thylamys,
  Lestodelphys and Glironia stand on the master checklist only as
  Tier 4 screening-only scaffolds flagged "NOT verified against
  Nowak 1999", but the book prints a full account for each, so the
  items are built as printed (the Dusicyon precedent).
- **AnAge double-count cross-checks owed.** Six builds (Marmosa,
  Metachirus, Caluromys, Caluromysiops, Philander, Chironectes)
  carry an "AnAge double-count cross-check is owed at filing" note;
  the checks belong to the restricted-repo cross-source programme
  (§5.1) and are not blockers to this filing.
- **Account-basis sentences stand on no row.** Several builds
  (Marmosops, Micoureus, Thylamys, Didelphis among them) attribute
  the account's basis sentence to no extracted row, following the
  Vulpes handling; the paragraph-level attribution alternatives are
  recorded in the builds for the merge step to rule on.

## Judgement calls carried from the per-genus builds (not re-litigated)

Each genus's own README (in its build folder, the audit layer)
records its judgement calls, merge-alignment divergences and
human-check lists in full; assembly carries them into this item
unchanged. The only order-level call made at assembly is the
same-page sequence (Assembly, above); the §6.3 remap was checked
and did not fire (Decisions applied, above).

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Gracilinanus | gracilinanus | p. 19 | 5 |
| Marmosops | marmosops | p. 20 | 4 |
| Marmosa | marmosa | p. 21 | 31 |
| Micoureus | micoureus | p. 22 | 4 |
| Thylamys | thylamys | p. 23 | 7 |
| Lestodelphys | lestodelphys | p. 23 | 3 |
| Metachirus | metachirus | p. 24 | 7 |
| Monodelphis | monodelphis | p. 25 | 19 |
| Caluromys | caluromys | p. 27 | 18 |
| Caluromysiops | caluromysiops | p. 28 | 3 |
| Glironia | glironia | p. 29 | 2 |
| Philander | philander | p. 30 | 13 |
| Didelphis | didelphis | p. 31 | 37 |
| Chironectes | chironectes | p. 33 | 9 |
| Lutreolina | lutreolina | p. 34 | 8 |
| **Total** | **15 genera** |  | **170** |

## Files

- `Nowak_1999_Didelphimorphia.csv` — the item table (170 rows).
- `Nowak_1999_Didelphimorphia_snapshot.csv` — the merged snapshot
  (94 sections).
- `Nowak_1999_Didelphimorphia.R` — the order reader (regenerates the
  item table from the per-genus builds; in-memory checks 1–3).
- `Nowak_1999_Didelphimorphia_snapshot.R` — the order snapshot script.
- `reference_tables/Nowak_1999_Didelphimorphia_definitions.csv` — 33
  merged definitions rows (3 exemplar-format genera).
- `reference_tables/Nowak_1999_Didelphimorphia_species_key_proposed.csv`
  — the merged species key (109 rows).
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Didelphimorphia.tsv`
  — a tab-delimited rendering of the identical table (parsed tables
  verified identical).
