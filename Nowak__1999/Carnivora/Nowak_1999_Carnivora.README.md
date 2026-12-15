# Nowak_1999_Carnivora — order item

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — CARNIVORA, vol. 1, printed
pp. 636–836, and vol. 2, printed pp. 844–895 (the order straddles the
volume break between Acinonyx and Arctocephalus). DOI
10.56021/9780801857898. All rows data_role = secondary.

**Status: assembled for filing on Dec 14, 2026 under FILING_PLAN.md §2
(per-order filing grain, decided Dec 12, 2026), as amended Dec 14, 2026:
filing is AddON-only, so this item is registered by a new row in
`__ReadMeAddON.xlsx` (row 98). Human visual check: Pending human RA.**

**No live item is superseded by this filing.** The order has no live
per-genus registry items: the verified live census of Dec 12, 2026
(FILING_PLAN.md §0/§1) records none for Carnivora, and a column-J
census of the AddON base on Dec 14, 2026 confirms that no
Carnivora-genus row and no `Nowak__1999_Carnivora` row stands in
`__ReadMeAddON.xlsx`. This item is a pure first registration of the
current builds; no SUPERSEDED entry is recorded for this order.

**Felis — the flagship item, at its completion build.** Felis enters
this item at its **v2 completion build** (folder `felis-v2/`, built
Dec 12, 2026; 348 rows), which supersedes the v1 build of Dec 11,
2026 (332 rows, folder `felis/`) by restoring the *bieti*,
*rubiginosa* and *jacobita* accounts omitted from v1. Its completion
discharges the programme's most visible open flag (FILING_PLAN.md §3
step 5). The row count follows the plan's §0/§2-step-4 adjustment to
the Dec 12, 2026 tally (tally 332 at the superseded build → 348 at
v2); every other genus reconciles against the tally exactly. The
superseded v1 build stays on disk untouched as part of the audit
layer.

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was applied during concatenation: **6 rows in
5 pinniped genera** carried the `GroupSize` form and were remapped
(Zalophus 1, Phocarctos 1, Lobodon 1, Mirounga 1, Phoca 2), bringing
the item's `SocialGroupSize` rows to 59; no `GroupSize` or
`GroupSize_max` row remains, and no `SocialGroupSize_max` row stands.
The per-genus audit builds keep their as-built forms; the remap is
logged per genus in the assembly record.

## Assembly

Scripted concatenation of the 90 genera's current builds (highest
`-vN` folder per genus; only Felis is versioned in this order, at
`felis-v2/`) in the book's printed order — by first printed page from
the snapshot heading locators, with the five same-page sequences
resolved from the builds' own layout records: Lycalopex before
Pseudalopex (p. 648 — the Lycalopex account stands in the right-hand
column between the end of Urocyon and the PSEUDALOPEX heading);
Genetta before Viverricula (p. 751 — the Viverricula heading stands
at the foot of the page, below the Genetta heading and species list);
Prionodon before Nandinia (p. 756 — the Prionodon account stands
above the genus Nandinia in the printed layout); Galidictis before
Mungotictis (p. 769 — Galidia precedes Galidictis in the Herpestidae
run, and the Galidictis text stands entire on p. 769); Paracynictis
before Suricata (p. 783 — **a judgement call**: no disk record
discriminates the two accounts, both spanning pp. 783–784;
alphabetical order is used). The assembler and checks live in
`Nowak_1999_Carnivora_snapshot.R` and `Nowak_1999_Carnivora.R` beside
this README (re-runnable); the per-genus builds remain the audit
layer.

## Verification (all run Dec 14, 2026, and passing)

- **Row total:** 2,318 built rows = the sum of the 90 genera's
  verified counts, matched genus by genus, not just in aggregate
  (reader check 1): the tally-reconciliation sum for the order
  (2,302) plus the documented Felis v2 adjustment (+16). FILING_PLAN.md
  §1 agrees (90 genera, 2,318 rows).
- **Population-form check:** every one of the 2,318 rows' qualifiers
  begins with the `population form:` segment — **0 failures in all 90
  genera**, so no genus in this order needs the §5.2 retrofit.
  Population form: wild 2,195, domestic 37, feral 23, unspecified 63
  (the domestic and feral rows stand in Canis — domestic 18, feral
  15 — Felis — domestic 18, feral 8 — and Mustela — domestic 1);
  captivity: free-ranging 362, captive 188, unspecified 1,768.
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader
  check 3). Four tuples repeat *within* a genus but are distinct
  statements differing in value_as_printed, qualifier or citation,
  and stand as built: *Arctocephalus gazella* TotalLen_mm (NA/NA —
  two statements standing without numeric bounds as printed),
  *Genetta* TailLen_mm 390–530 mm, *Mustela vison* LitterSize_mean
  4, and *Panthera onca* EstrusDuration_d 6–17 days.
