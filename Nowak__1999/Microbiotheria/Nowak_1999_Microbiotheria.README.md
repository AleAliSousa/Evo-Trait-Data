# Nowak_1999_Microbiotheria — order item

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — MICROBIOTHERIA, vol. 1 (the order's
single genus account stands on printed pp. 39–40). DOI
10.56021/9780801857898. All rows data_role = secondary.

**Status: assembled for filing on Dec 14, 2026 under FILING_PLAN.md §2
(per-order filing grain, decided Dec 12, 2026), as amended Dec 14, 2026:
filing is AddON-only, so this item is registered by a new row in
`__ReadMeAddON.xlsx` (row 111). All order PRs are held until step 49
(the verbatim-text move) is done; this item is staged locally only.
Human visual check: Pending human RA.**

**No live item is superseded by this filing.** The order has no live
per-genus registry items: the verified live census of Dec 12, 2026
(FILING_PLAN.md §0/§1) records none for Microbiotheria, and a column-J
census of the AddON base on Dec 14, 2026 confirms that no
`Nowak__1999_Dromiciops` item and no `Nowak__1999_Microbiotheria`
row stands in the item registry (AddON table). This item is a pure first
registration of the current build; no SUPERSEDED entry is recorded
for this order.

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was applied during concatenation: **no row
needed remapping in this order.** The build carries no `GroupSize`
or `GroupSize_max` row — its one social statement, the hedged
"reportedly lives in pairs", already stands on `SocialGroupSize`
as built, so exactly one `SocialGroupSize` row stands in the
assembled item. No build qualifier argues for a remap the assembly
declined, so no Sirenia-class tension arises at assembly level.
The remap machinery ran and logged zero remaps; the per-genus
audit build is untouched either way.

## Assembly

Scripted concatenation of the order's single genus build (the genus
is not versioned) in the book's printed order — by first printed
page from the snapshot heading locator:

- Dromiciops, pp. 39–40 — 8 rows.

The assembler and checks live in `Nowak_1999_Microbiotheria_snapshot.R`
and `Nowak_1999_Microbiotheria.R` beside this README (re-runnable); the
per-genus build remains the audit layer.

## Verification (all run Dec 14, 2026, and passing)

- **Row total:** 8 built rows = the single genus's verified count
  (reader check 1). The total reconciles **exactly** with the
  Dec 12, 2026 tally (1 genus, 8 rows), and FILING_PLAN.md §1
  agrees; no tally adjustment arises in this order.
- **Population-form check:** every one of the 8 rows' qualifiers
  begins with the `population form:` segment — **0 failures**, so
  no §5.2 retrofit is needed. Population form: wild 8 (the
  account's single species has no domestic or feral form; Rule
  W(ii) throughout); captivity: captive 1 (the longevity row,
  Rule R8 — a wild-caught female's post-capture survival in
  captivity), unspecified 7.
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader
  check 3), and none repeats within the genus either.
- **Snapshot:** 8 sections; the merged snapshot's section texts are
  token-identical to the build's frozen snapshot (1,323 tokens —
  1,313 prose tokens plus the 10-token caption — sequence-identical).
  The snapshot script re-run reports "unchanged", and the reader
  regenerates the item CSV byte-identically (md5
  c3281fa00e709d68dc40e48277859654 across the assembler's output and
  the reader run).
- **Scope:** all 8 rows at species scope and none at genus scope,
  as built — the account is monotypic and states its figures
  genus-phrased, carried at species scope under *Dromiciops
  australis* (the monotypic carry-down; see the judgement calls
  below). All 8 rows data_role = secondary.

## Assembly findings

1. **Column-order alignment only.** The build's item CSV carries
   the standard 11 columns, but with `nowak_source` ahead of
   `source_page`; the assembler's by-name projection aligned the
   columns onto the standard order-item order. Nothing was dropped
   or renamed and no value, qualifier or citation was altered.
2. **No snapshot-column variant fired.** The build carries the
   standard (section, locator, section_text) snapshot layout.
3. **Species key:** the merged key holds the build's 5 rows, all
   in the standard four-column format (species_as_printed,
   species_harmonised, match_level, note). One note (the
   *Chironectes* `not_used` row) carries an unquoted comma in the
   build's key file; the assembler's recovery parse rejoined the
   overflow into the note, and the merged key is verified
   content-identical to the build's key read as intended.
4. **Definitions: the build's file is excluded under the merge
   rule.** The build's definitions file uses the six-column schema
   (Reference / Field / Definition / Values or units / Who
   extracted / Source Note), not the exemplar 10-column format, so
   — as in Didelphimorphia and Dasyuromorphia, where non-exemplar
   genera were likewise excluded — it does not enter the merged
   definitions, which therefore carry the exemplar header and no
   data rows. The build's own definitions (11 rows, one per item
   column) remain in the audit layer and document this item's
   columns in full.
5. **BOM:** the build's item CSV and snapshot CSV carry a UTF-8
   BOM; the species key and definitions do not. Reads normalised
   on the BOM; outputs follow the repo convention (BOM on the
   item CSV, snapshot and public TSV; none on the key and
   definitions).

## Open flags carried from the build (not resolved by this assembly)

