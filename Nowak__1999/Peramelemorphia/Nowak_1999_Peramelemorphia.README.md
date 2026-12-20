# Nowak_1999_Peramelemorphia — order item

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — PERAMELEMORPHIA, vol. 1, printed
pp. 71–81. DOI 10.56021/9780801857898. All rows data_role = secondary.

**Status: assembled for filing on Dec 14, 2026 under FILING_PLAN.md §2
(per-order filing grain, decided Dec 12, 2026), as amended Dec 14, 2026:
filing is AddON-only, so this item is registered by a new row in
`__ReadMeAddON.xlsx` (row 92) and the per-genus item it supersedes is
retired on paper only — its AddON row, repo files and public TSV stay in
place. Human visual check: Pending human RA.**

**Live item superseded.** This item supersedes the order's one live
per-genus registry item, recorded as SUPERSEDED in
`_SOURCE_DISPOSITION_REGISTER.md` in the same PR: Nowak__1999_Isoodon
(`__ReadMeAddON.xlsx` row 57; "Nowak (1999) Genus ISOODON Desmarest,
1817 (Short-nosed Bandicoots), pp. 73-75") — the row as it stands in the
AddON on main after the owner's Dec 14, 2026 registry move (commit
80ac6e8 "updated registry" moved all 62 remaining live per-genus Nowak
items out of the item registry (main table) into the item registry (AddON table); Isoodon's former
The registry row was in the block removed by that move),
verified Dec 14, 2026. **The live item was built from a different
edition's text** (FILING_PLAN.md §0/§1: Isoodon is one of the nine
confirmed wrong-edition genera that are actually live). Under the
Dec 14, 2026 amendment the item's AddON row is not removed and its repo
files and public TSV are not deleted; the supersession is recorded in
the register only. The order item is assembled from the verified
per-genus builds, never from the live item's data.

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was applied during concatenation: **no row in
this order carries either `GroupSize` form**, so zero rows were
remapped; the item's single `SocialGroupSize` row stands as built.
`EmbryoCount` stands as built in the genera that carry it.

## Assembly

Scripted concatenation of the 8 genera's current builds (no
Peramelemorphia genus build is versioned; every genus's current folder
is the plain genus folder) in the book's printed order — by first
printed page from the snapshot heading locators: Macrotis (p. 71),
Chaeropus (p. 72), Isoodon (p. 73), Perameles (p. 75), Echymipera
(p. 77), Rhynchomeles (p. 78), Microperoryctes (p. 79), Peroryctes
(p. 81). No two genera share a first page, so no same-page sequence
needed resolving. The assembler and checks live in
`Nowak_1999_Peramelemorphia_snapshot.R` and
`Nowak_1999_Peramelemorphia.R` beside this README (re-runnable); the
per-genus builds remain the audit layer.

## Verification (all run Dec 14, 2026, and passing)

- **Row total:** 101 built rows = the sum of the 8 genera's verified
  counts in `tally-reconciliation-2026-12-12.csv`, matched genus by
  genus, not just in aggregate (reader check 1).
- **Population-form check:** every one of the 101 rows' qualifiers
  begins with the `population form:` segment — **0 failures in all 8
  genera**, so no genus in this order needs the §5.2 retrofit.
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader check 3),
  and none repeats within a genus.
- **Snapshot:** 50 sections; the merged snapshot's section texts are
  token-identical to the concatenation of the 8 frozen per-genus
  snapshots (5,812 tokens, sequence-identical). The snapshot script
  re-run reports "unchanged", and the reader regenerates the item CSV
  byte-identically (md5 cf982960a58ac7699f12dd0f490ccd6e across the
  assembler's output and the reader run; the 14 December 2026 name cleanup
  rewrote the old project name in one note cell (line 15 of the CSV), so the
  file's current md5 is ab14091fe64d0b2150aaa99513051613).

## Assembly findings

1. **Item-column variants in four builds.** Chaeropus, Isoodon,
   Echymipera and Microperoryctes stand in the older item layout
   (`taxonomic_scope` / `nowak_page` column names, different column
   order); Macrotis, Perameles, Rhynchomeles and Peroryctes use the
   standard layout. All eight were projected onto the standard
   11-column item layout by column name at assembly; the reader applies
   the same projection, so regeneration is byte-identical. Snapshot
   columns are uniform across all eight builds (section, locator,
   section_text), and all eight species keys already stand in the
   standard four-column format (merged key: 41 rows, notes verbatim).
2. **Definitions:** 7 of the 8 genera carry definitions in the exemplar
   10-column format; the merged definitions file holds 77
   de-duplicated rows from those 7. Macrotis's definitions file uses a
   different schema (column / description / unit_or_type / …) and is
   excluded from the merge, remaining in the audit layer (conversion
   owed there). Four definitions rows (Chaeropus 1, Echymipera 1,
   Rhynchomeles 1, Microperoryctes 1) carry **unquoted commas in the
   Note and/or Source Note fields** in the source files and were
   reconstructed at the merge by the pipeline's recovery parse (fields
   1–8 as parsed; the middle rejoined as the Note; the final field as
   the Source Note) and properly quoted in the merged file. Four
   genera's Source Notes are worded non-standardly ("Frozen snapshot
   (Nowak_1999_<Genus>_snapshot.csv) of the genus account." —
   Chaeropus, Isoodon, Echymipera, Microperoryctes) and stand as
   printed in their builds.
