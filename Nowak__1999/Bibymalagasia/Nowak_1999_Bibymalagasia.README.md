# Nowak_1999_Bibymalagasia — order item (FIRST FILING, staged 2026-12-17)

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — BIBYMALAGASIA, vol. 2, printed
p. 1050. DOI 10.56021/9780801857898. All rows data_role = secondary.

**Status: FIRST FILING of a previously unfiled order, staged locally
only; no PR has been opened for it. Bibymalagasia has NO filed order
item — there is nothing to revise. The book places the order's only
genus, *Plesiorycteropus*, in its own order Bibymalagasia (family
Plesiorycteropodidae), following MacPhee (1994) — NOT in
Tubulidentata, where it was usually placed before. This item is the
order's whole content: 1 genus, 2 rows, 7 snapshot sections. The
registry row is staged PROVISIONALLY as a fresh append
(`__ReadMeAddON.xlsx` row 115, after row 114,
`Nowak__1999_Primates`); Michael is changing the registry entirely
and registration steps are awaiting his record-file brief (see the
staging notes). Human visual check: Pending human RA.**

**No live item is superseded by this filing.** The genus was never
registered as a per-genus item and no `Nowak__1999_Bibymalagasia`
row stands in the filed AddON base (verified by a column-J census
of the base workbook, Dec 17, 2026), so nothing is superseded and
no SUPERSEDED entry is recorded; the filing is recorded as a new
decision-history entry (2026-12-17) in
`_SOURCE_DISPOSITION_REGISTER.md` (draft in `register_entries.md`
in the staging folder, with the "PR #___" placeholder).

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was applied during assembly: **the remap
fired 0 times** — the build carries no `GroupSize` or
`GroupSize_max` row (both rows are `AdultBodyMass_kg`) and no
`SocialGroupSize` row stands. The per-genus audit build keeps its
as-built form in any case.

## Assembly

Scripted assembly of the order's single verified genus build (no
genus in this order is versioned). The genus stands alone in its
order on p. 1050: the *Orycteropus* account (Tubulidentata) precedes
it in the book (pp. 1047–1049) and the "Order Artiodactyla" heading
follows on p. 1051. No same-page sequence arises. The assembler and
checks live in `Nowak_1999_Bibymalagasia_snapshot.R` and
`Nowak_1999_Bibymalagasia.R` beside this README (re-runnable); the
per-genus build remains the audit layer. The assembly is
additionally recorded, with its verification output, in the staging
notes (`order-items/bibymalagasia-filing-staging/REVISION_NOTES.md`
in the build workspace).

## Verification (run Dec 17, 2026)

- **Row total:** 2 built rows = the single genus's verified count,
  matched genus by genus (reader check 1).
- **Population-form check:** every one of the 2 rows' qualifiers
  begins with the `population form:` segment — **0 failures**, so
  no §5.2 retrofit is needed. Population form: wild 2; captivity:
  unspecified 2 (the genus is an extinct subfossil form known only
  from skeletal remains; no living population exists whose
  captivity could be labelled).
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated (reader check 3).
- **Snapshot:** 7 sections; the snapshot's section texts are
  token-identical to the filed page-image transcription
  (**798 tokens, sequence-identical** — the build's own
  token-compare, `plesiorycteropus/work/token_compare.py`). The
  snapshot's step-48 redacted twin was generated for this filing
  with the generator calibrated against a filed twin from the
  workspace's own pr-set copies (it reproduces the filed Xenarthra
  twin byte-for-byte); the twin's tokens were audited 7/7.
- **Scope:** 2 rows at species scope, 0 at genus scope, as built.
  All 2 rows data_role = secondary.
- **Public TSV:** a tab-delimited rendering of the identical table
  (parsed tables verified identical).
- **R scripts:** the order reader and snapshot script were run
  with Rscript in a mirrored temp tree: checks 1–3 all pass, the
  reader's regenerated item CSV is byte-identical to the staged
  item CSV, and the snapshot script's output is byte-identical to
  the unredacted snapshot.

## Assembly findings

1. **No item-column variant fired.** The build stands in the
   standard 11-column item layout, so the assembler's by-name
   projection did not fire and no columns were dropped or renamed.
2. **No snapshot-column variant fired.** The build carries the
   standard (section, locator, section_text) snapshot layout.
3. **Species key:** the build's key stands in the standard
   four-column format; the merged key holds 4 rows (the genus row,
   both listed species, and *Orycteropus* as not_used).