- **Dromiciops — the longevity call (the build's headline call).**
  "Rageot (1978) reported catching a female that then lived in
  captivity for two years and two months" is the **post-capture
  captive survival of one wild-caught female**: not a total
  lifespan (her age at capture is not stated) and not stated by
  Nowak as a maximum. It is carried on the as-printed compound
  form `MaxLongevity_yr_mo` (2 + 2/12 years), following the
  Philander / Chironectes handling of expressly captive longevity
  statements and the Kerodon single-individual captive-duration
  precedent, so the account's only longevity statement is not
  lost; the qualifier states the caveat in full. **The strike
  alternative is on record for merge:** under the guide's
  nil-return discussion, an individual anecdote carrying no
  lifespan is not a datapoint, and a merge that rules the
  statement inadmissible strikes the row and the item stands at
  7 rows. Confirming the call heads the build's human-RA list.
- **Dromiciops — the measurement-sentence citation.** The
  measurement sentence ("Head and body length of Dromiciops is
  83–130 mm, tail length is 90–132 mm, and weight is 16–42
  grams") closes with the citation "(Marshall 1978b; Redford and
  Eisenberg 1992)", which the build takes to govern the whole
  sentence, so all three measurement rows are cited to it under
  sentence-level citation discipline. The alternative — the
  parenthetical attaching to the weight clause alone, leaving
  the length rows uncited — is recorded in the build README for
  merge. Confirming it is second on the build's human-RA list.
- **Dromiciops — Tier 3 (AnAge) checklist provenance.** The item
  is Tier 3 (AnAge) on the master checklist: the checklist's
  AnAge-derived rows cite Nowak 1999 (BIBLIOID 434), so **an
  AnAge cross-check for double-counting is owed at filing**, as
  for every Tier 3 item. The checklist's order/family
  (Microbiotheria / Microbiotheriidae) **agree** with the printed
  heading, so no family discrepancy arises. The checklist gives
  the account at p. 39; the verified span is pp. 39–40 (heading
  p. 39; every extracted figure on p. 40). The genus is not on
  the 527-genus worklist and not in the capture inventory; the
  item is built from the banked marsupial-sweep capture.
- **Dromiciops — the monotypic-scope divergence.** The account is
  monotypic ("the single living genus and species *Dromiciops
  australis*") and states its figures genus-phrased; all 8 rows
  stand at species scope under the full binomial as printed in
  the photograph caption (the Kerodon monotypic carry-down). The
  programme's open monotypic-scope divergence — a minority of
  monotypic builds stand at genus scope — is noted for merge;
  this item follows the majority species-scope handling.
- **Dromiciops — the maturity form.** "Both males and females
  become sexually mature during their second year of life" is
  pooled for both sexes exactly as printed (no sex-specific form
  may be split out of a pooled statement), carried 1–2 on the
  pooled year form `SexualMaturityAge_yr` with the unit as
  printed (the guide's vocabulary-conflict note 2). The
  Ateles-style conversion to 12–24 months on
  `SexualMaturityAge_mo` is the recorded alternative for merge.
- **Dromiciops — deliberate absences (check-enforced).** The
  tail-fat statement ("may more than double the weight of an
  individual in one week") carries no absolute figure and stands
  on no row; the naked tail strip (25–30 mm) is a pelage
  character and the nest diameter (about 200 mm) a nest size,
  neither a target variable; the account states no gestation,
  weaning, interbirth, litters-per-year, estrous, home-range or
  density figure.
- **Dromiciops — human RA item 3.** The account's closing
  geological paragraph (Marshall 1982) and the Hershkovitz
  disagreement paragraphs carry no trait figure; confirming
  nothing extractable was missed on pp. 39–40 is third on the
  build's human-RA list.

## Judgement calls carried from the per-genus build (not re-litigated)

The genus's own README (in its build folder, the audit layer)
records its judgement calls, merge-alignment divergences and
human-check lists in full; assembly carries them into this item
unchanged. The headline calls: the monotypic carry-down (all 8
rows at species scope under *Dromiciops australis*, no genus-scope
row); the three measurements standing on their plain forms with
the printed ranges and en dashes as printed, all cited to the
measurement sentence's closing citation; the mammae at 4 with NO
pairs conversion (an individual count as printed, the Vulpes /
Marmosops handling); the hedged pair statement standing on
`SocialGroupSize` at 2 with the printed hedge "reportedly" and
the seasonal restriction kept in the qualifier; the pooled
year-phrased maturity statement at 1–2 on `SexualMaturityAge_yr`;
litter size 1–5 cited to its own sentence's citation (Collins
1973; Marshall 1978b); and the longevity call above. The only
order-level decision is the §6.3 standardisation check (no remap
arose); no same-page sequence call arises in this order.

Checklist annotations owed at filing (from the build README, for
the §4 annotation pass): the Tier 3 AnAge cross-check for
double-counting. No family discrepancy arises, and no other
annotation is owed.

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Dromiciops | dromiciops | p. 39 | 8 |
| **Total** | **1 genus** |  | **8** |

## Files

- `Nowak_1999_Microbiotheria.csv` — the item table (8 rows).
- `Nowak_1999_Microbiotheria_snapshot.csv` — the merged snapshot
  (8 sections).
- `Nowak_1999_Microbiotheria.R` — the order reader (regenerates the
  item table from the per-genus build; in-memory checks 1–3).
- `Nowak_1999_Microbiotheria_snapshot.R` — the order snapshot script.
- `reference_tables/Nowak_1999_Microbiotheria_definitions.csv` — the
  exemplar header only (0 merged rows; the build's definitions use
  the six-column schema and remain in the audit layer — see
  Assembly findings, item 4).
- `reference_tables/Nowak_1999_Microbiotheria_species_key_proposed.csv`
  — the merged species key (5 rows).
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Microbiotheria.tsv`
  — a tab-delimited rendering of the identical table (parsed
  tables verified identical).
