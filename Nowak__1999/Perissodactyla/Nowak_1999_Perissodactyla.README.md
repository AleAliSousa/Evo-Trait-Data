# Nowak_1999_Perissodactyla — order item

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — PERISSODACTYLA, vol. 2, printed
pp. 1008–1040. DOI 10.56021/9780801857898. All rows data_role = secondary.

**Status: assembled for filing on Dec 14, 2026 under FILING_PLAN.md §2
(per-order filing grain, decided Dec 12, 2026), as amended Dec 14, 2026:
filing is AddON-only, so this item is registered by a new row in
`__ReadMeAddON.xlsx` (row 95). Human visual check: Pending human RA.**

**No live item is superseded by this filing.** The order has no live
per-genus registry items: the verified live census of Dec 12, 2026
(FILING_PLAN.md §0/§1) records none, and a column-J census of the
AddON base on Dec 14, 2026 confirms that no `Nowak__1999_Equus`,
`Nowak__1999_Tapirus`, `Nowak__1999_Dicerorhinus`,
`Nowak__1999_Rhinoceros`, `Nowak__1999_Diceros` or
`Nowak__1999_Ceratotherium` row stands in the item registry (AddON table). This
item is a pure first registration of the six current builds; no
SUPERSEDED entry is recorded for this order. (The Dicerorhinus build
README describes that build as a replacement for a "live PR #164
item"; worklist PR attributions are unreliable — FILING_PLAN.md §6.4 —
and the verified census governs, exactly as the Scandentia filing
treated the Ptilocercus and Urogale attributions.)

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was applied during concatenation: **no row in
this order carries either `GroupSize` form**, so zero rows were
remapped; the item's 17 `SocialGroupSize` rows stand as built.

## Assembly

Scripted concatenation of the 6 genera's current builds (all
unversioned) in the book's printed order — by first printed page from
the snapshot heading locators: Equus (p. 1008, account pp. 1008–1025),
Tapirus (p. 1025, pp. 1025–1028), Dicerorhinus (p. 1030,
pp. 1030–1032), Rhinoceros (p. 1032, pp. 1032–1034), Diceros
(p. 1034, pp. 1034–1037), Ceratotherium (p. 1037, pp. 1037–1040).
No two accounts share a first page, so no tie needs resolving. The
assembler and checks live in `Nowak_1999_Perissodactyla_snapshot.R`
and `Nowak_1999_Perissodactyla.R` beside this README (re-runnable);
the per-genus builds remain the audit layer.

## Verification (all run Dec 14, 2026, and passing)

- **Row total:** 256 built rows = the sum of the 6 genera's verified
  counts in `tally-reconciliation-2026-12-12.csv`, matched genus by
  genus, not just in aggregate (reader check 1). FILING_PLAN.md §1
  agrees (6 genera, 256 rows).
- **Population-form check:** every one of the 256 rows' qualifiers
  begins with the `population form:` segment — **0 failures in all 6
  genera**, so no genus in this order needs the §5.2 retrofit.
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader
  check 3). One tuple repeats **within** Rhinoceros: the two
  *R. unicornis* shoulder-height statements (see finding 2).
