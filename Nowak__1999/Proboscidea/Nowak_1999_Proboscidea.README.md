# Nowak_1999_Proboscidea — order item (REVISED 2026-12-18)

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — PROBOSCIDEA, vol. 2, printed
pp. 994–1006. DOI 10.56021/9780801857898. All rows data_role = secondary.

**Status: REVISED on Dec 18, 2026. This set supersedes the item as
filed on Dec 14, 2026 (2 genera, 74 rows) by folding in the one
genus account the completeness audit of Dec 17, 2026 and its index
sweep found missing from the order's coverage of the book
(Mammuthus, pp. 1004–1006 — captured from the archive.org page
images on Dec 18, 2026 and built the same day; 12 rows). The item
now covers 3 genera: 86 rows, 37 snapshot sections. This revision
is staged locally only; no PR has been opened for it. Registration
is by the item's registry record file (step 52); of that record
only the N.B. changes, to the counts in this README. Human visual
check: Pending human RA.**

**No live item is superseded by this filing.** The order has no live
per-genus registry items: the verified live census of Dec 12, 2026
(FILING_PLAN.md §0/§1) records none for Proboscidea, and a column-J
census of the AddON base on Dec 14, 2026 confirms that neither
`Nowak__1999_Elephas` nor `Nowak__1999_Loxodonta` (both candidate
genus names checked) and no `Nowak__1999_Proboscidea` row stands in
the item registry (AddON table). This item is a pure first registration of the
current builds; no SUPERSEDED entry is recorded for this order.
The genus folded in by the 2026-12-18 revision (Mammuthus) was
likewise never registered as a per-genus item; that revision is
recorded by a new disposition record and decision-history entry
(2026-12-18) noting that it supersedes the item's as-filed state.

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was applied during concatenation: **one row
is remapped** — the Loxodonta "clan" of associated herds (about
50–200), which the build carries on `GroupSize`, the clan being an
association of herds rather than a social group. The remap is an
assembly-level standardisation only: the Loxodonta audit build keeps
its as-built `GroupSize` form and its README records the reasoning
for it. After the remap, 9 rows stand on `SocialGroupSize` and no
`GroupSize` or `GroupSize_max` row stands. The Mammuthus build
folded in by the 2026-12-18 revision carries no `GroupSize` row,
so the remap does not fire for it.

## Assembly

Scripted concatenation of the 3 genera's current builds (no genus
in this order is versioned) in the book's printed order — by first
printed page from the snapshot heading locators, no tie arising:

- Elephas, pp. 994–998 — 38 rows.
- Loxodonta, pp. 998–1004 — 36 rows.
- Mammuthus, pp. 1004–1006 — 12 rows.

The 2026-12-18 revision assembles by scripted insertion into the
filed item: the Mammuthus build's rows, snapshot sections, species
key rows and definitions rows are inserted at the genus's printed
place (last in the order), and every filed row stands
byte-preserved in content and order (verified programmatically;
see Verification).

The assembler and checks live in `Nowak_1999_Proboscidea_snapshot.R`
and `Nowak_1999_Proboscidea.R` beside this README (re-runnable); the
per-genus builds remain the audit layer.

## Verification (base run Dec 14, 2026; revision checks run Dec 18, 2026, and passing)

- **Row total:** 86 built rows = the sum of the 3 genera's verified
  counts, matched genus by genus, not just in aggregate (reader
  check 1). The 2 original genera reconcile **exactly** with the
  Dec 12, 2026 tally (2 genera, 74 rows), and FILING_PLAN.md §1
  agrees; no tally adjustment arises for them. The 12 Mammuthus
  rows are new coverage of an account the tally never counted (the
  completeness audit of Dec 17, 2026 found the account missing from
  the corpus), so no tally figure exists for them.
- **Population-form check:** every one of the 86 rows' qualifiers
  begins with the `population form:` segment — **0 failures in all
  3 genera**, so no genus in this order needs the §5.2 retrofit.
  Population form: wild 80, domestic 2, unspecified 4; captivity:
  unspecified 68, free-ranging 14, captive 4.
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader
  check 3). One tuple repeats **within** Elephas: the two Dittrich
  (1966) `GestationLen_d` rows, both NA/NA — the male-calf series
  ("615–68 days", 32 births) and the female-calf series
  ("628–68 days", 17 births), two distinct statements carried
  unmerged as printed (see the Elephas build README).
