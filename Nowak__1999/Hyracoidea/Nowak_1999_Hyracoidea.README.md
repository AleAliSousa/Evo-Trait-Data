# Nowak_1999_Hyracoidea — order item

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — HYRACOIDEA, vol. 2 (the order stands
on printed pp. 1041–1047; the genus accounts on pp. 1043–1047).
DOI 10.56021/9780801857898. All rows data_role = secondary.

**Status: assembled for filing on Dec 14, 2026 under FILING_PLAN.md §2
(per-order filing grain, decided Dec 12, 2026), as amended Dec 14, 2026:
filing is AddON-only, so this item is registered by a new row in
`__ReadMeAddON.xlsx` (row 108). All order PRs are held until step 49
(the verbatim-text move) is done; this item is staged locally only.
Human visual check: Pending human RA.**

**No live item is superseded by this filing.** The order has no live
per-genus registry items: the verified live census of Dec 12, 2026
(FILING_PLAN.md §0/§1) records none for Hyracoidea, and a column-J
census of the AddON base on Dec 14, 2026 confirms that no
`Nowak__1999_Procavia`, `Nowak__1999_Heterohyrax` or
`Nowak__1999_Dendrohyrax` item (all three candidate genus names
checked) and no `Nowak__1999_Hyracoidea` row stands in
the item registry (AddON table). This item is a pure first registration of the
current builds; no SUPERSEDED entry is recorded for this order.

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was applied during concatenation: **no row
needed remapping in this order.** No build carries a `GroupSize` or
`GroupSize_max` row — every group-size row already stands on
`SocialGroupSize` as built (Procavia's group size 2–26, Heterohyrax's
family-unit sizes 5–34 and the 16.3 average, and the *D. dorsalis*
group size 1–3): 4 rows stand on `SocialGroupSize` in the assembled
item. The remap machinery ran and logged zero remaps; the per-genus
audit builds are untouched either way.

## Assembly

Scripted concatenation of the 3 genera's current builds (no genus
in this order is versioned) in the book's printed order — by first
printed page from the snapshot heading locators, no tie arising:

- Procavia, pp. 1043–1044 — 18 rows.
- Heterohyrax, pp. 1044–1046 — 16 rows.
- Dendrohyrax, pp. 1046–1047 — 12 rows.

The assembler and checks live in `Nowak_1999_Hyracoidea_snapshot.R`
and `Nowak_1999_Hyracoidea.R` beside this README (re-runnable); the
per-genus builds remain the audit layer.

## Verification (all run Dec 14, 2026, and passing)

- **Row total:** 46 built rows = the sum of the 3 genera's verified
  counts, matched genus by genus, not just in aggregate (reader
  check 1). The total reconciles **exactly** with the Dec 12, 2026
  tally (3 genera, 46 rows), and FILING_PLAN.md §1 agrees; no tally
  adjustment arises in this order.
- **Population-form check:** every one of the 46 rows' qualifiers
  begins with the `population form:` segment — **0 failures in all
  three genera**, so no genus in this order needs the §5.2
  retrofit. Population form: wild 46 (no species in any account has
  a domestic or feral form; Rule W(ii) throughout); captivity:
  unspecified 28, free-ranging 16, captive 2.
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader
  check 3), and none repeats within a genus either.
