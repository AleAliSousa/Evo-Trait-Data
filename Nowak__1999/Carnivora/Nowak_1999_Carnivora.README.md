# Nowak_1999_Carnivora — order item (REVISED 2026-12-18)

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — CARNIVORA, vol. 1, printed
pp. 636–836, and vol. 2, printed pp. 844–895 (the order straddles the
volume break between Acinonyx and Arctocephalus). DOI
10.56021/9780801857898. All rows data_role = secondary.

**Status: REVISED again on Dec 18, 2026. This set supersedes the
item as revised on Dec 17, 2026 (109 genera, 2,514 rows) by
folding in the six genus accounts the completeness audit of
Dec 17, 2026 found missing from the order's coverage of the book
(Bdeogale, Rhynchogale, Poiana, Macrogalidia, Lyncodon,
Nasuella — captured from the archive.org page images on
Dec 18, 2026 and built the same day; 38 rows). The item now
covers 115 genera: 2,552 rows, 835 snapshot sections. The
Dec 17, 2026 revision itself folded in the order's 19 remaining
banked genus builds over the original filing (90 genera,
2,318 rows). This revision is staged locally only; no PR has
been opened for it. Registration is by the item's registry
record file (step 52); of that record only the N.B. changes, to
the counts in this README. Human visual check: Pending human
RA.**

**No live item is superseded by this filing.** The order has no live
per-genus registry items: the verified live census of Dec 12, 2026
(FILING_PLAN.md §0/§1) records none for Carnivora, and a column-J
census of the AddON base on Dec 14, 2026 confirms that no
Carnivora-genus row and no `Nowak__1999_Carnivora` row stands in
the item registry (AddON table). This item is a pure first registration of the
current builds; no SUPERSEDED entry is recorded for this order.
The 19 genera folded in by the 2026-12-17 revision were likewise
never registered as per-genus items, so the revision supersedes
nothing either; it is recorded as a new decision-history entry
(2026-12-17) referencing the original filing (PR #12).
The six genera folded in by the 2026-12-18 revision were likewise
never registered as per-genus items; that revision is recorded
by a new disposition record and decision-history entry
(2026-12-18) noting that it supersedes the item's 2026-12-17
revised state.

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
standardisation (§6.3) was applied during concatenation: **11 rows in
7 genera** carried the `GroupSize` form and were remapped — the 6
filed rows in 5 pinniped genera (Zalophus 1, Phocarctos 1, Lobodon 1,
Mirounga 1, Phoca 2) plus 5 rows in the 2026-12-17 builds folded in
by that revision (Callorhinus 4, Pteronura 1). The six builds
folded in by the 2026-12-18 revision carry no `GroupSize` rows,
so the remap does not fire for them; their five social statements
stand on `SocialGroupSize` as built, bringing the item's
`SocialGroupSize` rows to 82; no `GroupSize` or `GroupSize_max`
row remains, and no `SocialGroupSize_max` row stands.
The per-genus audit builds keep their as-built forms; the remap is
logged per genus in the assembly record.

## Assembly

Scripted concatenation of the 115 genera's current builds (highest
`-vN` folder per genus; only Felis is versioned in this order, at
`felis-v2/`) in the book's printed order. The 2026-12-17 revision
assembles by scripted insertion into the filed item, the 19 new
genera standing at their printed places: Tremarctos after Lycaon;
Bassaricyon after Potos; Meles after Mellivora; Mydaus after
Arctonyx; Melogale after Taxidea; Mephitis and Conepatus after
Spilogale; Lutrogale, Lontra and Pteronura after Lutra; Diplogale
after Hemigalus; Cynogale after Chrotogale; Salanoia after
Mungotictis; Crossarchus, Liberiictis, Helogale and Dologale after
Mungos; Parahyaena after Proteles; Callorhinus after Acinonyx, at
the volume break before Arctocephalus. The 2026-12-18 revision
likewise assembles by scripted insertion into the 2026-12-17
revised item, the six new genera standing at their printed
places: Nasuella after Nasua; Lyncodon after Galictis; Poiana
after Genetta; Macrogalidia after Paguma; Bdeogale after
Dologale, with Rhynchogale immediately after Bdeogale, before
Ichneumia — by first printed page from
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

## Verification (filed set run Dec 14, 2026; revisions re-verified at their assemblies, Dec 17 and Dec 18, 2026 — all passing)

