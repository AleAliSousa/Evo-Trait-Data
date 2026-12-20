# Nowak_1999_Dasyuromorphia — order item

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — DASYUROMORPHIA, vol. 1, printed
pp. 42–68. DOI 10.56021/9780801857898. All rows data_role = secondary.

**Status: assembled for filing on Dec 14, 2026 under FILING_PLAN.md §2
(per-order filing grain, decided Dec 12, 2026), as amended Dec 14, 2026:
filing is AddON-only, so this item is registered by a new row in
`__ReadMeAddON.xlsx` (row 102). All order PRs are held until step 49
(the verbatim-text move) is done; this item is staged locally only.
Human visual check: Pending human RA.**

**No live item is superseded by this filing.** The order has no live
per-genus registry items: the verified live census of Dec 12, 2026
(FILING_PLAN.md §0/§1) records none for Dasyuromorphia, and a column-J
census of the AddON base on Dec 14, 2026 confirms that no
Dasyuromorphia-genus row and no `Nowak__1999_Dasyuromorphia` row stands
in the item registry (AddON table). This item is a pure first registration of the
current builds; no SUPERSEDED entry is recorded for this order.

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was scanned for during concatenation: **no row
in this order carries the `GroupSize` form**, so no remap fires;
`SocialGroupSize` stands as built (4 rows), and no `GroupSize`,
`GroupSize_max` or `SocialGroupSize_max` row stands. The per-genus
audit builds keep their as-built forms in any case.

## Assembly

Scripted concatenation of the 19 genera's current builds (no genus in
this order is versioned) in the book's printed order — by first printed
page from the snapshot heading locators, with the one same-page
sequence resolved from the builds' own layout records: Dasykaluta
before Pseudantechinus (p. 56 — the Dasykaluta transcription records
its account ending in the right column of p. 56 with PSEUDANTECHINUS
following below it in the same column; the Pseudantechinus
transcription confirms its heading stands in the right column of
p. 56, below the Dasykaluta account). No judgement call was needed:
the tie is settled by layout records in the two builds' capture
transcriptions. The assembler and checks live in
`Nowak_1999_Dasyuromorphia_snapshot.R` and
`Nowak_1999_Dasyuromorphia.R` beside this README (re-runnable); the
per-genus builds remain the audit layer.

## Verification (all run Dec 14, 2026, and passing)

- **Row total:** 275 built rows = the sum of the 19 genera's verified
  counts, matched genus by genus, not just in aggregate (reader
  check 1). The total reconciles **exactly** with the Dec 12, 2026
  tally (19 genera, 275 rows), and FILING_PLAN.md §1 agrees; no tally
  adjustment arises in this order.
- **Population-form check:** every one of the 275 rows' qualifiers
  begins with the `population form:` segment — **0 failures in all 19
  genera**, so no genus in this order needs the §5.2 retrofit.
  Population form: wild on all 275 rows; captivity: unspecified 223,
  free-ranging 30, captive 22.
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader
  check 3), and none repeats within a genus.
- **Snapshot:** 143 sections; the merged snapshot's section texts are
  token-identical to the concatenation of the 19 frozen per-genus
  snapshots (16,044 tokens, sequence-identical). The snapshot script
  re-run reports "unchanged", and the reader regenerates the item CSV
  byte-identically (md5 c74d08969f7c1498d4f02284288c048a across the
  assembler's output and the reader run).
- **Scope:** 258 rows at species scope, 17 at genus scope, as built.
  All 275 rows data_role = secondary.

## Assembly findings

1. **No item-column variant fired.** All 19 builds stand in the
   standard 11-column item layout, so the assembler's by-name
   projection (the Manis case in the Pholidota filing) did not fire
   and no columns were dropped or renamed.
2. **No snapshot-column variant fired.** All 19 builds carry the
   standard (section, locator, section_text) snapshot layout.
3. **Species keys:** all 19 keys stand in the standard four-column
   format (species_as_printed, species_harmonised, match_level,
   note); the merged key holds 98 rows. No key row needed the
   unquoted-comma recovery.
4. **Definitions:** 7 of the 19 genera carry definitions in the
   exemplar 10-column format (Antechinus, Parantechinus, Phascogale,
   Phascolosorex, Planigale, Pseudantechinus, Sminthopsis); the merged
   definitions file holds 78 de-duplicated rows from those 7. The
   remaining 12 genera's definitions files use other schemas and are
   excluded from the merge, remaining in the audit layer: Murexia and
   Neophascogale (Reference / Field / Definition / Values or units /
   …) and Antechinomys, Dasycercus, Dasykaluta, Dasyuroides,
   Dasyurus, Myoictis, Myrmecobius, Ningaui, Sarcophilus and
   Thylacinus (column / description / unit_or_type / source_in_item /
   …). No definitions row needed the unquoted-comma recovery parse.
   One merged definitions row (from Antechinus) carries the Source
   Note "Nowak 1999 pp. 47-49", as built.
5. **BOM:** all 19 snapshot CSVs carry a UTF-8 BOM, as do the Murexia
   and Neophascogale item CSVs; the other item CSVs, species keys and
   definitions files carry none. Reads normalised on the BOM; outputs
   follow the repo convention (BOM on the item CSV, snapshot and
   public TSV; none on the key and definitions).

## Open flags carried from the builds (not resolved by this assembly)

- **Compressed measurement ranges standing as printed, with NA
  bounds (the Cerdocyon discipline).** Five builds carry the book's
  compressed-range printing, in which the upper bound's leading digit
  is dropped; in each case the printed form stands in
  `value_as_printed`, both bounds stand NA, and no expansion is
  conjectured: Phascolosorex (p. 43 — *P. dorsalis* head-body
  "134–67 mm", tail "110–60 mm"); Phascogale (p. 45 — *P. calura*
  tail "119–45 mm"); Parantechinus (p. 55 — *P. apicalis* head-body
  "about 140–45 mm"); Dasyuroides (p. 59 — head-body "135–82 mm",
  tail "110–40 mm", maximum-zoom checked at capture: no leading "1"
  stands in the printed image); Dasyurus (p. 61 — *D. spartacus*
  head-body "305–80 mm", tail "240–85 mm"). Each heads its build's
  human-RA check list; if the RA's copy of the book shows the ranges
  differently, those rows change. The builds also record a deliberate
  departure from the expansion handling used for the pale fox's
  compressed ranges in the Vulpes build — the merge step should align
  the two handlings.
- **Pseudantechinus, *P. ningbing* weaning age (p. 57).** The account
  prints "The young are weaned at about 16 months" in the same
  sentence that gives sexual maturity at 10–11 months — biologically
  impossible as a weaning age, and presumably the book's (or its
  source's) slip for weeks. The figure stands on `WeaningAge_mo` at
  16, uncorrected, unconverted and unconjectured, with the flag in
  the row's qualifier; the human RA should check the printed figure
  first, and the build is made so that striking the row at merge
  changes nothing else.
- **Sarcophilus, p. 65 photograph caption conflict.** Two capture
  reads of the Tasmanian devil photograph caption at the top of
  p. 65 conflict: "photo from U.S. National Zoological Park" (the
  account's own capture) against "photo by W. Wisniewski" (a later
  batch passing the same page). The snapshot's plate block stands
  with the first reading, per the filed transcription, until the
  credit is settled against the page image. No extracted figure comes
  from the caption, so no row is affected either way.
- **Planigale, *P. maculata* mammae hedge (p. 49).** The printed
  sentence gives the known number as 5–10 and adds "(possibly up to
  15)" in parentheses; the row stands at 5–10, with the full printed
  form preserved in `value_as_printed` and the qualifier. Merge
  alternative recorded in the build: reading the hedge as part of the
  range would put the row at 5–15. The human RA should settle the
  reading against the printed page.
