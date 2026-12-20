# Nowak_1999_Cetacea — order item

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — CETACEA, vol. 2, printed pp. 900–979.
DOI 10.56021/9780801857898. All rows data_role = secondary.

**Status: assembled for filing on Dec 14, 2026 under FILING_PLAN.md §2
(per-order filing grain, decided Dec 12, 2026), as amended Dec 14, 2026:
filing is AddON-only, so this item is registered by a new row in
`__ReadMeAddON.xlsx` (row 100). Human visual check: Pending human RA.**

**No live item is superseded by this filing.** The order has no live
per-genus registry items: the verified live census of Dec 12, 2026
(FILING_PLAN.md §0/§1) records none for Cetacea, and a column-J census
of the AddON base on Dec 14, 2026 confirms that no Cetacea-genus row
and no `Nowak__1999_Cetacea` row stands in the item registry (AddON table). This
item is a pure first registration of the current builds; no SUPERSEDED
entry is recorded for this order.

**Lissodelphis — at its v2 build.** Lissodelphis enters this item at
its **v2 build** (folder `lissodelphis-v2/`; 12 rows), which supersedes
the v1 build (9 rows, folder `lissodelphis/`) the Dec 12, 2026 tally
counted. The row count follows the plan's §0/§2-step-4 adjustment to
the tally (tally 9 at the superseded build → 12 at v2); every other
genus reconciles against the tally exactly. The superseded v1 build
stays on disk untouched as part of the audit layer.

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was applied during concatenation: **7 rows in
3 genera** carried the `GroupSize` form and were remapped (Delphinus
3, Cephalorhynchus 2, Pseudorca 2), bringing the item's
`SocialGroupSize` rows to 83; no `GroupSize`, `GroupSize_max` or
`SocialGroupSize_max` row remains or stands. The per-genus audit
builds keep their as-built forms; the remap is logged per genus in
the assembly record.

## Assembly

Scripted concatenation of the 41 genera's current builds (highest
`-vN` folder per genus; only Lissodelphis is versioned in this order,
at `lissodelphis-v2/`) in the book's printed order — by first printed
page from the snapshot heading locators, with the three same-page
sequences resolved from the builds' own layout records: Sousa before
Sotalia (p. 920 — the Sousa build records its account text ending on
p. 920 with Sotalia beginning on p. 920 in the right-hand column below
it); Grampus before Tursiops (p. 925 — the Grampus build records
Tursiops beginning on p. 925 in the right column); Indopacetus before
Mesoplodon (p. 951 — the Indopacetus build records its account
standing on p. 951, left column and top of the right column, with
Mesoplodon beginning immediately after it, which the Mesoplodon build
confirms). No judgement call was needed: each tie is settled by a
layout record in one of the two builds. The assembler and checks live
in `Nowak_1999_Cetacea_snapshot.R` and `Nowak_1999_Cetacea.R` beside
this README (re-runnable); the per-genus builds remain the audit
layer.

## Verification (all run Dec 14, 2026, and passing)

- **Row total:** 593 built rows = the sum of the 41 genera's verified
  counts, matched genus by genus, not just in aggregate (reader
  check 1): the tally-reconciliation sum for the order (590) plus the
  documented Lissodelphis v2 adjustment (+3). FILING_PLAN.md §1
  agrees (41 genera, 593 rows).
- **Population-form check:** every one of the 593 rows' qualifiers
  begins with the `population form:` segment — **0 failures in all 41
  genera**, so no genus in this order needs the §5.2 retrofit.
  Population form: wild 581, unspecified 12 (the unspecified rows are
  longevity-type figures stated without provenance, standing in
  Tursiops 4, *Lagenorhynchus acutus* 2, and one each in
  *Delphinapterus leucas*, *Phocoena phocoena*, *Stenella attenuata*,
  *S. coeruleoalba*, *Orcaella brevirostris* and *Pseudorca
  crassidens*); captivity: free-ranging 140, captive 6, unspecified
  447.
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader
  check 3). Two tuples repeat *within* a genus but are distinct
  statements differing in citation, and stand as built:
  *Cephalorhynchus hectori* MaxLongevity_yr 20 years and
  SexualMaturityAge_yr 6–9 years, each stated by both Slooten and
  Dawson 1994 and Slooten 1991.
