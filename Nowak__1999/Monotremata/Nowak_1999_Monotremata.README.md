# Nowak_1999_Monotremata

Order MONOTREMATA account (family Tachyglossidae), Nowak (1999)
*Walker's Mammals of the World*, 6th ed., printed pp. 10–12 (volume 1).

## Status

Live item: registered in `__ReadMeAddON.xlsx` **row 94** (staged
Dec 14, 2026; PR pending at staging). Per FILING_PLAN.md, the per-genus
builds remain on disk as the audit layer; their live registrations are
recorded SUPERSEDED in `_SOURCE_DISPOSITION_REGISTER.md` (see below).
Item status: **Pending human RA** — the per-genus snapshots were
transcribed by the AI assistant from the BookReader page images and no
human has yet checked them against the printed pages.

**Live items superseded by this one** (register entries; the items'
files and public TSVs remain in place, untouched by the filing PR —
AddON-only mechanism, FILING_PLAN.md amendment of Dec 14, 2026):

- `Nowak__1999_Tachyglossus` (`__ReadMeAddON.xlsx` row 82)
- `Nowak__1999_Zaglossus` (`__ReadMeAddON.xlsx` row 90)

Both items' live registrations came from the owner's registry update
of Dec 14, 2026 (commit 80ac6e8), which moved all 62 remaining live
per-genus items from `__ReadMe.xlsx` into `__ReadMeAddON.xlsx`.

## Decisions applied

- **Per-order consolidation** (FILING_PLAN.md, decided Dec 12, 2026;
  AddON-only amendment Dec 14, 2026): this order item supersedes the
  two per-genus items above. It is assembled by scripted concatenation
  of the verified per-genus builds, never by merging the live items'
  data.
- **Population-form retrofit** (FILING_PLAN.md §5.2/§9): the Dec 7,
  2026 builds predate POPULATION_FORM_SPEC.md, so this is the first
  order in the programme whose builds needed the assembly-time
  retrofit. It was applied in the per-genus readers (keyed tables
  `population_form_retrofit.csv` in each genus folder) before
  assembly; the rows arrive labelled and check 2 verifies the prefix
  on all 37. Both accounts treat single wild species with no domestic
  or feral form, so all 37 rows are `population form: wild` (Rule
  W(ii), evidence segment `species has no domestic form in this
  account` on every row); captivity is `free-ranging` on 14 rows,
  `captive` on 5 and `unspecified` on 18. The judgement calls
  (Tachyglossus heat-stress `captive` on the account's "maintained";
  Zaglossus maximum-elevation `free-ranging` as a wild-occurrence
  statement; two bare trailing segments absorbed, zoo and fat-captive
  segments retained) are recorded in the per-genus READMEs'
  "Population form" sections.
- **Colony counts** (§6.3): no `GroupSize` or `GroupSize_max` rows
  exist in either build, and neither build carries `SocialGroupSize`
  rows; the standardisation remap fired **0 times** in this order.

## Assembly

Assembled Dec 14, 2026 by the monotremata pipeline
(`order-items/monotremata/work/`), from the per-genus builds after
their §5.3 folder normalisation (see "Assembly findings"):

| Genus | Pages | Rows |
|---|---|---|
| Tachyglossus | 10–11 | 25 |
| Zaglossus | 11–12 | 12 |
| **Total** | | **37** |

All 37 rows are species scope (both accounts are single-species:
*Tachyglossus aculeatus*; *Zaglossus bruijni* as printed) and
`data_role` `secondary`. Rows stand in the book's printed order:
Tachyglossus (first page 10) before Zaglossus (first page 11).

Assembly normalisations (values and citations untouched):

- **Item layouts:** both builds already stand in the standard
  11-column layout; the assembler's by-name projection is a safeguard
  and fired on no genus here.
- **Snapshot:** both builds carry the batch2-era page format
  (`source_page`, `page_text`), one row per printed page — not the
  standard section layout. The merged snapshot maps each page row to
  one section (`account text, p. N`) under the genus account locator,
  page text verbatim: **4 sections**, token-compared against the
  per-genus snapshots (2,176 tokens, identical).
