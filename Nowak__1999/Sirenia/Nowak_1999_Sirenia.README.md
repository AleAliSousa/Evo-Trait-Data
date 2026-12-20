# Nowak_1999_Sirenia — order item

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — SIRENIA, vol. 2, printed
pp. 983–992. DOI 10.56021/9780801857898. All rows data_role = secondary.

**Status: assembled for filing on Dec 14, 2026 under FILING_PLAN.md §2
(per-order filing grain, decided Dec 12, 2026), as amended Dec 14, 2026:
filing is AddON-only, so this item is registered by a new row in
`__ReadMeAddON.xlsx` (row 107). All order PRs are held until step 49
(the verbatim-text move) is done; this item is staged locally only.
Human visual check: Pending human RA.**

**No live item is superseded by this filing.** The order has no live
per-genus registry items: the verified live census of Dec 12, 2026
(FILING_PLAN.md §0/§1) records none for Sirenia, and a column-J
census of the AddON base on Dec 14, 2026 confirms that no
`Nowak__1999_Dugong`, `Nowak__1999_Hydrodamalis` or
`Nowak__1999_Trichechus` item (all three candidate genus names
checked) and no `Nowak__1999_Sirenia` row stands in
the item registry (AddON table). This item is a pure first registration of the
current builds; no SUPERSEDED entry is recorded for this order.

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was applied during concatenation: **one row
is remapped** — the *Trichechus inunguis* dry-season congregation at
Lago Amana ("500–1,000 manatees congregate during the dry season",
Best 1983), which the build carries on `GroupSize`. **The build's
own qualifier argues the opposite placement** — that the figure is
the whole local dry-season aggregation, a population-group form,
"not SocialGroupSize" — and its README (judgement call 4) records
that reasoning in full. The remap follows the decided §6.3
standardisation for colony/aggregation counts (the Proboscidea
"clan" remap is the same class) and is an assembly-level
standardisation only: the Trichechus audit build keeps its as-built
`GroupSize` form, and the tension is flagged here and in the
build's qualifier for the merge, which may reverse it. After the
remap, 3 rows stand on `SocialGroupSize` and no `GroupSize` or
`GroupSize_max` row stands.

## Assembly

Scripted concatenation of the 3 genera's current builds (no genus
in this order is versioned) in the book's printed order — by first
printed page from the snapshot heading locators, no tie arising:

- Dugong, pp. 983–986 — 12 rows.
- Hydrodamalis, pp. 986–987 — 7 rows.
- Trichechus, pp. 987–992 — 32 rows.

The assembler and checks live in `Nowak_1999_Sirenia_snapshot.R`
and `Nowak_1999_Sirenia.R` beside this README (re-runnable); the
per-genus builds remain the audit layer.

## Verification (all run Dec 14, 2026, and passing)

- **Row total:** 51 built rows = the sum of the 3 genera's verified
  counts, matched genus by genus, not just in aggregate (reader
  check 1). The total reconciles **exactly** with the Dec 12, 2026
  tally (3 genera, 51 rows), and FILING_PLAN.md §1 agrees; no tally
  adjustment arises in this order.
- **Population-form check:** every one of the 51 rows' qualifiers
  begins with the `population form:` segment — **0 failures in all
  three genera**, so no genus in this order needs the §5.2
  retrofit. Population form: wild 51 (every account's species has
  no domestic or feral form; Rule W(ii) throughout); captivity:
  unspecified 38, free-ranging 10, captive 3.
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader
  check 3), and none repeats within a genus either.
