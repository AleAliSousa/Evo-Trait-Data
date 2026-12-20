# Nowak_1999_Chiroptera — order item

Item: Nowak, R. M. (1999) *Walker's Mammals of the World*, 6th edition,
Johns Hopkins University Press — CHIROPTERA, vol. 1, printed pp. 260–488.
DOI 10.56021/9780801857898. All rows data_role = secondary.

**Status: REVISED Dec 17, 2026 — this is the revised item, staged
locally in `order-items/chiroptera-revision/`; nothing has been
pushed and no PR has been opened. The original filing (36 genera,
345 rows) is PR #15 (Dec 16, 2026; correction PR #16 touched
register text only). This revision folds in the order's remaining
156 genus builds — the 154 Wave A genera of the Dec 17, 2026 gap
audit, plus Hipposideros and Rhinonycteris — each inserted at its
printed place, and supersedes the Dec 17, 2026 two-genus staging
that folded in Rhinonycteris alone (37 genera, 355 rows).
Assembled under FILING_PLAN.md §2 (per-order filing grain, decided
Dec 12, 2026), as amended Dec 14, 2026: filing is AddON-only, so
the item stands registered at `__ReadMeAddON.xlsx` row 101, whose
N.B. the revision updates in place. Human visual check: Pending
human RA.**

**No live item is superseded by this filing.** The order has no live
per-genus registry items: the verified live census of Dec 12, 2026
(FILING_PLAN.md §0/§1) records none for Chiroptera, and a column-J census
of the AddON base on Dec 14, 2026 confirms that no Chiroptera-genus row
and no `Nowak__1999_Chiroptera` row stands in the item registry (AddON table). This
item is a pure first registration of the current builds; no SUPERSEDED
entry is recorded for this order.

**Decisions applied.** The decided `GroupSize` → `SocialGroupSize`
standardisation (§6.3 — framed chiefly for the bat builds) was applied
during concatenation: **198 rows in 95 genera** carried the `GroupSize`
form and were remapped (Myotis 14, Tadarida 10, Chalinolobus 5,
Eptesicus 5, Hipposideros 5, Pteropus 5, Emballonura 4, Furipterus 4,
Glauconycteris 4, Taphozous 4, Asellia 3, Brachyphylla 3,
Corynorhinus 3, Diphylla 3, Epomophorus 3, Megaderma 3, Nyctinomops 3,
Rhinonycteris 3, Rhinopoma 3, Rhynchonycteris 3, Saccopteryx 3, and
1–2 each in 74 further genera), bringing the item's `SocialGroupSize`
rows to 254; no `GroupSize`, `GroupSize_max` or `SocialGroupSize_max`
row remains or stands. The per-genus audit builds keep their as-built
forms; the remap is logged per genus in the assembly record. (Count
note, recorded at the revision: the original filing's headline said 43
remapped rows, but its own per-genus list sums to 44 and the filed
genera's builds carry 44; the revision counts from the builds — 44
plus the folded builds' 154 = 198.)

## Assembly

Scripted concatenation of the 192 genera's current builds (no genus in
this order is versioned) in the book's printed order — by heading page
from the builds' own README and transcription layout records, with
every same-page sequence resolved from those records (among them:
Pteralopex before Styloctenium before Dobsonia, p. 273; Penthetor
before Haplonycteris, p. 292; Thoopterus before Sphaerias before
Balionycteris, p. 290; Philetor before Hesperoptenus, p. 433;
Mimetillus before Rhogeessa before Scotomanes before Scotophilus,
pp. 446–448; Bauerus before Miniopterus, p. 461; Platymops before
Molossops, p. 474; and the filed sequences Anthops before Aselliscus,
p. 338, and Cabreramops before Myopterus, p. 476, standing as filed).
No judgement call was needed: each tie is settled by a layout record
in one of the two builds. The assembler and checks live in
`Nowak_1999_Chiroptera_snapshot.R` and `Nowak_1999_Chiroptera.R` beside
this README (re-runnable); the per-genus builds remain the audit
layer.

## Verification (original filing Dec 14, 2026; revision re-verified Dec 17, 2026, and passing)

