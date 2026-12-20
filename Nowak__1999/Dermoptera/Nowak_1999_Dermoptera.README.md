# Nowak_1999_Dermoptera — order item

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — DERMOPTERA, vol. 1, printed
pp. 250–252. DOI 10.56021/9780801857898. All rows data_role = secondary.

**Status: assembled for filing on Dec 14, 2026 under FILING_PLAN.md §2
(per-order filing grain, decided Dec 12, 2026), as amended Dec 14, 2026:
filing is AddON-only, so this item is registered by a new row in
`__ReadMeAddON.xlsx` (row 97). Human visual check: Pending human RA.**

**No live item is superseded by this filing.** The order has no live
per-genus registry items: the verified live census of Dec 12, 2026
(FILING_PLAN.md §0/§1) records none, and a column-J census of the
AddON base on Dec 14, 2026 confirms that no `Nowak__1999_Cynocephalus`,
`Nowak__1999_Galeopterus` or `Nowak__1999_Dermoptera` row stands in
the item registry (AddON table). This item is a pure first registration of the
current build; no SUPERSEDED entry is recorded for this order.
(The Cynocephalus v2 build README describes that build as a
replacement for a live Dec 2026 item, citing a worklist PR #164;
worklist PR attributions are unreliable — FILING_PLAN.md §6.4 — and
the verified census governs, exactly as the Pholidota filing treated
the Manis "live PR #175" attribution, the Perissodactyla filing
treated the Dicerorhinus "live PR #164" attribution, and the
Scandentia filing treated the Ptilocercus and Urogale attributions.)

**One genus, not two.** FILING_PLAN.md §1 counts Dermoptera as
1 genus, 11 rows. *Galeopterus* has no build and no account: the
printed Cynocephalus account treats *C. variegatus* inside
Cynocephalus (Van Valen's Galeopterus Thomas, 1908 placement is
reported, not followed), and Galeopterus stands on the master
checklist only as a Tier 4 screening-only scaffold row — which this
item answers (a checklist annotation is owed at filing, §4).
Galeopterus, Galeopithecus Pallas, 1783 and the family name
Galeopithecidae are keyed `not_used` in the proposed species key.

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was applied during concatenation: **no row in
this order carries either `GroupSize` form, and no `SocialGroupSize`
row stands either**, so zero rows were remapped. (The account's
social prose — "Several individuals may share the same shelter" —
prints no count and stands on no row in the build; the Java count of
six independent animals in less than 0.5 ha is a count over an area,
not a group size and not a stated density — see the build's density
note, carried below.)

## Assembly

The order's single genus build: Cynocephalus (account pp. 250–252,
vol. 1; heading at the foot of p. 250, below the end of Ptilocercus;
p. 251 is a plate page; the account ends in the right-hand column of
p. 252). The build is the v2 replacement build of Dec 12, 2026
(folder `cynocephalus-v2/`); the superseded Dec 7, 2026 build in
`cynocephalus/` stays on disk untouched as part of the audit layer.
The assembler and checks live in `Nowak_1999_Dermoptera_snapshot.R`
and `Nowak_1999_Dermoptera.R` beside this README (re-runnable); the
per-genus build remains the audit layer.

## Verification (all run Dec 14, 2026, and passing)

- **Row total:** 11 built rows = the Cynocephalus v2 build's verified
  count in `tally-reconciliation-2026-12-12.csv` (reader check 1).
  FILING_PLAN.md §1 agrees (1 genus, 11 rows).
- **Population-form check:** every one of the 11 rows' qualifiers
  begins with the `population form:` segment — **0 failures**, so no
  §5.2 retrofit was needed. Population form is **wild on all 11 rows**
  under Rule W(ii); captivity unspecified on 7 rows, free-ranging on
  3 (the *C. volans* rows resting on Wischusen's field study, Rule R5)
  and captive on 1 (the pet longevity, Rule R8).
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across or within genera
  (reader check 3; analyse.py).
- **Snapshot:** 9 sections; the merged snapshot's section texts are
  token-identical to the per-genus frozen snapshot (1,579 tokens,
  sequence-identical). The snapshot script re-run reports
  "unchanged", and the reader regenerates the item CSV
  byte-identically (md5 across the assembler's output and the reader
  run, recorded in the staging notes).

## Assembly findings

1. **No format variant fired.** The Cynocephalus v2 build stands in
   the standard 11-column item layout, the standard
   (section, locator, section_text) snapshot layout, the standard
   four-column species key (8 rows) and the exemplar 10-column
   definitions format (11 rows, no unquoted-comma repairs needed) —
   unlike the Manis build in the Pholidota filing, no by-name
   projection was needed.
2. **BOM / quoted header (the §5.4 case).** The build's item CSV
   begins with a UTF-8 BOM and a quoted first header cell —
   FILING_PLAN.md §5.4 names Cynocephalus v2 as one of the two builds
   with that cosmetic feature. Reads were normalised on the BOM;
   outputs follow the repo convention (BOM on the item CSV, snapshot
   and public TSV; none on the key and definitions).

## Judgement calls carried from the per-genus build (not re-litigated)

- **Scope.** The account treats two species with no species
  sub-accounts. Eight rows stand at GENUS scope under the genus name
  (the account's genus-phrased statements, not fanned out to the
  species); three rows stand at species scope, all *C. volans* (the
  Wischusen field-study statements). NO figure is stated for
  *C. variegatus* alone; it shares the genus-scope rows.
- **THE GESTATION CONFLICT (headline flag for merge).** One printed
  sentence carries two irreconcilable figures: "Gestation has been
  reported to last about 60 days" (genus scope, UNATTRIBUTED in
  print, the row uncited) and Wischusen's (1990) *C. volans*
  observations suggesting "approximately 150 days, perhaps involving
  delayed implantation" (species scope, cited). Both stand as
  separate `GestationLen_d` rows, distinguished by scope and source,
  with CONFLICT flagged in both qualifiers — NOT reconciled, averaged
  or preferred. Merge should keep both or rule on the pair
  explicitly.
