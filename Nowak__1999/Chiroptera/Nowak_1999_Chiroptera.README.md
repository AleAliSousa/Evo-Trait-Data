# Nowak_1999_Chiroptera — order item

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — CHIROPTERA, vol. 1, printed pp. 260–488.
DOI 10.56021/9780801857898. All rows data_role = secondary.

**Status: assembled for filing on Dec 14, 2026 under FILING_PLAN.md §2
(per-order filing grain, decided Dec 12, 2026), as amended Dec 14, 2026:
filing is AddON-only, so this item is registered by a new row in
`__ReadMeAddON.xlsx` (row 101). All order PRs are held until step 49
(the verbatim-text move) is done; this item is staged locally only.
Human visual check: Pending human RA.**

**No live item is superseded by this filing.** The order has no live
per-genus registry items: the verified live census of Dec 12, 2026
(FILING_PLAN.md §0/§1) records none for Chiroptera, and a column-J census
of the AddON base on Dec 14, 2026 confirms that no Chiroptera-genus row
and no `Nowak__1999_Chiroptera` row stands in `__ReadMeAddON.xlsx`. This
item is a pure first registration of the current builds; no SUPERSEDED
entry is recorded for this order.

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3 — framed chiefly for the bat builds) was applied
during concatenation: **43 rows in 19 genera** carried the `GroupSize`
form and were remapped (Tadarida 10, Pteropus 5, Asellia 3,
Brachyphylla 3, Nyctinomops 3, Eidolon 2, Balantiopteryx 2,
Rhinolophus 2, Antrozous 2, Chaerephon 2, Promops 2, and 1 each in
Acerodon, Anoura, Amorphochilus, Molossops, Mops, Eumops, Molossus and
Cheiromeles), bringing the item's `SocialGroupSize` rows to 69; no
`GroupSize`, `GroupSize_max` or `SocialGroupSize_max` row remains or
stands. The per-genus audit builds keep their as-built forms; the
remap is logged per genus in the assembly record.

## Assembly

Scripted concatenation of the 36 genera's current builds (no genus in
this order is versioned) in the book's printed order — by first printed
page from the snapshot heading locators, with the two same-page
sequences resolved from the builds' own layout records: Anthops before
Aselliscus (p. 338 — the Anthops build records Asellia preceding it on
p. 338 and Aselliscus following on the same page; the Aselliscus build
confirms its heading stands on p. 338 immediately after Anthops);
Cabreramops before Myopterus (p. 476 — the Cabreramops build records
Myopterus following immediately in the same column; the Myopterus
build confirms it stands on p. 476 after Cabreramops). No judgement
call was needed: each tie is settled by a layout record in one of the
two builds. The assembler and checks live in
`Nowak_1999_Chiroptera_snapshot.R` and `Nowak_1999_Chiroptera.R` beside
this README (re-runnable); the per-genus builds remain the audit
layer.

## Verification (all run Dec 14, 2026, and passing)

- **Row total:** 345 built rows = the sum of the 36 genera's verified
  counts, matched genus by genus, not just in aggregate (reader
  check 1). The total reconciles **exactly** with the Dec 12, 2026
  tally (36 genera, 345 rows), and FILING_PLAN.md §1 agrees; no tally
  adjustment arises in this order.
- **Population-form check:** every one of the 345 rows' qualifiers
  begins with the `population form:` segment — **0 failures in all 36
  genera**, so no genus in this order needs the §5.2 retrofit.
  Population form: wild 344, unspecified 1 (the Rhinolophus
  MaxLongevity_yr row — "seldom exceeds 6–7" years, Lekagul and
  McNeely 1977, longevity stated without provenance, Rule R8; the
  build records the Rule W(ii) wild alternative in its README);
  captivity: free-ranging 93, captive 11, unspecified 241.
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader
  check 3), and none repeats within a genus.
- **Snapshot:** 236 sections; the merged snapshot's section texts are
  token-identical to the concatenation of the 36 frozen per-genus
  snapshots (28,164 tokens, sequence-identical). The snapshot script
  re-run reports "unchanged", and the reader regenerates the item CSV
  byte-identically (md5 0a2cdecf8c5cb2c43835622c64eee49d across the
  assembler's output and the reader run).
- **Scope:** 229 rows at species scope, 116 at genus scope, as built.
  All 345 rows data_role = secondary.

## Assembly findings

1. **No item-column variant fired.** All 36 builds stand in the
   standard 11-column item layout, so the assembler's by-name
   projection (the Manis case in the Pholidota filing) did not fire
   and no columns were dropped or renamed.
2. **No snapshot-column variant fired.** All 36 builds carry the
   standard (section, locator, section_text) snapshot layout.
3. **Species keys:** all 36 keys stand in the standard four-column
   format (species_as_printed, species_harmonised, match_level,
   note); the merged key holds 312 rows. One recovery fired: a
   Pteropus key row's note carries unquoted commas ("…(Hayssen, Van
   Tienhoven, and Van Tienhoven 1993)") and its overflow fields were
   rejoined into the note at the merge.
