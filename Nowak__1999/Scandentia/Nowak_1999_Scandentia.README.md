# Nowak_1999_Scandentia — order item

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — SCANDENTIA, vol. 1, printed
pp. 244–249. DOI 10.56021/9780801857898. All rows data_role = secondary.

**Status: assembled for filing on Dec 14, 2026 under FILING_PLAN.md §2
(per-order filing grain, decided Dec 12, 2026), as amended Dec 14, 2026:
filing is AddON-only, so this item is registered by a new row in
`__ReadMeAddON.xlsx` (row 93) and the per-genus item it supersedes is
retired on paper only — its AddON row, repo files and public TSV stay in
place. Human visual check: Pending human RA.**

**Live item superseded.** This item supersedes the order's one live
per-genus registry item, recorded as SUPERSEDED in
`_SOURCE_DISPOSITION_REGISTER.md` in the same PR: Nowak__1999_Tupaia
(`__ReadMeAddON.xlsx` row 87; "Nowak (1999) Genus TUPAIA Raffles, 1821
(Tree Shrews), pp. 244-246") — the row as it stands in the AddON on main
after the owner's Dec 14, 2026 registry move (commit 80ac6e8 "updated
registry" moved all 62 remaining live per-genus Nowak items out of
the item registry (main table) into the item registry (AddON table); Tupaia's former
The registry row was in the block removed by that move),
verified Dec 14, 2026. **The live item was built from a different
edition's text** (FILING_PLAN.md §0/§1: Tupaia is one of the nine
confirmed wrong-edition genera that are actually live; the Tupaia v2
build records the mechanism — this scan's text layer carries a
different edition's text on pp. 244–246, and the superseding build is
transcribed from the page images only). Under the Dec 14, 2026
amendment the item's AddON row is not removed and its repo files and
public TSV are not deleted; the supersession is recorded in the
register only. The order item is assembled from the verified per-genus
builds, never from the live item's data.

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was applied during concatenation: **no row in
this order carries either `GroupSize` form**, so zero rows were
remapped; the item's 2 `SocialGroupSize` rows (Anathana, Ptilocercus)
stand as built. `EmbryoCount` stands as built: Anathana's embryo record
stands on no row, by that build's deliberate decision (see the
judgement calls below).

## Assembly

Scripted concatenation of the 5 genera's current builds (Tupaia and
Urogale from their `-v2` folders, which supersede the unversioned
builds; Anathana, Dendrogale and Ptilocercus unversioned) in the book's
printed order — by first printed page from the snapshot heading
locators: Tupaia (p. 244), Anathana (p. 246), Dendrogale (p. 247),
Urogale (p. 248), Ptilocercus (p. 248). **Urogale and Ptilocercus share
first page 248**; the tie is resolved as the accounts stand in the
book, per both builds' READMEs: Urogale's heading stands in the lower
half of the left-hand column of p. 248, below the end of Dendrogale,
and its account ends in the right-hand column of p. 248, where
Ptilocercus's heading follows immediately (Ptilocercus is the last
Scandentia genus; its account ends on p. 249, and Order DERMOPTERA
begins on p. 250). The assembler and checks live in
`Nowak_1999_Scandentia_snapshot.R` and `Nowak_1999_Scandentia.R` beside
this README (re-runnable); the per-genus builds remain the audit layer.

## Verification (all run Dec 14, 2026, and passing)

- **Row total:** 35 built rows = the sum of the 5 genera's verified
  counts in `tally-reconciliation-2026-12-12.csv`, matched genus by
  genus, not just in aggregate (reader check 1).
- **Population-form check:** every one of the 35 rows' qualifiers
  begins with the `population form:` segment — **0 failures in all 5
  genera**, so no genus in this order needs the §5.2 retrofit.
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader check 3),
  and none repeats within a genus.
