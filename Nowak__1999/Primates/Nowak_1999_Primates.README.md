# Nowak__1999_Primates

Order item for **Primates** in Nowak, R. M. (1999) *Walker's Mammals of
the World*, 6th edition, Johns Hopkins University Press (source DOI
10.56021/9780801857898). Assembled 2026-12-14 from the 52 verified
per-genus builds of the Evo Trait extraction programme, in the printed
order of the accounts (pp. 495–631, volume 1). Filed as the order's
single Evo Trait table under the consolidation decision of 2026-12-12
(one item per order), as amended 2026-12-14 (AddON-only filing). All
rows are `data_role` **secondary**, pending human RA.

**REVISION 2026-12-17: this set supersedes the item as filed in
PR #30 (Dec 16, 2026; 52 genera, 980 rows) by folding in the 19
remaining Wave B genus builds (built 2026-12-17; 175 rows),
inserted at their printed places. The revised item covers 71
genera: 1,155 rows, 593 snapshot sections, a merged species key
of 318 rows and merged definitions of 775 rows. Two of the 19
builds are nil returns (Pachylemur and Hadropithecus: 0 rows;
their snapshot sections and species keys are folded in). The
revision is a pure insertion: removing the new genera's
rows/sections from every revised file reproduces the filed files
row-for-row, in order (verified programmatically; see the
revision staging notes, `order-items/primates-revision/
REVISION_NOTES.md` in the build workspace). The revision is
staged locally only; no PR has been opened for it. The registry
row is unchanged (`__ReadMeAddON.xlsx` row 114); its N.B. is
updated to the revised counts in the staged workbook.**

**REVISION 2026-12-18: this set supersedes the item as revised
on Dec 17, 2026 (71 genera, 1,155 rows) by folding in the four
genus accounts the completeness audit's index sweep found
missing from the order's coverage of the book (Megaladapis,
Xenothrix, Antillothrix, Homo — captured from the archive.org
page images on Dec 18, 2026 and built the same day; 16 rows),
inserted at their printed places. The second-revised item
covers 75 genera: 1,171 rows, 623 snapshot sections, a merged
species key of 334 rows and merged definitions of 819 rows.
Two of the four builds are nil returns (Xenothrix and
Antillothrix: 0 rows; their snapshot sections and species keys
are folded in). The revision is a pure insertion: removing the
new genera's rows/sections from every revised file reproduces
the Dec 17, 2026 files row-for-row, in order (verified
programmatically; see the revision staging notes,
`order-items/primates-revision-2/REVISION_NOTES.md` in the
build workspace). The revision is staged locally only; no PR
has been opened for it. Registration is by the item's registry
record file (step 52); of that record the N.B. changes to the
counts in this README, and the Source format page range is
updated to pp. 495-631 (drafted in the staging notes). Human
visual check: Pending human RA.**


**Contents:** 1,171 statement rows over 75 genera; a merged snapshot
of 623 account sections in printed order; a merged species key
(334 rows); merged variable definitions (819 rows; see the
definitions note below).

## Reconciliation against the tally