4. **Definitions:** the single genus carries definitions in the
   exemplar 10-column format; the merged definitions file holds
   11 de-duplicated rows from that genus.
5. **BOM:** the build's snapshot CSV and item CSV carry a UTF-8
   BOM; the species key and definitions files carry none. Reads
   normalised on the BOM; outputs follow the repo convention (BOM
   on the item CSV, snapshot and public TSV; none on the key and
   definitions).

## Open flags carried from the build (not resolved by this assembly)

- **The genus is absent from all three cross-check sources.** The
  build's cross-source checks (held PanTHERIA WR05, AnAge build
  2009 and Ernest 2003 items; full record in the build's
  `work/cross_checks.md`, local only) record three nils: no source
  carries either species, so there is nothing to agree or disagree
  with the two built mass estimates. The absences are the sources',
  and are consistent with the genus's subfossil status.
- **Skull length is not a target variable (the build's headline
  deliberate absence).** "Its skull is estimated to have averaged
  about 100 mm in length" is the account's one genus-level
  measurement; skull length is not among the extraction guide's 31
  target variables and it is not a head-body length, so no
  `HeadBodyLen_mm` row is built from it.
- **The whole life-history variable set is absent — by the nature
  of the material.** The genus is known only from skeletal remains
  and the account prints no gestation, litter size, home range,
  group size or other life-history figure. This is **not a nil
  return** — two target values stand — but every other target
  variable's absence is recorded explicitly in the build README.
- **The extinction date and the site count are not variables.**
  "…probably led to the extinction of Plesiorycteropus about 1,000
  years ago" is a historical date, and *P. madagascariensis* "known
  by skeletal remains from 12 sites in Madagascar" is a collection
  record; both stand on no row.
- **Diet and behaviour prose.** The suggested soft, possibly
  insectivorous diet, the myrmecophagy inference and the digging
  and limited-climbing suggestions are inferences from skeletal
  morphology, stated as suggestions in the account itself; no
  diet-breadth count, trophic code or activity category is coined
  from them.

## Judgement calls carried from the per-genus build (not re-litigated)

The genus's own README (in its build folder, the audit layer)
records its judgement calls in full; assembly carries them into
this item unchanged. Headlines: the item's only rows are the two
estimated masses, both at species scope on `AdultBodyMass_kg` in
kilograms as printed, with the account's hedges preserved; both
rows are estimates from skeletal remains and are labelled as such;
MacPhee (1994) stands in `nowak_source` on both rows (the account
states its information was taken from that study — the report-frame
handling); population form wild ×2 and captivity unspecified ×2;
no coinages.

## Provenance

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Plesiorycteropus | plesiorycteropus | p. 1050 | 2 |
| **Total** | **1 genus** |  | **2** |

- Source build: `plesiorycteropus/` — built 2026-12-17 under the
  backlog programme from the banked page-image transcription
  (`transcriptions/Plesiorycteropus_pp1050.md`), captured the same
  day in the missing-account capture round (the account is named
  in the *Orycteropus* account on p. 1048 and in the index as
  "Plesiorycteropus, 1048, 1050"). The account was read through the
  Internet Archive "Search inside" BookReader page image of
  p. 1050; the page image governs over the viewer's text layer.
- Who read the values: AI assistant (Buddy), 2026-12-17, from the
  filed transcription of the BookReader page image.
- Human visual check of snapshot: **Pending human RA**.

## Files

- `Nowak_1999_Bibymalagasia.csv` — the item table (2 rows).
- `Nowak_1999_Bibymalagasia_snapshot.csv` — the merged snapshot in
  its step-48 redacted-twin form (7 sections); the unredacted
  original is lodged with the staging set under `_sources_bound/`.
- `Nowak_1999_Bibymalagasia.R` — the order reader (regenerates the
  item table from the per-genus build; in-memory checks 1–3).
- `Nowak_1999_Bibymalagasia_snapshot.R` — the order snapshot script.
- `reference_tables/Nowak_1999_Bibymalagasia_definitions.csv` — 11
  merged definitions rows (1 exemplar-format genus).
- `reference_tables/Nowak_1999_Bibymalagasia_species_key_proposed.csv`
  — the merged species key (4 rows).
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Bibymalagasia.tsv`
  — a tab-delimited rendering of the identical table (parsed tables
  verified identical).