- **Row total:** 2,552 built rows = the sum of the 115 genera's
  verified counts, matched genus by genus, not just in aggregate
  (reader check 1): the filed 2,318 (the tally-reconciliation sum
  for the order, 2,302, plus the documented Felis v2 adjustment,
  +16) plus the 19 genus builds of 2026-12-17 (+196) plus the six
  genus builds of 2026-12-18 (+38). Each revision is a pure
  insertion: removing the 38 newest rows from this item
  reproduces the 2026-12-17 revised item row-for-row, in order
  (verified programmatically for the item CSV, snapshot, species
  key, definitions and TSV).
- **Population-form check:** every one of the 2,552 rows' qualifiers
  begins with the `population form:` segment — **0 failures in all 115
  genera**, so no genus in this order needs the §5.2 retrofit.
  Population form: wild 2,429, domestic 37, feral 23, unspecified 63
  (the domestic and feral rows stand in Canis — domestic 18, feral
  15 — Felis — domestic 18, feral 8 — and Mustela — domestic 1);
  captivity: free-ranging 403, captive 219, unspecified 1,930.
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader
  check 3). Four tuples repeat *within* a genus but are distinct
  statements differing in value_as_printed, qualifier or citation,
  and stand as built: *Arctocephalus gazella* TotalLen_mm (NA/NA —
  two statements standing without numeric bounds as printed),
  *Genetta* TailLen_mm 390–530 mm, *Mustela vison* LitterSize_mean
  4, and *Panthera onca* EstrusDuration_d 6–17 days.