- **Row total:** 1,649 built rows = the sum of the 192 genera's verified
  counts, matched genus by genus, not just in aggregate (reader
  check 1). The total reconciles with the Dec 12, 2026 tally as
  extended by the 156 builds folded in on Dec 17, 2026 (36 genera,
  345 rows, plus 1,304), and FILING_PLAN.md §1 agrees for the
  original 36; no tally adjustment arises in this order.
- **Population-form check:** every one of the 1,649 rows' qualifiers
  begins with the `population form:` segment — **0 failures in all 192
  genera**, so no genus in this order needs the §5.2 retrofit.
  Population form: wild 1,648, unspecified 1 (the Rhinolophus
  MaxLongevity_yr row — "seldom exceeds 6–7" years, Lekagul and
  McNeely 1977, longevity stated without provenance, Rule R8; the
  build records the Rule W(ii) wild alternative in its README);
  captivity: free-ranging 475, captive 29, unspecified 1,145.
- **Duplicate scan:** no (species_as_printed, variable, value_low,
  value_high, unit) tuple is duplicated across genera (reader
  check 3), and none repeats within a genus.
- **Snapshot:** 1,370 sections; the merged snapshot's section texts are
  token-identical to the concatenation of the 192 frozen per-genus
  snapshots (125,248 tokens, sequence-identical: the filed 28,164
  plus the folded builds' 97,084). The revision assembly (run in
  Python, mirroring the reader's checks; no R interpreter in the
  staging environment) proves the insertion pure: removing the
  1,304 new rows and the 1,134 new sections from the revised files
  reproduces the filed item and snapshot row-for-row, in order,
  and the same machinery reproduces the filed files from the 36
  original builds before inserting anything.
- **Scope:** 1,154 rows at species scope, 495 at genus scope, as built.
  All 1,649 rows data_role = secondary.

## Assembly findings

1. **No item-column variant fired.** All 192 builds stand in the
   standard 11-column item layout, so the assembler's by-name
   projection (the Manis case in the Pholidota filing) did not fire
   and no columns were dropped or renamed.
2. **No snapshot-column variant fired.** All 192 builds carry the
   standard (section, locator, section_text) snapshot layout.
3. **Species keys:** all 192 keys stand in the standard four-column
   format (species_as_printed, species_harmonised, match_level,
   note); the merged key holds 1,547 rows. One recovery fired: a
   Pteropus key row's note carries unquoted commas ("…(Hayssen, Van
   Tienhoven, and Van Tienhoven 1993)") and its overflow fields were
   rejoined into the note at the merge.
4. **Definitions:** 186 of the 192 genera carry definitions in the
   exemplar 10-column format; the merged definitions file holds 2,046
   de-duplicated rows from those 186. The remaining 6 genera's
   definitions files use other schemas and are excluded from the
   merge, remaining in the audit layer: Rhinolophus (item-level
   schema: item_id / item_folder / doi / citation / …), Ametrida
   (column / role / definition / allowed_values_or_format / …), and
   Asellia, Brachyphylla, Ardops and Antrozous (column / description /
   unit_or_type / source_in_item / …). No definitions row needed the
   unquoted-comma recovery parse. One merged row (from Pteropus)
   carries an empty Source Note, as built.
5. **BOM:** all 192 snapshot CSVs carry a UTF-8 BOM; the species
   keys and definitions files carry none. The 36 filed genera's item
   CSVs carry none, while 156 of the 156 folded builds' item CSVs
   do. Reads normalised on the BOM; outputs follow the repo
   convention (BOM on the item CSV, snapshot and public TSV; none on
   the key and definitions).

## Open flags carried from the builds (not resolved by this assembly)