- **Snapshot:** 37 sections; the merged snapshot's section texts are
  token-identical to the concatenation of the 3 frozen per-genus
  snapshots (7,361 tokens, sequence-identical: the base 5,582 plus
  the Mammuthus build's 1,779, itself token-identical to its filed
  page-image transcription). The revision's checks were mirrored in
  Python (no R interpreter is available in the build environment):
  the mirrored reader reproduces the revised item CSV from the 3
  per-genus builds row-for-row, and the mirrored snapshot script
  reproduces the revised snapshot likewise; the revised `.R`
  scripts carry the same checks for the filing environment. The
  base assembly's own verification stands as recorded at filing
  (the snapshot script re-run reported "unchanged", and the reader
  regenerated the item CSV byte-identically, md5
  aa8902856fa4ebe1de66d7daa46c3f2a across the assembler's output
  and the reader run). The step-48 redacted twin was regenerated
  for the revised snapshot by the calibrated twin generator (it
  reproduces the filed twin byte-for-byte from the base unredacted
  snapshot); the revised twin's 37 redaction tokens all audit
  against the revised original, and a second generator run is
  byte-identical.
- **Scope:** all 86 rows stand at species scope, as built (the two
  living accounts are monotypic in living species and state their
  figures at species scope throughout; every Mammuthus figure names
  a species). All 86 rows data_role = secondary.

## Assembly findings

