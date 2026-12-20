# Nowak_1999_Artiodactyla — order item (REVISED 2026-12-17)

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — ARTIODACTYLA, vol. 2, printed
pp. 1054–1238. DOI 10.56021/9780801857898. All rows data_role = secondary.

**Status: REVISED on Dec 17, 2026. This set supersedes the item as
filed in PR #3 (85 genera, 1,687 rows) by folding in the order's one
remaining genus build (Odocoileus, built 2026-12-17). The revised
item covers 86 genera: 1,719 rows, 740 snapshot sections. The
revision is staged locally only; no PR has been opened for it.
Registration is by record file under the owner's step 52 brief
(the generated registry workbooks are read-only views); see
REVISION_NOTES.md. Human visual check: Pending human RA.**

**Live items superseded.** This item supersedes the order's two live
per-genus registry items, recorded as SUPERSEDED in
`_SOURCE_DISPOSITION_REGISTER.md` in the same PR: Nowak__1999_Bubalus
(`__ReadMe.xlsx` Sheet1 row 968; "Nowak (1999) Genus BUBALUS
Hamilton-Smith, 1827 (Asian Water Buffalo, Tamaraw, and Anoas),
pp. 1147-1151") and Nowak__1999_Tragulus (Sheet1 row 1018; "Nowak (1999)
Genus TRAGULUS Brisson, 1762 (Asiatic Chevrotains, or Asiatic Mouse
Deer), pp. 1082-1084") — rows as they stand in the item registry on main
after the Dec 13, 2026 Diprotodontia merge (PR #1), verified Dec 14,
2026. **Both live items were built from a different edition's text**
(FILING_PLAN.md §0/§1: Bubalus and Tragulus are two of the nine
confirmed wrong-edition genera that are actually live). Under the
Dec 14, 2026 amendment neither row is removed and neither item's repo
files or public TSV are deleted; the supersession is recorded in the
register only. The order item is assembled from the verified per-genus
builds, never from the live items' data.

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3) was applied during concatenation: **9 rows
remapped** — `GroupSize` → `SocialGroupSize` in Giraffa (1), Axis (1),
Cervus (1), Rangifer (1), Bubalus (1), Oryx (1), Antidorcas (1),
Saiga (1) and Capra (1). The assembled item carries 163
`SocialGroupSize` rows and no `GroupSize` form in either variant. The
per-genus audit builds keep the as-built forms; no row's values,
qualifiers or citations were altered. `EmbryoCount` stands as built
in the genera that carry it. The Odocoileus build folded in by the
2026-12-17 revision carries no `GroupSize` form, so the revision
leaves the §6.3 total unchanged (9 remapped rows; 163
`SocialGroupSize` rows).

## Assembly

Scripted concatenation of the 86 genera's current builds (no
Artiodactyla genus build is versioned; every genus's current folder is
the plain genus folder) in the book's printed order. The 2026-12-17
revision assembles by scripted insertion into the filed item,
Odocoileus standing at its printed place between Elaphurus
(p. 1113) and Blastocerus (p. 1118) — its account stands on
pp. 1114–1118, immediately below Elaphurus on p. 1114 — by first printed
page from the snapshot heading locators, with the four same-page
sequences as they stand in the book: Moschiola before Tragulus
(p. 1082), Elaphodus before Muntiacus (p. 1094 — the Elaphodus account
stands complete on p. 1094 and Muntiacus begins on p. 1094 and runs to
p. 1096), Antilope before Dorcatragus (p. 1193), Budorcas before
Ovibos (p. 1215). Sus exists as multiple candidate item CSVs; the
counted file is the two-underscore build, per the Dec 12, 2026 recount
(see Verification). The assembler and checks live in
`Nowak_1999_Artiodactyla_snapshot.R` and `Nowak_1999_Artiodactyla.R`
beside this README (re-runnable); the per-genus builds remain the
audit layer.

## Verification (all run Dec 14, 2026, and passing)

- **Row total:** 1,719 built rows = the filed 1,687 (the sum of the
  85 genera's verified counts in `tally-reconciliation-2026-12-12.csv`,
  matched genus by genus, not just in aggregate, reader check 1)
  plus the Odocoileus build of 2026-12-17 (32 rows). The revision
  is a pure insertion: removing the 32 new rows from the revised
  item reproduces the filed item row-for-row, in order (verified
  programmatically for the item CSV, snapshot, species key,
  definitions and TSV).
- **Population-form check:** every one of the 1,719 rows' qualifiers
  begins with the `population form:` segment — **0 failures in all 86
  genera**, so no genus in this order needs the §5.2 retrofit.
  Population form: wild 1,577, domestic 21, feral 19, unspecified
  102; captivity: free-ranging 507, captive 142, unspecified 1,070;
  scope: species 1,416, genus 296, subgenus 7.
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader check 3).
  Two tuples repeat *within* a genus but are distinct statements
  differing in value_as_printed, qualifier and citation, and stand as
  built: *Capra ibex* PopulationDensity (about 1/sq km in Pakistan;
  1.0/sq km in Mongolia, Dzieciolowski et al. 1980 — alongside a third,
  9/sq km in the Alps) and *Cervus eldii* LitterSize (the uncited
  general statement and the captive Front Royal study, Monfort et al.
  1990).
