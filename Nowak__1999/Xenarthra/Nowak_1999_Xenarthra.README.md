# Nowak_1999_Xenarthra — order item

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — XENARTHRA, vol. 1, printed
pp. 149–168. DOI 10.56021/9780801857898. All rows data_role = secondary.

**Status: assembled for filing on Dec 14, 2026 under FILING_PLAN.md §2
(per-order filing grain, decided Dec 12, 2026), as amended Dec 14, 2026:
filing is AddON-only, so this item is registered by a new row in
`__ReadMeAddON.xlsx` (row 105). All order PRs are held until step 49
(the verbatim-text move) is done; this item is staged locally only.
Human visual check: Pending human RA.**

**No live item is superseded by this filing.** The order has no live
per-genus registry items: the verified live census of Dec 12, 2026
(FILING_PLAN.md §0/§1) records none for Xenarthra, and a column-J
census of the AddON base on Dec 14, 2026 confirms that no
Xenarthra-genus row (all twelve built genus names checked) and no
`Nowak__1999_Xenarthra` row stands in `__ReadMeAddON.xlsx`. This item
is a pure first registration of the current builds; no SUPERSEDED
entry is recorded for this order.

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was checked during concatenation: **no row in
this order carries the `GroupSize` form, so nothing is remapped**;
no `GroupSize`, `GroupSize_max`, `SocialGroupSize` or
`SocialGroupSize_max` row stands. The per-genus audit builds keep
their as-built forms in any case.

## Assembly

Scripted concatenation of the 12 genera's current builds (no genus
in this order is versioned) in the book's printed order — by first
printed page from the snapshot heading locators, with the one
same-page sequence resolved as a documented judgement call:

- **p. 160 — Euphractus before Zaedyus.** Both accounts head on
  p. 160, below the end of Chaetophractus's text (Chaetophractus
  spans pp. 159–160); Zaedyus runs on to p. 161, where Priodontes
  heads. No column-level layout record survives in the builds.
  Euphractus stands first in the book's systematic sequence, and
  Zaedyus's own account is written looking back at it ("Zaedyus
  resembles Euphractus externally, but … Zaedyus appears to be more
  closely related to Chaetophractus than to Euphractus").

The assembler and checks live in `Nowak_1999_Xenarthra_snapshot.R`
and `Nowak_1999_Xenarthra.R` beside this README (re-runnable); the
per-genus builds remain the audit layer.

## Verification (all run Dec 14, 2026, and passing)

- **Row total:** 123 built rows = the sum of the 12 genera's verified
  counts, matched genus by genus, not just in aggregate (reader
  check 1). The total reconciles **exactly** with the Dec 12, 2026
  tally (12 genera, 123 rows), and FILING_PLAN.md §1 agrees; no
  tally adjustment arises in this order.
- **Population-form check:** every one of the 123 rows' qualifiers
  begins with the `population form:` segment — **0 failures in all
  12 genera**, so no genus in this order needs the §5.2 retrofit.
  Population form: wild 114, unspecified 9; captivity: unspecified
  91, free-ranging 18, captive 14.
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader
  check 3), and none repeats within a genus.