3. **BOM:** all 8 snapshot CSVs and 5 of 8 item CSVs carry a UTF-8 BOM;
   no species key or definitions file does. Reads normalised on the
   BOM; outputs follow the repo convention (BOM on the item CSV,
   snapshot and public TSV; none on the key and definitions).

## Judgement calls carried from the per-genus builds (not re-litigated)

- **Family discrepancies, filed as printed.** Macrotis: the checklist
  carries Thylacomyidae (ex AnAge); the printed heading reads
  PERAMELIDAE. Echymipera and Peroryctes: the printed heading reads
  PERORYCTIDAE; the checklist carries Peramelidae (ex AnAge, not
  verified against the book). Rhynchomeles: the checklist scaffold's
  family likewise differs from the printed heading. Each item is built
  under the printed family; checklist annotations are owed (§4).
- **Scaffold-only checklist rows.** Chaeropus stands on the checklist
  only as a Tier 4 screening-only scaffold (Chaeropodidae, "account
  p. 71", unverified), and Microperoryctes likewise (Peramelidae,
  "account p. 81"); the book prints full separate genus accounts for
  both (pp. 72–73 and pp. 79–81 respectively), and both are built as
  printed under Peramelemorphia. Checklist annotations are owed.
- **Compressed ranges stand as printed, with NA bounds** (the Cerdocyon
  handling; expanded readings recorded in the builds for merge only):
  Chaeropus head-and-body "230–60 mm"; Isoodon *I. auratus*
  head-and-body "210–95 mm"; Rhynchomeles's ranges (e.g. "105–30 mm");
  Microperoryctes's four (*M. murina* head-and-body "150–75 mm" and
  tail "105–10 mm"; *M. papuensis* tail "135–55 mm" and weight
  "137–84 grams"). All head the genera's human-RA check lists.
- **The Isoodon heading flag.** The source transcription's heading line
  reads "DIPROTODONTIA; PERAMELIDAE; Genus ISOODON" and the snapshot
  keeps it exactly as transcribed, although the checklist, the worklist,
  the capture inventory and the live item all file the genus under
  Peramelemorphia. Carried unresolved, as in the build — not silently
  flipped at assembly.
- **Page-image-only transcriptions.** The Isoodon snapshot was
  transcribed from the page images only because the scan's text layer
  is corrupted for this account (it drops small words and invents
  figures); the Echymipera snapshot likewise, its scan text layer
  carrying a spool-and-line / diet paragraph that is not in the printed
  book and was excluded at capture.
- **Chaeropus citation discipline.** In the breeding sentence the
  closing citation (Collins 1973) attaches to the mammae clause it
  follows: the TeatNumber row is cited, the LitterSize_max row in the
  same sentence is not. The build records the sentence-level merge
  alternative (Collins 1973 covering both rows); it is carried here
  unchanged.
- **Peroryctes's 13-gram pouch young is not extracted** (a pouch young
  of unstated age is neither a birth nor a weaning mass; the build's
  table check enforces that no row carries the value 13), and
  Perameles's enclosure social statements carry no group-size figure
  and stand unextracted, as built.
- **AnAge cross-checks owed.** Macrotis, Perameles, Echymipera and
  Peroryctes are Tier 3 AnAge-provenance builds whose checklist notes
  record AnAge entries citing Nowak 1999; the AnAge double-count
  cross-check is owed at filing, as for the other Tier 3 items
  (FILING_PLAN.md §4/§5.1 accompaniment, not a blocker).

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Macrotis | macrotis | p. 71 | 15 |
| Chaeropus | chaeropus | p. 72 | 4 |
| Isoodon | isoodon | p. 73 | 27 |
| Perameles | perameles | p. 75 | 23 |
| Echymipera | echymipera | p. 77 | 12 |
| Rhynchomeles | rhynchomeles | p. 78 | 2 |
| Microperoryctes | microperoryctes | p. 79 | 10 |
| Peroryctes | peroryctes | p. 81 | 8 |
| **Total** | **8 genera** |  | **101** |