- **Snapshot:** 28 sections; the merged snapshot's section texts are
  token-identical to the concatenation of the 5 frozen per-genus
  snapshots (2,996 tokens, sequence-identical). The snapshot script
  re-run reports "unchanged", and the reader regenerates the item CSV
  byte-identically (md5 5d4d0f75592dc808cd42a4b5ff7a5f83 across the
  assembler's output and the reader run).

## Assembly findings

1. **Uniform formats — no variant handling fired.** All five builds
   stand in the standard 11-column item layout, the standard
   (section, locator, section_text) snapshot layout, the standard
   four-column species-key format and the exemplar 10-column
   definitions format (analyse.py: one header variant per file type
   across the five builds). The by-name projections and variant
   mappings the pipeline carries fired on no genus. The merged species
   key holds 34 rows, notes verbatim; the merged definitions file
   holds 55 de-duplicated rows covering all 5 genera (11 rows each;
   no genus excluded). One Ptilocercus definitions row carried an
   **unquoted comma** in a Note/Source Note field in the source file
   and was reconstructed at the merge by the pipeline's recovery
   parse and properly quoted in the merged file.
2. **BOM:** all 5 snapshot CSVs and 4 of 5 item CSVs carry a UTF-8 BOM
   (Tupaia v2's item CSV does not); no species key or definitions file
   does. Urogale v2's item CSV is one of the two BOM + quoted-first-
   header-cell files named in FILING_PLAN.md §5.4 — reads normalised
   on the BOM; outputs follow the repo convention (BOM on the item
   CSV, snapshot and public TSV; none on the key and definitions), so
   the assembled item CSV is clean UTF-8 with BOM per convention.
3. **Only Tupaia is live in this order.** The Ptilocercus and Urogale
   build READMEs describe those builds as replacements for live items
   (on PR #174 attributions); the verified Dec 12, 2026 live census
   (FILING_PLAN.md §0) records exactly one live Scandentia item —
   Tupaia — and the worklist PR attributions are unreliable (§6.4:
   PR #174 is claimed by Ptilocercus, Pseudochirulus and Urogale).
   Column J of the AddON base confirms it: no Nowak__1999_Ptilocercus
   or Nowak__1999_Urogale row stands there. Only Tupaia is therefore
   recorded SUPERSEDED by this filing; the Ptilocercus and Urogale
   builds join the order item as first registrations of their current
   builds, exactly as the plan's retirement map provides.

## Judgement calls carried from the per-genus builds (not re-litigated)

- **Family discrepancy, filed as printed (Ptilocercus).** The printed
  heading reads TUPAIIDAE; the master checklist and the 527-genus
  worklist carry **Ptilocercidae**. The item is built under the
  printed family; a checklist annotation is owed at filing (§4).
- **Tier 4 scaffolds verified as full accounts (Anathana,
  Dendrogale).** Both genera carry only Tier 4 screening-only scaffold
  rows on the checklist and are absent from the worklist; the capture
  verified each has its own full printed account (Anathana
  pp. 246–247, Dendrogale pp. 247–248), so full extractions stand
  rather than screening nil returns. Checklist annotations recording
  the verified accounts are owed at filing (§4).
- **Compressed ranges stand as printed, with NA bounds** (the
  Cerdocyon discipline; expanded readings recorded in the builds for
  merge only): Anathana tail "160-90 mm" (expansion 160–190 named for
  merge); Urogale tail "115-75 mm" (expansion 115–175 named for
  merge); Ptilocercus tail "130-90 mm", descending as printed and
  re-checked at maximum magnification in the transcription (compressed
  reading 130–190 named for merge only, not conjectured into the
  bounds). All head the genera's human-RA check lists.
- **Page-image-only transcriptions (Tupaia, Urogale).** Both snapshots
  were transcribed from the page images only: on these pages the
  scan's text layer carries a different edition's text (Tupaia — a
  different species list, different measurements, paragraphs standing
  nowhere in the printed book) and text-layer artefacts (Urogale — a
  phantom caption standing nowhere in the printed book, removed in
  the v2 build with a reader check enforcing its absence; confirming
  no Urogale photograph or caption stands on pp. 245–249 heads
  Urogale's human-RA list, with the Urogale p. 248 caption conflict
  also named in FILING_PLAN.md §6.7).
- **Tupaia scope and citation discipline.** Scope follows the
  sentences (2 genus-scope measurement rows; 14 species-scope rows —
  *T. glis* 12, *T. montana* 2); no tail figure stands (stated only
  relative to head-body length; absence check-enforced); the two
  densities stand on the plain `PopulationDensity_n_per_ha` form with
  their localities in the qualifier (the superseded build's
  locality-baked variable names are the guide's named anti-pattern)
  and the density sentence stays uncited as printed; the Kawamichi
  home-range averages stand as point rows on the sexed square-metre
  forms under the paragraph-level Kawamichi and Kawamichi (1979,
  1982) attribution; the *T. montana* pseudopregnancy cycle and the
  *T. tana* nest emergence stand unextracted in the snapshot; the
  *glis* trio stands under its sentence's joint citation string; the
  birth-weight row is scoped to *T. glis* on its paragraph placement
  (the genus-scope alternative is recorded in the build for merge);
  the Martin (1968) set stands as weaning (36 days, the printed
  weaning age, not nest emergence), pooled sexual maturity (3
  months) and first **birth** (4.5 months, `AgeAtFirstBirth_mo`);
  the longevity record stands on `MaxLongevityCaptive_yr` as decimal
  years (12.4167); the pairing statement is not a group size, and no
  `SocialGroupSize` row stands for Tupaia; "T. niobarica" stands as
  printed (a misprint for *T. nicobarica*); the Anathana photograph
  standing inside the Tupaia account's pages is keyed `not_used`;
  the *Lyonogale* dispute and Wilson's splits are keyed, not
  followed. The captive labelling of the *glis* trio and the
  birth-weight row rests on the reproduction paragraph's framing
  rather than on words in their own sentences — recorded in the build
  so the human RA can strike it to unspecified if the framing is read
  more narrowly.
- **Anathana play groups on `SocialGroupSize`** (3–4, "occasionally"
  hedge and the solitary framing carried in full in the qualifier;
  the Scalopus handling). The merge alternative — the prose-only
  reading, under which the item would carry three rows — is recorded
  in the build. **The embryo record stands on no row**: five embryos
  found in a female (Hayssen, Van Tienhoven, and Van Tienhoven 1993)
  is an embryo count, not a litter size, and `EmbryoCount` is not
  among the extraction guide's target variables; the recoverable
  reading (EmbryoCount 5, a point) is named in the build for merge.
- **Urogale conventions.** The male mass ("about 350 grams") stands on
  the plain gram form `AdultBodyMass_g` with the sex restriction in
  the qualifier — the variable map's sexed mass forms are kilogram
  forms only, and the figure is not converted to reach one;
  `AgeAtEyeOpening_d` (19 days) is the extraction guide's authorised
  coinage on the PanTHERIA stem, recorded in the build; the longevity
  record stands on `MaxLongevityCaptive_yr` at 11.5 years (the
  as-printed compound form `MaxLongevity_yr_mo` is the recorded merge
  alternative); the genus has since been subsumed into *Tupaia*
  (Roberts et al. 2011) — the printed name stands in the data and the
  reassignment is recorded only in the proposed species key.
- **Ptilocercus conventions.** The group size stands on
  `SocialGroupSize` at 2–5 (the usual pair to the printed nest
  maximum); the longevity record stands on the compound form
  `MaxLongevity_yr_mo` as decimal years, NOT `MaxLongevityCaptive_yr`
  (the record is printed in years and months together; the captivity
  axis carries the captive label under Rule R8); the snapshot's
  placement of the pp. 248/249 page break (at the paragraph boundary
  before the final paragraph — the Tamias class) heads the build's
  human-RA list and would change only `source_page` on the
  group-size and longevity rows.
- **Dendrogale scope.** The two length ranges stand at genus scope
  (stated for the genus as a whole, not fanned out); the *D. murina*
  weight stands at species scope; the account prints no mammae
  statement and no life-history figure at all, and no such row stands.

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Tupaia | tupaia-v2 | p. 244 | 16 |
| Anathana | anathana | p. 246 | 4 |
| Dendrogale | dendrogale | p. 247 | 3 |
| Urogale | urogale-v2 | p. 248 | 7 |
| Ptilocercus | ptilocercus | p. 248 | 5 |
| **Total** | **5 genera** |  | **35** |