- **Snapshot:** 835 sections; the merged snapshot's section texts are
  token-identical to the concatenation of the 115 frozen per-genus
  snapshots (164,879 tokens = the 2026-12-17 revision's 162,871
  plus the six new builds' 2,008, sequence-identical). The revised
  snapshot's step-48 redacted twin stands in the public position
  in this set; the unredacted revised snapshot is staged under
  `_sources_bound/` (see REVISION_NOTES.md).
- **Scope:** 2,322 rows at species scope, 230 at genus scope, as
  built. All 2,552 rows data_role = secondary.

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
   holds 416 rows (the 19 genera folded in by the 2026-12-17
   revision and the six folded in by the 2026-12-18 revision all
   carry standard-format keys).
4. **Definitions:** 111 of the 115 genera carry definitions in the
   exemplar 10-column format; the merged definitions file holds 1,231
   de-duplicated rows from those 111 (the 19 genera folded in by
   the 2026-12-17 revision and the six folded in by the
   2026-12-18 revision all carry exemplar-format definitions).
   The other 4 genera's definitions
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
6. **Revision flags carried open (2026-12-17 builds).** Two flags
   from the folded-in builds stay open for the human pass: the
   Callorhinus PAGE FLAG (its 15 breeding/life-history rows are
   stamped p. 842, the last page marked in the transcription, each
   with a PAGE FLAG in its qualifier, for RA confirmation against
   the page images — not assigned to pp. 843–844 by extent) and the
   Parahyaena density-statement tension (the three printed density
   statements — Eaton's ~1/130 sq km, Skinner's count within
   20 sq km, Mills's 1.8/100 sq km — stand on no row under the
   no-reciprocal/no-derived-density rule; the build README records
   the tension with the built Acinonyx/Ailurus reciprocal-rate
   precedent for RA decision). Gestation totals with delayed
   implantation in the new builds (Meles, Lontra, Callorhinus)
   stand unmerged with post-implantation figures, as built. All
   other judgement calls of the 19 builds are recorded in their
   own READMEs.
7. **Revision flags carried open (2026-12-18 builds).** The
   Rhynchogale head-and-body misprint ("440–85 mm" as printed,
   verified at enlarged size) is carried as printed with the low
   bound 440 and value_high NA, for RA confirmation of the
   presumed 440–485 mm reading (the Lontra handling). Bdeogale's
   three SocialGroupSize statements stand unmerged (Rosevear's
   genus-level solitary = 1 and the uncited pairs = 2 are
   separate printed statements from separate passages, plus
   Taylor's species-scope solitary = 1 for B. crassicauda), and
   its cross-checks record one noted tension (PanTHERIA's
   B. nigripes head-body length, 611.37 mm, against the printed
   pooled "375 to at least 600 mm" — the printed "at least" hedge
   covers the excess; no row changed). Poiana's LittersPerYear
   row carries Nowak's hedged "there may be two litters per
   year" as a potential rate (the Helogale precedent).
   Macrogalidia's "probably solitary" stands on SocialGroupSize 1
   (the Dactylopsila precedent). Nasuella's female specimen
   provenance is not separately stated in the account and is
   flagged in the build. All other judgement calls of the six
   builds are recorded in their own READMEs.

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
| Tremarctos | tremarctos | p. 680 | 10 |
| Ursus | ursus | p. 681 | 98 |
| Ailuropoda | ailuropoda | p. 693 | 16 |
| Ailurus | ailurus | p. 695 | 16 |
| Bassariscus | bassariscus | p. 696 | 11 |
| Procyon | procyon | p. 698 | 21 |
| Nasua | nasua | p. 700 | 17 |
| Nasuella | nasuella | p. 701 | 5 |
| Potos | potos | p. 702 | 17 |
| Bassaricyon | bassaricyon | p. 703 | 11 |
| Mustela | mustela | p. 705 | 184 |
| Vormela | vormela | p. 714 | 11 |
| Martes | martes | p. 716 | 98 |
| Eira | eira | p. 720 | 15 |
| Galictis | galictis | p. 721 | 10 |
| Lyncodon | lyncodon | p. 722 | 2 |
| Ictonyx | ictonyx | p. 723 | 13 |
| Poecilogale | poecilogale | p. 724 | 13 |
| Gulo | gulo | p. 726 | 20 |
| Mellivora | mellivora | p. 727 | 9 |
| Meles | meles | p. 728 | 16 |
| Arctonyx | arctonyx | p. 730 | 8 |
| Mydaus | mydaus | p. 730 | 6 |
| Taxidea | taxidea | p. 731 | 18 |
| Melogale | melogale | p. 732 | 5 |
| Spilogale | spilogale | p. 733 | 15 |
| Mephitis | mephitis | p. 735 | 17 |
| Conepatus | conepatus | p. 736 | 12 |
| Lutra | lutra | p. 737 | 17 |
| Lutrogale | lutrogale | p. 739 | 6 |
| Lontra | lontra | p. 740 | 15 |
| Pteronura | pteronura | p. 742 | 12 |
| Aonyx | aonyx | p. 743 | 18 |
| Enhydra | enhydra | p. 745 | 17 |
| Viverra | viverra | p. 749 | 10 |
| Civettictis | civettictis | p. 750 | 4 |
| Genetta | genetta | p. 751 | 16 |
| Poiana | poiana | p. 755 | 6 |
| Viverricula | viverricula | p. 751 | 8 |
| Prionodon | prionodon | p. 756 | 7 |
| Nandinia | nandinia | p. 756 | 11 |
| Arctogalidia | arctogalidia | p. 757 | 9 |
| Paradoxurus | paradoxurus | p. 758 | 14 |
| Paguma | paguma | p. 759 | 9 |
| Macrogalidia | macrogalidia | p. 760 | 9 |
| Arctictis | arctictis | p. 761 | 14 |
| Hemigalus | hemigalus | p. 762 | 8 |
| Diplogale | diplogale | p. 763 | 2 |
| Chrotogale | chrotogale | p. 763 | 7 |
| Cynogale | cynogale | p. 764 | 6 |
| Fossa | fossa | p. 765 | 7 |
| Eupleres | eupleres | p. 766 | 9 |
| Galidia | galidia | p. 768 | 8 |
| Galidictis | galidictis | p. 769 | 3 |
| Mungotictis | mungotictis | p. 769 | 10 |
| Salanoia | salanoia | p. 770 | 3 |
| Herpestes | herpestes | p. 771 | 19 |
| Galerella | galerella | p. 773 | 9 |
| Mungos | mungos | p. 774 | 13 |
| Crossarchus | crossarchus | p. 775 | 9 |
| Liberiictis | liberiictis | p. 776 | 7 |
| Helogale | helogale | p. 777 | 18 |
| Dologale | dologale | p. 778 | 4 |
| Bdeogale | bdeogale | p. 779 | 8 |
| Rhynchogale | rhynchogale | p. 780 | 8 |
| Ichneumia | ichneumia | p. 780 | 11 |
| Atilax | atilax | p. 781 | 11 |
| Cynictis | cynictis | p. 782 | 18 |
| Paracynictis | paracynictis | p. 783 | 8 |
| Suricata | suricata | p. 783 | 18 |
| Cryptoprocta | cryptoprocta | p. 785 | 10 |
| Proteles | proteles | p. 786 | 14 |
| Parahyaena | parahyaena | p. 787 | 15 |
| Hyaena | hyaena | p. 790 | 22 |
| Crocuta | crocuta | p. 791 | 20 |
| Felis | felis-v2 | p. 796 | 348 |
| Otocolobus | otocolobus | p. 804 | 12 |
| Profelis | profelis | p. 812 | 4 |
| Neofelis | neofelis | p. 820 | 12 |
| Panthera | panthera | p. 821 | 118 |
| Acinonyx | acinonyx | p. 834 | 23 |
| Callorhinus | callorhinus | p. 840 | 22 |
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
| **Total** | **115 genera** |  | **2552** |