- **Snapshot:** 66 sections; the merged snapshot's section texts are
  token-identical to the concatenation of the 12 frozen per-genus
  snapshots (8,613 tokens, sequence-identical). The snapshot script
  re-run reports "unchanged", and the reader regenerates the item
  CSV byte-identically (md5 e10c1dcb0cd68a6746fe2b13467604ee across
  the assembler's output and the reader run).
- **Scope:** 94 rows at species scope and 29 at genus scope, as
  built. All 123 rows data_role = secondary.

## Assembly findings

1. **No item-column variant fired.** All 12 builds stand in the
   standard 11-column item layout, so the assembler's by-name
   projection (the Manis case in the Pholidota filing) did not fire
   and no columns were dropped or renamed.
2. **No snapshot-column variant fired.** All 12 builds carry the
   standard (section, locator, section_text) snapshot layout.
3. **Species keys:** all 12 keys stand in the standard four-column
   format (species_as_printed, species_harmonised, match_level,
   note); the merged key holds 56 rows. No key row needed the
   unquoted-comma recovery.
4. **Definitions:** all 12 genera carry definitions in the exemplar
   10-column format; the merged definitions file holds 132
   de-duplicated rows from all 12. Two rows needed the
   unquoted-comma recovery parse (Myrmecophaga 1, Cyclopes 1) and
   were repaired exactly.
5. **BOM:** all 12 snapshot CSVs carry a UTF-8 BOM, as do 5 of the
   12 item CSVs (Cabassous, Chlamyphorus, Cyclopes, Euphractus,
   Zaedyus); the species keys and definitions files carry none.
   Reads normalised on the BOM; outputs follow the repo convention
   (BOM on the item CSV, snapshot and public TSV; none on the key
   and definitions).

## Open flags carried from the builds (not resolved by this assembly)

- **Cyclopes — ambiguous placement and a family discrepancy.**
  Cyclopes stands on the master checklist as a Tier 3 genus (AnAge
  provenance, BIBLIOID 434) flagged AMBIGUOUS PLACEMENT: its species
  are carried under *Choloepus* in Ernest 2003 and PanTHERIA, and
  the checklist notes Nowak 1999 may treat them inside that genus
  account. It does not: Nowak prints a separate Cyclopes account
  (pp. 157–158), so the item is built as printed. The checklist
  carries the family as Cyclopedidae (AnAge usage); the printed
  heading stands in MYRMECOPHAGIDAE and the item is filed as
  printed, with the printed family keyed in the species key; a
  checklist annotation is owed in the §4 annotation pass. An AnAge
  double-count cross-check for this account is also owed (AnAge
  entries being sourced to it, BIBLIOID 434); it belongs to the
  restricted-repo cross-source programme (§5.1) and is not a blocker.
- **Index pages vs account pages — annotations owed.** The book's
  index lists the Chaetophractus account at p. 161 and the
  Priodontes account at p. 162; the headings in fact stand on
  pp. 159 and 161 (accounts spanning pp. 159–160 and 161–162), and
  the capture inventory carries the index pages. All rows are
  stamped where their statements stand; a checklist annotation
  reconciling the Chaetophractus page span is owed at filing, and
  the Priodontes span stands verified.
- **Checklist page blanks now filled — annotations owed.** The
  master checklist's account-pages (and, for Zaedyus and Dasypus,
  volume) fields stand blank for Choloepus (pp. 149–152), Zaedyus
  (pp. 160–161) and Dasypus (vol. 1, pp. 164–166); the pages are
  verified as printed and annotations filling the blanks are owed
  at filing.
- **The Euphractus page-stamp caveat (Tamias class).** The filed
  Euphractus transcription carries a single printed-page marker,
  [p. 160], for the whole account text, although its header spans
  pp. 160–161; all ten rows are therefore stamped 160 as filed. If
  the human check finds the p. 160/161 turn inside the
  natural-history paragraph, the affected rows' source_page moves
  to 161; no value changes.
- **Dasypus printed oddities stand as printed.** The taxonomy
  heading says "Seven species" but the printed list names six
  (noted at capture); the list stands as printed and the
  discrepancy is recorded in the species key. *D. sabanicola*'s
  distribution stands as printed ("northern Venezuela, eastern
  Colombia, and southern Argentina"), although the third locality
  sits oddly for the species; it is snapshot text and no figure
  depends on it.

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
| Choloepus | choloepus | p. 149 | 13 |
| Bradypus | bradypus | p. 152 | 12 |
| Myrmecophaga | myrmecophaga | p. 155 | 7 |
| Tamandua | tamandua | p. 156 | 10 |
| Cyclopes | cyclopes | p. 157 | 7 |
| Chaetophractus | chaetophractus | p. 159 | 14 |
| Euphractus | euphractus | p. 160 | 10 |
| Zaedyus | zaedyus | p. 160 | 9 |
| Priodontes | priodontes | p. 161 | 12 |
| Cabassous | cabassous | p. 162 | 7 |
| Dasypus | dasypus | p. 164 | 17 |
| Chlamyphorus | chlamyphorus | p. 166 | 5 |
| **Total** | **12 genera** |  | **123** |

## Files

- `Nowak_1999_Xenarthra.csv` — the item table (123 rows).
- `Nowak_1999_Xenarthra_snapshot.csv` — the merged snapshot
  (66 sections).
- `Nowak_1999_Xenarthra.R` — the order reader (regenerates the
  item table from the per-genus builds; in-memory checks 1–3).
- `Nowak_1999_Xenarthra_snapshot.R` — the order snapshot script.
- `reference_tables/Nowak_1999_Xenarthra_definitions.csv` — 132
  merged definitions rows (all 12 genera).
- `reference_tables/Nowak_1999_Xenarthra_species_key_proposed.csv`
  — the merged species key (56 rows).
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Xenarthra.tsv`
  — a tab-delimited rendering of the identical table (parsed tables
  verified identical).