- **Snapshot:** 55 sections; the merged snapshot's section texts are
  token-identical to the concatenation of the 6 frozen per-genus
  snapshots (21,904 tokens, sequence-identical). The snapshot script
  re-run reports "unchanged", and the reader regenerates the item CSV
  byte-identically (md5 f92e360ad9b0ff5910a30eb797ff59c7 across the
  assembler's output and the reader run).

## Assembly findings

1. **Near-uniform formats — one variant fired.** All six builds stand
   in the standard 11-column item layout, the standard
   (section, locator, section_text) snapshot layout and the standard
   four-column species-key format (analyse.py: one header variant per
   file type across the six builds). The merged species key holds 67
   rows, notes verbatim. Definitions stand in two formats: five
   genera carry the exemplar 10-column format and Dicerorhinus
   carries a different column-definitions format
   (column/role/definition/unit/…), so **Dicerorhinus is excluded
   from the merged definitions file**, which holds 55 de-duplicated
   rows covering the other 5 genera. Two Equus definitions rows
   carried **unquoted commas** in Note/Source Note fields in the
   source file and were reconstructed at the merge by the pipeline's
   recovery parse and properly quoted in the merged file.
2. **The repeated Rhinoceros tuple is two distinct statements.**
   *Rhinoceros unicornis* carries two shoulder-height rows, from the
   printed compressed ranges "170–86 cm" and "148–73 cm" (both
   p. 1032), each carried with NA bounds under the compressed-range
   discipline (the Cerdocyon handling: the bounds stand NA and the
   expanded readings are named in the build for merge only). The
   (species, variable, NA, NA, unit) tuple therefore repeats within
   the genus without the rows being duplicates; each row's
   `value_as_printed` and qualifier distinguish it.
3. **BOM:** all 6 snapshot CSVs and 5 of 6 item CSVs carry a UTF-8
   BOM (Ceratotherium's item CSV does not); no species key or
   definitions file does. Reads were normalised on the BOM; outputs
   follow the repo convention (BOM on the item CSV, snapshot and
   public TSV; none on the key and definitions).

## Judgement calls carried from the per-genus builds (not re-litigated)

- **Equus population-form labelling is per statement** (the spec's
  hard taxon, POPULATION_FORM_SPEC.md §7): wild on 106 rows,
  domestic on 12, feral on 11, unspecified on 11, with the
  captivity axis labelled independently (Przewalski's-horse and
  other wild-species captive records keep the wild form with
  captivity captive, Rule R8). The pooled caballus maturity
  sentence's domestic labelling and the Waring compiled ranges'
  feral labelling are named judgement calls in the build, with the
  alternatives recorded there for merge.
- **Equus compressed ranges are carried EXPANDED** (the Macropus
  precedent), the printed form preserved in `value_as_printed` and
  every expansion named in its row's qualifier; the
  misprint-expansion question is an open merge decision. The
  quagga's shoulder height is printed with **no unit** ("125–35",
  Smithers 1983) and is carried at 1250–1350 mm on the parallel
  centimetre total length in the same sentence, flagged in the
  row's qualifier for human RA. Territory sizes printed in sq km
  are carried on `TerritorySize_ha` converted at 100 ha per sq km,
  the printed form preserved.
- **Dicerorhinus is a reconciliation rebuild** (Dec 11, 2026)
  superseding its own Dec 7, 2026 build: population-form prefixes
  added throughout, non-target rows dropped
  (`SkinThickness_max_mm`, `DentalFormula`, `HornLen_mm`,
  `NatalRangeResidence_yr`), centimetre forms replaced by
  millimetre forms, and a density row added. Its snapshot is a
  page-image transcription, token-identical to the filed
  transcription (1,279 tokens). FILING_PLAN.md §1 counts
  Dicerorhinus among the confirmed wrong-edition builds (the scan
  text-layer class) but **not live**; the account is single-species
  and all 16 rows stand at species scope under *D. sumatrensis*
  (the monotypic-scope handling).
- **Scope:** 246 of the item's 256 rows stand at species scope and
  10 at genus scope (Equus 4, Tapirus 6, per the accounts' own
  statement levels; the Tapirus account treats its four species
  inside the genus account with no separate headed species
  accounts).

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Equus | equus | p. 1008 | 140 |
| Tapirus | tapirus | p. 1025 | 19 |
| Dicerorhinus | dicerorhinus | p. 1030 | 16 |
| Rhinoceros | rhinoceros | p. 1032 | 36 |
| Diceros | diceros | p. 1034 | 23 |
| Ceratotherium | ceratotherium | p. 1037 | 22 |
| **Total** | **6 genera** |  | **256** |
