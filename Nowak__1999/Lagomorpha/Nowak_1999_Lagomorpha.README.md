# Nowak_1999_Lagomorpha — order item (REVISED 2026-12-17)

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — LAGOMORPHA, vol. 2, printed
pp. 1717–1738. DOI 10.56021/9780801857898. All rows data_role = secondary.

**Status: REVISED on Dec 17, 2026. This set supersedes the item as
filed in PR #19 (Dec 16, 2026; 11 genera, 192 rows) by folding in the
two remaining genus builds, Caprolagus and Poelagus (built
2026-12-17, 5 rows each). The revised item covers all 13 genera of
the order with accounts in the book: 202 rows, 97 snapshot sections.
The revision is staged locally only; no PR has been opened for it.
The registry row is unchanged (`__ReadMeAddON.xlsx` row 103); its
N.B. is updated to the revised counts in the staged workbook.
Human visual check: Pending human RA.**

**No live item is superseded by this filing or by the revision.** The
order has no live per-genus registry items: the verified live census
of Dec 12, 2026 (FILING_PLAN.md §0/§1) records none for Lagomorpha,
and a column-J census of the AddON base on Dec 14, 2026 confirms that
no Lagomorpha-genus row (all thirteen candidate genus names checked,
including Caprolagus and Poelagus) and no `Nowak__1999_Lagomorpha`
row other than this item's stands in the item registry (AddON table). The two
new builds were never registered as per-genus items, so nothing is
superseded by folding them in; the revision is recorded as a new
decision-history entry (2026-12-17) in
`_SOURCE_DISPOSITION_REGISTER.md`, referencing the original filing
(PR #19).

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was applied during concatenation: **one row
carries the `GroupSize` form (Oryctolagus) and is remapped**, so
`SocialGroupSize` stands at 2 rows (Romerolagus as built, Oryctolagus
remapped); no `GroupSize`, `GroupSize_max` or `SocialGroupSize_max`
row stands. Neither new build carries a GroupSize form (Caprolagus's
pairing statement stands on no row — see its README), so the remap
count is unchanged by the revision. The per-genus audit builds keep
their as-built forms in any case.

## Assembly

Scripted concatenation of the 13 genera's current builds (no genus in
this order is versioned) in the book's printed order — by first
printed page from the snapshot heading locators, with the two
same-page sequences resolved from the builds' own layout records:

- **p. 1723 — Pronolagus before Nesolagus before Romerolagus.**
  Pronolagus's heading stands in the left-hand column of p. 1723,
  immediately after Bunolagus ends, and its prose ends in the
  right-hand column; Nesolagus stands in the right-hand column
  "immediately after Pronolagus ends in the same column" and
  "Romerolagus follows at the foot of the same column"; Romerolagus's
  heading stands in the right-hand column of p. 1723, near the foot,
  "immediately after Nesolagus".
- **p. 1726 — Brachylagus before Sylvilagus.** Brachylagus's heading
  stands at the foot of the left-hand column of p. 1726, immediately
  after Romerolagus ends, and its account ends in the right-hand
  column "immediately before the Sylvilagus heading on the same
  page"; Sylvilagus's heading stands at the foot of the right-hand
  column of p. 1726, "immediately after Brachylagus ends".
- **p. 1731 — Poelagus before Caprolagus.** Oryctolagus ends on
  p. 1731; Poelagus's heading and whole account stand in the
  right-hand column of the same page, and the Caprolagus heading
  stands on the same page immediately after Poelagus ends (both
  builds' transcription records). Caprolagus's text ends on p. 1732
  and Lepus follows on p. 1733, below the Caprolagus photograph
  caption.

No judgement call was needed: all three sequences are settled by
layout records in the builds themselves. The assembler and checks
live in `Nowak_1999_Lagomorpha_snapshot.R` and
`Nowak_1999_Lagomorpha.R` beside this README (re-runnable); the
per-genus builds remain the audit layer. The revision assembly is
additionally recorded, with its verification output, in the revision
staging notes (`order-items/lagomorpha-revision/REVISION_NOTES.md`
in the build workspace).

## Verification (original filing run Dec 14, 2026; revision run Dec 17, 2026)

- **Row total:** 202 built rows = the sum of the 13 genera's verified
  counts, matched genus by genus, not just in aggregate (reader
  check 1). The 11 original genera reconcile **exactly** with the
  Dec 12, 2026 tally (192 rows), and FILING_PLAN.md §1 agrees; the
  two 2026-12-17 builds add 5 rows each. No tally adjustment arises
  in this order; the tally is extended by the two new builds, not
  corrected.
- **Population-form check:** every one of the 202 rows' qualifiers
  begins with the `population form:` segment — **0 failures in all 13
  genera**, so no genus in this order needs the §5.2 retrofit.
  Population form: wild 190, unspecified 10, domestic 2 (both
  Oryctolagus, the domestic-rabbit account); captivity: unspecified
  112, free-ranging 86, captive 4.
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader
  check 3), the two new genera included. One tuple repeats within a
  genus: *Ochotona princeps* LittersPerYear 2–2 stands twice, as two
  distinct statements of the account — the Alberta field study
  (Millar 1972, 1974) and Smith 1981a's synthesis statement that all
  populations of the species have two litters annually, which the
  account sets against the early California reports (3–4, Millar
  1973) standing between them. All three rows stand as printed,
  unmerged, per the build.
