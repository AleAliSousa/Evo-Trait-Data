# Nowak_1999_Lagomorpha — order item

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — LAGOMORPHA, vol. 2, printed
pp. 1717–1738. DOI 10.56021/9780801857898. All rows data_role = secondary.

**Status: assembled for filing on Dec 14, 2026 under FILING_PLAN.md §2
(per-order filing grain, decided Dec 12, 2026), as amended Dec 14, 2026:
filing is AddON-only, so this item is registered by a new row in
`__ReadMeAddON.xlsx` (row 103). All order PRs are held until step 49
(the verbatim-text move) is done; this item is staged locally only.
Human visual check: Pending human RA.**

**No live item is superseded by this filing.** The order has no live
per-genus registry items: the verified live census of Dec 12, 2026
(FILING_PLAN.md §0/§1) records none for Lagomorpha, and a column-J
census of the AddON base on Dec 14, 2026 confirms that no
Lagomorpha-genus row (all thirteen candidate genus names checked,
including Caprolagus and Poelagus) and no `Nowak__1999_Lagomorpha`
row stands in `__ReadMeAddON.xlsx`. This item is a pure first
registration of the current builds; no SUPERSEDED entry is recorded
for this order.

**Two genera of the order have no build and are not part of this
item.** Caprolagus and Poelagus stand in the printed sequence between
Oryctolagus (which ends on p. 1731, "where Poelagus follows on the
same page") and Lepus (whose heading stands on p. 1733 immediately
below the Caprolagus photograph caption), but neither genus has been
built: both stand on the master checklist only as pending Tier 2 rows
with no page span recorded. They are outstanding build work — the
Ornithorhynchus position in the Monotremata filing — not nil returns
and not genera absent from the book.

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was applied during concatenation: **one row
carries the `GroupSize` form (Oryctolagus) and is remapped**, so
`SocialGroupSize` stands at 2 rows (Romerolagus as built, Oryctolagus
remapped); no `GroupSize`, `GroupSize_max` or `SocialGroupSize_max`
row stands. The per-genus audit builds keep their as-built forms in
any case.

## Assembly

Scripted concatenation of the 11 genera's current builds (no genus in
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

No judgement call was needed: both sequences are settled by layout
records in the builds themselves. The assembler and checks live in
`Nowak_1999_Lagomorpha_snapshot.R` and `Nowak_1999_Lagomorpha.R`
beside this README (re-runnable); the per-genus builds remain the
audit layer.

## Verification (all run Dec 14, 2026, and passing)

- **Row total:** 192 built rows = the sum of the 11 genera's verified
  counts, matched genus by genus, not just in aggregate (reader
  check 1). The total reconciles **exactly** with the Dec 12, 2026
  tally (11 genera, 192 rows), and FILING_PLAN.md §1 agrees; no tally
  adjustment arises in this order.
- **Population-form check:** every one of the 192 rows' qualifiers
  begins with the `population form:` segment — **0 failures in all 11
  genera**, so no genus in this order needs the §5.2 retrofit.
  Population form: wild 180, unspecified 10, domestic 2 (both
  Oryctolagus, the domestic-rabbit account); captivity: unspecified
  104, free-ranging 84, captive 4.
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader
  check 3). One tuple repeats within a genus: *Ochotona princeps*
  LittersPerYear 2–2 stands twice, as two distinct statements of the
  account — the Alberta field study (Millar 1972, 1974) and Smith
  1981a's synthesis statement that all populations of the species
  have two litters annually, which the account sets against the
  early California reports (3–4, Millar 1973) standing between them.
  All three rows stand as printed, unmerged, per the build.
- **Snapshot:** 84 sections; the merged snapshot's section texts are
  token-identical to the concatenation of the 11 frozen per-genus
  snapshots (13,636 tokens, sequence-identical). The snapshot script
  re-run reports "unchanged", and the reader regenerates the item CSV
  byte-identically (md5 e86f32e10c8276acb6775bb7b3c118ce across the
  assembler's output and the reader run).
- **Scope:** 170 rows at species scope, 22 at genus scope, as built.
  All 192 rows data_role = secondary.

## Assembly findings

1. **No item-column variant fired.** All 11 builds stand in the
   standard 11-column item layout, so the assembler's by-name
   projection (the Manis case in the Pholidota filing) did not fire
   and no columns were dropped or renamed.
2. **No snapshot-column variant fired.** All 11 builds carry the
   standard (section, locator, section_text) snapshot layout.
3. **Species keys:** 10 of the 11 keys stand in the standard
   four-column format (species_as_printed, species_harmonised,
   match_level, note); Brachylagus's key names its second column
   `harmonised_name` and was mapped onto the standard layout by
   name. The merged key holds 89 rows. No key row needed the
   unquoted-comma recovery.
4. **Definitions:** 10 of the 11 genera carry definitions in the
   exemplar 10-column format; the merged definitions file holds 119
   de-duplicated rows from those 10. Brachylagus's definitions file
   uses a trait / definition / unit / applies_to schema and is
   excluded from the merge, remaining in the audit layer. No
   definitions row needed the unquoted-comma recovery parse. The
   merged Oryctolagus rows carry Source Notes in the build's own
   reader-mechanics wording ("Reader: add() calls …") rather than
   the "Genus <GENUS> account" form, as built.
5. **BOM:** all 11 snapshot CSVs carry a UTF-8 BOM, as do the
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

## Genera with accounts in the book but no build (outstanding work)

Caprolagus and Poelagus (see the head of this README): the book
prints accounts for both, standing between Oryctolagus and Lepus,
but no build exists for either genus and neither stands in the
Dec 12, 2026 tally. When they are built, this item gains their rows
by re-assembly; until then the item covers the 11 built genera.

## Judgement calls carried from the per-genus builds (not re-litigated)

Each genus's own README (in its build folder, the audit layer)
records its judgement calls, merge-alignment divergences and
human-check lists in full; assembly carries them into this item
unchanged. The order-level calls made or confirmed at assembly are
the two same-page sequences (Assembly, above) and the §6.3 remap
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
| Lepus | lepus | p. 1733 | 45 |
| **Total** | **11 genera** |  | **192** |

## Files

- `Nowak_1999_Lagomorpha.csv` — the item table (192 rows).
- `Nowak_1999_Lagomorpha_snapshot.csv` — the merged snapshot
  (84 sections).
- `Nowak_1999_Lagomorpha.R` — the order reader (regenerates the
  item table from the per-genus builds; in-memory checks 1–3).
- `Nowak_1999_Lagomorpha_snapshot.R` — the order snapshot script.
- `reference_tables/Nowak_1999_Lagomorpha_definitions.csv` — 119
  merged definitions rows (10 exemplar-format genera).
- `reference_tables/Nowak_1999_Lagomorpha_species_key_proposed.csv`
  — the merged species key (89 rows).
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Lagomorpha.tsv`
  — a tab-delimited rendering of the identical table (parsed tables
  verified identical).