- **Neophascogale checklist annotation (owed at filing).** The genus
  stands on the master checklist only as a Tier 4 screening-only
  scaffold flagged "NOT verified against Nowak 1999", but the book
  prints a full account (pp. 44–45, photograph at the top of p. 46),
  so the item is built as printed. A checklist annotation recording
  the full page span is owed in the annotation pass (§4); no family
  discrepancy (checklist and printed heading both DASYURIDAE).

## Genera with no account in the book (not gaps)

Several dasyuromorph genus names in modern use post-date the book:
Micromurexia, Murexechinus, Paramurexia and Phascomurexia, among
others, were confirmed genuinely absent from Nowak 1999 during
capture — they are post-1999 splits of genera the book does treat
(chiefly Murexia, which stands in this item) and have no accounts, no
builds and no rows here. Their absence is not missing work.

## Judgement calls carried from the per-genus builds (not re-litigated)

Each genus's own README (in its build folder, the audit layer)
records its judgement calls, merge-alignment divergences and
human-check lists in full; assembly carries them into this item
unchanged. The order-level calls made or confirmed at assembly are
the one same-page sequence (Assembly, above) and the §6.3 remap scan
(above — no remap fired).

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Murexia | murexia | p. 42 | 6 |
| Phascolosorex | phascolosorex | p. 43 | 5 |
| Neophascogale | neophascogale | p. 44 | 2 |
| Phascogale | phascogale | p. 45 | 15 |
| Antechinus | antechinus | p. 47 | 36 |
| Planigale | planigale | p. 49 | 25 |
| Ningaui | ningaui | p. 50 | 12 |
| Sminthopsis | sminthopsis | p. 51 | 26 |
| Antechinomys | antechinomys | p. 54 | 9 |
| Parantechinus | parantechinus | p. 55 | 13 |
| Dasykaluta | dasykaluta | p. 56 | 10 |
| Pseudantechinus | pseudantechinus | p. 56 | 11 |
| Myoictis | myoictis | p. 57 | 4 |
| Dasyuroides | dasyuroides | p. 59 | 13 |
| Dasycercus | dasycercus | p. 60 | 9 |
| Dasyurus | dasyurus | p. 61 | 43 |
| Sarcophilus | sarcophilus | p. 64 | 14 |
| Myrmecobius | myrmecobius | p. 65 | 12 |
| Thylacinus | thylacinus | p. 67 | 10 |
| **Total** | **19 genera** |  | **275** |

## Files

- `Nowak_1999_Dasyuromorphia.csv` — the item table (275 rows).
- `Nowak_1999_Dasyuromorphia_snapshot.csv` — the merged snapshot
  (143 sections).
- `Nowak_1999_Dasyuromorphia.R` — the order reader (regenerates the
  item table from the per-genus builds; in-memory checks 1–3).
- `Nowak_1999_Dasyuromorphia_snapshot.R` — the order snapshot script.
- `reference_tables/Nowak_1999_Dasyuromorphia_definitions.csv` — 78
  merged definitions rows (7 exemplar-format genera).
- `reference_tables/Nowak_1999_Dasyuromorphia_species_key_proposed.csv`
  — the merged species key (98 rows).
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Dasyuromorphia.tsv`
  — a tab-delimited rendering of the identical table (parsed tables
  verified identical).
