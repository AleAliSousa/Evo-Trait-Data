# Nowak_1999_Insectivora — order item

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — INSECTIVORA, vol. 1, printed pp. 169–243.
DOI 10.56021/9780801857898. All rows data_role = secondary.

**Status: assembled for filing on Dec 12, 2026 under FILING_PLAN.md §2
(per-order filing grain, decided Dec 12, 2026). This is the filing
assembly, superseding the same day's pre-decision rehearsal assembly in
`order-items/insectivora/`. Human visual check: Pending human RA.**

**Decisions applied.** Both §6.3 build-level patches were applied to the
audit-layer builds before assembly (§2 step 2): Blarina's
`GestationLen_mean_d` row was struck in `blarina-v2/` (16 → 15 rows; the
form does not stand in variable_map.csv and the 17–22 d range row
carries the data), and Neomys's `InterbirthInterval_mo` row was added in
`neomys-v2/` (13 → 14 rows; "about 2 months", Michalak 1983). The order
total is unchanged at 534. The decided `GroupSize` → `SocialGroupSize`
standardisation was checked during concatenation: this order carries
**0 `GroupSize` rows** (23 `SocialGroupSize`), so no remapping touched
Insectivora. `EmbryoCount` stands as built in the genera that carry it.

## Assembly

Scripted concatenation of the 68 genera's current builds (highest `-vN`
folder per genus) in the book's printed order — by first printed page,
with same-page sequences resolved from the filed transcription headers
(heading column and "X follows" statements): Podogymnura before
Erinaceus (p. 174), Cryptochloris before Chrysochloris (p. 181),
Potamogale before Micropotamogale (p. 187), Soriculus before Nectogale
(p. 214), Sylvisorex before Ruwenzorisorex (p. 225), Solisorex before
Diplomesodon (p. 227), Uropsilus before Desmana (p. 230), Scaptochirus
before Euroscaptor (p. 235), Scapanulus before Parascalops (p. 239).
No row's values, qualifiers or citations were altered by assembly. The
two nil-return genera (Nesophontes, Nesiotites) contribute their
snapshot sections and nil-return statements and zero rows. The assembler
and checks live in `Nowak_1999_Insectivora_snapshot.R` and
`Nowak_1999_Insectivora.R` beside this README (re-runnable); the
per-genus builds remain the audit layer. This order has **no live
per-genus items** in the registry (verified Dec 12, 2026), so the item
supersedes nothing and its PR touches `__ReadMeAddON.xlsx` only.

## Verification (all run Dec 12, 2026, and passing)

- **Row total:** 534 built rows = the sum of the 68 genera's verified
  counts in `tally-reconciliation-2026-12-12.csv` with the two §2
  step-2 patch deltas applied (Blarina −1, Neomys +1), matched genus by
  genus, not just in aggregate (reader check 1).
- **Population-form check:** every one of the 534 rows' qualifiers
  begins with the `population form:` segment — **0 failures in all 68
  genera**, confirmed again post-patch, so no genus in this order needs
  the §5.2 retrofit.
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera, and none within
  a genus (reader check 3).
- **Snapshot:** 436 sections; the merged snapshot's section texts are
  token-identical to the concatenation of the 68 frozen per-genus
  snapshots (40,260 tokens, sequence-identical). The snapshot script
  re-run reports "unchanged", and the reader regenerates the item CSV
  byte-identically.

## Assembly findings (carried from the rehearsal, still open)

1. **Three builds freeze snapshots in a four-column layout** (section,
   note, text, locator): Sorex, Blarina, Neomys. Their per-section
   provenance notes are not carried into this merged snapshot (the
   standard layout has no note column); the notes survive in the audit
   layer.
2. **Two definitions files are not in the exemplar 10-column format**
   (Sorex: an alternate 10-column schema; Myosorex: a 4-column schema)
   and are excluded from the merged definitions file, which holds 726
   de-duplicated rows from the other 66 genera. Myosorex's
   reference-table files also use dot-separated names
   (`Nowak_1999_Myosorex.definitions.csv`,
   `Nowak_1999_Myosorex.species_key_proposed.csv`); its species key
   was found by pattern and IS included in the merged key (538 rows).