- **Snapshot:** 651 sections; the merged snapshot's section texts are
  token-identical to the concatenation of the 90 frozen per-genus
  snapshots (147,401 tokens, sequence-identical). The snapshot script
  re-run reports "unchanged", and the reader regenerates the item CSV
  byte-identically (md5 cf924260e3a2054614555654d1bfe35f across the
  assembler's output and the reader run).
- **Scope:** 2,159 rows at species scope, 159 at genus scope, as
  built. All 2,318 rows data_role = secondary.

## Assembly findings

1. **No item-column variant fired.** All 90 builds stand in the
   standard 11-column item layout, so the assembler's by-name
   projection (the Manis case in the Pholidota filing) did not fire
   and no columns were dropped or renamed.
2. **Snapshot-column variants in three builds** (Canis, Ursus,
   Mustela), which carry the (section, text, source_locator) layout,
   mapped onto the standard (section, locator, section_text) layout
   by column name. No text was altered.
3. **Four species keys use variant formats** and were mapped onto
   the standard four columns (species_as_printed, species_harmonised,
   match_level, note), preserving every row's note verbatim: Mustela
   (name_as_printed / accepted_name / mapping_status / notes),
   Proteles (printed_name / proposed_name / status_in_account /
   notes), and Lobodon and Erignathus (printed_form / kind / status /
   canonical_name / note — the kind column, carrying species/genus
   rank, is not carried into the standard key; its content is
   recoverable from the printed form and the note). The merged key
   holds 318 rows.
4. **Definitions:** 86 of the 90 genera carry definitions in the
   exemplar 10-column format; the merged definitions file holds 956
   de-duplicated rows from those 86. The other 4 genera's definitions
   files use other schemas and are excluded from the merge, remaining
   in the audit layer (conversions owed there): Mustela, Atilax,
   Lobodon and Erignathus. Definitions rows in 14 genera (Canis 10,
   Chrysocyon 1, Ursus 9, Poecilogale 4, Spilogale 4, Lutra 11,
   Enhydra 8, Civettictis 11, Proteles 7, Crocuta 4, Zalophus 1,
   Monachus 1, Hydrurga 1, Leptonychotes 1) carry **unquoted commas or
   short rows** in the source files and were reconstructed at the
   merge (fields 1–8 as parsed; the Source Note recovered as the
   trailing field run beginning "Genus … account"; the middle
   rejoined as the Note; short rows padded) and properly quoted in
   the merged file. A few genera's Source Notes are worded
   non-standardly (Enhydra and Suricata carry per-row provenance
   notes; Proteles carries "Nowak 1999" / "POPULATION_FORM_SPEC.md";
   Crocuta carries a "How to cite" line; Otocolobus and Profelis name
   their accounts without the "Genus … account" form; Ursus and
   Spilogale each carry one row with an empty Source Note) and stand
   as printed in their builds.
5. **BOM:** all 90 snapshot CSVs and 15 of the 90 item CSVs carry a
   UTF-8 BOM; the species keys and definitions files carry none.
   Reads normalised on the BOM; outputs follow the repo convention
   (BOM on the item CSV, snapshot and public TSV; none on the key and
   definitions).

## Judgement calls carried from the per-genus builds (not re-litigated)

Each genus's own README (in its build folder, the audit layer)
records its judgement calls, merge-alignment divergences and
human-check lists in full; assembly carries them into this item
unchanged. The order-level calls made or confirmed at assembly are
the five same-page sequences (Assembly, above), the Felis v2
completion (above), and the §6.3 remap (above). Two build-level
divergences recur across the order and are flagged here for merge
alignment, as the builds themselves record them: the monotypic-genus
scope handling (most monotypic Carnivora builds stand at species
scope; the Atelocynus build stands at genus scope instead — both
handlings on record in the builds), and activity-cycle statements
standing audit-only in the snapshot in several builds (Galidictis,
Lutra-lineage precedent) rather than on `ActivityCycle` rows.

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Vulpes | vulpes | p. 636 | 79 |
| Fennecus | fennecus | p. 643 | 10 |
| Alopex | alopex | p. 644 | 14 |
| Urocyon | urocyon | p. 647 | 15 |
| Lycalopex | lycalopex | p. 648 | 4 |
| Pseudalopex | pseudalopex | p. 648 | 12 |
| Dusicyon | dusicyon | p. 650 | 2 |
| Cerdocyon | cerdocyon | p. 651 | 13 |
| Nyctereutes | nyctereutes | p. 652 | 23 |
| Atelocynus | atelocynus | p. 653 | 5 |
| Speothos | speothos | p. 654 | 14 |
| Canis | canis | p. 655 | 150 |
| Chrysocyon | chrysocyon | p. 672 | 12 |
| Otocyon | otocyon | p. 673 | 16 |
| Cuon | cuon | p. 674 | 18 |
| Lycaon | lycaon | p. 676 | 13 |
| Ursus | ursus | p. 681 | 98 |
| Ailuropoda | ailuropoda | p. 693 | 16 |
| Ailurus | ailurus | p. 695 | 16 |
| Bassariscus | bassariscus | p. 696 | 11 |
| Procyon | procyon | p. 698 | 21 |
| Nasua | nasua | p. 700 | 17 |
| Potos | potos | p. 702 | 17 |
| Mustela | mustela | p. 705 | 184 |
| Vormela | vormela | p. 714 | 11 |
| Martes | martes | p. 716 | 98 |
| Eira | eira | p. 720 | 15 |
| Galictis | galictis | p. 721 | 10 |
| Ictonyx | ictonyx | p. 723 | 13 |
| Poecilogale | poecilogale | p. 724 | 13 |
| Gulo | gulo | p. 726 | 20 |
| Mellivora | mellivora | p. 727 | 9 |
| Arctonyx | arctonyx | p. 730 | 8 |
| Taxidea | taxidea | p. 731 | 18 |
| Spilogale | spilogale | p. 733 | 15 |
| Lutra | lutra | p. 737 | 17 |
| Aonyx | aonyx | p. 743 | 18 |
| Enhydra | enhydra | p. 745 | 17 |
| Viverra | viverra | p. 749 | 10 |
| Civettictis | civettictis | p. 750 | 4 |
| Genetta | genetta | p. 751 | 16 |
| Viverricula | viverricula | p. 751 | 8 |
| Prionodon | prionodon | p. 756 | 7 |
| Nandinia | nandinia | p. 756 | 11 |
| Arctogalidia | arctogalidia | p. 757 | 9 |
| Paradoxurus | paradoxurus | p. 758 | 14 |
| Paguma | paguma | p. 759 | 9 |
| Arctictis | arctictis | p. 761 | 14 |
| Hemigalus | hemigalus | p. 762 | 8 |
| Chrotogale | chrotogale | p. 763 | 7 |
| Fossa | fossa | p. 765 | 7 |
| Eupleres | eupleres | p. 766 | 9 |
| Galidia | galidia | p. 768 | 8 |
| Galidictis | galidictis | p. 769 | 3 |
| Mungotictis | mungotictis | p. 769 | 10 |
| Herpestes | herpestes | p. 771 | 19 |
| Galerella | galerella | p. 773 | 9 |
| Mungos | mungos | p. 774 | 13 |
| Ichneumia | ichneumia | p. 780 | 11 |
| Atilax | atilax | p. 781 | 11 |
| Cynictis | cynictis | p. 782 | 18 |
| Paracynictis | paracynictis | p. 783 | 8 |
| Suricata | suricata | p. 783 | 18 |
| Cryptoprocta | cryptoprocta | p. 785 | 10 |
| Proteles | proteles | p. 786 | 14 |
| Hyaena | hyaena | p. 790 | 22 |
| Crocuta | crocuta | p. 791 | 20 |
| Felis | felis-v2 | p. 796 | 348 |
| Otocolobus | otocolobus | p. 804 | 12 |
| Profelis | profelis | p. 812 | 4 |
| Neofelis | neofelis | p. 820 | 12 |
| Panthera | panthera | p. 821 | 118 |
| Acinonyx | acinonyx | p. 834 | 23 |
| Arctocephalus | arctocephalus | p. 844 | 86 |
| Zalophus | zalophus | p. 852 | 17 |
| Phocarctos | phocarctos | p. 855 | 10 |
| Neophoca | neophoca | p. 857 | 18 |
| Otaria | otaria | p. 859 | 11 |
| Eumetopias | eumetopias | p. 860 | 11 |
| Odobenus | odobenus | p. 862 | 17 |
| Monachus | monachus | p. 869 | 24 |
| Lobodon | lobodon | p. 871 | 16 |
| Hydrurga | hydrurga | p. 873 | 14 |
| Leptonychotes | leptonychotes | p. 874 | 13 |
| Ommatophoca | ommatophoca | p. 875 | 13 |
| Mirounga | mirounga | p. 877 | 33 |
| Erignathus | erignathus | p. 881 | 12 |
| Cystophora | cystophora | p. 882 | 13 |
| Halichoerus | halichoerus | p. 884 | 18 |
| Phoca | phoca | p. 886 | 86 |
| **Total** | **90 genera** |  | **2318** |