- **Eumops, p. 485 caption note (owed).** The Eumops account's one
  photograph caption stands at the top of p. 485 (*Eumops perotis*,
  photo by Lloyd G. Ingles) and is embedded in the snapshot as the
  `plate_485` section; a caption note for p. 485 remains owed in the
  build record (the programme's open capture-adjacent flags). No
  extracted row in this item derives from the caption, so the open
  note affects no figure here; it is carried unresolved for the
  human-RA pass.
- **Rhinonycteris, p. 340 caption check (RESOLVED Dec 17, 2026;
  genus built and folded in by this revision).** The flag carried
  in the original filing is settled: a fresh read of the p. 340
  page image under the archive.org loan confirmed the second
  photograph IS printed at the foot of p. 340, below the text
  columns, with its caption printed directly beneath it (golden
  horseshoe bat, photo by G. B. Baker / National Photographic
  Index of Australian Wildlife); the caption is filed in place in
  the transcription (`transcriptions/Rhinonycteris_pp339-340.md`)
  and stands in the snapshot as the `plate_foot` section. The
  genus was built on Dec 17, 2026 (10 rows, all at species scope
  under *Rhinonycteris aurantius*; build folder `rhinonycteris/`),
  and this revision inserts it between Aselliscus and Triaenops
  at its printed place, as one of the 156 genera folded in. Its
  judgement calls are recorded in the build's README (headline:
  the three roost-aggregation counts stand on `GroupSize` in the
  build and are remapped to `SocialGroupSize` here under §6.3;
  the 35,570-bat total population estimate stands on
  `PopulationSize_total`).

## Judgement calls carried from the per-genus builds (not re-litigated)

Each genus's own README (in its build folder, the audit layer)
records its judgement calls, merge-alignment divergences and
human-check lists in full; assembly carries them into this item
unchanged. The order-level calls made or confirmed at assembly are
the same-page sequences (Assembly, above) and the §6.3 remap
(above). The revision adds the 156 folded builds' calls (recorded
in their READMEs) unchanged.

## Provenance (genus — build folder — first page — rows)