3. **Fourteen definitions rows across 10 genera** (Paraechinus,
   Hemiechinus, Chlorotalpa ×5, Blarinella, Megasorex, Nectogale,
   Chimarrogale, Anourosorex, Scutisorex, Talpa) carry **unquoted
   commas in the Note field** in the source files, which are therefore
   not strictly parseable CSV. The merge reconstructed those rows
   (fields 1–8 as parsed, middle fragments rejoined as Note, final
   field as Source Note; every reconstructed Source Note validated
   against its "Genus … account" pattern) and the merged file quotes
   them properly. The source builds' definitions files should be
   re-quoted in the audit layer.
4. **BOM:** 61 of 68 item CSVs and 65 of 68 snapshot CSVs carry a
   UTF-8 BOM (keys and definitions carry none). Reads normalised on
   the BOM; outputs follow the majority convention (BOM on the item
   CSV, snapshot and public TSV; none on the key and definitions).

## Provenance (genus — build folder — rows)

| Genus | Build folder | Rows |
|---|---|---|
| Hylomys | hylomys | 8 |
| Neotetracus | neotetracus | 3 |
| Neohylomys | neohylomys | 4 |
| Echinosorex | echinosorex-v2 | 12 |
| Podogymnura | podogymnura | 7 |
| Erinaceus | erinaceus-v2 | 15 |
| Atelerix | atelerix | 11 |
| Paraechinus | paraechinus | 11 |
| Hemiechinus | hemiechinus-v2 | 14 |
| Mesechinus | mesechinus | 2 |
| Chrysospalax | chrysospalax | 4 |
| Cryptochloris | cryptochloris | 1 |
| Chrysochloris | chrysochloris | 4 |
| Eremitalpa | eremitalpa | 4 |
| Calcochloris | calcochloris | 2 |
| Chlorotalpa | chlorotalpa | 5 |
| Amblysomus | amblysomus | 8 |
| Potamogale | potamogale-v2 | 7 |
| Micropotamogale | micropotamogale | 4 |
| Geogale | geogale-v2 | 10 |
| Oryzorictes | oryzorictes | 6 |
| Microgale | microgale-v2 | 20 |
| Limnogale | limnogale | 5 |
| Tenrec | tenrec-v2 | 12 |
| Setifer | setifer-v2 | 13 |
| Hemicentetes | hemicentetes-v2 | 11 |
| Echinops | echinops-v2 | 9 |
| Solenodon | solenodon-v2 | 11 |
| Nesophontes | nesophontes | 0 |
| Sorex | sorex | 32 |
| Blarinella | blarinella | 3 |
| Cryptotis | cryptotis-v2 | 13 |
| Blarina | blarina-v2 | 15 |
| Notiosorex | notiosorex-v2 | 7 |
| Megasorex | megasorex | 3 |
| Neomys | neomys-v2 | 14 |
| Nesiotites | nesiotites | 0 |
| Soriculus | soriculus | 11 |
| Nectogale | nectogale | 3 |
| Chimarrogale | chimarrogale | 3 |
| Anourosorex | anourosorex | 3 |
| Myosorex | myosorex | 11 |
| Crocidura | crocidura | 30 |
| Paracrocidura | paracrocidura | 4 |
| Suncus | suncus-v2 | 28 |
| Sylvisorex | sylvisorex | 4 |
| Ruwenzorisorex | ruwenzorisorex | 3 |
| Feroculus | feroculus | 3 |
| Solisorex | solisorex | 2 |
| Diplomesodon | diplomesodon-v2 | 7 |
| Scutisorex | scutisorex | 4 |
| Uropsilus | uropsilus | 3 |
| Desmana | desmana | 9 |
| Galemys | galemys | 5 |
| Scaptonyx | scaptonyx | 1 |
| Talpa | talpa-v2 | 12 |
| Scaptochirus | scaptochirus | 2 |
| Euroscaptor | euroscaptor | 6 |
| Mogera | mogera | 6 |
| Nesoscaptor | nesoscaptor | 3 |
| Parascaptor | parascaptor | 2 |
| Urotrichus | urotrichus | 7 |
| Neurotrichus | neurotrichus | 6 |
| Scapanulus | scapanulus | 2 |
| Parascalops | parascalops | 11 |
| Scalopus | scalopus-v2 | 12 |
| Scapanus | scapanus | 11 |
| Condylura | condylura | 10 |
| **Total** | **68 genera** | **534** |