- **Snapshot:** 315 sections; the merged snapshot's section texts are
  token-identical to the concatenation of the 41 frozen per-genus
  snapshots (49,230 tokens, sequence-identical). The snapshot script
  re-run reports "unchanged", and the reader regenerates the item CSV
  byte-identically (md5 c25b01a46c49a8cacfaebc0efd1368c2 across the
  assembler's output and the reader run).
- **Scope:** 532 rows at species scope, 61 at genus scope, as built.
  All 593 rows data_role = secondary.

## Assembly findings

1. **No item-column variant fired.** All 41 builds stand in the
   standard 11-column item layout, so the assembler's by-name
   projection (the Manis case in the Pholidota filing) did not fire
   and no columns were dropped or renamed.
2. **No snapshot-column variant fired.** All 41 builds carry the
   standard (section, locator, section_text) snapshot layout.
3. **No species-key variant fired.** All 41 keys stand in the
   standard four-column format (species_as_printed,
   species_harmonised, match_level, note); the merged key holds 199
   rows.
4. **Definitions:** 40 of the 41 genera carry definitions in the
   exemplar 10-column format; the merged definitions file holds 440
   de-duplicated rows from those 40. The remaining genus's definitions
   file uses another schema and is excluded from the merge, remaining
   in the audit layer: Delphinus (column / description / unit_or_type /
   source / extraction_rule / population_form_note / example_value /
   nullable / notes / applies_to). Definitions rows in 3 genera
   (Australophocaena 1, Stenella 1, Mesoplodon 2) carry **unquoted
   commas or short rows** in the source files and were reconstructed
   at the merge (fields 1–8 as parsed; the Source Note recovered as
   the trailing field run beginning "Genus … account"; the middle
   rejoined as the Note; short rows padded) and properly quoted in
   the merged file. No genus's Source Note is worded non-standardly.
5. **BOM:** all 41 snapshot CSVs and 19 of the 41 item CSVs carry a
   UTF-8 BOM; the species keys and definitions files carry none.
   Reads normalised on the BOM; outputs follow the repo convention
   (BOM on the item CSV, snapshot and public TSV; none on the key and
   definitions).

## Judgement calls carried from the per-genus builds (not re-litigated)

Each genus's own README (in its build folder, the audit layer)
records its judgement calls, merge-alignment divergences and
human-check lists in full; assembly carries them into this item
unchanged. The order-level calls made or confirmed at assembly are
the three same-page sequences (Assembly, above), the Lissodelphis v2
adjustment (above), and the §6.3 remap (above).

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Platanista | platanista | p. 900 | 9 |
| Lipotes | lipotes | p. 902 | 12 |
| Pontoporia | pontoporia | p. 903 | 11 |
| Inia | inia | p. 904 | 5 |
| Delphinapterus | delphinapterus | p. 907 | 17 |
| Monodon | monodon | p. 909 | 16 |
| Phocoena | phocoena | p. 911 | 17 |
| Neophocaena | neophocaena | p. 913 | 18 |
| Australophocaena | australophocaena | p. 914 | 6 |
| Phocoenoides | phocoenoides | p. 915 | 12 |
| Steno | steno | p. 917 | 5 |
| Sousa | sousa | p. 920 | 7 |
| Sotalia | sotalia | p. 920 | 10 |
| Lagenorhynchus | lagenorhynchus | p. 923 | 21 |
| Grampus | grampus | p. 925 | 5 |
| Tursiops | tursiops | p. 925 | 16 |
| Stenella | stenella | p. 929 | 35 |
| Delphinus | delphinus | p. 932 | 16 |
| Lagenodelphis | lagenodelphis | p. 933 | 2 |
| Lissodelphis | lissodelphis-v2 | p. 935 | 12 |
| Orcaella | orcaella | p. 936 | 8 |
| Cephalorhynchus | cephalorhynchus | p. 937 | 21 |
| Peponocephala | peponocephala | p. 939 | 9 |
| Feresa | feresa | p. 940 | 4 |
| Pseudorca | pseudorca | p. 941 | 15 |
| Orcinus | orcinus | p. 942 | 19 |
| Globicephala | globicephala | p. 944 | 27 |
| Berardius | berardius | p. 946 | 11 |
| Ziphius | ziphius | p. 947 | 10 |
| Tasmacetus | tasmacetus | p. 948 | 1 |
| Hyperoodon | hyperoodon | p. 949 | 13 |
| Indopacetus | indopacetus | p. 951 | 1 |
| Mesoplodon | mesoplodon | p. 951 | 15 |
| Kogia | kogia | p. 953 | 13 |
| Physeter | physeter | p. 954 | 17 |
| Eschrichtius | eschrichtius | p. 959 | 16 |
| Caperea | caperea | p. 962 | 10 |
| Eubalaena | eubalaena | p. 964 | 19 |
| Balaena | balaena | p. 967 | 14 |
| Balaenoptera | balaenoptera | p. 971 | 84 |
| Megaptera | megaptera | p. 979 | 14 |
| **Total** | **41 genera** |  | **593** |