| Genus | Build folder | First page | Rows |
|---|---|---|---|
| Eidolon | eidolon | p. 260 | 12 |
| Rousettus | rousettus | p. 261 | 25 |
| Boneia | boneia | p. 263 | 4 |
| Myonycteris | myonycteris | p. 263 | 6 |
| Pteropus | pteropus | p. 264 | 29 |
| Acerodon | acerodon | p. 271 | 8 |
| Neopteryx | neopteryx | p. 272 | 5 |
| Pteralopex | pteralopex | p. 273 | 6 |
| Styloctenium | styloctenium | p. 273 | 3 |
| Dobsonia | dobsonia | p. 273 | 10 |
| Aproteles | aproteles | p. 276 | 4 |
| Harpyionycteris | harpyionycteris | p. 276 | 9 |
| Plerotes | plerotes | p. 277 | 4 |
| Hypsignathus | hypsignathus | p. 278 | 4 |
| Epomops | epomops | p. 280 | 12 |
| Epomophorus | epomophorus | p. 281 | 10 |
| Micropteropus | micropteropus | p. 282 | 11 |
| Nanonycteris | nanonycteris | p. 283 | 3 |
| Scotonycteris | scotonycteris | p. 284 | 8 |
| Casinycteris | casinycteris | p. 285 | 4 |
| Cynopterus | cynopterus | p. 286 | 19 |
| Megaerops | megaerops | p. 287 | 3 |
| Ptenochirus | ptenochirus | p. 288 | 13 |
| Dyacopterus | dyacopterus | p. 288 | 4 |
| Chironax | chironax | p. 289 | 5 |
| Thoopterus | thoopterus | p. 290 | 4 |
| Sphaerias | sphaerias | p. 290 | 3 |
| Balionycteris | balionycteris | p. 290 | 4 |
| Aethalops | aethalops | p. 291 | 4 |
| Penthetor | penthetor | p. 292 | 5 |
| Haplonycteris | haplonycteris | p. 292 | 14 |
| Otopteropus | otopteropus | p. 294 | 4 |
| Alionycteris | alionycteris | p. 295 | 3 |
| Latidens | latidens | p. 296 | 2 |
| Nyctimene | nyctimene | p. 296 | 11 |
| Paranyctimene | paranyctimene | p. 298 | 6 |
| Eonycteris | eonycteris | p. 298 | 8 |
| Megaloglossus | megaloglossus | p. 300 | 6 |
| Macroglossus | macroglossus | p. 301 | 8 |
| Syconycteris | syconycteris | p. 302 | 11 |
| Melonycteris | melonycteris | p. 303 | 3 |
| Notopteris | notopteris | p. 304 | 10 |
| Rhinopoma | rhinopoma | p. 305 | 18 |
| Taphozous | taphozous | p. 307 | 23 |
| Saccolaimus | saccolaimus | p. 309 | 12 |
| Mosia | mosia | p. 310 | 5 |
| Emballonura | emballonura | p. 310 | 10 |
| Coleura | coleura | p. 312 | 10 |
| Rhynchonycteris | rhynchonycteris | p. 313 | 11 |
| Centronycteris | centronycteris | p. 314 | 4 |
| Balantiopteryx | balantiopteryx | p. 315 | 12 |
| Saccopteryx | saccopteryx | p. 316 | 22 |
| Cormura | cormura | p. 317 | 5 |
| Peropteryx | peropteryx | p. 318 | 20 |
| Cyttarops | cyttarops | p. 319 | 4 |
| Diclidurus | diclidurus | p. 320 | 12 |
| Craseonycteris | craseonycteris | p. 320 | 7 |
| Nycteris | nycteris | p. 322 | 15 |
| Macroderma | macroderma | p. 325 | 9 |
| Cardioderma | cardioderma | p. 326 | 11 |
| Megaderma | megaderma | p. 326 | 13 |
| Lavia | lavia | p. 327 | 9 |
| Rhinolophus | rhinolophus | p. 328 | 21 |
| Hipposideros | hipposideros | p. 333 | 29 |
| Asellia | asellia | p. 337 | 10 |
| Anthops | anthops | p. 338 | 3 |
| Aselliscus | aselliscus | p. 338 | 7 |
| Rhinonycteris | rhinonycteris | p. 339 | 10 |
| Triaenops | triaenops | p. 340 | 4 |
| Cloeotis | cloeotis | p. 341 | 5 |
| Coelops | coelops | p. 342 | 7 |
| Paracoelops | paracoelops | p. 343 | 3 |
| Pteronotus | pteronotus | p. 344 | 13 |
| Mormoops | mormoops | p. 346 | 8 |
| Noctilio | noctilio | p. 347 | 15 |
| Desmodus | desmodus | p. 352 | 15 |
| Diaemus | diaemus | p. 355 | 4 |
| Diphylla | diphylla | p. 356 | 9 |
| Macrotus | macrotus | p. 356 | 8 |
| Micronycteris | micronycteris | p. 358 | 7 |
| Vampyrum | vampyrum | p. 359 | 6 |
| Trachops | trachops | p. 360 | 6 |
| Chrotopterus | chrotopterus | p. 361 | 8 |
| Phylloderma | phylloderma | p. 362 | 5 |
| Phyllostomus | phyllostomus | p. 362 | 14 |
| Tonatia | tonatia | p. 364 | 6 |
| Mimon | mimon | p. 365 | 8 |
| Lonchorhina | lonchorhina | p. 366 | 7 |
| Macrophyllum | macrophyllum | p. 367 | 6 |
| Glossophaga | glossophaga | p. 368 | 11 |
| Monophyllus | monophyllus | p. 370 | 6 |
| Leptonycteris | leptonycteris | p. 371 | 5 |
| Lonchophylla | lonchophylla | p. 372 | 5 |
| Lionycteris | lionycteris | p. 372 | 6 |
| Anoura | anoura | p. 373 | 14 |
| Scleronycteris | scleronycteris | p. 374 | 3 |
| Lichonycteris | lichonycteris | p. 375 | 4 |
| Hylonycteris | hylonycteris | p. 376 | 8 |
| Choeroniscus | choeroniscus | p. 377 | 7 |
| Choeronycteris | choeronycteris | p. 378 | 7 |
| Musonycteris | musonycteris | p. 378 | 3 |
| Platalina | platalina | p. 379 | 6 |
| Brachyphylla | brachyphylla | p. 380 | 8 |
| Erophylla | erophylla | p. 381 | 6 |
| Phyllonycteris | phyllonycteris | p. 382 | 7 |
| Carollia | carollia | p. 384 | 13 |
| Rhinophylla | rhinophylla | p. 385 | 4 |
| Sturnira | sturnira | p. 385 | 13 |
| Uroderma | uroderma | p. 388 | 8 |
| Platyrrhinus | platyrrhinus | p. 389 | 14 |
| Vampyrodes | vampyrodes | p. 390 | 4 |
| Vampyressa | vampyressa | p. 391 | 7 |
| Mesophylla | mesophylla | p. 393 | 5 |
| Chiroderma | chiroderma | p. 394 | 9 |
| Ectophylla | ectophylla | p. 395 | 5 |
| Enchisthenes | enchisthenes | p. 395 | 4 |
| Dermanura | dermanura | p. 396 | 5 |
| Koopmania | koopmania | p. 397 | 7 |
| Artibeus | artibeus | p. 397 | 20 |
| Ardops | ardops | p. 400 | 3 |
| Phyllops | phyllops | p. 400 | 3 |
| Ariteus | ariteus | p. 401 | 3 |
| Stenoderma | stenoderma | p. 401 | 3 |
| Pygoderma | pygoderma | p. 401 | 7 |
| Ametrida | ametrida | p. 403 | 4 |
| Sphaeronycteris | sphaeronycteris | p. 403 | 3 |
| Centurio | centurio | p. 404 | 6 |
| Mystacina | mystacina | p. 405 | 12 |
| Natalus | natalus | p. 408 | 7 |
| Furipterus | furipterus | p. 410 | 8 |
| Amorphochilus | amorphochilus | p. 411 | 4 |
| Thyroptera | thyroptera | p. 412 | 15 |
| Myzopoda | myzopoda | p. 414 | 3 |
| Cistugo | cistugo | p. 418 | 3 |
| Myotis | myotis | p. 418 | 40 |
| Lasionycteris | lasionycteris | p. 423 | 10 |
| Eudiscopus | eudiscopus | p. 425 | 3 |
| Pipistrellus | pipistrellus | p. 425 | 12 |
| Scotozous | scotozous | p. 429 | 3 |
| Nyctalus | nyctalus | p. 429 | 13 |
| Glischropus | glischropus | p. 431 | 4 |
| Laephotis | laephotis | p. 431 | 5 |
| Philetor | philetor | p. 433 | 5 |
| Hesperoptenus | hesperoptenus | p. 433 | 6 |
| Chalinolobus | chalinolobus | p. 434 | 16 |
| Glauconycteris | glauconycteris | p. 436 | 12 |
| Nycticeius | nycticeius | p. 437 | 10 |
| Nycticeinops | nycticeinops | p. 437 | 5 |
| Scoteanax | scoteanax | p. 438 | 5 |
| Scotorepens | scotorepens | p. 439 | 7 |
| Scotoecus | scotoecus | p. 440 | 5 |
| Eptesicus | eptesicus | p. 440 | 22 |
| Ia | ia | p. 442 | 3 |
| Vespertilio | vespertilio | p. 443 | 11 |
| Histiotus | histiotus | p. 444 | 7 |
| Tylonycteris | tylonycteris | p. 445 | 11 |
| Mimetillus | mimetillus | p. 446 | 6 |
| Rhogeessa | rhogeessa | p. 446 | 6 |
| Scotomanes | scotomanes | p. 448 | 3 |
| Scotophilus | scotophilus | p. 448 | 15 |
| Lasiurus | lasiurus | p. 450 | 12 |
| Otonycteris | otonycteris | p. 453 | 7 |
| Barbastella | barbastella | p. 454 | 7 |
| Plecotus | plecotus | p. 455 | 10 |
| Corynorhinus | corynorhinus | p. 455 | 14 |
| Idionycteris | idionycteris | p. 457 | 6 |
| Euderma | euderma | p. 458 | 5 |
| Antrozous | antrozous | p. 459 | 13 |
| Bauerus | bauerus | p. 461 | 4 |
| Miniopterus | miniopterus | p. 461 | 13 |
| Murina | murina | p. 463 | 8 |
| Harpiocephalus | harpiocephalus | p. 465 | 4 |
| Kerivoula | kerivoula | p. 465 | 12 |
| Nyctophilus | nyctophilus | p. 468 | 11 |
| Pharotis | pharotis | p. 469 | 3 |
| Tomopeas | tomopeas | p. 469 | 4 |
| Mormopterus | mormopterus | p. 472 | 7 |
| Sauromys | sauromys | p. 473 | 5 |
| Platymops | platymops | p. 474 | 4 |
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
| **Total** | **192 genera** |  | **1,649** |
