# Nowak_1999_Xenarthra — order item (REVISED 2026-12-18)

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — XENARTHRA, vol. 1, printed
pp. 149–168. DOI 10.56021/9780801857898. All rows data_role = secondary.

**Status: REVISED again on Dec 18, 2026. This set supersedes the
item as revised on Dec 17, 2026 (13 genera, 135 rows) by folding
in Parocnus (1 row), the genus account the completeness audit of
Dec 17, 2026 found missing from the order's coverage of the book
through its index sweep — captured from the archive.org page
images on Dec 18, 2026 and built the same day. The item now
covers 14 genera: 136 rows, 76 snapshot sections. The
Dec 17, 2026 revision itself folded in the order's one
remaining banked genus build, Tolypeutes, over the original
filing (12 genera, 123 rows). This revision is staged locally
only; no PR has been opened for it. Registration is by the
item's registry record file (step 52); of that record only the
N.B. changes, to the counts in this README. Human visual check:
Pending human RA.**

**No live item is superseded by this filing or by the revision.** The
order has no live per-genus registry items: the verified live census
of Dec 12, 2026 (FILING_PLAN.md §0/§1) records none for Xenarthra, and
a column-J census of the AddON base on Dec 14, 2026 confirms that no
Xenarthra-genus row (all twelve originally built genus names checked)
and no `Nowak__1999_Xenarthra` row other than this item's stands in
the item registry (AddON table). Tolypeutes was never registered as a per-genus
item, so nothing is superseded by folding it in; the revision is
recorded as a new decision-history entry (2026-12-17) in
`_SOURCE_DISPOSITION_REGISTER.md`, referencing the original filing.
Parocnus was likewise never registered as a per-genus item; the
2026-12-18 revision is recorded by the item's disposition record
and a new decision-history entry (2026-12-18) noting that it
supersedes the item's 2026-12-17 revised state.

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was applied during concatenation: **as filed,
no row in this order carried the `GroupSize` form and nothing was
remapped; the Tolypeutes build carries one `GroupSize` row
(*T. matacus*, up to 12 individuals in a cold-season nest), which is
remapped at assembly, so `SocialGroupSize` stands at 1 row**; no
`GroupSize`, `GroupSize_max` or `SocialGroupSize_max` row stands.
The Parocnus build folded in by the 2026-12-18 revision carries
no `GroupSize` row, so the §6.3 remap does not fire for it and
the item's remapped count stands at 1. The per-genus audit
builds keep their as-built forms in any case.

## Assembly

Scripted concatenation of the 14 genera's current builds (no genus
in this order is versioned) in the book's printed order — by first
printed page from the snapshot heading locators, with the two
same-page sequences resolved as documented judgement calls:

- **p. 160 — Euphractus before Zaedyus.** Both accounts head on
  p. 160, below the end of Chaetophractus's text (Chaetophractus
  spans pp. 159–160); Zaedyus runs on to p. 161, where Priodontes
  heads. No column-level layout record survives in the builds.
  Euphractus stands first in the book's systematic sequence, and
  Zaedyus's own account is written looking back at it ("Zaedyus
  resembles Euphractus externally, but … Zaedyus appears to be more
  closely related to Chaetophractus than to Euphractus").
- **Parocnus (p. 149)** stands first in the order, ahead of
  Choloepus (pp. 149–152). Both accounts head on p. 149: the
  Parocnus account stands in the Megalonychidae family matter at
  the head of the page, and the Choloepus heading stands in the
  right-hand column of the same page (the Choloepus build's
  capture record notes the Parocnus photograph caption on p. 149
  as a neighbouring account's matter, not part of Choloepus). No
  judgement call was needed for its placement.
- **Tolypeutes (pp. 163–165)** stands between Cabassous (p. 162)
  and Dasypus (p. 164) at its printed place; its account ends on
  p. 165, before the Dasypus account. No judgement call was needed
  for its placement.

The assembler and checks live in `Nowak_1999_Xenarthra_snapshot.R`
and `Nowak_1999_Xenarthra.R` beside this README (re-runnable); the
per-genus builds remain the audit layer. The revision assemblies are
additionally recorded, with their verification output, in the
revision staging notes (`order-items/xenarthra-revision/
REVISION_NOTES.md` for the 2026-12-17 revision and
`order-items/xenarthra-revision-2/REVISION_NOTES.md` for the
2026-12-18 revision, in the build workspace).

## Verification (original filing run Dec 14, 2026; revisions re-verified at their assemblies, Dec 17 and Dec 18, 2026 — all passing)

- **Row total:** 136 built rows = the sum of the 14 genera's verified
  counts, matched genus by genus, not just in aggregate (reader
  check 1). The 12 original genera reconcile **exactly** with the
  Dec 12, 2026 tally (123 rows), and FILING_PLAN.md §1 agrees; the
  2026-12-17 Tolypeutes build adds 12 rows and the 2026-12-18
  Parocnus build adds 1 row. No tally adjustment arises in this
  order; the tally is extended by the new builds, not corrected.
  Each revision is a pure insertion: removing the Parocnus row
  (and its 3 snapshot sections, 2 species-key rows and 11
  definitions rows) from the revised files reproduces the
  2026-12-17 revised files row-for-row, in order (verified
  programmatically for the item CSV, snapshot, species key,
  definitions and TSV).
- **Population-form check:** every one of the 136 rows' qualifiers
  begins with the `population form:` segment — **0 failures in all
  14 genera**, so no genus in this order needs the §5.2 retrofit.
  Population form: wild 127, unspecified 9; captivity: unspecified
  100, free-ranging 20, captive 16.
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader
  check 3), Tolypeutes and Parocnus included, and none repeats
  within a genus.