The tally (tally-reconciliation-2026-12-12.csv) counts 51 Primates
genera and 959 rows whose counted item path lies in a Primates tree;
Cebus stands outside the genus folders in the tally's all-in figures
(11,949 rows / 894 genera against 11,893 / 891 in-tree) and contributes
21 further rows from its stray-tree build, folded in under
FILING_PLAN.md §5.3: **52 genera, 980 rows**, reproduced genus by genus
exactly (the assembler asserts each genus's count). FILING_PLAN §1's
Primates line (52 genera / 982 rows, +Cebus = 53 / 1,003) is stale: it
was compiled by folder path and swept Hystrix — whose build stands in
the older single-underscore `Nowak_1999/Primates/` tree — into this
order (tally 51 / 959 plus Hystrix's 23 rows is the plan's 52 / 982).
Hystrix is a rodent and is assembled in the Rodentia item; the tally
governs.

Cebus's build (the programme pilot, Dec 6, 2026) sat in a stray
top-level `root/` tree. Before assembly it was normalised into the
standard genus folder `cebus/` (§5.3): copied into the standard
layout, the reader's `root_dir` adjusted for the deeper layout, and
snapshot + reader re-run — the item CSV and public TSV regenerated
byte-identically (21 statements). The stray tree remains in place as
the pilot's record.

The 2026-12-17 revision extends the tally rather than correcting
it: the 19 Wave B builds (175 rows, built 2026-12-17 from banked
transcriptions under the programme-wide gap audit of 2026-12-17)
bring the item to **71 genera, 1,155 rows**, reproduced genus by
genus exactly (the assembler asserts each genus's count). The
2026-12-18 revision extends the tally again rather than
correcting it: the four index-sweep builds (16 rows, built
2026-12-18 from their page-image transcriptions) bring the item
to **75 genera, 1,171 rows**, likewise reproduced genus by genus
exactly.

## Printed order

Genera stand in the order their accounts are printed, keyed on each
account's first page (Arctocebus p. 495 to Homo p. 626). The 52 filed
genera's first pages are all distinct — there are no ties among
them. Cebus (p. 553) stands at its printed place between Aotus
(p. 551) and Callimico (p. 559). The 19 Wave B genera folded in by
the 2026-12-17 revision share first pages with their neighbours;
their sequences are resolved from the builds' own layout records:

- **Euoticus** (p. 500) before Galago: the Euoticus account ends on
  p. 500, where the Galago account begins.
- **Mirza** (p. 507) before Cheirogaleus, whose account begins at
  the foot of the same page; **Allocebus** (pp. 509–510) between
  Cheirogaleus (ends p. 509) and Phaner (begins p. 510).
- **Pachylemur** (p. 517) between Varecia and Eulemur: it stands
  immediately following the Varecia account, and the Eulemur
  account begins at the foot of the same page.
- **Lepilemur** (pp. 522–523) between Eulemur (ends p. 521) and
  Indri (p. 524).
- **Megaladapis** (pp. 523–524) between Lepilemur (ends p. 523)
  and Indri (begins p. 524), folded in by the 2026-12-18
  revision.
- The palaeopropithecid and archaeolemurid sequence on
  pp. 529–532, between Propithecus (p. 526) and Daubentonia
  (p. 532): **Mesopropithecus** (p. 529; ends immediately before
  the Babakotia heading), **Babakotia** (pp. 529–530; ends where
  Palaeopropithecus follows), **Palaeopropithecus** (pp. 530–531;
  ends at the top of p. 531), **Archaeoindris** (p. 531; follows
  Palaeopropithecus on the same page), **Archaeolemur**
  (pp. 531–532; the Archaeolemuridae family introduction stands
  on p. 531 immediately before its heading and is filed as
  labelled trailing matter in the Archaeoindris snapshot),
  **Hadropithecus** (p. 532; follows Archaeolemur in the left
  column).
- **Saimiri** (pp. 555–557) between Cebus (ends p. 555) and
  Callimico (p. 559); **Cebuella** (pp. 566–567) between
  Callithrix and Leontopithecus (p. 567); **Chlorocebus**
  (pp. 571–573) between Erythrocebus and Cercopithecus (p. 573).
- **Simias** (pp. 596–597) after Nasalis (its heading stands below
  the end of Nasalis on p. 596; its text ends on p. 597 before the
  Pygathrix heading), then **Pygathrix** (pp. 597–598), then
  **Rhinopithecus** (pp. 597–599; its heading follows Pygathrix on
  p. 597), then **Presbytis** (pp. 599–600; its heading follows at
  the foot of p. 599) before Semnopithecus (p. 600). Pygathrix and
  Rhinopithecus are separate genera with their own headings — not
  subgenera inside Presbytis, as older treatments sometimes
  merged them.
- **Piliocolobus** (pp. 606–607) between Colobus and Procolobus
  (p. 607).
- **Xenothrix** (pp. 548–549) between Cacajao (ends p. 548) and
  Callicebus (begins p. 549), and **Antillothrix** (p. 549)
  immediately after Xenothrix on the same page, both folded in
  by the 2026-12-18 revision.
- **Homo** (pp. 626–631) after Pan (ends p. 626), at the end of
  the order, folded in by the 2026-12-18 revision.

## Population form

Every row carries the standardised qualifier prefix (`population
form:` / `captivity:`) — 1,171 of 1,171, asserted at assembly. Unlike
most orders, **all 52 original builds predated the labelling**, so
that part of the order was retrofitted before assembly under POPULATION_FORM_SPEC.md
§9.1, each genus through its own reader, with the keyed tables held
at `<genus>/population_form_retrofit.csv` (the 19 Wave B builds
were built with the labelling in place and carry no retrofit
table, as do the four 2026-12-18 builds): all 1,171 rows `population
form: wild` (Rule W(ii) — no primate account treats a domestic or
feral form of its genus); captivity **captive on 116**
(Rules R4/R8 — figures the account states of captive, zoo, colony or
laboratory animals, and the Jones longevity records stated of captive
specimens), **free-ranging on 485** (Rules R3/R5 —
figures the account states "in the wild" and field studies, censuses
and radio-tracking of free-living animals), **unspecified on
570** (compiled life-history statements whose
conditions the account does not state; Rule R9 discipline — a
captive source's probability is not evidence). The retrofit changed
no value, variable, scope, page or citation: a diff of each genus's
regenerated table against its pre-retrofit build shows the
`qualifier` column alone differing, and only by the prepended tokens,
evidence segments and absorbed bare segments. Detail in each build's
README ("Population form"). Judgement calls worth naming:

- **Galago** weaning (42 days, Wright et al. 1987): labelled
  `wild / captive` under R4 — the account ties the figure to a
  laboratory study; the animals are wild-form, so the form token
  stays `wild`.
- **Pithecia** litter size: the sentence names no species and cites
  no authority, but stands inside Shoemaker's (1982b) captive-study
  sequence on *P. pithecia*; labelled captive under R4 on the
  build's own passage-scope reasoning.
- **Hapalemur** litter size: labelled free-ranging — the row's
  statement is the report of births in Madagascar; the captive Duke
  twins stand in the qualifier as extremes, not as the figure's
  basis. **Lemur** male sexual maturity likewise follows its field
  study (Budnitz & Dainis), not the genus's captive records.
- **Perodicticus** weaning follows the Gabon field observations it is
  printed with (free-ranging); its gestation row stays unspecified
  although one cited study used captive animals, because the sentence
  also cites Müller and states no conditions.
- **Tarsius** *bancanus* reproduction rows (Izard, Wright & Simons)
  stay unspecified: those studies used captive animals, but the
  account does not say so for these figures.
- **Eulemur** *fulvus* longevity ("more than 36 years", Jones pers.
  comm.), **Ateles** *chamek* longevity and **Leontopithecus**
  *rosalia* longevity stay unspecified: in each sentence the word
  "captive" attaches to a neighbouring record, not to the figure
  itself.
- **Cercopithecus** first-breeding (Cords 1988) and interbirth
  interval (Butynski 1988, "the populations studied") are labelled
  free-ranging on the field-study basis of the compiling sources.
- **Papio**: the pooled reproduction paragraph rests on the De Vore
  & Hall field studies and is labelled free-ranging; Kummer's
  *hamadryas* figures, whose conditions the account does not state,
  stay unspecified. **Pongo** male first breeding takes the
  passage's own wild framing ("in the wild", of the females' figure
  in the same sentence pair).

## Colony-count standardisation (§6.3)

Seven rows carried on `GroupSize` were rewritten to the standard
`SocialGroupSize` form in the assembled item only (the builds keep
the as-built form): the four filed in Cebus, p. 555 (*C. albifrons*
"10–35", *C. apella* "1–20", *C. capucinus* "6–50", *C. olivaceus*
"6–15"), and three in the Wave B builds folded in by the
2026-12-17 revision — *Euoticus elegantulus* "two or three
individuals" (p. 500), *Lepilemur edwardsi* "Two or three
individuals" (p. 522) and *Rhinopithecus* "60–600" (p. 597, the
troop figure; the family bands of 5–13 stand on SocialGroupSize as
built). Each of the three Wave B builds' qualifiers states that
the §6.3 standardisation applies at order assembly, so the decided
standardisation is followed without qualification, as for Cebus
(no build qualifier argues against the remap; the Cebus build is
the pilot and states the figures as the species' group sizes). A
further 147 rows already stand on SocialGroupSize in their builds
(154 SocialGroupSize rows in the revised item in total). The
four builds folded in by the 2026-12-18 revision carry no
`GroupSize` rows, so the remap does not fire for them; their
two social statements (both Homo, Hayden 1981) stand on
`SocialGroupSize` as built, bringing the item's SocialGroupSize
rows to 156.

## Variant builds projected at assembly

- **Cebus** (snapshot): the build's snapshot stands in the batch2-era
  page format (`source_page`, `page_text`), one row per printed page.
  The merged snapshot maps each page row to one section ("account
  text, p. N" under the Cebus account locator, pp. 553-555), page
  text verbatim — the Monotremata merge pattern.
- **Cebus** (legacy variable forms): the pilot build's coined forms
  are normalised at assembly — `Estrus_d` → `EstrusDuration_d`;
  `AgeSexualMaturity_female_yr` → `SexualMaturityAge_female_yr`;
  `AgeSexualMaturity_male_yr` → `SexualMaturityAge_male_yr`;
  `Lactation_mo` → `WeaningAge_mo` under the extraction guide's
  LACTATION RULE, the printed word carried in the qualifier.
  `AdultBodyMass_g` and `NeonateBodyMass_g` are vocabulary forms
  (the unit follows the value as printed) and stand.
- **Definitions**: the merged table carries all 52 genera (their
  builds all use the programme's exemplar ten-column layout;
  genus-prefixed `Code`s). Six definitions rows carry extra fields
  from unquoted commas that shift the later columns (Alouatta 1,
  Saguinus 2, Callithrix 1, Pongo 1, Gorilla 1); those rows are
  omitted from the merged table rather than projected by guesswork,
  and their builds' own files stand as the definitions of record
  for them.
- **Wave B builds** (2026-12-17): all 19 stand in the standard
  11-column item layout and the standard (section, locator,
  section_text) snapshot layout, in the newer `Nowak__1999/
  Primates/` tree layout (the filed genera's builds stand in the
  older single-underscore `Nowak_1999/Primates/` tree). Their
  species keys stand in the standard four-column format (the
  genus column is prepended at assembly, as for the filed genera)
  and their definitions in the exemplar ten-column format (the
  `Code` is prefixed `Genus::` at assembly, as for the filed
  genera); no Wave B definitions row needed the malformed-row
  omission, and the merged definitions table gains all 209 Wave B
  rows (775 in total).
- **2026-12-18 builds**: all four stand in the standard
  11-column item layout and the standard (section, locator,
  section_text) snapshot layout, in the newer `Nowak__1999/
  Primates/` tree layout. Their species keys stand in the
  standard four-column format (the genus column is prepended
  at assembly, as for the filed genera) and their definitions
  in the exemplar ten-column format (the `Code` is prefixed
  `Genus::` at assembly); no 2026-12-18 definitions row needed
  the malformed-row omission. The merged definitions table
  gains all 44 of their rows (819 in total) and the merged
  species key gains their 16 rows (334 in total).

## Duplicate check

No full-row duplicates. No (species, variable, low, high, unit)
tuple appears under two different genera at species scope. Twelve
genus-scope tuples coincide across genera — common facts stated
independently by both accounts: the seven filed coincidences stand
(LitterSize 1, now in 21 genera; HeadBodyLen_mm 300–450 in Avahi
and Eulemur; MaxLongevity_yr "more than 18" in Chiropotes and
Otolemur; SocialGroupSize 2–5 in Aotus and Callimico; TailLen_mm
0, "no tail", in Hylobates and Pan; TeatNumber "two pairs" in
Galago and Cheirogaleus), and the revision adds five
(EstrousCycle_d 30 days in Chlorocebus and Eulemur;
InterbirthInterval_yr 1 in Callicebus and Chlorocebus;
MaxLongevity_yr "more than 30" in Cercopithecus and Chlorocebus;
SexualMaturityAge_male_yr 5 in Papio and Saimiri; TeatNumber 2 in
Lepilemur and Macaca). The 2026-12-18 revision adds no new
coincidence: the Megaladapis genus-scope weight tuple stands
alone in the item, and the Homo rows stand under their own
species name. Within Pan, two rows share the key (Pan
troglodytes, HomeRange_km2, "7–8", p. 624): they are distinct
statements (Sugiyama 1973 groups of 70–80 and of 50–60 animals)
with different qualifiers, and both stand; the Pan retrofit table
pairs its duplicate keys sequentially in built order.

## Files

- `Nowak_1999_Primates.csv` — the item table (1,171 rows).
- `Nowak_1999_Primates.R` — reader: reassembles the table from the
  per-genus builds (paths relative to the build tree), runs the
  count, population-form and cross-genus duplicate checks, applies
  the §6.3 remap and the Cebus form normalisations, and verifies
  the regeneration against the filed table.
- `Nowak_1999_Primates_snapshot.csv` — the merged snapshot in its
  step-48 redacted-twin form (623 sections); the unredacted original
  is lodged with the revision set under `_sources_bound/`.
- `Nowak_1999_Primates_snapshot.R` — snapshot script: rebuilds the
  merged snapshot from the builds and verifies it section-for-section
  and token-for-token per genus.
- `reference_tables/Nowak_1999_Primates_species_key_proposed.csv` — merged
  species key (334 rows, genus column added).
- `reference_tables/Nowak_1999_Primates_definitions.csv` —
  merged variable definitions (819 rows; see the definitions note).
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Primates.tsv`
  (tab-delimited rendering of the item table, BOM, unquoted fields —
  the builds' own convention).

## Open flags carried from the Wave B builds (revision)

- **Pygathrix birth weight — headline discrepancy, printed
  standing.** All three held cross-check sources put the birth
  weight at 192–463 g against Nowak's printed 950 g (PanTHERIA,
  AnAge and Ernest; full record in the build's
  `work/cross_checks.md`). The printed figure stands as built; no
  row was changed.
- **The two nil returns.** Pachylemur (p. 517) and Hadropithecus
  (p. 532) yield 0 item rows: the accounts offer only cranial
  lengths and relative-size statements, no target variables. Their
  snapshot sections (4 each) and species keys (3 and 2 rows) are
  folded in, so both genera stand in the item's snapshot and key.
- **Archaeoindris trailing matter.** The Archaeolemuridae family
  introduction is filed as the labelled
  `family_introduction_trailing` section in the Archaeoindris
  snapshot (it stands on p. 531, after the Archaeoindris account
  and before the Archaeolemur heading); it is folded in with that
  build's sections as they stand and no rows are extracted from
  it.
- **Rhinopithecus, the Hayssen sentence.** A life-history sentence
  stands at genus scope though its paragraph concerns
  *R. roxellana* / *R. avunculus* (the genus-phrasing rule);
  recorded in the build as a human-eye flag.
- Further per-genus flags (compressed ranges carried NA/NA,
  misprints carried as printed, scope ambiguities) are recorded
  in each Wave B build's README and in
  `gap-audit-2026-12-17/LEDGER.md`; they are carried into this
  item unchanged.

## Open flags carried from the 2026-12-18 builds (second revision)

- **The two disposition overturns.** Antillothrix and Homo both
  enter the item against the completeness audit's earlier
  species-key dispositions (Antillothrix treated as a subgenus
  or synonym of another genus; Homo treated as scaffold-only):
  the index sweep's deciding page reads classified both as
  titled genus accounts in their own right (Antillothrix
  p. 549; Homo pp. 626–631), and the sweep's classification
  governs. The overturns are recorded in the sweep notes
  (`completeness-audit-2026-12-17/SWEEP_FINAL.md`) and in each
  build's README and registry-changes N.B.
- **Homo, conservative treatment.** The account is a six-page
  essay; only species-level rows for Homo sapiens stand, every
  value verbatim-supported. The racial-subdivision passages
  support NO rows (including the Ituri pygmy and Tutsi height
  notes inside them); the Hayden (1981) hunter-gatherer
  figures are society-level and their qualifiers say so; the
  male standing height reuses the established
  `StandingHeight_male_m` form (printed in cm, carried in m).
  The deliberate non-extractions are listed in the build
  README (fertility span, life-expectancy averages, individual
  anecdotes, cranial capacity, Mbuti single-society figures,
  fossil-taxon values).
- **The two nil returns.** Xenothrix (pp. 548–549) and
  Antillothrix (p. 549) yield 0 item rows: the accounts offer
  only dental-morphology prose and site (radiocarbon) dates,
  no target variables. Their snapshot sections (3 and 2) and
  species keys (2 rows each) are folded in, so both genera
  stand in the item's snapshot and key.
- **Megaladapis cranial lengths.** The three species' cranial
  lengths (277–317 mm; 235–44 mm as printed; 273–300 mm) are
  not a target variable and stand on no row (the Pachylemur
  handling); the build's single row is the pooled weight
  estimate at genus scope.

## Superseded per-genus items

This item supersedes the 52 live per-genus Primates items — every
remaining live per-genus Nowak item in the registry — whose
registrations stand in the item registry (AddON table) where the owner moved
them on 2026-12-14 (commit 80ac6e8). All 52 were built from the
correct edition. Their files and public TSVs remain in place; the
disposition register carries the SUPERSEDED entries.

- Nowak__1999_Allenopithecus (row 29): "Allenopithecus (Allen's monkey): genus account"
- Nowak__1999_Alouatta (row 30): "Alouatta (howler monkeys): genus account"
- Nowak__1999_Aotus (row 31): "Aotus (douroucoulis, or night monkeys): genus account"
- Nowak__1999_Arctocebus (row 32): "Arctocebus (golden potto, or angwantibo): genus account"
- Nowak__1999_Ateles (row 33): "Ateles (spider monkeys): genus account"
- Nowak__1999_Avahi (row 34): "Avahi (avahi, or woolly lemur): genus account"
- Nowak__1999_Brachyteles (row 35): "Brachyteles (muriqui, or woolly spider monkey): genus account"
- Nowak__1999_Cacajao (row 37): "Cacajao (uakaris, or uacaris): genus account"
- Nowak__1999_Callicebus (row 38): "Callicebus (titi monkeys): genus account"
- Nowak__1999_Callimico (row 39): "Callimico (Goeldi's monkey): genus account"
- Nowak__1999_Callithrix (row 40): "Callithrix (marmosets): genus account"
- Nowak__1999_Cercocebus (row 41): "Cercocebus (mangabeys): genus account"
- Nowak__1999_Cercopithecus (row 42): "Cercopithecus (guenons): genus account"
- Nowak__1999_Cheirogaleus (row 43): "Cheirogaleus (dwarf lemurs): genus account"
- Nowak__1999_Chiropotes (row 44): "Chiropotes (bearded sakis): genus account"
- Nowak__1999_Colobus (row 45): "Colobus (black-and-white colobus monkeys): genus account"
- Nowak__1999_Daubentonia (row 46): "Daubentonia (aye-ayes): genus account"
- Nowak__1999_Erythrocebus (row 47): "Erythrocebus (patas monkey, or red guenon): genus account"
- Nowak__1999_Eulemur (row 48): "Eulemur (true lemurs): genus account"
- Nowak__1999_Galago (row 49): "Galago (galagos, bushbabies): genus account"
- Nowak__1999_Galagoides (row 50): "Galagoides (dwarf galagos): genus account"
- Nowak__1999_Gorilla (row 51): "Gorilla (gorilla): genus account"
- Nowak__1999_Hapalemur (row 52): "Hapalemur (bamboo lemurs, or gentle lemurs): genus account"
- Nowak__1999_Hylobates (row 53): "Hylobates (gibbons): genus account"
- Nowak__1999_Indri (row 56): "Indri (indri): genus account"
- Nowak__1999_Lagothrix (row 58): "Lagothrix (woolly monkeys): genus account"
- Nowak__1999_Lemur (row 59): "Lemur (ring-tailed lemur): genus account"
- Nowak__1999_Leontopithecus (row 60): "Leontopithecus (lion tamarins): genus account"
- Nowak__1999_Lophocebus (row 61): "Lophocebus (black mangabeys): genus account"
- Nowak__1999_Loris (row 62): "Loris (slender loris): genus account"
- Nowak__1999_Macaca (row 63): "Macaca (macaques): genus account"
- Nowak__1999_Mandrillus (row 64): "Mandrillus (drill and mandrill): genus account"
- Nowak__1999_Microcebus (row 65): "Microcebus (mouse lemurs): genus account"
- Nowak__1999_Miopithecus (row 66): "Miopithecus (talapoin): genus account"
- Nowak__1999_Nasalis (row 67): "Nasalis (proboscis monkey): genus account"
- Nowak__1999_Nowak (row 68): "Nowak (1999) Genus CEBUS Erxleben, 1777 (Capuchins, or Ring-tail Monkeys), pp. 553-555"
- Nowak__1999_Nycticebus (row 69): "Nycticebus (slow lorises, or cu lan): genus account"
- Nowak__1999_Otolemur (row 70): "Otolemur (greater bushbabies): genus account"
- Nowak__1999_Pan (row 71): "Pan (chimpanzees): genus account"
- Nowak__1999_Papio (row 72): "Papio (baboons): genus account"
- Nowak__1999_Perodicticus (row 73): "Perodicticus (potto): genus account"
- Nowak__1999_Phaner (row 74): "Phaner (fork-marked dwarf lemur): genus account"
- Nowak__1999_Pithecia (row 75): "Pithecia (sakis): genus account"
- Nowak__1999_Pongo (row 77): "Pongo (orangutan): genus account"
- Nowak__1999_Procolobus (row 78): "Procolobus (olive colobus monkey): genus account"
- Nowak__1999_Propithecus (row 79): "Propithecus (sifakas): genus account"
- Nowak__1999_Saguinus (row 80): "Saguinus (tamarins): genus account"
- Nowak__1999_Semnopithecus (row 81): "Semnopithecus (Hanuman langur): genus account"
- Nowak__1999_Tarsius (row 83): "Tarsius (tarsiers): genus account"
- Nowak__1999_Theropithecus (row 84): "Theropithecus (gelada): genus account"
- Nowak__1999_Trachypithecus (row 85): "Trachypithecus (brow-ridged langurs, or leaf monkeys): genus account"
- Nowak__1999_Varecia (row 88): "Varecia (variegated lemur, or ruffed lemur): genus account"

## Provenance by genus

| Genus | Build item (audit layer) | Rows | First page |
|---|---|---:|---:|
| Arctocebus | `arctocebus/root/Nowak_1999/Primates/Nowak_1999_Arctocebus.csv` | 11 | 495 |
| Loris | `loris/root/Nowak_1999/Primates/Nowak_1999_Loris.csv` | 13 | 496 |
| Nycticebus | `nycticebus/root/Nowak_1999/Primates/Nowak_1999_Nycticebus.csv` | 12 | 497 |
| Perodicticus | `perodicticus/root/Nowak_1999/Primates/Nowak_1999_Perodicticus.csv` | 15 | 498 |
| Euoticus | `euoticus/root/Nowak__1999/Primates/Nowak_1999_Euoticus.csv` | 13 | 500 |
| Galago | `galago/root/Nowak_1999/Primates/Nowak_1999_Galago.csv` | 17 | 500 |
| Otolemur | `otolemur/root/Nowak_1999/Primates/Nowak_1999_Otolemur.csv` | 18 | 502 |
| Galagoides | `galagoides/root/Nowak_1999/Primates/Nowak_1999_Galagoides.csv` | 34 | 503 |
| Microcebus | `microcebus/root/Nowak_1999/Primates/Nowak_1999_Microcebus.csv` | 20 | 505 |
| Mirza | `mirza/root/Nowak__1999/Primates/Nowak_1999_Mirza.csv` | 10 | 507 |
| Cheirogaleus | `cheirogaleus/root/Nowak_1999/Primates/Nowak_1999_Cheirogaleus.csv` | 16 | 507 |
| Allocebus | `allocebus/root/Nowak__1999/Primates/Nowak_1999_Allocebus.csv` | 7 | 509 |
| Phaner | `phaner/root/Nowak_1999/Primates/Nowak_1999_Phaner.csv` | 7 | 510 |
| Hapalemur | `hapalemur/root/Nowak_1999/Primates/Nowak_1999_Hapalemur.csv` | 14 | 512 |
| Lemur | `lemur/root/Nowak_1999/Primates/Nowak_1999_Lemur.csv` | 24 | 513 |
| Varecia | `varecia/root/Nowak_1999/Primates/Nowak_1999_Varecia.csv` | 18 | 515 |
| Pachylemur | `pachylemur/root/Nowak__1999/Primates/Nowak_1999_Pachylemur.csv` | 0 | 517 |
| Eulemur | `eulemur/root/Nowak_1999/Primates/Nowak_1999_Eulemur.csv` | 45 | 517 |
| Lepilemur | `lepilemur/root/Nowak__1999/Primates/Nowak_1999_Lepilemur.csv` | 21 | 522 |
| Megaladapis | `megaladapis/root/Nowak__1999/Primates/Nowak_1999_Megaladapis.csv` | 1 | 523 |
| Indri | `indri/root/Nowak_1999/Primates/Nowak_1999_Indri.csv` | 12 | 524 |
| Avahi | `avahi/root/Nowak_1999/Primates/Nowak_1999_Avahi.csv` | 9 | 525 |
| Propithecus | `propithecus/root/Nowak_1999/Primates/Nowak_1999_Propithecus.csv` | 18 | 526 |
| Mesopropithecus | `mesopropithecus/root/Nowak__1999/Primates/Nowak_1999_Mesopropithecus.csv` | 1 | 529 |
| Babakotia | `babakotia/root/Nowak__1999/Primates/Nowak_1999_Babakotia.csv` | 1 | 529 |
| Palaeopropithecus | `palaeopropithecus/root/Nowak__1999/Primates/Nowak_1999_Palaeopropithecus.csv` | 1 | 530 |
| Archaeoindris | `archaeoindris/root/Nowak__1999/Primates/Nowak_1999_Archaeoindris.csv` | 1 | 531 |
| Archaeolemur | `archaeolemur/root/Nowak__1999/Primates/Nowak_1999_Archaeolemur.csv` | 1 | 531 |
| Hadropithecus | `hadropithecus/root/Nowak__1999/Primates/Nowak_1999_Hadropithecus.csv` | 0 | 532 |
| Daubentonia | `daubentonia/root/Nowak_1999/Primates/Nowak_1999_Daubentonia.csv` | 15 | 532 |
| Tarsius | `tarsius/root/Nowak_1999/Primates/Nowak_1999_Tarsius.csv` | 15 | 534 |
| Lagothrix | `lagothrix/root/Nowak_1999/Primates/Nowak_1999_Lagothrix.csv` | 19 | 538 |
| Ateles | `ateles/root/Nowak_1999/Primates/Nowak_1999_Ateles.csv` | 18 | 540 |
| Brachyteles | `brachyteles/root/Nowak_1999/Primates/Nowak_1999_Brachyteles.csv` | 13 | 541 |
| Alouatta | `alouatta/root/Nowak_1999/Primates/Nowak_1999_Alouatta.csv` | 38 | 542 |
| Pithecia | `pithecia/root/Nowak_1999/Primates/Nowak_1999_Pithecia.csv` | 13 | 545 |
| Chiropotes | `chiropotes/root/Nowak_1999/Primates/Nowak_1999_Chiropotes.csv` | 12 | 546 |
| Cacajao | `cacajao/root/Nowak_1999/Primates/Nowak_1999_Cacajao.csv` | 11 | 547 |
| Xenothrix | `xenothrix/root/Nowak__1999/Primates/Nowak_1999_Xenothrix.csv` | 0 | 548 |
| Antillothrix | `antillothrix/root/Nowak__1999/Primates/Nowak_1999_Antillothrix.csv` | 0 | 549 |
| Callicebus | `callicebus/root/Nowak_1999/Primates/Nowak_1999_Callicebus.csv` | 13 | 549 |
| Aotus | `aotus/root/Nowak_1999/Primates/Nowak_1999_Aotus.csv` | 15 | 551 |
| Cebus | `cebus/root/Nowak_1999/Primates/Nowak_1999_Cebus.csv` | 21 | 553 |
| Saimiri | `saimiri/root/Nowak__1999/Primates/Nowak_1999_Saimiri.csv` | 22 | 555 |
| Callimico | `callimico/root/Nowak_1999/Primates/Nowak_1999_Callimico.csv` | 16 | 559 |
| Saguinus | `saguinus/root/Nowak_1999/Primates/Nowak_1999_Saguinus.csv` | 30 | 560 |
| Callithrix | `callithrix/root/Nowak_1999/Primates/Nowak_1999_Callithrix.csv` | 14 | 564 |
| Cebuella | `cebuella/root/Nowak__1999/Primates/Nowak_1999_Cebuella.csv` | 16 | 566 |
| Leontopithecus | `leontopithecus/root/Nowak_1999/Primates/Nowak_1999_Leontopithecus.csv` | 18 | 567 |
| Erythrocebus | `erythrocebus/root/Nowak_1999/Primates/Nowak_1999_Erythrocebus.csv` | 18 | 570 |
| Chlorocebus | `chlorocebus/root/Nowak__1999/Primates/Nowak_1999_Chlorocebus.csv` | 22 | 571 |
| Cercopithecus | `cercopithecus/root/Nowak_1999/Primates/Nowak_1999_Cercopithecus.csv` | 26 | 573 |
| Miopithecus | `miopithecus/root/Nowak_1999/Primates/Nowak_1999_Miopithecus.csv` | 14 | 575 |
| Allenopithecus | `allenopithecus/root/Nowak_1999/Primates/Nowak_1999_Allenopithecus.csv` | 9 | 576 |
| Cercocebus | `cercocebus/root/Nowak_1999/Primates/Nowak_1999_Cercocebus.csv` | 16 | 577 |
| Lophocebus | `lophocebus/root/Nowak_1999/Primates/Nowak_1999_Lophocebus.csv` | 18 | 579 |
| Macaca | `macaca/root/Nowak_1999/Primates/Nowak_1999_Macaca.csv` | 32 | 580 |
| Papio | `papio/root/Nowak_1999/Primates/Nowak_1999_Papio.csv` | 33 | 588 |
| Mandrillus | `mandrillus/root/Nowak_1999/Primates/Nowak_1999_Mandrillus.csv` | 16 | 591 |
| Theropithecus | `theropithecus/root/Nowak_1999/Primates/Nowak_1999_Theropithecus.csv` | 20 | 593 |
| Nasalis | `nasalis/root/Nowak_1999/Primates/Nowak_1999_Nasalis.csv` | 22 | 595 |
| Simias | `simias/root/Nowak__1999/Primates/Nowak_1999_Simias.csv` | 7 | 596 |
| Pygathrix | `pygathrix/root/Nowak__1999/Primates/Nowak_1999_Pygathrix.csv` | 10 | 597 |
| Rhinopithecus | `rhinopithecus/root/Nowak__1999/Primates/Nowak_1999_Rhinopithecus.csv` | 18 | 597 |
| Presbytis | `presbytis/root/Nowak__1999/Primates/Nowak_1999_Presbytis.csv` | 13 | 599 |
| Semnopithecus | `semnopithecus/root/Nowak_1999/Primates/Nowak_1999_Semnopithecus.csv` | 23 | 600 |
| Trachypithecus | `trachypithecus/root/Nowak_1999/Primates/Nowak_1999_Trachypithecus.csv` | 20 | 602 |
| Colobus | `colobus/root/Nowak_1999/Primates/Nowak_1999_Colobus.csv` | 20 | 604 |
| Piliocolobus | `piliocolobus/root/Nowak__1999/Primates/Nowak_1999_Piliocolobus.csv` | 11 | 606 |
| Procolobus | `procolobus/root/Nowak_1999/Primates/Nowak_1999_Procolobus.csv` | 7 | 607 |
| Hylobates | `hylobates/root/Nowak_1999/Primates/Nowak_1999_Hylobates.csv` | 7 | 608 |
| Pongo | `pongo/root/Nowak_1999/Primates/Nowak_1999_Pongo.csv` | 25 | 615 |
| Gorilla | `gorilla/root/Nowak_1999/Primates/Nowak_1999_Gorilla.csv` | 28 | 618 |
| Pan | `pan/root/Nowak_1999/Primates/Nowak_1999_Pan.csv` | 42 | 622 |
| Homo | `homo/root/Nowak__1999/Primates/Nowak_1999_Homo.csv` | 15 | 626 |