- **Snapshot:** 30 sections (10 per genus); the merged snapshot's
  section texts are token-identical to the concatenation of the 3
  frozen per-genus snapshots (3,377 tokens, sequence-identical:
  1,185 + 1,268 + 924). The snapshot script re-run reports
  "unchanged", and the reader regenerates the item CSV
  byte-identically (md5 9b8ce985f2c775086c0c54e816555a36 across the
  assembler's output and the reader run).
- **Scope:** 24 rows at genus scope and 22 at species scope, as
  built (Procavia's 18 all at species scope under *P. capensis*;
  Heterohyrax's 16 all at genus scope; Dendrohyrax 8 genus-scope
  and 4 species-scope). All 46 rows data_role = secondary.

## Assembly findings

1. **No item-column projection fired.** All three builds stand in
   the standard 11-column item layout (one header variant across
   the order); the by-name projection had nothing to drop or
   rename.
2. **No snapshot-column variant fired.** All three builds carry
   the standard (section, locator, section_text) snapshot layout.
3. **Species keys:** the merged key holds 21 rows (Procavia 12,
   Heterohyrax 1, Dendrohyrax 8). The Procavia and Dendrohyrax keys
   stand in the standard four-column format (species_as_printed,
   species_harmonised, match_level, note). The Heterohyrax key
   stands in a variant four-column format (species_as_printed,
   scope, note, source) holding a single genus row; it was mapped
   onto the standard format by name — species_harmonised =
   species_as_printed, match_level = the key's scope value
   ("genus"), and the key's source string appended to the note —
   with no content lost.
4. **Definitions:** all three genera carry definitions in the
   exemplar 10-column format; the merged definitions file holds
   33 rows (11 per genus; the genera's rows are genus-specific in
   their Source Notes, so no de-duplication overlap arose). The
   unquoted-comma recovery parse fired on 3 Heterohyrax rows (their
   Note fields carry unquoted commas); the recovery was verified
   **lossless** for this order — the merged rows are field-identical
   to the recovery parse of the source files, for all 33 rows.
5. **BOM:** the Procavia and Dendrohyrax item and snapshot CSVs
   carry a UTF-8 BOM; the Heterohyrax files and all keys and
   definitions files carry none. Reads normalised on the BOM;
   outputs follow the repo convention (BOM on the item CSV,
   snapshot and public TSV; none on the key and definitions).

## Open flags carried from the builds (not resolved by this assembly)

- **Dendrohyrax — the genus gestation / litter scope call.** The
  sentence "A single young, occasionally two, is produced after a
  gestation period of about 8 months" names no species and follows
  the *D. dorsalis* paragraph, so a *dorsalis*-continuation reading
  is possible; the build stands the two rows (GestationLen_mo 8;
  LitterSize 1–2) at GENUS scope, because the next sentence
  expressly marks its own figures as *D. arboreus*'s, telling
  against the continuation reading. MERGE ALTERNATIVE recorded in
  the build README: adopting the continuation reading moves
  exactly those two rows to *D. dorsalis*. The call heads the
  build's human-RA list together with the check that the sentence
  carries no citation and names no species.
- **Dendrohyrax — transcription caution.** The filed
  transcription's header cautions that a few short topic sentences
  in this account read compressed against Nowak's usual density
  (the Eupleres caution class). The build stands on the filed text
  exactly as transcribed; confirming the p. 1047 topic sentences
  stand complete as printed is owed to the human RA.
- **Procavia — the compressed gestation.** "The gestation period
  is around 202–45 days" is a compressed range as printed; the row
  stands at NA/NA, never conjectured (the Cerdocyon precedent).
  The compressed reading 202–245 is recorded in the build README
  for merge only; if merge expands compressed ranges, only this
  row's bounds change. The RA check on the wording as filed heads
  the build's list.
- **Heterohyrax — the p. 1045/1046 page pin.** The filed
  transcription marks the p. 1045 text as one block and does not
  mark the printed p. 1045/1046 boundary inside it (the account
  ends in the left-hand column of p. 1046); the twelve Serengeti
  and reproduction rows are stamped at p. 1045 as filed (the
  Tamias-class caveat). A page-image check at RA can re-pin any
  row that in fact stands on p. 1046; no value depends on the pin.
- **Heterohyrax — the Hoeck account-basis merge alternative.** All
  16 rows stand uncited under sentence-level discipline: the
  Serengeti block is introduced by an account-basis sentence
  naming Hoeck (1975, 1982, 1984, 1989) and Hoeck, Klein, and
  Hoeck (1982), attributed to no row. Under a paragraph-level
  reading the block's twelve rows would carry that joint string;
  adopting it changes only those rows' `nowak_source`. The same
  class of alternative is recorded for Procavia's reproduction
  paragraph in its build README.

## Judgement calls carried from the per-genus builds (not re-litigated)

Each genus's own README (in its build folder, the audit layer)
records its judgement calls, merge-alignment divergences and
human-check lists in full; assembly carries them into this item
unchanged. The headline calls: Procavia — average weights on the
sex-specific mean forms; TeatNumber at 6 with NO doubling (an
individual count as printed, not a pairs statement); the group
home range as an average point at 4,250 m²; the group size's
"usually about 4–10" in the qualifier only; the litter range on
plain `LitterSize` with four local averages as separate
`LitterSize_mean` points; the two longevity records standing
unmerged on their separate captive and wild forms.
Heterohyrax — TeatNumber at 6 FROM pairs (three pairs × 2, the
printed pairs form in `value_as_printed`); the females' core area
on `HomeRange_female_m2` with the TerritorySize reading recorded
for merge; the average longevity (50.6 months) on no row, the
maximum record one-sided on `MaxLongevity_yr`; the litter average
and range as separate rows. Dendrohyrax — the pooled maturity on
`SexualMaturityAge_mo`; the *D. dorsalis* group size at 1–3 (the
solitary animal a group of one); the captive longevity in decimal
years (12.25, one-sided) on `MaxLongevity_yr_mo`; the weight's
thousands separator and "usually" hedge preserved in
`value_as_printed`; no TeatNumber row (the account prints no
mammae statement at all). The only order-level decisions are the
§6.3 standardisation check (no remap arose) and the Heterohyrax
species-key format mapping (Assembly findings 3); no same-page
sequence call arises in this order.

Checklist annotations owed at filing (from the build READMEs, for
the §4 annotation pass): Procavia — fill the checklist's blank
account-pages field with the verified span pp. 1043–1044;
Heterohyrax — record the account as verified at printed
pp. 1044–1046 (the checklist marks it "NOT verified against Nowak
1999") and run the AnAge double-count cross-check owed for a
Tier 3 genus; Dendrohyrax — fill the checklist's blank volume and
account-pages fields (pp. 1046–1047). No family discrepancy arises
in any of the three accounts.

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Procavia | procavia | p. 1043 | 18 |
| Heterohyrax | heterohyrax | p. 1044 | 16 |
| Dendrohyrax | dendrohyrax | p. 1046 | 12 |
| **Total** | **3 genera** |  | **46** |

## Files

- `Nowak_1999_Hyracoidea.csv` — the item table (46 rows).
- `Nowak_1999_Hyracoidea_snapshot.csv` — the merged snapshot
  (30 sections).
- `Nowak_1999_Hyracoidea.R` — the order reader (regenerates the
  item table from the per-genus builds; in-memory checks 1–3).
- `Nowak_1999_Hyracoidea_snapshot.R` — the order snapshot script.
- `reference_tables/Nowak_1999_Hyracoidea_definitions.csv` — 33
  merged definitions rows (all three genera, exemplar format).
- `reference_tables/Nowak_1999_Hyracoidea_species_key_proposed.csv`
  — the merged species key (21 rows).
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Hyracoidea.tsv`
  — a tab-delimited rendering of the identical table (parsed
  tables verified identical).