- **Species key:** 2 rows, both in the standard format; no variant
  mapping needed. (*Zaglossus bruijni* → *Z. bruijnii*,
  `spelling_variant`.)
- **Definitions:** 22 rows (11 + 11), both files in the exemplar
  format; exact-row de-duplication removed none (the rows differ by
  genus Source Note). The `qualifier` row carries the §1.4
  population-form sentence in both genus variants.

## Verification

- Reconciliation: the tally
  (`tally-reconciliation-2026-12-12.csv`) carries no rows for this
  order — its two built genera stand outside the genus-folder tree
  the tally counted (891 in-tree + Cebus + Tachyglossus + Zaglossus
  = 894 all-in). Reconciliation here is against FILING_PLAN.md
  §0/§1 and the builds' own records; see finding 2 below.
- Population-form check on every row (0 failures); duplicate scan
  across the genera (no tuple duplicated across genera, none repeated
  within a genus).
- The order snapshot script regenerates the frozen snapshot and
  reports it **unchanged**; the order reader's in-memory checks 1–3
  pass (per-genus counts 25/12; prefix on all 37 rows; no cross-genus
  duplicates) and its regenerated item CSV is **byte-identical** to
  the assembler's output.
- The public TSV is the tab-delimited rendering of the item table
  (same rows, same byte length), per the on-main precedent.

## Assembly findings

1. **Ornithorhynchus has no build.** FILING_PLAN.md §0/§1 define this
   item as Tachyglossus + Zaglossus only, and no Ornithorhynchus
   build exists anywhere in the build tree: the master checklist
   carries it as **pending**, Tier 3 — "genus absent from the
   PanTHERIA/Ernest worklist (the platypus account carries no
   PanTHERIA comparison; NOT verified against the book)". The order
   item therefore covers the two built genera; the absence is a
   coverage fact about the programme, not an assembly omission.
2. **The plan's row counts are stale.** FILING_PLAN.md §0/§1 print
   Tachyglossus 24 / Zaglossus 11 (35 total); the verified builds
   carry **25 / 12 (37 total)** — the build READMEs, the readers'
   statement counts and the public TSVs all agree, and the
   regenerated builds after the §5.3 normalisation reproduce 25/12
   byte-identically. The builds govern; the plan figures predate the
   final builds.
3. **Folder normalisation (§5.3).** Both builds originally stood
   inside `batch2/` (file sets under `batch2/root/Nowak_1999/`,
   registry staging records under `batch2/registry-staging/`). On
   Dec 14, 2026 they were copied into the standard genus folders
   `tachyglossus/` and `zaglossus/` (root trees, public TSVs, and
   8-column registry staging records converted from the Dec 7, 2026
   5-field files, values unchanged); snapshot and reader re-runs in
   the new location regenerate snapshot, item CSV and TSV
   byte-identically. The batch2 copies stand as the pre-normalisation
   record.
4. **Snapshot format variant.** The page-format snapshots (finding
   under "Assembly normalisations") are the only layout variant in
   this order; the mapping is by construction and token-verified.

## Judgement calls carried from the builds

Recorded in the per-genus READMEs and preserved unchanged: for
Tachyglossus, the Nowak (1978)/Griffiths attribution question (the
1978 source is Griffiths's own echidna monograph, cited here as
printed), the exclusion of Augee and Gooden (1993) as a secondary
source for the same Snowy Mountains field data, and the reading of
the printed gestation range as an egg-to-hatching interval, not a
second gestation figure. For Zaglossus, the account's single-species
treatment of *Z. bruijni* (the earlier three-species draft was a
text-layer invention, superseded in full), the hunters'-report litter
size kept as printed, and the absence of any gestation figure in the
account. The population-form judgement calls are listed under
"Decisions applied" above.

## Provenance

| Genus | Account | Rows | Source build |
|---|---|---|---|
| Tachyglossus | pp. 10–11 | 25 | `tachyglossus/` (normalised from `batch2/`, Dec 14, 2026) |
| Zaglossus | pp. 11–12 | 12 | `zaglossus/` (normalised from `batch2/`, Dec 14, 2026) |