- **Snapshot:** 97 sections; the merged snapshot's section texts are
  token-identical to the concatenation of the 13 frozen per-genus
  snapshots (14,471 tokens, sequence-identical). The filed item's 84
  sections stand unchanged inside it, in order; the 13 new sections
  (Poelagus 6, Caprolagus 7) are inserted between the Oryctolagus and
  Lepus blocks. The snapshot's step-48 redacted twin was regenerated
  for the revision (97 tokens audited, 97/97 passed; the checker's
  R10 scan tests 97 cells, 0 bad).
- **Scope:** 180 rows at species scope, 22 at genus scope, as built.
  All 202 rows data_role = secondary.

## Assembly findings

1. **No item-column variant fired.** All 13 builds stand in the
   standard 11-column item layout, so the assembler's by-name
   projection (the Manis case in the Pholidota filing) did not fire
   and no columns were dropped or renamed.
2. **No snapshot-column variant fired.** All 13 builds carry the
   standard (section, locator, section_text) snapshot layout.
3. **Species keys:** 11 of the 13 keys stand in the standard
   four-column format (species_as_printed, species_harmonised,
   match_level, note); Brachylagus's key names its second column
   `harmonised_name` and was mapped onto the standard layout by
   name. The merged key holds 97 rows. No key row needed the
   unquoted-comma recovery.
4. **Definitions:** 12 of the 13 genera carry definitions in the
   exemplar 10-column format; the merged definitions file holds 141
   de-duplicated rows from those 12. Brachylagus's definitions file
   uses a trait / definition / unit / applies_to schema and is
   excluded from the merge, remaining in the audit layer. No
   definitions row needed the unquoted-comma recovery parse. The
   merged Oryctolagus rows carry Source Notes in the build's own
   reader-mechanics wording ("Reader: add() calls …") rather than
   the "Genus <GENUS> account" form, as built.
5. **BOM:** all 13 snapshot CSVs carry a UTF-8 BOM, as do the
   Brachylagus and Sylvilagus item CSVs; the other item CSVs,
   species keys and definitions files carry none. Reads normalised
   on the BOM; outputs follow the repo convention (BOM on the item
   CSV, snapshot and public TSV; none on the key and definitions).

## Open flags carried from the builds (not resolved by this assembly)

- **Compressed ranges: the two handlings stand side by side in this
  one item.** *Ochotona princeps* body mass prints "113–80 grams"
  (Burt and Grossenheider 1976); the build carries the EXPANDED
  bounds 113–180 under the abbreviated-range handling of the built
  Macropus rows, disclosed in the row's qualifier. Against that,
  Brachylagus head-and-body "about 215–75 mm" and *Lepus arcticus*
  male home range "116–55 ha." (Hearn, Keith, and Rongstad 1987)
  both stand NA/NA under the Cerdocyon discipline, their compressed
  readings (215–275 mm; 116–155 ha.) recorded in the builds for
  merge but NOT carried. The merge step should align the two
  handlings; each heads its build's human-RA check list.
- **Romerolagus page stamps (Tamias-class caveat).** The eight
  natural-history rows stand in the paragraph that follows the
  photograph caption at the foot of p. 1725; the filed transcription
  carries no marker at the internal p. 1725/1726 turn, so the rows
  are stamped 1725 as filed and the caveat is recorded in each row's
  qualifier. If the human check pins the turn, only those rows'
  `source_page` can change.