- **Snapshot:** 76 sections; the merged snapshot's section texts are
  token-identical to the concatenation of the 14 frozen per-genus
  snapshots (9,649 tokens, sequence-identical). The 2026-12-17
  revised item's 73 sections stand unchanged inside it, in order;
  the 3 new Parocnus sections (101 tokens) are inserted at the
  head, before the Choloepus block. The snapshot's step-48
  redacted twin was regenerated for the revision (76 tokens
  audited, 76/76 passed); the twin generator was calibrated
  before use — it reproduces the filed twin byte-for-byte from
  the base unredacted snapshot.
- **Scope:** 98 rows at species scope and 38 at genus scope, as
  built. All 136 rows data_role = secondary.

## Assembly findings

1. **No item-column variant fired.** All 14 builds stand in the
   standard 11-column item layout, so the assembler's by-name
   projection (the Manis case in the Pholidota filing) did not fire
   and no columns were dropped or renamed.
2. **No snapshot-column variant fired.** All 14 builds carry the
   standard (section, locator, section_text) snapshot layout.
3. **Species keys:** all 14 keys stand in the standard four-column
   format (species_as_printed, species_harmonised, match_level,
   note); the merged key holds 61 rows. No key row needed the
   unquoted-comma recovery.
4. **Definitions:** all 14 genera carry definitions in the exemplar
   10-column format; the merged definitions file holds 154
   de-duplicated rows from all 14. Two rows needed the
   unquoted-comma recovery parse (Myrmecophaga 1, Cyclopes 1) and
   were repaired exactly.
5. **BOM:** all 14 snapshot CSVs carry a UTF-8 BOM, as do 7 of the
   14 item CSVs (Cabassous, Chlamyphorus, Cyclopes, Euphractus,
   Parocnus, Tolypeutes, Zaedyus); the species keys and definitions files
   carry none. Reads normalised on the BOM; outputs follow the repo
   convention (BOM on the item CSV, snapshot and public TSV; none on
   the key and definitions).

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
- **Tolypeutes — the 120-day figure is not a gestation (new in the
  revision).** The account's only gestation-adjacent statement is
  that a pair produced a young 120 days after being placed
  together: a cohabitation-to-birth interval, not a gestation
  length, so **no `GestationLen` row stands** for the genus (the
  build records the absence as deliberate; AnAge's 120-day
  *T. matacus* gestation appears to rest on this very statement).
- **Tolypeutes — the longevity row is a tenure, not an age (new in
  the revision).** The genus-scope `MaxLongevityCaptive_yr` row
  (NA/17) is the time one individual lived *after arrival* at the
  San Antonio Zoo, not a stated age at death; no total age is
  derived. The genus-scope placement (the sentence names no
  species) and the eye-opening weeks-to-days conversion (21–28 d)
  are recorded in the build's README for the human pass.
- **Parocnus — an account the capture sweep missed (new in the
  second revision).** The genus stands in neither the filed
  corpus nor the master checklist; the completeness audit's
  index sweep found its titled account on p. 149, in the family
  matter ahead of Choloepus, and it was captured and built on
  Dec 18, 2026. A checklist entry for the genus is owed in the
  §4 annotation pass. Its single figure is a hedged compiled
  estimate ("probably weighed about 70 kg") carried as printed
  at species scope under *P. serus*; the species is absent from
  PanTHERIA, AnAge and Ernest as held, and PHYLACINE's imputed
  53.07 kg for *P. serus* is recorded in the build's
  cross-checks as a noted comparison, no row changed. The
  Parocnus photograph caption on p. 149 (noted in the Choloepus
  capture record) was not returned by the Dec 18, 2026 capture
  of the account text; a page-image check the same day confirmed
  it stands within the account's span, at the foot of the left
  column under the photograph of the thigh bone, and its text
  now stands in the snapshot as the build's caption section.

## Judgement calls carried from the per-genus builds (not re-litigated)

Each genus's own README (in its build folder, the audit layer)
records its judgement calls, merge-alignment divergences and
human-check lists in full; assembly carries them into this item
unchanged. The order-level calls made or confirmed at assembly are
the same-page sequence (Assembly, above) and the §6.3 remap
(Decisions applied, above — one row remapped, Tolypeutes, new in
the revision).

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Parocnus | parocnus | p. 149 | 1 |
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
| Tolypeutes | tolypeutes | p. 163 | 12 |
| Dasypus | dasypus | p. 164 | 17 |
| Chlamyphorus | chlamyphorus | p. 166 | 5 |
| **Total** | **14 genera** |  | **136** |

## Files

- `Nowak_1999_Xenarthra.csv` — the item table (136 rows).
- `Nowak_1999_Xenarthra_snapshot.csv` — the merged snapshot in its
  step-48 redacted-twin form (76 sections); the unredacted original
  is lodged with the revision set under `_sources_bound/`.
- `Nowak_1999_Xenarthra.R` — the order reader (regenerates the
  item table from the per-genus builds; in-memory checks 1–3).
- `Nowak_1999_Xenarthra_snapshot.R` — the order snapshot script.
- `reference_tables/Nowak_1999_Xenarthra_definitions.csv` — 154
  merged definitions rows (all 14 genera).
- `reference_tables/Nowak_1999_Xenarthra_species_key_proposed.csv`
  — the merged species key (61 rows).
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Xenarthra.tsv`
  — a tab-delimited rendering of the identical table (parsed tables
  verified identical).