- **Snapshot:** 36 sections (Dugong 16, Hydrodamalis 7, Trichechus
  13); the merged snapshot's section texts are token-identical to
  the concatenation of the 3 frozen per-genus snapshots (7,438
  tokens, sequence-identical: 2,070 + 1,117 + 4,251). The snapshot
  script re-run reports "unchanged", and the reader regenerates
  the item CSV byte-identically (md5 92b4587e48d6d88ada26e3ec5a753b7e
  across the assembler's output and the reader run).
- **Scope:** all 51 rows stand at species scope, as built (all
  three accounts are effectively monotypic in their figured
  statements or state them in headed species sub-accounts). All
  51 rows data_role = secondary.

## Assembly findings

1. **No item-column projection fired.** All three builds stand in
   the standard 11-column item layout (one header variant across
   the order); the by-name projection had nothing to drop or
   rename.
2. **No snapshot-column variant fired.** All three builds carry
   the standard (section, locator, section_text) snapshot layout.
3. **Species keys:** all three keys stand in the standard
   four-column format (species_as_printed, species_harmonised,
   match_level, note); the merged key holds 15 rows (Dugong 2,
   Hydrodamalis 3, Trichechus 10). No key row needed the
   unquoted-comma recovery. (The Trichechus build's reference-table
   files carry dot-separated names —
   `Nowak_1999_Trichechus.definitions.csv`,
   `Nowak_1999_Trichechus.species_key_proposed.csv` — a build-side
   naming variant only; contents are the standard formats.)
4. **Definitions:** all three genera carry definitions in the
   exemplar 10-column format; the merged definitions file holds
   40 rows (Dugong 11, Hydrodamalis 11, Trichechus 18; the genera's
   rows are genus-specific in their Source Notes, so no
   de-duplication overlap arose). The unquoted-comma recovery
   parse fired on all 11 Dugong rows and all 11 Hydrodamalis rows
   (their Note fields carry unquoted commas); the recovery was
   verified **lossless** for this order — rejoining each parsed
   row's fields reproduces its raw source line exactly, for all
   40 rows.
5. **BOM:** the Dugong and Trichechus item CSVs and all three
   snapshot CSVs carry a UTF-8 BOM; the Hydrodamalis item CSV and
   the keys and definitions files carry none. Reads normalised on
   the BOM; outputs follow the repo convention (BOM on the item
   CSV, snapshot and public TSV; none on the key and definitions).

## Open flags carried from the builds (not resolved by this assembly)

- **The §6.3 remap tension (Trichechus).** See "Decisions applied"
  above: the one remapped row's build qualifier expressly argues
  for `GroupSize` over `SocialGroupSize`. The remap stands under
  the decided standardisation; the merge should decide the row
  deliberately, with the build's reasoning (Trichechus README,
  judgement call 4) in front of it.
- **Dugong — the final paragraph's placement (p. 986).** The
  transcription's header flags that the Red Sea paragraph ("In
  parts of the Red Sea, numbers are declining…") was read in an
  earlier view of p. 986 but its placement at the very foot of
  that page could not be re-verified on the final close crop. It
  is carried as the snapshot's `final_paragraph` block; no
  extracted row is taken from it either way. It heads the Dugong
  build's human-RA list.
- **Trichechus — a one-page framing discrepancy in the build
  README.** The Trichechus build README states that "the Order
  Proboscidea begins on p. 993", while the Proboscidea order
  item's accounts stand on pp. 994–1004 (Elephas heading p. 994).
  P. 993 presumably carries the Proboscidea order heading matter;
  no Sirenia figure or page stamp is affected (the Trichechus
  account ends on p. 992 on both accounts). Surfaced here for the
  checklist-annotation pass, not resolved.

## Judgement calls carried from the per-genus builds (not re-litigated)

Each genus's own README (in its build folder, the audit layer)
records its judgement calls, merge-alignment divergences and
human-check lists in full; assembly carries them into this item
unchanged. The headline calls: Dugong — the compressed usual
total length "240–70 cm" stands at NA/NA with the 240–270 cm
reading recorded for merge only; lactation carried as weaning,
one-sided at 18/NA; sexual maturity pooled over the printed span
9–15 years; the Shark Bay linear density stands on no row.
Hydrodamalis — Scheffer's "at least 800 cm" length one-sided at
8000/NA with the companion mass as the printed point; Steller's
gestation "more than a year" carried at 12/NA months; the mammae
at 2 with NO pairs conversion (the account prints a count, not
pairs); the skull measurements stand in the snapshot only.
Trichechus — twelve numbered calls, among them the unnamed
280-cm specimen carried on `TotalLen_mm`; gestation "approximately
1 year" carried at 12 months; the two male-maturity rows standing
unmerged (Odell et al. 1978 vs the Hernandez et al. 1995
laboratory-capability figure); the compressed newborn length
"120–30 cm" at NA/NA; weaning read from the suckling duration;
the Hartman (1979) account-basis sentence attributed to no row,
with the attach-to-all alternative recorded for merge. The only
order-level call made at assembly is the §6.3 remap (Decisions
applied, above); no same-page sequence call arises in this order.

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Dugong | dugong | p. 983 | 12 |
| Hydrodamalis | hydrodamalis | p. 986 | 7 |
| Trichechus | trichechus | p. 987 | 32 |
| **Total** | **3 genera** |  | **51** |

## Files

- `Nowak_1999_Sirenia.csv` — the item table (51 rows).
- `Nowak_1999_Sirenia_snapshot.csv` — the merged snapshot
  (36 sections).
- `Nowak_1999_Sirenia.R` — the order reader (regenerates the
  item table from the per-genus builds; in-memory checks 1–3).
- `Nowak_1999_Sirenia_snapshot.R` — the order snapshot script.
- `reference_tables/Nowak_1999_Sirenia_definitions.csv` — 40
  merged definitions rows (all three genera, exemplar format).
- `reference_tables/Nowak_1999_Sirenia_species_key_proposed.csv`
  — the merged species key (15 rows).
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Sirenia.tsv`
  — a tab-delimited rendering of the identical table (parsed
  tables verified identical).