1. **The item-column projection fired for both genera.** Both builds
   stand in a 13-column variant of the item layout carrying two
   constant columns beyond the standard 11: the item name (Elephas:
   `item` = "Nowak_1999_Elephas"; Loxodonta: `item_id` =
   "Nowak_1999_Loxodonta") and `source_locator` (the account
   locator, constant within each genus: "Nowak 1999, Elephas
   account, pp. 994-998" / "Nowak 1999, Loxodonta account,
   pp. 998-1004"). The assembler verified each constant, logged it,
   and projected the rows onto the standard 11 columns by name; no
   value, qualifier or citation was altered.
2. **No snapshot-column variant fired.** Both builds carry the
   standard (section, locator, section_text) snapshot layout.
3. **Species keys:** both keys stand in the standard four-column
   format (species_as_printed, species_harmonised, match_level,
   note); the merged key holds 11 rows (Elephas 6, Loxodonta 5; 21 rows
   after the 2026-12-18 revision — Assembly finding 6). No key row
   needed the unquoted-comma recovery.
4. **Definitions:** Loxodonta carries definitions in the exemplar
   10-column format; the merged definitions file holds its 11
   de-duplicated rows. **Elephas's definitions file stands in an
   older 4-column format (column, definition, unit, notes) and is
   excluded from the merge** under the established handling for
   non-exemplar definitions files; it remains in the audit layer,
   and the columns it documents are the same standard 11 the
   Loxodonta rows document. (The merged file holds 22 rows after
   the 2026-12-18 revision — Assembly finding 6.) No definitions row needed the
   unquoted-comma recovery parse.
5. **BOM:** both snapshot CSVs and the Elephas item CSV carry a
   UTF-8 BOM; the Loxodonta item CSV and both keys and definitions
   files carry none. Reads normalised on the BOM; outputs follow
   the repo convention (BOM on the item CSV, snapshot and public
  TSV; none on the key and definitions).
6. **The 2026-12-18 revision (Mammuthus).** The Mammuthus build
   stands in the standard 11-column item layout, so no by-name
   projection fires for it; its snapshot and species key stand in
   the standard layout, and its definitions stand in the exemplar
   10-column format and are merged (the merged definitions file
   holds 22 de-duplicated rows from the 2 exemplar-format genera,
   Loxodonta and Mammuthus; Elephas's non-exemplar definitions
   remain excluded, as at filing). One interaction is recorded:
   the Elephas block of the merged species key already carries a
   `Mammuthus` row at `not_used`, written for the Elephas account
   (where the genus is named only in a taxonomy suggestion and no
   figure stands under it); that row documents the Elephas account
   and stands as filed, and the Mammuthus block adds the genus's
   own 10 key rows, including its genus row. The human pass may
   wish to annotate the Elephas-block row; it is not altered here,
   the revision being a pure insertion.

## Open flags carried from the builds (not resolved by this assembly)

- **Loxodonta — the continuation / capture-gap flag (standing).**
  The Loxodonta build header (its snapshot script) records that the
  first capture pass's continuation of the status passage — from
  the CITES-ban sentences onward — was unreliable (it included a
  closing paragraph that does not exist in the book, a wrong
  population figure, a wrong citation and a garbled sentence) and
  was replaced by a strict re-read of pp. 1002–1004 on Dec 9, 2026.
  One short stretch between the ivory paragraph (bottom of
  p. 1002) and the verified ending — which begins with the
  Douglas-Hamilton (1987) sentence running from the bottom of
  p. 1002 onto p. 1003 — was not reliably captured: the exact
  sentences there stand in neither the status block nor the ending
  block of the snapshot, and the transcription's bracketed note
  stands in the ending block in their place. **No figure is
  affected**: no extracted row comes from pp. 1001–1004 at all (the
  gap is in status prose — population sizes, trade tonnages and
  kill rates, none of them traits). The flag is surfaced here, not
  resolved: the human RA should capture the missing sentences from
  the page images and reconcile the snapshot deliberately (the
  freeze rule will stop an unexamined replacement).
- **Loxodonta — printed oddity kept as printed.** The anatomy
  paragraph's nail sentence ("usually 21, five on each forefoot and
  four on each hind foot") stands verbatim in the snapshot; the
  per-foot counts sum to 18, not 21. No figure is extracted from
  the sentence; the discrepancy is flagged for the human RA in the
  build README.
- **Elephas — page pinning (Tamias-class caveat).** The filed
  Elephas transcription marks no internal page turn inside the
  account body, so rows are stamped at the page of the paragraph
  they stand in, as filed (taxonomy and description p. 994; ecology
  and social p. 996; reproduction p. 997). Pinning the internal
  turns at human RA would change only `source_page` on affected
  rows.
- **Text reuse between the two accounts.** Several herd/musth
  sentences in Loxodonta closely parallel the Elephas account
  (Nowak reuses text between the two accounts). Each item section
  here is built from its own account's text as printed; the merge
  should not treat the parallel sentences as independent
  corroboration (recorded in the Loxodonta build README).
- **The trinomial and merge alternatives stand as built.** The
  Loxodonta rows taken from Kingdon's (1979) size table stand under
  the printed trinomials (*L. a. africana*, *L. a. cyclotis*) at
  species scope, flagged in the species key for the merge; the
  Elephas account-basis and compressed-range alternatives are
  recorded in the Elephas build README. Assembly carries all of
  these unchanged.
- **Mammuthus — the new build's flags (2026-12-18).** Two printed
  ranges are compressed as printed and stand NA/NA on the Elephas
  Dittrich handling (typical male *M. imperator* "360–90 cm";
  female *M. primigenius* "230–50 cm"), their compressed readings
  recorded in the qualifiers for RA confirmation against the page
  images. The *M. primigenius* maximum longevity stands as one row
  at the cited estimates' "up to 80 years", with Haynes's doubt
  (60–65 years) recorded in the qualifier rather than as a second
  row; the *M. exilis* gestation is Roth's (1992) prediction,
  carried as such. All are recorded in full in the Mammuthus build
  README. Separately, the species-key interaction of Assembly
  finding 6 (the Elephas block's `Mammuthus` not_used row) is
  flagged here for the human pass.

## Judgement calls carried from the per-genus builds (not re-litigated)

Each genus's own README (in its build folder, the audit layer)
records its judgement calls, merge-alignment divergences and
human-check lists in full; assembly carries them into this item
unchanged. The only order-level calls made at assembly are the
§6.3 remap (Decisions applied, above) and the by-name projection
(Assembly findings 1, above); no same-page sequence call arises in
this order among the original builds. The 2026-12-18 revision's
only order-level act is the insertion itself (with the §6.3 remap
verified not to fire for the new build). The Mammuthus build's
judgement calls (the Wrangel population split, the compressed
ranges, the predicted gestation, the longevity treatment, the
sentence-end citation) are recorded in its README and carried into
this item unchanged.

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Elephas | elephas | p. 994 | 38 |
| Loxodonta | loxodonta | p. 998 | 36 |
| Mammuthus | mammuthus | p. 1004 | 12 |
| **Total** | **3 genera** |  | **86** |

## Files

- `Nowak_1999_Proboscidea.csv` — the item table (86 rows).
- `Nowak_1999_Proboscidea_snapshot.csv` — the merged snapshot
  (37 sections).
- `Nowak_1999_Proboscidea.R` — the order reader (regenerates the
  item table from the per-genus builds; in-memory checks 1–3).
- `Nowak_1999_Proboscidea_snapshot.R` — the order snapshot script.
- `reference_tables/Nowak_1999_Proboscidea_definitions.csv` — 22
  merged definitions rows (Loxodonta and Mammuthus; Elephas's
  definitions stand in a non-exemplar format and remain in the
  audit layer — see Assembly findings 4 and 6).
- `reference_tables/Nowak_1999_Proboscidea_species_key_proposed.csv`
  — the merged species key (21 rows).
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Proboscidea.tsv`
  — a tab-delimited rendering of the identical table (parsed tables
  verified identical).