4. **Definitions:** 30 of the 36 genera carry definitions in the
   exemplar 10-column format; the merged definitions file holds 330
   de-duplicated rows from those 30. The remaining 6 genera's
   definitions files use other schemas and are excluded from the
   merge, remaining in the audit layer: Rhinolophus (item-level
   schema: item_id / item_folder / doi / citation / …), Ametrida
   (column / role / definition / allowed_values_or_format / …), and
   Asellia, Brachyphylla, Ardops and Antrozous (column / description /
   unit_or_type / source_in_item / …). No definitions row needed the
   unquoted-comma recovery parse. One merged row (from Pteropus)
   carries an empty Source Note, as built.
5. **BOM:** all 36 snapshot CSVs carry a UTF-8 BOM; the item CSVs,
   species keys and definitions files carry none. Reads normalised on
   the BOM; outputs follow the repo convention (BOM on the item CSV,
   snapshot and public TSV; none on the key and definitions).

## Open flags carried from the builds (not resolved by this assembly)

- **Eumops, p. 485 caption note (owed).** The Eumops account's one
  photograph caption stands at the top of p. 485 (*Eumops perotis*,
  photo by Lloyd G. Ingles) and is embedded in the snapshot as the
  `plate_485` section; a caption note for p. 485 remains owed in the
  build record (the programme's open capture-adjacent flags). No
  extracted row in this item derives from the caption, so the open
  note affects no figure here; it is carried unresolved for the
  human-RA pass.
- **Rhinonycteris, p. 340 caption check (owed; no build).**
  Rhinonycteris has no per-genus build and is not among this item's
  36 genera: its account (vol. 1, pp. 339–340, standing between
  Aselliscus and Triaenops) was captured but not built (transcription
  banked at `transcriptions/Rhinonycteris_pp339-340.md`; not on the
  527-genus worklist). That transcription's header carries an
  unresolved FLAG: two reads conflict over a second photograph at the
  foot of p. 340 (a golden horseshoe bat, photo by G. B. Baker /
  National Photographic Index of Australian Wildlife) and whether its
  caption belongs to the account — to be checked against the page
  image at build time. The flag is recorded here because the genus
  stands in this order; nothing in this item depends on it, and this
  assembly does not resolve it.

## Judgement calls carried from the per-genus builds (not re-litigated)

Each genus's own README (in its build folder, the audit layer)
records its judgement calls, merge-alignment divergences and
human-check lists in full; assembly carries them into this item
unchanged. The order-level calls made or confirmed at assembly are
the two same-page sequences (Assembly, above) and the §6.3 remap
(above).

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Eidolon | eidolon | p. 260 | 12 |
| Boneia | boneia | p. 263 | 4 |
| Pteropus | pteropus | p. 264 | 29 |
| Acerodon | acerodon | p. 271 | 8 |
| Aproteles | aproteles | p. 276 | 4 |
| Balionycteris | balionycteris | p. 290 | 4 |
| Aethalops | aethalops | p. 291 | 4 |
| Alionycteris | alionycteris | p. 295 | 3 |
| Balantiopteryx | balantiopteryx | p. 315 | 12 |
| Rhinolophus | rhinolophus | p. 328 | 21 |
| Asellia | asellia | p. 337 | 10 |
| Anthops | anthops | p. 338 | 3 |
| Aselliscus | aselliscus | p. 338 | 7 |
| Anoura | anoura | p. 373 | 14 |
| Brachyphylla | brachyphylla | p. 380 | 8 |
| Artibeus | artibeus | p. 397 | 20 |
| Ardops | ardops | p. 400 | 3 |
| Ariteus | ariteus | p. 401 | 3 |
| Ametrida | ametrida | p. 403 | 4 |
| Amorphochilus | amorphochilus | p. 411 | 4 |
| Barbastella | barbastella | p. 454 | 7 |
| Antrozous | antrozous | p. 459 | 13 |
| Bauerus | bauerus | p. 461 | 4 |
| Molossops | molossops | p. 474 | 11 |
| Neoplatymops | neoplatymops | p. 475 | 10 |
| Cabreramops | cabreramops | p. 476 | 3 |
| Myopterus | myopterus | p. 476 | 4 |
| Tadarida | tadarida | p. 477 | 31 |
| Chaerephon | chaerephon | p. 479 | 20 |
| Mops | mops | p. 481 | 7 |
| Otomops | otomops | p. 482 | 6 |
| Nyctinomops | nyctinomops | p. 483 | 11 |
| Eumops | eumops | p. 484 | 15 |
| Promops | promops | p. 485 | 8 |
| Molossus | molossus | p. 486 | 11 |
| Cheiromeles | cheiromeles | p. 488 | 7 |
| **Total** | **36 genera** |  | **345** |