- **Different-edition text removed in v2 (headline correction).**
  The superseded build's snapshot systematics paragraph was a
  different edition's text (opening "The systematic position of the
  Dermoptera has long been disputed..."); the printed paragraph opens
  "The systematic position of this order is questionable, but it
  commonly has been placed near the Insectivora and the Chiroptera".
  The v2 snapshot follows the printed text and a build reader check
  enforces the different-edition wording's absence. The v2 build also
  corrected the description paragraph's opening, restored the printed
  heading form (CYNOCEPHALUS on its own line, "Boddaert, 1768" on its
  own line), restored smaller printed readings, dropped the
  superseded build's five coined non-target measures
  (`NightlyMovementDistance_m`, `GlideDistance_m`,
  `GlideElevationLoss_m`, `AgeAtFullAdultSize_yr`, `YoungLen_mm` —
  the figures stand in the snapshot only), moved the longevity to the
  captive form, named the genus-scope rows, and added the
  population-form prefixes. Sixteen superseded rows become eleven.
- **Pet longevity on the captive form, converted — and it ends in
  an escape.** "kept as a pet for 17 years and 6 months, after which
  it escaped" stands on `MaxLongevityCaptive_yr` at 17.5 years, the
  printed compound preserved in `value_as_printed` (the Bubalus /
  Cervus / Kerodon captive-form handling); a kept pet is a captive
  individual of the wild species, so the form stays wild with
  captivity captive (Rule R8). FLAG: the record ends in an ESCAPE,
  not a death — a minimum keeping duration, carried as printed.
  MERGE ALTERNATIVE recorded in the build: restore the as-printed
  compound form (`MaxLongevity_yr_mo`, the superseded build's form)
  if merge prefers the map's compound-form note.
- **The Java count is not a density.** "Six independent animals
  were found in an area of less than 0.5 ha." is a count over an
  area, NOT a stated density; no density is derived (guide rule 5).
  MERGE ALTERNATIVE recorded in the build: a disclosed derived floor
  of more than 12 individuals per hectare on
  `PopulationDensity_n_per_ha`, joining the Notiosorex /
  Diplomesodon disclosed-derivation cases. The statement stands in
  the snapshot only, check-enforced in the build.
- **"Full adult size" is not maturity.** "may not attain full adult
  size until 3 years" is an age at full adult SIZE; no
  `SexualMaturityAge` row stands, and the account states no
  sexual-maturity age at all.
- **Young length compressed, no row.** "young 223-54 mm long" prints
  a COMPRESSED range for carried young of no stated age;
  `NeonateBodyLen_mm` is a birth length, so the figure stands in the
  snapshot only.
- **Teat number.** "a single pair of mammae" stands on `TeatNumber`
  at 2: Nowak prints pairs, the value is normalised to individual
  teats (pairs × 2, the Sus rule), the printed form preserved.
- **Mass on the kilogram form.** "weight is usually 1.0-1.75 kg"
  stands on `AdultBodyMass_kg` at 1–1.75 with "usually" preserved.
- **Home ranges are monthly.** Wischusen's radio-tracking figure is
  of MONTHLY home ranges; the row stands on `HomeRange_ha` with
  "monthly" in the qualifier.
- **Citation discipline.** Sentence-level: four rows are cited, each
  to its own sentence's citation (home range and the 150-day
  gestation to Wischusen 1990; weaning to Wischusen 1990 and
  Wischusen, Ingle, and Richmond 1992 jointly, as printed; birth
  weight to Hayssen, Van Tienhoven, and Van Tienhoven 1993). The
  other seven rows are UNCITED — the 60-day gestation expressly so.
- **Figures in print but not extracted** stand in the snapshot only:
  the nightly movements (1,011–1,764 meters) and the glide figures
  (100 m or more; 10.5–12 m lost over 136 m) — no target variable;
  the *C. volans* population estimates (9,450,000 / 1,000,000); the
  dental formula and comb-tooth prong count; the day-roost and nest
  heights; the breeding-season prose (no `LittersPerYear` row) and
  the pregnancy-succession statement (no `InterbirthInterval` row).

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Cynocephalus | cynocephalus-v2 | p. 250 | 11 |
| **Total** | **1 genus** |  | **11** |
