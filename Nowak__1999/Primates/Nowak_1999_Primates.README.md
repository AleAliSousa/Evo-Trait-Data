# Nowak__1999_Primates

Order item for **Primates** in Nowak, R. M. (1999) *Walker's Mammals of
the World*, 6th edition, Johns Hopkins University Press (source DOI
10.56021/9780801857898). Assembled 2026-12-14 from the 52 verified
per-genus builds of the Evo Trait extraction programme, in the printed
order of the accounts (pp. 495–626, volume 1). Filed as the order's
single Evo Trait table under the consolidation decision of 2026-12-12
(one item per order), as amended 2026-12-14 (AddON-only filing). All
rows are `data_role` **secondary**, pending human RA.

**Contents:** 980 statement rows over 52 genera; a merged snapshot
of 477 account sections in printed order; a merged species key
(226 rows); merged variable definitions (566 rows; see the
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

## Printed order

Genera stand in the order their accounts are printed, keyed on each
account's first page (Arctocebus p. 495 to Pan p. 622). All 52 first
pages are distinct — there are no ties to resolve. Cebus (p. 553)
stands at its printed place between Aotus (p. 551) and Callimico
(p. 559).

## Population form

Every row carries the standardised qualifier prefix (`population
form:` / `captivity:`) — 980 of 980, asserted at assembly. Unlike
most orders, **all 52 builds predated the labelling**, so the whole
order was retrofitted before assembly under POPULATION_FORM_SPEC.md
§9.1, each genus through its own reader, with the keyed tables held
at `<genus>/population_form_retrofit.csv`: all 980 rows `population
form: wild` (Rule W(ii) — no primate account treats a domestic or
feral form of its genus); captivity **captive on 106**
(Rules R4/R8 — figures the account states of captive, zoo, colony or
laboratory animals, and the Jones longevity records stated of captive
specimens), **free-ranging on 402** (Rules R3/R5 —
figures the account states "in the wild" and field studies, censuses
and radio-tracking of free-living animals), **unspecified on
472** (compiled life-history statements whose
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

Four rows carried on `GroupSize` were rewritten to the standard
`SocialGroupSize` form in the assembled item only (the build keeps
the as-built form), all in Cebus, p. 555: *C. albifrons* "10–35",
*C. apella* "1–20", *C. capucinus* "6–50", *C. olivaceus* "6–15".
No build qualifier argues against the remap (the Cebus build is the
pilot and states the figures as the species' group sizes), so the
decided standardisation is followed without qualification. A further
117 rows already stand on SocialGroupSize in their builds (121
SocialGroupSize rows in the item in total).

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

## Duplicate check

No full-row duplicates. No (species, variable, low, high, unit)
tuple appears under two different genera at species scope. Seven
genus-scope tuples coincide across genera — common facts stated
independently by both accounts (LitterSize 1 in 17 genera;
HeadBodyLen_mm 300–450 in Avahi and Eulemur; MaxLongevity_yr "more
than 18" in Chiropotes and Otolemur; SocialGroupSize 2–5 in Aotus
and Callimico; TailLen_mm 0, "no tail", in Hylobates and Pan;
TeatNumber "two pairs" in Galago and Cheirogaleus). Within Pan, two
rows share the key (Pan troglodytes, HomeRange_km2, "7–8", p. 624):
they are distinct statements (Sugiyama 1973 groups of 70–80 and of
50–60 animals) with different qualifiers, and both stand; the Pan
retrofit table pairs its duplicate keys sequentially in built
order.

## Files

- `Nowak_1999_Primates.csv` — the item table (980 rows).
- `Nowak_1999_Primates.R` — reader: reassembles the table from the
  per-genus builds (paths relative to the build tree), runs the
  count, population-form and cross-genus duplicate checks, applies
  the §6.3 remap and the Cebus form normalisations, and verifies
  the regeneration against the filed table.
- `Nowak_1999_Primates_snapshot.csv` — the merged snapshot
  (477 sections).
- `Nowak_1999_Primates_snapshot.R` — snapshot script: rebuilds the
  merged snapshot from the builds and verifies it section-for-section
  and token-for-token per genus.
- `reference_tables/Nowak_1999_Primates_species_key_proposed.csv` — merged
  species key (226 rows, genus column added).
- `reference_tables/Nowak_1999_Primates_definitions.csv` —
  merged variable definitions (566 rows; see the definitions note).
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Primates.tsv`
  (tab-delimited rendering of the item table, BOM, unquoted fields —
  the builds' own convention).

## Superseded per-genus items

This item supersedes the 52 live per-genus Primates items — every
remaining live per-genus Nowak item in the registry — whose
registrations stand in `__ReadMeAddON.xlsx` where the owner moved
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
| Galago | `galago/root/Nowak_1999/Primates/Nowak_1999_Galago.csv` | 17 | 500 |
| Otolemur | `otolemur/root/Nowak_1999/Primates/Nowak_1999_Otolemur.csv` | 18 | 502 |
| Galagoides | `galagoides/root/Nowak_1999/Primates/Nowak_1999_Galagoides.csv` | 34 | 503 |
| Microcebus | `microcebus/root/Nowak_1999/Primates/Nowak_1999_Microcebus.csv` | 20 | 505 |
| Cheirogaleus | `cheirogaleus/root/Nowak_1999/Primates/Nowak_1999_Cheirogaleus.csv` | 16 | 507 |
| Phaner | `phaner/root/Nowak_1999/Primates/Nowak_1999_Phaner.csv` | 7 | 510 |
| Hapalemur | `hapalemur/root/Nowak_1999/Primates/Nowak_1999_Hapalemur.csv` | 14 | 512 |
| Lemur | `lemur/root/Nowak_1999/Primates/Nowak_1999_Lemur.csv` | 24 | 513 |
| Varecia | `varecia/root/Nowak_1999/Primates/Nowak_1999_Varecia.csv` | 18 | 515 |
| Eulemur | `eulemur/root/Nowak_1999/Primates/Nowak_1999_Eulemur.csv` | 45 | 517 |
| Indri | `indri/root/Nowak_1999/Primates/Nowak_1999_Indri.csv` | 12 | 524 |
| Avahi | `avahi/root/Nowak_1999/Primates/Nowak_1999_Avahi.csv` | 9 | 525 |
| Propithecus | `propithecus/root/Nowak_1999/Primates/Nowak_1999_Propithecus.csv` | 18 | 526 |
| Daubentonia | `daubentonia/root/Nowak_1999/Primates/Nowak_1999_Daubentonia.csv` | 15 | 532 |
| Tarsius | `tarsius/root/Nowak_1999/Primates/Nowak_1999_Tarsius.csv` | 15 | 534 |
| Lagothrix | `lagothrix/root/Nowak_1999/Primates/Nowak_1999_Lagothrix.csv` | 19 | 538 |
| Ateles | `ateles/root/Nowak_1999/Primates/Nowak_1999_Ateles.csv` | 18 | 540 |
| Brachyteles | `brachyteles/root/Nowak_1999/Primates/Nowak_1999_Brachyteles.csv` | 13 | 541 |
| Alouatta | `alouatta/root/Nowak_1999/Primates/Nowak_1999_Alouatta.csv` | 38 | 542 |
| Pithecia | `pithecia/root/Nowak_1999/Primates/Nowak_1999_Pithecia.csv` | 13 | 545 |
| Chiropotes | `chiropotes/root/Nowak_1999/Primates/Nowak_1999_Chiropotes.csv` | 12 | 546 |
| Cacajao | `cacajao/root/Nowak_1999/Primates/Nowak_1999_Cacajao.csv` | 11 | 547 |
| Callicebus | `callicebus/root/Nowak_1999/Primates/Nowak_1999_Callicebus.csv` | 13 | 549 |
| Aotus | `aotus/root/Nowak_1999/Primates/Nowak_1999_Aotus.csv` | 15 | 551 |
| Cebus | `cebus/root/Nowak_1999/Primates/Nowak_1999_Cebus.csv` | 21 | 553 |
| Callimico | `callimico/root/Nowak_1999/Primates/Nowak_1999_Callimico.csv` | 16 | 559 |
| Saguinus | `saguinus/root/Nowak_1999/Primates/Nowak_1999_Saguinus.csv` | 30 | 560 |
| Callithrix | `callithrix/root/Nowak_1999/Primates/Nowak_1999_Callithrix.csv` | 14 | 564 |
| Leontopithecus | `leontopithecus/root/Nowak_1999/Primates/Nowak_1999_Leontopithecus.csv` | 18 | 567 |
| Erythrocebus | `erythrocebus/root/Nowak_1999/Primates/Nowak_1999_Erythrocebus.csv` | 18 | 570 |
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
| Semnopithecus | `semnopithecus/root/Nowak_1999/Primates/Nowak_1999_Semnopithecus.csv` | 23 | 600 |
| Trachypithecus | `trachypithecus/root/Nowak_1999/Primates/Nowak_1999_Trachypithecus.csv` | 20 | 602 |
| Colobus | `colobus/root/Nowak_1999/Primates/Nowak_1999_Colobus.csv` | 20 | 604 |
| Procolobus | `procolobus/root/Nowak_1999/Primates/Nowak_1999_Procolobus.csv` | 7 | 607 |
| Hylobates | `hylobates/root/Nowak_1999/Primates/Nowak_1999_Hylobates.csv` | 7 | 608 |
| Pongo | `pongo/root/Nowak_1999/Primates/Nowak_1999_Pongo.csv` | 25 | 615 |
| Gorilla | `gorilla/root/Nowak_1999/Primates/Nowak_1999_Gorilla.csv` | 28 | 618 |
| Pan | `pan/root/Nowak_1999/Primates/Nowak_1999_Pan.csv` | 42 | 622 |