- **Pronolagus's "what follows" line conflicts with the other two
  builds.** The Pronolagus README says its prose ends in the
  right-hand column of p. 1723 and "*Oryctolagus* follows"; the
  Nesolagus and Romerolagus records agree that Nesolagus follows
  Pronolagus in that column and Romerolagus follows Nesolagus. The
  two agreeing records govern the printed order used here; the
  Pronolagus line stands uncorrected in its build.
- **Tier 4 scaffolds built as printed — checklist annotations owed.**
  Prolagus (p. 1720), Pentalagus (pp. 1721–1722) and Nesolagus
  (p. 1723) stand on the master checklist only as Tier 4
  screening-only scaffolds flagged "NOT verified against Nowak
  1999", but the book prints a full account for each, so the items
  are built as printed (the Dusicyon precedent). Checklist
  annotations recording the verified page spans are owed in the §4
  annotation pass. No family discrepancy for any of the three.
- **Brachylagus, the printed initial "S."** The account's first
  sentence names the species "S. idahoensis", the book's slip; the
  built rows stand under the full binomial *Brachylagus
  idahoensis* formed from the heading's genus name and the printed
  epithet (the Kerodon handling), with the printed abbreviated form
  recorded in the species key. The merge alternative (re-keying the
  eight rows to "S. idahoensis") is recorded in the build and not
  recommended there.
- **Lepus, the reciprocal density.** "around 1/2 ha." is converted
  to 0.5 n/ha on `PopulationDensity_n_per_ha` and stands under each
  of the two species the sentence names (*L. timidus* and
  *L. europaeus*), the printed form preserved in `value_as_printed`
  and the conversion disclosed in both qualifiers; the
  paragraph-level attribution alternative is recorded in the build.
- **Sylvilagus placement records.** The build brief named a
  transcription and page span (pp. 1731–1738) that do not exist on
  disk; that span is the Caprolagus / Poelagus / Lepus text. The
  build follows the disk transcription (pp. 1726–1729) and the three
  agreeing placement records (checklist, worklist, capture
  inventory), as recorded in the build's README.
- **Caprolagus, the home-range mean forms (new in the revision).**
  Bell 1986's home ranges are printed means carried on the plain
  sex-specific m2 forms (`HomeRange_male_m2` / `HomeRange_female_m2`),
  the mean disclosed in both qualifiers; the merge alternative
  (coined `HomeRange_mean_*_m2` forms) is recorded in the build's
  README and not taken there.

## Judgement calls carried from the per-genus builds (not re-litigated)

Each genus's own README (in its build folder, the audit layer)
records its judgement calls, merge-alignment divergences and
human-check lists in full; assembly carries them into this item
unchanged. The order-level calls made or confirmed at assembly are
the three same-page sequences (Assembly, above) and the §6.3 remap
(Decisions applied, above — one row remapped).

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Ochotona | ochotona | p. 1717 | 41 |
| Prolagus | prolagus | p. 1720 | 1 |
| Pentalagus | pentalagus | p. 1721 | 6 |
| Bunolagus | bunolagus | p. 1722 | 9 |
| Pronolagus | pronolagus | p. 1723 | 6 |
| Nesolagus | nesolagus | p. 1723 | 2 |
| Romerolagus | romerolagus | p. 1723 | 10 |
| Brachylagus | brachylagus | p. 1726 | 8 |
| Sylvilagus | sylvilagus | p. 1726 | 44 |
| Oryctolagus | oryctolagus | p. 1729 | 20 |
| Poelagus | poelagus | p. 1731 | 5 |
| Caprolagus | caprolagus | p. 1731 | 5 |
| Lepus | lepus | p. 1733 | 45 |
| **Total** | **13 genera** |  | **202** |

## Files

- `Nowak_1999_Lagomorpha.csv` — the item table (202 rows).
- `Nowak_1999_Lagomorpha_snapshot.csv` — the merged snapshot in its
  step-48 redacted-twin form (97 sections); the unredacted original
  is lodged with the revision set under `_sources_bound/`.
- `Nowak_1999_Lagomorpha.R` — the order reader (regenerates the
  item table from the per-genus builds; in-memory checks 1–3).
- `Nowak_1999_Lagomorpha_snapshot.R` — the order snapshot script.
- `reference_tables/Nowak_1999_Lagomorpha_definitions.csv` — 141
  merged definitions rows (12 exemplar-format genera).
- `reference_tables/Nowak_1999_Lagomorpha_species_key_proposed.csv`
  — the merged species key (97 rows).
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Lagomorpha.tsv`
  — a tab-delimited rendering of the identical table (parsed tables
  verified identical).