- **Snapshot:** 740 sections; the merged snapshot's section texts are
  token-identical to the concatenation of the 86 frozen per-genus
  snapshots (107,765 tokens = the filed 105,470 plus the Odocoileus
  build's 2,295, sequence-identical). The revised snapshot's step-48
  redacted twin stands in the public position in this set; the
  unredacted revised snapshot is staged under `_sources_bound/`
  (see REVISION_NOTES.md).

## Assembly findings

1. **Item-column variants in three builds.** Kobus and Syncerus carry
   an extra leading `source_id` column (and a different column order),
   and Lama carries extra `item_name` and `locator` columns. All three
   were projected onto the standard 11-column item layout by column
   name at assembly; the reader applies the same projection, so
   regeneration is byte-identical.
2. **Snapshot-column variants in five builds**, mapped onto the
   standard (section, locator, section_text) layout by column name:
   Kobus and Syncerus differ only in column order; Litocranius names
   the text column `text`; Tragelaphus uses `source_locator`;
   **Sigmoceros has no locator column at all** — its 7 sections carry
   an empty locator in the merged snapshot, and its printed position
   (p. 1183, between Alcelaphus and Connochaetes) was taken from its
   item CSV's source pages. No text was altered in any of the five.
3. **Two species keys use variant formats** and were mapped onto the
   standard four columns (species_as_printed, species_harmonised,
   match_level, note), preserving every row's note verbatim:
   Hippotragus (taxon_status carried as match_level;
   proposed_canonical_name as the harmonised name; the
   proposed_canonical_rank column is not carried, its content being
   recoverable from the name and status) and Oreamnos (name_as_printed,
   canonical_name as the harmonised name, status — used / not_used —
   as match_level; the rank column is not carried). The merged key
   holds 610 rows (the Odocoileus key folded in by the 2026-12-17
   revision stands in the standard four columns; its four not_used
   rows naming Cervus, Blastocerus, Ozotoceros and Dama stand as
   built).
4. **Definitions:** 66 of the 86 genera carry definitions in the
   exemplar 10-column format; the merged definitions file holds 724
   de-duplicated rows from those 66 (the Odocoileus build folded in
   by the revision carries exemplar-format definitions; its Source
   Notes use the newer builds' "Reader: ..." style and stand as
   built). The other 20 genera's definitions
   files use other schemas and are excluded from the merge, remaining
   in the audit layer (conversions owed there): Tragulus, Okapia,
   Taurotragus, Tetracerus, Syncerus, Kobus, Redunca, Pelea,
   Hippotragus, Alcelaphus, Oreotragus, Ourebia, Madoqua, Antilope,
   Dorcatragus, Ammodorcas, Pseudonovibos, Oreamnos, Budorcas and
   Ammotragus. Twenty-two definitions rows across 10 genera
   (Catagonus 1, Lama 11, Vicugna 1, Camelus 2, Hyemoschus 1,
   Hydropotes 1, Blastocerus 1, Hippocamelus 2, Bison 1, Ovibos 1)
   carry **unquoted commas in the Note and/or Source Note fields** in
   the source files and were reconstructed at the merge (fields 1–8
   as parsed; the Source Note recovered as the trailing field run
   beginning "Genus … account"; the middle rejoined as the Note) and
   properly quoted in the merged file. A few genera's Source Notes
   are worded non-standardly (Phacochoerus and Babyrousa carry
   long-form account descriptions; Moschiola carries per-row prose
   notes; Rangifer's is empty) and stand as printed in their builds.
5. **BOM:** 54 of 85 item CSVs, 83 of 85 snapshot CSVs, 1 species key
   and 2 definitions files carry a UTF-8 BOM. Reads normalised on the
   BOM; outputs follow the repo convention (BOM on the item CSV,
   snapshot and public TSV; none on the key and definitions).
6. **Revision flags carried open (Odocoileus build, 2026-12-17).**
   The build's judgement calls stand as built and are recorded in
   its README; the headlines for the human pass: the pregnant
   female's estimated age (19–23 years, Tullar 1983) stands on
   `MaxLongevity_yr` for *O. virginianus* as the species' printed
   age extreme — a single-specimen, estimated basis, flagged in
   the build for the human pass; the *O. hemionus* 22-year record
   stands on the pooled `MaxLongevity_yr` with the printed word
   "semicaptive" preserved in the qualifier and the captivity
   axis at captive (not relabelled in the measure name); the
   social-unit composition (doe, yearling daughter, two fawns)
   stands on no row — no total derived from parts; and the
   cross-source check records weaning-age discrepancies in
   PanTHERIA and Ernest against Nowak's "about 4 months", with
   no built row changed.

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Sus | sus | p. 1054 | 37 |
| Potamochoerus | potamochoerus | p. 1058 | 15 |
| Hylochoerus | hylochoerus | p. 1059 | 12 |
| Phacochoerus | phacochoerus | p. 1060 | 19 |
| Babyrousa | babyrousa | p. 1062 | 14 |
| Catagonus | catagonus | p. 1064 | 10 |
| Pecari | pecari | p. 1065 | 15 |
| Tayassu | tayassu | p. 1066 | 12 |
| Hippopotamus | hippopotamus | p. 1068 | 19 |
| Hexaprotodon | hexaprotodon | p. 1071 | 14 |
| Lama | lama | p. 1075 | 23 |
| Vicugna | vicugna | p. 1077 | 17 |
| Camelus | camelus | p. 1078 | 18 |
| Hyemoschus | hyemoschus | p. 1081 | 15 |
| Moschiola | moschiola | p. 1082 | 8 |
| Tragulus | tragulus | p. 1082 | 11 |
| Okapia | okapia | p. 1085 | 16 |
| Giraffa | giraffa | p. 1086 | 19 |
| Moschus | moschus | p. 1089 | 18 |
| Hydropotes | hydropotes | p. 1093 | 13 |
| Elaphodus | elaphodus | p. 1094 | 8 |
| Muntiacus | muntiacus | p. 1094 | 19 |
| Megamuntiacus | megamuntiacus | p. 1096 | 5 |
| Dama | dama | p. 1098 | 17 |
| Axis | axis | p. 1100 | 24 |
| Cervus | cervus | p. 1102 | 123 |
| Elaphurus | elaphurus | p. 1113 | 11 |
| Odocoileus | odocoileus | p. 1114 | 32 |
| Blastocerus | blastocerus | p. 1118 | 8 |
| Ozotoceros | ozotoceros | p. 1119 | 12 |
| Hippocamelus | hippocamelus | p. 1122 | 9 |
| Mazama | mazama | p. 1123 | 16 |
| Pudu | pudu | p. 1124 | 11 |
| Alces | alces | p. 1126 | 16 |
| Rangifer | rangifer | p. 1128 | 23 |
| Capreolus | capreolus | p. 1131 | 21 |
| Antilocapra | antilocapra | p. 1132 | 19 |
| Tragelaphus | tragelaphus | p. 1135 | 102 |
| Taurotragus | taurotragus | p. 1143 | 25 |
| Boselaphus | boselaphus | p. 1145 | 18 |
| Tetracerus | tetracerus | p. 1146 | 10 |
| Bubalus | bubalus | p. 1147 | 31 |
| Syncerus | syncerus | p. 1151 | 20 |
| Bos | bos | p. 1153 | 51 |
| Bison | bison | p. 1161 | 20 |
| Cephalophus | cephalophus | p. 1164 | 20 |
| Sylvicapra | sylvicapra | p. 1165 | 10 |
| Kobus | kobus | p. 1166 | 32 |
| Redunca | redunca | p. 1170 | 17 |
| Pelea | pelea | p. 1172 | 12 |
| Hippotragus | hippotragus | p. 1174 | 31 |
| Oryx | oryx | p. 1175 | 34 |
| Addax | addax | p. 1178 | 14 |
| Damaliscus | damaliscus | p. 1179 | 20 |
| Alcelaphus | alcelaphus | p. 1181 | 18 |
| Sigmoceros | sigmoceros | p. 1183 | 13 |
| Connochaetes | connochaetes | p. 1184 | 16 |
| Oreotragus | oreotragus | p. 1186 | 16 |
| Ourebia | ourebia | p. 1187 | 12 |
| Raphicerus | raphicerus | p. 1188 | 13 |
| Neotragus | neotragus | p. 1189 | 21 |
| Madoqua | madoqua | p. 1191 | 19 |
| Antilope | antilope | p. 1193 | 21 |
| Dorcatragus | dorcatragus | p. 1193 | 5 |
| Aepyceros | aepyceros | p. 1194 | 20 |
| Ammodorcas | ammodorcas | p. 1196 | 6 |
| Litocranius | litocranius | p. 1197 | 12 |
| Gazella | gazella | p. 1199 | 22 |
| Antidorcas | antidorcas | p. 1202 | 16 |
| Procapra | procapra | p. 1203 | 14 |
| Pseudonovibos | pseudonovibos | p. 1204 | 2 |
| Pantholops | pantholops | p. 1205 | 12 |
| Saiga | saiga | p. 1206 | 17 |
| Pseudoryx | pseudoryx | p. 1207 | 6 |
| Capricornis | capricornis | p. 1209 | 13 |
| Naemorhedus | naemorhedus | p. 1210 | 12 |
| Oreamnos | oreamnos | p. 1212 | 21 |
| Rupicapra | rupicapra | p. 1213 | 13 |
| Myotragus | myotragus | p. 1214 | 2 |
| Budorcas | budorcas | p. 1215 | 14 |
| Ovibos | ovibos | p. 1215 | 21 |
| Hemitragus | hemitragus | p. 1219 | 19 |
| Capra | capra | p. 1220 | 94 |
| Pseudois | pseudois | p. 1228 | 15 |
| Ammotragus | ammotragus | p. 1229 | 12 |
| Ovis | ovis | p. 1231 | 36 |
| **Total** | **86 genera** |  | **1719** |
