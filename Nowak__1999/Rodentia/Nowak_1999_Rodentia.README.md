# Nowak__1999_Rodentia (REVISED 2026-12-17)

Order item for **Rodentia** in Nowak, R. M. (1999) *Walker's Mammals of
the World*, 6th edition, Johns Hopkins University Press (source DOI
10.56021/9780801857898). Assembled 2026-12-14 from the 385 verified
per-genus builds of the Evo Trait extraction programme, in the printed
order of the accounts (pp. 1245–1712, volume 2), and REVISED
2026-12-17 to fold in the order's 82 remaining genus builds (the
Dec 17, 2026 gap-audit wave: 611 rows, including the nil returns
Megaoryzomys and Tyrrhenicola), each standing at its printed place.
The revised item covers 467 genera. Filed as the order's single Evo
Trait table under the consolidation decision of 2026-12-12 (one item
per order), as amended 2026-12-14. The revision is staged locally
only; no PR has been opened for it. Registration is by record file
under the owner's step 52 brief (the generated registry workbooks
are read-only views); see REVISION_NOTES.md in the staging folder.
All rows are `data_role` **secondary**, pending human RA.

**Contents:** 4,021 statement rows over 467 genera; a merged snapshot
of 2,803 account sections in printed order; a merged species key
(3,132 rows); merged variable definitions (4,808 rows; see the
definitions note below).

## Reconciliation against the tally

The tally (tally-reconciliation-2026-12-12.csv) counts 385 Rodentia
genera and 3,410 rows whose counted item path lies in a Rodentia tree;
the assembly reproduces those figures genus by genus exactly (the
assembler asserts each genus's count against the tally). FILING_PLAN
§1's Rodentia line (384 genera / 3,387 rows) differs because it was
compiled by folder path and swept Hystrix — whose build stands in the
older single-underscore `Nowak_1999/Rodentia/` tree — into the
Primates line (the plan's 52 Primates-path genera at 982 rows are the
tally's 51 at 959 plus Hystrix's 23). Hystrix is a rodent, is named in
the plan (§0/§3) as one of Rodentia's four live per-genus items, and
is assembled here; the tally governs.

**Revision (2026-12-17).** The gap audit of Dec 17, 2026 found 82
Rodentia genera with banked page-image transcriptions that had never
been built; the builds were made the same day (611 rows; per-genus
record in each build's README and in the programme ledger) and are
folded in here by scripted insertion into the filed item at each
genus's printed place (the placement evidence, including every
same-page tie resolution, is summarised in REVISION_NOTES.md). The
revision is a pure insertion: removing the 611 new rows (and the 469
new snapshot sections, 411 new species-key rows and 902 new
definitions rows) from the revised files reproduces the filed files
row-for-row, in order, verified programmatically for the item CSV,
snapshot, species key, definitions and TSV. The tally is extended,
not corrected: 467 genera, 4,021 rows. All 82 new builds stand in the
standard layouts; the filed assembly's two projections are applied
to their rows (the species key gains the leading genus column; each
definitions `Code` is prefixed `Genus::`). No new genus supersedes
a live per-genus item — none of the 82 was ever registered singly.

Fifteen genera are nil returns (full account transcribed, no target
figure stated): Megaoryzomys, Juscelinomys, Tyrrhenicola, Dendroprionomys, Rhagamys, Spelaeomys, Coryphomys, Canariomys, Heteropsomys, Brotomys, Boromys, Hexolobodon, Rhizoplagiodontia, Isolobodon, Elasmodontomys. They contribute their snapshot
sections and nil-return statements and no item rows.

## Printed order and the first-page ties

Genera stand in the order their accounts are printed, keyed on each
account's first page. 74 pages carry two or three account openings
(157 genera). Every one of those tie groups is resolved by an explicit
layout statement in the builds' own records — the builds were made in
printed order and their READMEs state each account's position relative
to its neighbours ("immediately after *X*", "where *Y* follows",
"below the end of *Z*"): 311 such relations were extracted and are all
consistent with the filed order (none violated). Four groups rest on
column or family-heading evidence recorded in the same READMEs:
Euryzygomatomys before Clyomys (p. 1690: Hoplomys's prose ends in the
left-hand column "where Euryzygomatomys follows"; Clyomys's heading
stands in the right-hand column); Isothrix before Diplomys (p. 1695:
headings in the left- and right-hand columns respectively); Boromys
before Mesocapromys (p. 1703: Boromys ends immediately before the
Capromyidae family heading at the foot of the left-hand column, and
Mesocapromys is that family's first genus, its heading after the
family introduction at the top of the right-hand column); Clidomys
before Myocastor (p. 1712: Clidomys ends in the right-hand column
"where the Myocastoridae family heading follows immediately", and
Myocastor's account follows the family heading). The resolution is
reproducible: order-items/rodentia/work/resolve_order.py.

## Population form

Every row carries the standardised qualifier prefix (`population
form:` / `captivity:`) — 4,021 of 4,021, asserted at assembly. One
build predated the labelling: **Hystrix** (23 rows) was retrofitted
before assembly under POPULATION_FORM_SPEC.md §9.1, through its own
reader, with the keyed table held at `hystrix/
population_form_retrofit.csv`: all 23 rows `population form: wild`
(Rule W(ii) — the account treats no domestic or feral form);
captivity captive on 8 (the six Van Aarde *africaeaustralis* figures,
whose South African breeding data the account presents as of captive
females, Rule R4; and the two Jones 1982 longevity records, each
stated of "a captive individual", Rule R8), free-ranging on 1 (the
genus wild-longevity range, stated of animals "in the wild", Rule R3),
unspecified on 14. One judgement call: the genus `LittersPerYear` row
takes `captivity: unspecified` although its South African lower bound
is the captive-females figure — the row pools that bound with an
"on occasion elsewhere" bound whose conditions are unstated, and the
captive basis stands in the row's own qualifier segments. The retrofit
changed no value, variable, scope, page or citation: a diff against
the pre-retrofit build shows the `qualifier` column alone differing,
and only by the prepended tokens and evidence segments. Detail in the
Hystrix build's README ("Population form").

## Colony-count standardisation (§6.3)

Seven rows carried on `GroupSize` were rewritten to the standard
`SocialGroupSize` form in the assembled item only (the builds keep
the as-built form): Glaucomys — *Glaucomys volans*, "2–25", p. 1298;
Lagidium — *Lagidium peruanum*, "4–75", p. 1661; Dolichotis —
*Dolichotis patagonum*, "about 70", p. 1670; and in the 2026-12-17
revision Salpingotulus — *Salpingotulus michaelis*, "as many as six
adults", p. 1335; Peromyscus — *Peromyscus maniculatus*, "as
many as 13 individuals", p. 1362; Rhabdomys — *Rhabdomys pumilio*,
"12–30 individuals", p. 1596; Idiurus — *Idiurus zenkeri*, "fewer
than 12 to more than 100", p. 1619. A further 46 rows
already stand on SocialGroupSize forms in their builds and are
carried unchanged (44 from the filed genera and, in the revision,
Millardia — *Millardia meltada*, "2–6 individuals" — and Uranomys —
*Uranomys ruddi*, "two adults"), 53 SocialGroupSize rows in the item
in total.

## Variant builds projected at assembly

- **Akodon** (item and snapshot): the build's fourteen-column item
  layout (`taxon_scope`, `value_min`/`value_max`, with per-item
  constant `source_id`/`source_citation`/`source_doi` columns) and
  six-column snapshot are projected onto the standard layouts by
  name; the constants are the item's own source identity and stand
  in this README's header instead. Its build nests under
  `akodon/root/Nowak__1999/Rodentia/Akodon__Meyen_1833/`.
- **Tachyoryctes** (item): its constant `genus` column is dropped and
  its `source_citation` carried as `nowak_source`, verified against
  its rows.
- **Lagostomus** (snapshot): `source_locator` carried as `locator`.
  **Neofiber** (snapshot): column order only.
- **Sundasciurus**: the tally's counted build (the double-underscore
  `Nowak__1999` tree, 9 rows) is assembled; the older
  single-underscore tree is the superseded duplicate build of the
  plan's §5.4 note and is not used.
- **Species keys**: eight genera's keys use variant layouts (Tamias,
  Jaculus, Phodopus, Rhizomys, Arvicanthis, Aconaemys, Clyomys,
  Myocastor); their rows are mapped onto the standard four columns
  (species_as_printed, species_harmonised, match_level, note) by
  name, with descriptor-only extra columns left in the builds.
- **Definitions**: the merged table carries the 362 genera whose
  builds use the programme's exemplar ten-column layout (genus-
  prefixed `Code`s). Four genera's Source Notes carry an unquoted
  comma in every row (Ichthyomys, Brachyuromys, Parotomys, Arvicola);
  those 44 Source Notes are rejoined exactly from their two
  fragments. In 31 further genera, 75 definitions rows carry extra
  fields from unquoted commas that shift the later columns; those
  rows are omitted from the merged table rather than projected by
  guesswork (the genera and counts are listed in the staging notes),
  and their builds' own files stand as the definitions of record for
  them. 23 genera whose builds use other definitions layouts are not
  merged: Jaculus, Akodon, Phodopus, Rhizomys, Phloeomys, Crunomys, Hyomys, Pseudomys, Aethomys, Arvicanthis, Petromus, Coendou, Sphiggurus, Myoprocta, Agouti, Ctenomys, Octodon, Proechimys, Euryzygomatomys, Clyomys, Thrichomys, Echimys, Myocastor.

## Duplicate check

No (species, variable, low, high, unit) tuple appears under two
different genera. Five tuples repeat within a genus, each a pair of
distinct statements: Agouti paca LitterSize 1–1 (two reports, one
uncited, one Kleiman, Eisenberg, and Maliniak 1979) and Pedetes
capensis LitterSize 1–2 (Butynski 1979; Kingdon 1974b) coincide on
bounds across different printed statements; Neotomys ebriosus
(63 g), Palawanomys furvus (160 mm) and Crunomys celebensis (55 g)
are per-specimen point rows from printed lists in which two
specimens share a value ("63, 63, and 69 grams"; "125, 135, 160, and
160 mm"; "55, 55, and 35 grams") — the builds carry each specimen as
its own row, never merged, and the qualifiers distinguish them.

## Files

- `Nowak_1999_Rodentia.csv` — the item table (4,021 rows).
- `Nowak_1999_Rodentia.R` — reader: reassembles the table from the
  per-genus builds (paths relative to the build tree), runs the
  count, population-form and cross-genus duplicate checks, and
  verifies the regeneration against the filed table.
- `Nowak_1999_Rodentia_snapshot.csv` — the merged snapshot
  (2,803 sections).
- `Nowak_1999_Rodentia_snapshot.R` — snapshot script: rebuilds the
  merged snapshot from the builds and verifies it section-for-section
  and token-for-token per genus.
- `reference_tables/Nowak_1999_Rodentia_species_key_proposed.csv` — merged
  species key (3,132 rows, genus column added).
- `reference_tables/Nowak_1999_Rodentia_definitions.csv` —
  merged variable definitions (4,808 rows; see the definitions note).
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Rodentia.tsv`
  (tab-delimited rendering of the item table, BOM, unquoted fields —
  the builds' own convention).

## Superseded per-genus items

This item supersedes the four live per-genus Rodentia items
(Nowak__1999_Hypogeomys, Nowak__1999_Hystrix and Nowak__1999_Pogonomys,
all built from the correct edition; and Nowak__1999_Xenuromys, built
from a different edition's text). Their files and public TSVs remain
in place; the disposition register carries the SUPERSEDED entries.
The 2026-12-17 revision supersedes no further per-genus item.

## Provenance by genus

| Genus | Build item (audit layer) | Rows | First page |
|---|---|---:|---:|
| Aplodontia | `aplodontia/root/Nowak__1999/Rodentia/Nowak_1999_Aplodontia.csv` | 19 | 1245 |
| Tamias | `tamias/root/Nowak__1999/Rodentia/Nowak_1999_Tamias.csv` | 45 | 1247 |
| Marmota | `marmota/root/Nowak__1999/Rodentia/Nowak_1999_Marmota.csv` | 35 | 1251 |
| Ammospermophilus | `ammospermophilus/root/Nowak__1999/Rodentia/Nowak_1999_Ammospermophilus.csv` | 20 | 1253 |
| Spermophilus | `spermophilus/root/Nowak__1999/Rodentia/Nowak_1999_Spermophilus.csv` | 29 | 1254 |
| Cynomys | `cynomys/root/Nowak__1999/Rodentia/Nowak_1999_Cynomys.csv` | 21 | 1258 |
| Sciurotamias | `sciurotamias/root/Nowak__1999/Rodentia/Nowak_1999_Sciurotamias.csv` | 3 | 1260 |
| Atlantoxerus | `atlantoxerus/root/Nowak__1999/Rodentia/Nowak_1999_Atlantoxerus.csv` | 4 | 1261 |
| Xerus | `xerus/root/Nowak__1999/Rodentia/Nowak_1999_Xerus.csv` | 19 | 1262 |
| Spermophilopsis | `spermophilopsis/root/Nowak__1999/Rodentia/Nowak_1999_Spermophilopsis.csv` | 3 | 1263 |
| Sciurus | `sciurus/root/Nowak__1999/Rodentia/Nowak_1999_Sciurus.csv` | 34 | 1265 |
| Syntheosciurus | `syntheosciurus/root/Nowak__1999/Rodentia/Nowak_1999_Syntheosciurus.csv` | 4 | 1268 |
| Microsciurus | `microsciurus/root/Nowak__1999/Rodentia/Nowak_1999_Microsciurus.csv` | 2 | 1268 |
| Sciurillus | `sciurillus/root/Nowak__1999/Rodentia/Nowak_1999_Sciurillus.csv` | 3 | 1269 |
| Prosciurillus | `prosciurillus/root/Nowak__1999/Rodentia/Nowak_1999_Prosciurillus.csv` | 2 | 1270 |
| Rheithrosciurus | `rheithrosciurus/root/Nowak__1999/Rodentia/Nowak_1999_Rheithrosciurus.csv` | 3 | 1271 |
| Tamiasciurus | `tamiasciurus/root/Nowak__1999/Rodentia/Nowak_1999_Tamiasciurus.csv` | 18 | 1271 |
| Funambulus | `funambulus/root/Nowak__1999/Rodentia/Nowak_1999_Funambulus.csv` | 9 | 1274 |
| Ratufa | `ratufa/root/Nowak__1999/Rodentia/Nowak_1999_Ratufa.csv` | 14 | 1274 |
| Protoxerus | `protoxerus/root/Nowak__1999/Rodentia/Nowak_1999_Protoxerus.csv` | 6 | 1275 |
| Epixerus | `epixerus/root/Nowak__1999/Rodentia/Nowak_1999_Epixerus.csv` | 3 | 1276 |
| Funisciurus | `funisciurus/root/Nowak__1999/Rodentia/Nowak_1999_Funisciurus.csv` | 13 | 1277 |
| Paraxerus | `paraxerus/root/Nowak__1999/Rodentia/Nowak_1999_Paraxerus.csv` | 22 | 1279 |
| Heliosciurus | `heliosciurus/root/Nowak__1999/Rodentia/Nowak_1999_Heliosciurus.csv` | 9 | 1281 |
| Hyosciurus | `hyosciurus/root/Nowak__1999/Rodentia/Nowak_1999_Hyosciurus.csv` | 2 | 1282 |
| Myosciurus | `myosciurus/root/Nowak__1999/Rodentia/Nowak_1999_Myosciurus.csv` | 4 | 1282 |
| Callosciurus | `callosciurus/root/Nowak__1999/Rodentia/Nowak_1999_Callosciurus.csv` | 17 | 1284 |
| Rubrisciurus | `rubrisciurus/root/Nowak__1999/Rodentia/Nowak_1999_Rubrisciurus.csv` | 1 | 1285 |
| Sundasciurus | `sundasciurus/root/Nowak__1999/Rodentia/Nowak_1999_Sundasciurus.csv` | 9 | 1286 |
| Tamiops | `tamiops/root/Nowak__1999/Rodentia/Nowak_1999_Tamiops.csv` | 4 | 1287 |
| Menetes | `menetes/root/Nowak__1999/Rodentia/Nowak_1999_Menetes.csv` | 5 | 1287 |
| Rhinosciurus | `rhinosciurus/root/Nowak__1999/Rodentia/Nowak_1999_Rhinosciurus.csv` | 5 | 1288 |
| Lariscus | `lariscus/root/Nowak__1999/Rodentia/Nowak_1999_Lariscus.csv` | 4 | 1289 |
| Dremomys | `dremomys/root/Nowak__1999/Rodentia/Nowak_1999_Dremomys.csv` | 7 | 1289 |
| Glyphotes | `glyphotes/root/Nowak__1999/Rodentia/Nowak_1999_Glyphotes.csv` | 2 | 1290 |
| Nannosciurus | `nannosciurus/root/Nowak__1999/Rodentia/Nowak_1999_Nannosciurus.csv` | 3 | 1290 |
| Exilisciurus | `exilisciurus/root/Nowak__1999/Rodentia/Nowak_1999_Exilisciurus.csv` | 3 | 1291 |
| Petaurista | `petaurista/root/Nowak__1999/Rodentia/Nowak_1999_Petaurista.csv` | 13 | 1291 |
| Biswamoyopterus | `biswamoyopterus/root/Nowak__1999/Rodentia/Nowak_1999_Biswamoyopterus.csv` | 2 | 1295 |
| Aeromys | `aeromys/root/Nowak__1999/Rodentia/Nowak_1999_Aeromys.csv` | 5 | 1295 |
| Eupetaurus | `eupetaurus/root/Nowak__1999/Rodentia/Nowak_1999_Eupetaurus.csv` | 7 | 1296 |
| Pteromys | `pteromys/root/Nowak__1999/Rodentia/Nowak_1999_Pteromys.csv` | 8 | 1297 |
| Glaucomys | `glaucomys/root/Nowak__1999/Rodentia/Nowak_1999_Glaucomys.csv` | 28 | 1297 |
| Eoglaucomys | `eoglaucomys/root/Nowak__1999/Rodentia/Nowak_1999_Eoglaucomys.csv` | 5 | 1300 |
| Hylopetes | `hylopetes/root/Nowak__1999/Rodentia/Nowak_1999_Hylopetes.csv` | 9 | 1301 |
| Petinomys | `petinomys/root/Nowak__1999/Rodentia/Nowak_1999_Petinomys.csv` | 11 | 1302 |
| Aeretes | `aeretes/root/Nowak__1999/Rodentia/Nowak_1999_Aeretes.csv` | 2 | 1303 |
| Trogopterus | `trogopterus/root/Nowak__1999/Rodentia/Nowak_1999_Trogopterus.csv` | 8 | 1303 |
| Belomys | `belomys/root/Nowak__1999/Rodentia/Nowak_1999_Belomys.csv` | 2 | 1304 |
| Pteromyscus | `pteromyscus/root/Nowak__1999/Rodentia/Nowak_1999_Pteromyscus.csv` | 4 | 1304 |
| Petaurillus | `petaurillus/root/Nowak__1999/Rodentia/Nowak_1999_Petaurillus.csv` | 4 | 1305 |
| Iomys | `iomys/root/Nowak__1999/Rodentia/Nowak_1999_Iomys.csv` | 4 | 1305 |
| Castor | `castor/root/Nowak__1999/Rodentia/Nowak_1999_Castor.csv` | 16 | 1306 |
| Thomomys | `thomomys/root/Nowak__1999/Rodentia/Nowak_1999_Thomomys.csv` | 16 | 1311 |
| Geomys | `geomys/root/Nowak__1999/Rodentia/Nowak_1999_Geomys.csv` | 24 | 1312 |
| Orthogeomys | `orthogeomys/root/Nowak__1999/Rodentia/Nowak_1999_Orthogeomys.csv` | 13 | 1314 |
| Zygogeomys | `zygogeomys/root/Nowak__1999/Rodentia/Nowak_1999_Zygogeomys.csv` | 2 | 1315 |
| Pappogeomys | `pappogeomys/root/Nowak__1999/Rodentia/Nowak_1999_Pappogeomys.csv` | 2 | 1316 |
| Cratogeomys | `cratogeomys/root/Nowak__1999/Rodentia/Nowak_1999_Cratogeomys.csv` | 7 | 1316 |
| Heteromys | `heteromys/root/Nowak__1999/Rodentia/Nowak_1999_Heteromys.csv` | 11 | 1319 |
| Liomys | `liomys/root/Nowak__1999/Rodentia/Nowak_1999_Liomys.csv` | 13 | 1321 |
| Perognathus | `perognathus/root/Nowak__1999/Rodentia/Nowak_1999_Perognathus.csv` | 16 | 1322 |
| Chaetodipus | `chaetodipus/root/Nowak__1999/Rodentia/Nowak_1999_Chaetodipus.csv` | 17 | 1323 |
| Microdipodops | `microdipodops/root/Nowak__1999/Rodentia/Nowak_1999_Microdipodops.csv` | 9 | 1324 |
| Dipodomys | `dipodomys/root/Nowak__1999/Rodentia/Nowak_1999_Dipodomys.csv` | 37 | 1325 |
| Sicista | `sicista/root/Nowak__1999/Rodentia/Nowak_1999_Sicista.csv` | 8 | 1329 |
| Zapus | `zapus/root/Nowak__1999/Rodentia/Nowak_1999_Zapus.csv` | 23 | 1331 |
| Eozapus | `eozapus/root/Nowak__1999/Rodentia/Nowak_1999_Eozapus.csv` | 2 | 1332 |
| Napaeozapus | `napaeozapus/root/Nowak__1999/Rodentia/Nowak_1999_Napaeozapus.csv` | 15 | 1333 |
| Cardiocranius | `cardiocranius/root/Nowak__1999/Rodentia/Nowak_1999_Cardiocranius.csv` | 3 | 1333 |
| Salpingotus | `salpingotus/root/Nowak__1999/Rodentia/Nowak_1999_Salpingotus.csv` | 4 | 1334 |
| Salpingotulus | `salpingotulus/root/Nowak__1999/Rodentia/Nowak_1999_Salpingotulus.csv` | 5 | 1335 |
| Paradipus | `paradipus/root/Nowak__1999/Rodentia/Nowak_1999_Paradipus.csv` | 2 | 1335 |
| Euchoreutes | `euchoreutes/root/Nowak__1999/Rodentia/Nowak_1999_Euchoreutes.csv` | 3 | 1336 |
| Dipus | `dipus/root/Nowak__1999/Rodentia/Nowak_1999_Dipus.csv` | 13 | 1337 |
| Eremodipus | `eremodipus/root/Nowak__1999/Rodentia/Nowak_1999_Eremodipus.csv` | 4 | 1338 |
| Jaculus | `jaculus/root/Nowak__1999/Rodentia/Nowak_1999_Jaculus.csv` | 18 | 1339 |
| Stylodipus | `stylodipus/root/Nowak__1999/Rodentia/Nowak_1999_Stylodipus.csv` | 8 | 1340 |
| Allactaga | `allactaga/root/Nowak__1999/Rodentia/Nowak_1999_Allactaga.csv` | 19 | 1341 |
| Allactodipus | `allactodipus/root/Nowak__1999/Rodentia/Nowak_1999_Allactodipus.csv` | 4 | 1342 |
| Alactagulus | `alactagulus/root/Nowak__1999/Rodentia/Nowak_1999_Alactagulus.csv` | 6 | 1343 |
| Pygeretmus | `pygeretmus/root/Nowak__1999/Rodentia/Nowak_1999_Pygeretmus.csv` | 5 | 1343 |
| Nyctomys | `nyctomys/root/Nowak__1999/Rodentia/Nowak_1999_Nyctomys.csv` | 9 | 1346 |
| Otonyctomys | `otonyctomys/root/Nowak__1999/Rodentia/Nowak_1999_Otonyctomys.csv` | 5 | 1347 |
| Tylomys | `tylomys/root/Nowak__1999/Rodentia/Nowak_1999_Tylomys.csv` | 8 | 1348 |
| Ototylomys | `ototylomys/root/Nowak__1999/Rodentia/Nowak_1999_Ototylomys.csv` | 11 | 1348 |
| Nelsonia | `nelsonia/root/Nowak__1999/Rodentia/Nowak_1999_Nelsonia.csv` | 2 | 1350 |
| Neotoma | `neotoma/root/Nowak__1999/Rodentia/Nowak_1999_Neotoma.csv` | 24 | 1350 |
| Hodomys | `hodomys/root/Nowak__1999/Rodentia/Nowak_1999_Hodomys.csv` | 3 | 1353 |
| Xenomys | `xenomys/root/Nowak__1999/Rodentia/Nowak_1999_Xenomys.csv` | 2 | 1353 |
| Ochrotomys | `ochrotomys/root/Nowak__1999/Rodentia/Nowak_1999_Ochrotomys.csv` | 17 | 1354 |
| Scotinomys | `scotinomys/root/Nowak__1999/Rodentia/Nowak_1999_Scotinomys.csv` | 17 | 1355 |
| Baiomys | `baiomys/root/Nowak__1999/Rodentia/Nowak_1999_Baiomys.csv` | 16 | 1355 |
| Megadontomys | `megadontomys/root/Nowak__1999/Rodentia/Nowak_1999_Megadontomys.csv` | 3 | 1356 |
| Isthmomys | `isthmomys/root/Nowak__1999/Rodentia/Nowak_1999_Isthmomys.csv` | 2 | 1357 |
| Osgoodomys | `osgoodomys/root/Nowak__1999/Rodentia/Nowak_1999_Osgoodomys.csv` | 5 | 1357 |
| Onychomys | `onychomys/root/Nowak__1999/Rodentia/Nowak_1999_Onychomys.csv` | 19 | 1357 |
| Neotomodon | `neotomodon/root/Nowak__1999/Rodentia/Nowak_1999_Neotomodon.csv` | 10 | 1358 |
| Podomys | `podomys/root/Nowak__1999/Rodentia/Nowak_1999_Podomys.csv` | 9 | 1359 |
| Habromys | `habromys/root/Nowak__1999/Rodentia/Nowak_1999_Habromys.csv` | 2 | 1360 |
| Peromyscus | `peromyscus/root/Nowak__1999/Rodentia/Nowak_1999_Peromyscus.csv` | 40 | 1360 |
| Reithrodontomys | `reithrodontomys/root/Nowak__1999/Rodentia/Nowak_1999_Reithrodontomys.csv` | 20 | 1364 |
| Oryzomys | `oryzomys/root/Nowak__1999/Rodentia/Nowak_1999_Oryzomys.csv` | 21 | 1366 |
| Oligoryzomys | `oligoryzomys/root/Nowak__1999/Rodentia/Nowak_1999_Oligoryzomys.csv` | 6 | 1368 |
| Microryzomys | `microryzomys/root/Nowak__1999/Rodentia/Nowak_1999_Microryzomys.csv` | 3 | 1369 |
| Melanomys | `melanomys/root/Nowak__1999/Rodentia/Nowak_1999_Melanomys.csv` | 3 | 1369 |
| Sigmodontomys | `sigmodontomys/root/Nowak__1999/Rodentia/Nowak_1999_Sigmodontomys.csv` | 4 | 1370 |
| Oecomys | `oecomys/root/Nowak__1999/Rodentia/Nowak_1999_Oecomys.csv` | 10 | 1370 |
| Nesoryzomys | `nesoryzomys/root/Nowak__1999/Rodentia/Nowak_1999_Nesoryzomys.csv` | 2 | 1371 |
| Megalomys | `megalomys/root/Nowak__1999/Rodentia/Nowak_1999_Megalomys.csv` | 2 | 1371 |
| Neacomys | `neacomys/root/Nowak__1999/Rodentia/Nowak_1999_Neacomys.csv` | 2 | 1372 |
| Scolomys | `scolomys/root/Nowak__1999/Rodentia/Nowak_1999_Scolomys.csv` | 7 | 1373 |
| Nectomys | `nectomys/root/Nowak__1999/Rodentia/Nowak_1999_Nectomys.csv` | 7 | 1374 |
| Amphinectomys | `amphinectomys/root/Nowak__1999/Rodentia/Nowak_1999_Amphinectomys.csv` | 3 | 1375 |
| Pseudoryzomys | `pseudoryzomys/root/Nowak__1999/Rodentia/Nowak_1999_Pseudoryzomys.csv` | 3 | 1375 |
| Zygodontomys | `zygodontomys/root/Nowak__1999/Rodentia/Nowak_1999_Zygodontomys.csv` | 12 | 1376 |
| Lundomys | `lundomys/root/Nowak__1999/Rodentia/Nowak_1999_Lundomys.csv` | 4 | 1376 |
| Holochilus | `holochilus/root/Nowak__1999/Rodentia/Nowak_1999_Holochilus.csv` | 13 | 1377 |
| Chilomys | `chilomys/root/Nowak__1999/Rodentia/Nowak_1999_Chilomys.csv` | 2 | 1378 |
| Rhagomys | `rhagomys/root/Nowak__1999/Rodentia/Nowak_1999_Rhagomys.csv` | 3 | 1379 |
| Microakodontomys | `microakodontomys/root/Nowak__1999/Rodentia/Nowak_1999_Microakodontomys.csv` | 2 | 1379 |
| Abrawayaomys | `abrawayaomys/root/Nowak__1999/Rodentia/Nowak_1999_Abrawayaomys.csv` | 6 | 1380 |
| Rhipidomys | `rhipidomys/root/Nowak__1999/Rodentia/Nowak_1999_Rhipidomys.csv` | 5 | 1380 |
| Thomasomys | `thomasomys/root/Nowak__1999/Rodentia/Nowak_1999_Thomasomys.csv` | 7 | 1382 |
| Delomys | `delomys/root/Nowak__1999/Rodentia/Nowak_1999_Delomys.csv` | 6 | 1383 |
| Wilfredomys | `wilfredomys/root/Nowak__1999/Rodentia/Nowak_1999_Wilfredomys.csv` | 3 | 1384 |
| Aepeomys | `aepeomys/root/Nowak__1999/Rodentia/Nowak_1999_Aepeomys.csv` | 6 | 1384 |
| Megaoryzomys | `megaoryzomys/root/Nowak__1999/Rodentia/Nowak_1999_Megaoryzomys.csv` | 0 | 1384 |
| Phaenomys | `phaenomys/root/Nowak__1999/Rodentia/Nowak_1999_Phaenomys.csv` | 3 | 1384 |
| Wiedomys | `wiedomys/root/Nowak__1999/Rodentia/Nowak_1999_Wiedomys.csv` | 4 | 1385 |
| Akodon | `akodon/root/Nowak__1999/Rodentia/Akodon__Meyen_1833/reader/Nowak1999_Akodon.csv` | 14 | 1386 |
| Microxus | `microxus/root/Nowak__1999/Rodentia/Nowak_1999_Microxus.csv` | 6 | 1387 |
| Bolomys | `bolomys/root/Nowak__1999/Rodentia/Nowak_1999_Bolomys.csv` | 9 | 1388 |
| Thalpomys | `thalpomys/root/Nowak__1999/Rodentia/Nowak_1999_Thalpomys.csv` | 4 | 1390 |
| Abrothrix | `abrothrix/root/Nowak__1999/Rodentia/Nowak_1999_Abrothrix.csv` | 7 | 1390 |
| Chroeomys | `chroeomys/root/Nowak__1999/Rodentia/Nowak_1999_Chroeomys.csv` | 7 | 1391 |
| Podoxymys | `podoxymys/root/Nowak__1999/Rodentia/Nowak_1999_Podoxymys.csv` | 2 | 1391 |
| Lenoxus | `lenoxus/root/Nowak__1999/Rodentia/Nowak_1999_Lenoxus.csv` | 2 | 1392 |
| Oxymycterus | `oxymycterus/root/Nowak__1999/Rodentia/Nowak_1999_Oxymycterus.csv` | 11 | 1393 |
| Juscelinomys | `juscelinomys/root/Nowak__1999/Rodentia/Nowak_1999_Juscelinomys.csv` | 0 | 1392 |
| Blarinomys | `blarinomys/root/Nowak__1999/Rodentia/Nowak_1999_Blarinomys.csv` | 2 | 1394 |
| Notiomys | `notiomys/root/Nowak__1999/Rodentia/Nowak_1999_Notiomys.csv` | 3 | 1395 |
| Pearsonomys | `pearsonomys/root/Nowak__1999/Rodentia/Nowak_1999_Pearsonomys.csv` | 3 | 1395 |
| Geoxus | `geoxus/root/Nowak__1999/Rodentia/Nowak_1999_Geoxus.csv` | 6 | 1396 |
| Chelemys | `chelemys/root/Nowak__1999/Rodentia/Nowak_1999_Chelemys.csv` | 4 | 1397 |
| Scapteromys | `scapteromys/root/Nowak__1999/Rodentia/Nowak_1999_Scapteromys.csv` | 5 | 1398 |
| Kunsia | `kunsia/root/Nowak__1999/Rodentia/Nowak_1999_Kunsia.csv` | 2 | 1398 |
| Bibimys | `bibimys/root/Nowak__1999/Rodentia/Nowak_1999_Bibimys.csv` | 3 | 1399 |
| Punomys | `punomys/root/Nowak__1999/Rodentia/Nowak_1999_Punomys.csv` | 4 | 1400 |
| Calomys | `calomys/root/Nowak__1999/Rodentia/Nowak_1999_Calomys.csv` | 15 | 1401 |
| Salinomys | `salinomys/root/Nowak__1999/Rodentia/Nowak_1999_Salinomys.csv` | 3 | 1403 |
| Graomys | `graomys/root/Nowak__1999/Rodentia/Nowak_1999_Graomys.csv` | 6 | 1403 |
| Andalgalomys | `andalgalomys/root/Nowak__1999/Rodentia/Nowak_1999_Andalgalomys.csv` | 4 | 1404 |
| Eligmodontia | `eligmodontia/root/Nowak__1999/Rodentia/Nowak_1999_Eligmodontia.csv` | 9 | 1404 |
| Paralomys | `paralomys/root/Nowak__1999/Rodentia/Nowak_1999_Paralomys.csv` | 2 | 1405 |
| Phyllotis | `phyllotis/root/Nowak__1999/Rodentia/Nowak_1999_Phyllotis.csv` | 6 | 1406 |
| Auliscomys | `auliscomys/root/Nowak__1999/Rodentia/Nowak_1999_Auliscomys.csv` | 5 | 1406 |
| Galenomys | `galenomys/root/Nowak__1999/Rodentia/Nowak_1999_Galenomys.csv` | 6 | 1407 |
| Maresomys | `maresomys/root/Nowak__1999/Rodentia/Nowak_1999_Maresomys.csv` | 5 | 1407 |
| Loxodontomys | `loxodontomys/root/Nowak__1999/Rodentia/Nowak_1999_Loxodontomys.csv` | 4 | 1408 |
| Euneomys | `euneomys/root/Nowak__1999/Rodentia/Nowak_1999_Euneomys.csv` | 4 | 1409 |
| Reithrodon | `reithrodon/root/Nowak__1999/Rodentia/Nowak_1999_Reithrodon.csv` | 8 | 1409 |
| Neotomys | `neotomys/root/Nowak__1999/Rodentia/Nowak_1999_Neotomys.csv` | 6 | 1410 |
| Chinchillula | `chinchillula/root/Nowak__1999/Rodentia/Nowak_1999_Chinchillula.csv` | 3 | 1411 |
| Andinomys | `andinomys/root/Nowak__1999/Rodentia/Nowak_1999_Andinomys.csv` | 5 | 1411 |
| Irenomys | `irenomys/root/Nowak__1999/Rodentia/Nowak_1999_Irenomys.csv` | 5 | 1411 |
| Sigmodon | `sigmodon/root/Nowak__1999/Rodentia/Nowak_1999_Sigmodon.csv` | 17 | 1412 |
| Neusticomys | `neusticomys/root/Nowak__1999/Rodentia/Nowak_1999_Neusticomys.csv` | 4 | 1414 |
| Chibchanomys | `chibchanomys/root/Nowak__1999/Rodentia/Nowak_1999_Chibchanomys.csv` | 2 | 1414 |
| Anotomys | `anotomys/root/Nowak__1999/Rodentia/Nowak_1999_Anotomys.csv` | 2 | 1415 |
| Ichthyomys | `ichthyomys/root/Nowak__1999/Rodentia/Nowak_1999_Ichthyomys.csv` | 4 | 1416 |
| Rheomys | `rheomys/root/Nowak__1999/Rodentia/Nowak_1999_Rheomys.csv` | 2 | 1417 |
| Calomyscus | `calomyscus/root/Nowak__1999/Rodentia/Nowak_1999_Calomyscus.csv` | 7 | 1418 |
| Phodopus | `phodopus/root/Nowak__1999/Rodentia/Nowak_1999_Phodopus.csv` | 16 | 1419 |
| Cricetus | `cricetus/root/Nowak__1999/Rodentia/Nowak_1999_Cricetus.csv` | 12 | 1419 |
| Allocricetulus | `allocricetulus/root/Nowak__1999/Rodentia/Nowak_1999_Allocricetulus.csv` | 2 | 1421 |
| Cricetulus | `cricetulus/root/Nowak__1999/Rodentia/Nowak_1999_Cricetulus.csv` | 8 | 1421 |
| Tscherskia | `tscherskia/root/Nowak__1999/Rodentia/Nowak_1999_Tscherskia.csv` | 2 | 1422 |
| Cansumys | `cansumys/root/Nowak__1999/Rodentia/Nowak_1999_Cansumys.csv` | 2 | 1423 |
| Mesocricetus | `mesocricetus/root/Nowak__1999/Rodentia/Nowak_1999_Mesocricetus.csv` | 21 | 1423 |
| Mystromys | `mystromys/root/Nowak__1999/Rodentia/Nowak_1999_Mystromys.csv` | 9 | 1425 |
| Spalax | `spalax/root/Nowak__1999/Rodentia/Nowak_1999_Spalax.csv` | 7 | 1426 |
| Nannospalax | `nannospalax/root/Nowak__1999/Rodentia/Nowak_1999_Nannospalax.csv` | 10 | 1427 |
| Myospalax | `myospalax/root/Nowak__1999/Rodentia/Nowak_1999_Myospalax.csv` | 5 | 1428 |
| Lophiomys | `lophiomys/root/Nowak__1999/Rodentia/Nowak_1999_Lophiomys.csv` | 5 | 1430 |
| Platacanthomys | `platacanthomys/root/Nowak__1999/Rodentia/Nowak_1999_Platacanthomys.csv` | 4 | 1431 |
| Typhlomys | `typhlomys/root/Nowak__1999/Rodentia/Nowak_1999_Typhlomys.csv` | 3 | 1432 |
| Monticolomys | `monticolomys/root/Nowak__1999/Rodentia/Nowak_1999_Monticolomys.csv` | 4 | 1432 |
| Macrotarsomys | `macrotarsomys/root/Nowak__1999/Rodentia/Nowak_1999_Macrotarsomys.csv` | 6 | 1433 |
| Nesomys | `nesomys/root/Nowak__1999/Rodentia/Nowak_1999_Nesomys.csv` | 9 | 1434 |
| Brachytarsomys | `brachytarsomys/root/Nowak__1999/Rodentia/Nowak_1999_Brachytarsomys.csv` | 2 | 1434 |
| Eliurus | `eliurus/root/Nowak__1999/Rodentia/Nowak_1999_Eliurus.csv` | 4 | 1435 |
| Gymnuromys | `gymnuromys/root/Nowak__1999/Rodentia/Nowak_1999_Gymnuromys.csv` | 3 | 1436 |
| Hypogeomys | `hypogeomys/root/Nowak__1999/Rodentia/Nowak_1999_Hypogeomys.csv` | 7 | 1437 |
| Brachyuromys | `brachyuromys/root/Nowak__1999/Rodentia/Nowak_1999_Brachyuromys.csv` | 4 | 1437 |
| Parotomys | `parotomys/root/Nowak__1999/Rodentia/Nowak_1999_Parotomys.csv` | 7 | 1437 |
| Otomys | `otomys/root/Nowak__1999/Rodentia/Nowak_1999_Otomys.csv` | 17 | 1439 |
| Rhizomys | `rhizomys/root/Nowak__1999/Rodentia/Nowak_1999_Rhizomys.csv` | 11 | 1441 |
| Cannomys | `cannomys/root/Nowak__1999/Rodentia/Nowak_1999_Cannomys.csv` | 7 | 1442 |
| Tachyoryctes | `tachyoryctes/root/Nowak__1999/Rodentia/Nowak_1999_Tachyoryctes.csv` | 15 | 1443 |
| Gerbillus | `gerbillus/root/Nowak__1999/Rodentia/Nowak_1999_Gerbillus.csv` | 12 | 1446 |
| Microdillus | `microdillus/root/Nowak__1999/Rodentia/Nowak_1999_Microdillus.csv` | 2 | 1448 |
| Gerbillurus | `gerbillurus/root/Nowak__1999/Rodentia/Nowak_1999_Gerbillurus.csv` | 6 | 1448 |
| Tatera | `tatera/root/Nowak__1999/Rodentia/Nowak_1999_Tatera.csv` | 21 | 1449 |
| Taterillus | `taterillus/root/Nowak__1999/Rodentia/Nowak_1999_Taterillus.csv` | 10 | 1451 |
| Desmodillus | `desmodillus/root/Nowak__1999/Rodentia/Nowak_1999_Desmodillus.csv` | 9 | 1451 |
| Desmodilliscus | `desmodilliscus/root/Nowak__1999/Rodentia/Nowak_1999_Desmodilliscus.csv` | 8 | 1452 |
| Pachyuromys | `pachyuromys/root/Nowak__1999/Rodentia/Nowak_1999_Pachyuromys.csv` | 8 | 1453 |
| Ammodillus | `ammodillus/root/Nowak__1999/Rodentia/Nowak_1999_Ammodillus.csv` | 2 | 1453 |
| Sekeetamys | `sekeetamys/root/Nowak__1999/Rodentia/Nowak_1999_Sekeetamys.csv` | 5 | 1454 |
| Meriones | `meriones/root/Nowak__1999/Rodentia/Nowak_1999_Meriones.csv` | 40 | 1455 |
| Brachiones | `brachiones/root/Nowak__1999/Rodentia/Nowak_1999_Brachiones.csv` | 2 | 1457 |
| Psammomys | `psammomys/root/Nowak__1999/Rodentia/Nowak_1999_Psammomys.csv` | 11 | 1458 |
| Rhombomys | `rhombomys/root/Nowak__1999/Rodentia/Nowak_1999_Rhombomys.csv` | 12 | 1458 |
| Clethrionomys | `clethrionomys/root/Nowak__1999/Rodentia/Nowak_1999_Clethrionomys.csv` | 22 | 1459 |
| Phaulomys | `phaulomys/root/Nowak__1999/Rodentia/Nowak_1999_Phaulomys.csv` | 11 | 1461 |
| Eothenomys | `eothenomys/root/Nowak__1999/Rodentia/Nowak_1999_Eothenomys.csv` | 5 | 1462 |
| Alticola | `alticola/root/Nowak__1999/Rodentia/Nowak_1999_Alticola.csv` | 11 | 1462 |
| Hyperacrius | `hyperacrius/root/Nowak__1999/Rodentia/Nowak_1999_Hyperacrius.csv` | 7 | 1463 |
| Dinaromys | `dinaromys/root/Nowak__1999/Rodentia/Nowak_1999_Dinaromys.csv` | 6 | 1464 |
| Arborimus | `arborimus/root/Nowak__1999/Rodentia/Nowak_1999_Arborimus.csv` | 12 | 1465 |
| Phenacomys | `phenacomys/root/Nowak__1999/Rodentia/Nowak_1999_Phenacomys.csv` | 13 | 1466 |
| Arvicola | `arvicola/root/Nowak__1999/Rodentia/Nowak_1999_Arvicola.csv` | 16 | 1467 |
| Volemys | `volemys/root/Nowak__1999/Rodentia/Nowak_1999_Volemys.csv` | 2 | 1468 |
| Proedromys | `proedromys/root/Nowak__1999/Rodentia/Nowak_1999_Proedromys.csv` | 3 | 1468 |
| Lasiopodomys | `lasiopodomys/root/Nowak__1999/Rodentia/Nowak_1999_Lasiopodomys.csv` | 5 | 1468 |
| Chionomys | `chionomys/root/Nowak__1999/Rodentia/Nowak_1999_Chionomys.csv` | 10 | 1469 |
| Blanfordimys | `blanfordimys/root/Nowak__1999/Rodentia/Nowak_1999_Blanfordimys.csv` | 4 | 1469 |
| Microtus | `microtus/root/Nowak__1999/Rodentia/Nowak_1999_Microtus.csv` | 55 | 1470 |
| Tyrrhenicola | `tyrrhenicola/root/Nowak__1999/Rodentia/Nowak_1999_Tyrrhenicola.csv` | 0 | 1474 |
| Lemmiscus | `lemmiscus/root/Nowak__1999/Rodentia/Nowak_1999_Lemmiscus.csv` | 14 | 1475 |
| Lagurus | `lagurus/root/Nowak__1999/Rodentia/Nowak_1999_Lagurus.csv` | 9 | 1475 |
| Eolagurus | `eolagurus/root/Nowak__1999/Rodentia/Nowak_1999_Eolagurus.csv` | 5 | 1476 |
| Neofiber | `neofiber/root/Nowak__1999/Rodentia/Nowak_1999_Neofiber.csv` | 14 | 1477 |
| Ondatra | `ondatra/root/Nowak__1999/Rodentia/Nowak_1999_Ondatra.csv` | 21 | 1477 |
| Dicrostonyx | `dicrostonyx/root/Nowak__1999/Rodentia/Nowak_1999_Dicrostonyx.csv` | 19 | 1479 |
| Lemmus | `lemmus/root/Nowak__1999/Rodentia/Nowak_1999_Lemmus.csv` | 21 | 1481 |
| Myopus | `myopus/root/Nowak__1999/Rodentia/Nowak_1999_Myopus.csv` | 11 | 1482 |
| Synaptomys | `synaptomys/root/Nowak__1999/Rodentia/Nowak_1999_Synaptomys.csv` | 17 | 1483 |
| Prometheomys | `prometheomys/root/Nowak__1999/Rodentia/Nowak_1999_Prometheomys.csv` | 8 | 1484 |
| Ellobius | `ellobius/root/Nowak__1999/Rodentia/Nowak_1999_Ellobius.csv` | 7 | 1485 |
| Dendromus | `dendromus/root/Nowak__1999/Rodentia/Nowak_1999_Dendromus.csv` | 9 | 1485 |
| Megadendromus | `megadendromus/root/Nowak__1999/Rodentia/Nowak_1999_Megadendromus.csv` | 6 | 1488 |
| Malacothrix | `malacothrix/root/Nowak__1999/Rodentia/Nowak_1999_Malacothrix.csv` | 9 | 1488 |
| Dendroprionomys | `dendroprionomys/root/Nowak__1999/Rodentia/Nowak_1999_Dendroprionomys.csv` | 0 | 1488 |
| Prionomys | `prionomys/root/Nowak__1999/Rodentia/Nowak_1999_Prionomys.csv` | 2 | 1489 |
| Steatomys | `steatomys/root/Nowak__1999/Rodentia/Nowak_1999_Steatomys.csv` | 8 | 1489 |
| Deomys | `deomys/root/Nowak__1999/Rodentia/Nowak_1999_Deomys.csv` | 6 | 1490 |
| Leimacomys | `leimacomys/root/Nowak__1999/Rodentia/Nowak_1999_Leimacomys.csv` | 2 | 1491 |
| Petromyscus | `petromyscus/root/Nowak__1999/Rodentia/Nowak_1999_Petromyscus.csv` | 9 | 1492 |
| Delanymys | `delanymys/root/Nowak__1999/Rodentia/Nowak_1999_Delanymys.csv` | 3 | 1492 |
| Beamys | `beamys/root/Nowak__1999/Rodentia/Nowak_1999_Beamys.csv` | 12 | 1493 |
| Saccostomus | `saccostomus/root/Nowak__1999/Rodentia/Nowak_1999_Saccostomus.csv` | 13 | 1494 |
| Cricetomys | `cricetomys/root/Nowak__1999/Rodentia/Nowak_1999_Cricetomys.csv` | 13 | 1495 |
| Lenothrix | `lenothrix/root/Nowak__1999/Rodentia/Nowak_1999_Lenothrix.csv` | 7 | 1496 |
| Pithecheirops | `pithecheirops/root/Nowak__1999/Rodentia/Nowak_1999_Pithecheirops.csv` | 3 | 1496 |
| Pithecheir | `pithecheir/root/Nowak__1999/Rodentia/Nowak_1999_Pithecheir.csv` | 8 | 1497 |
| Hapalomys | `hapalomys/root/Nowak__1999/Rodentia/Nowak_1999_Hapalomys.csv` | 3 | 1498 |
| Apodemus | `apodemus/root/Nowak__1999/Rodentia/Nowak_1999_Apodemus.csv` | 32 | 1499 |
| Rhagamys | `rhagamys/root/Nowak__1999/Rodentia/Nowak_1999_Rhagamys.csv` | 0 | 1501 |
| Tokudaia | `tokudaia/root/Nowak__1999/Rodentia/Nowak_1999_Tokudaia.csv` | 3 | 1501 |
| Chiropodomys | `chiropodomys/root/Nowak__1999/Rodentia/Nowak_1999_Chiropodomys.csv` | 12 | 1502 |
| Vernaya | `vernaya/root/Nowak__1999/Rodentia/Nowak_1999_Vernaya.csv` | 3 | 1503 |
| Vandeleuria | `vandeleuria/root/Nowak__1999/Rodentia/Nowak_1999_Vandeleuria.csv` | 6 | 1503 |
| Micromys | `micromys/root/Nowak__1999/Rodentia/Nowak_1999_Micromys.csv` | 19 | 1504 |
| Haeromys | `haeromys/root/Nowak__1999/Rodentia/Nowak_1999_Haeromys.csv` | 7 | 1505 |
| Anonymomys | `anonymomys/root/Nowak__1999/Rodentia/Nowak_1999_Anonymomys.csv` | 2 | 1506 |
| Sundamys | `sundamys/root/Nowak__1999/Rodentia/Nowak_1999_Sundamys.csv` | 10 | 1506 |
| Kadarsanomys | `kadarsanomys/root/Nowak__1999/Rodentia/Nowak_1999_Kadarsanomys.csv` | 3 | 1507 |
| Diplothrix | `diplothrix/root/Nowak__1999/Rodentia/Nowak_1999_Diplothrix.csv` | 2 | 1507 |
| Margaretamys | `margaretamys/root/Nowak__1999/Rodentia/Nowak_1999_Margaretamys.csv` | 6 | 1508 |
| Lenomys | `lenomys/root/Nowak__1999/Rodentia/Nowak_1999_Lenomys.csv` | 2 | 1508 |
| Eropeplus | `eropeplus/root/Nowak__1999/Rodentia/Nowak_1999_Eropeplus.csv` | 2 | 1510 |
| Papagomys | `papagomys/root/Nowak__1999/Rodentia/Nowak_1999_Papagomys.csv` | 2 | 1510 |
| Komodomys | `komodomys/root/Nowak__1999/Rodentia/Nowak_1999_Komodomys.csv` | 3 | 1510 |
| Melasmothrix | `melasmothrix/root/Nowak__1999/Rodentia/Nowak_1999_Melasmothrix.csv` | 4 | 1511 |
| Tateomys | `tateomys/root/Nowak__1999/Rodentia/Nowak_1999_Tateomys.csv` | 7 | 1512 |
| Palawanomys | `palawanomys/root/Nowak__1999/Rodentia/Nowak_1999_Palawanomys.csv` | 9 | 1514 |
| Echiothrix | `echiothrix/root/Nowak__1999/Rodentia/Nowak_1999_Echiothrix.csv` | 4 | 1514 |
| Paulamys | `paulamys/root/Nowak__1999/Rodentia/Nowak_1999_Paulamys.csv` | 3 | 1515 |
| Bunomys | `bunomys/root/Nowak__1999/Rodentia/Nowak_1999_Bunomys.csv` | 4 | 1516 |
| Rattus | `rattus/root/Nowak__1999/Rodentia/Nowak_1999_Rattus.csv` | 44 | 1517 |
| Nesoromys | `nesoromys/root/Nowak__1999/Rodentia/Nowak_1999_Nesoromys.csv` | 2 | 1522 |
| Stenomys | `stenomys/root/Nowak__1999/Rodentia/Nowak_1999_Stenomys.csv` | 6 | 1522 |
| Taeromys | `taeromys/root/Nowak__1999/Rodentia/Nowak_1999_Taeromys.csv` | 3 | 1523 |
| Paruromys | `paruromys/root/Nowak__1999/Rodentia/Nowak_1999_Paruromys.csv` | 4 | 1523 |
| Abditomys | `abditomys/root/Nowak__1999/Rodentia/Nowak_1999_Abditomys.csv` | 6 | 1524 |
| Tryphomys | `tryphomys/root/Nowak__1999/Rodentia/Nowak_1999_Tryphomys.csv` | 3 | 1525 |
| Limnomys | `limnomys/root/Nowak__1999/Rodentia/Nowak_1999_Limnomys.csv` | 5 | 1526 |
| Tarsomys | `tarsomys/root/Nowak__1999/Rodentia/Nowak_1999_Tarsomys.csv` | 3 | 1527 |
| Bullimus | `bullimus/root/Nowak__1999/Rodentia/Nowak_1999_Bullimus.csv` | 8 | 1528 |
| Apomys | `apomys/root/Nowak__1999/Rodentia/Nowak_1999_Apomys.csv` | 4 | 1528 |
| Crateromys | `crateromys/root/Nowak__1999/Rodentia/Nowak_1999_Crateromys.csv` | 13 | 1530 |
| Batomys | `batomys/root/Nowak__1999/Rodentia/Nowak_1999_Batomys.csv` | 6 | 1531 |
| Carpomys | `carpomys/root/Nowak__1999/Rodentia/Nowak_1999_Carpomys.csv` | 5 | 1533 |
| Phloeomys | `phloeomys/root/Nowak__1999/Rodentia/Nowak_1999_Phloeomys.csv` | 6 | 1533 |
| Crunomys | `crunomys/root/Nowak__1999/Rodentia/Nowak_1999_Crunomys.csv` | 18 | 1535 |
| Archboldomys | `archboldomys/root/Nowak__1999/Rodentia/Nowak_1999_Archboldomys.csv` | 2 | 1536 |
| Rhynchomys | `rhynchomys/root/Nowak__1999/Rodentia/Nowak_1999_Rhynchomys.csv` | 4 | 1536 |
| Chrotomys | `chrotomys/root/Nowak__1999/Rodentia/Nowak_1999_Chrotomys.csv` | 4 | 1538 |
| Celaenomys | `celaenomys/root/Nowak__1999/Rodentia/Nowak_1999_Celaenomys.csv` | 2 | 1538 |
| Chiruromys | `chiruromys/root/Nowak__1999/Rodentia/Nowak_1999_Chiruromys.csv` | 6 | 1539 |
| Pogonomys | `pogonomys/root/Nowak__1999/Rodentia/Nowak_1999_Pogonomys.csv` | 10 | 1540 |
| Mallomys | `mallomys/root/Nowak__1999/Rodentia/Nowak_1999_Mallomys.csv` | 4 | 1541 |
| Hyomys | `hyomys/root/Nowak__1999/Rodentia/Nowak_1999_Hyomys.csv` | 5 | 1542 |
| Anisomys | `anisomys/root/Nowak__1999/Rodentia/Nowak_1999_Anisomys.csv` | 4 | 1544 |
| Uromys | `uromys/root/Nowak__1999/Rodentia/Nowak_1999_Uromys.csv` | 7 | 1545 |
| Solomys | `solomys/root/Nowak__1999/Rodentia/Nowak_1999_Solomys.csv` | 11 | 1547 |
| Melomys | `melomys/root/Nowak__1999/Rodentia/Nowak_1999_Melomys.csv` | 15 | 1548 |
| Coccymys | `coccymys/root/Nowak__1999/Rodentia/Nowak_1999_Coccymys.csv` | 4 | 1550 |
| Pogonomelomys | `pogonomelomys/root/Nowak__1999/Rodentia/Nowak_1999_Pogonomelomys.csv` | 7 | 1550 |
| Xenuromys | `xenuromys/root/Nowak__1999/Rodentia/Nowak_1999_Xenuromys.csv` | 3 | 1551 |
| Spelaeomys | `spelaeomys/root/Nowak__1999/Rodentia/Nowak_1999_Spelaeomys.csv` | 0 | 1552 |
| Coryphomys | `coryphomys/root/Nowak__1999/Rodentia/Nowak_1999_Coryphomys.csv` | 0 | 1552 |
| Lorentzimys | `lorentzimys/root/Nowak__1999/Rodentia/Nowak_1999_Lorentzimys.csv` | 4 | 1552 |
| Macruromys | `macruromys/root/Nowak__1999/Rodentia/Nowak_1999_Macruromys.csv` | 6 | 1553 |
| Mesembriomys | `mesembriomys/root/Nowak__1999/Rodentia/Nowak_1999_Mesembriomys.csv` | 16 | 1554 |
| Conilurus | `conilurus/root/Nowak__1999/Rodentia/Nowak_1999_Conilurus.csv` | 4 | 1554 |
| Leporillus | `leporillus/root/Nowak__1999/Rodentia/Nowak_1999_Leporillus.csv` | 6 | 1556 |
| Zyzomys | `zyzomys/root/Nowak__1999/Rodentia/Nowak_1999_Zyzomys.csv` | 20 | 1556 |
| Pseudomys | `pseudomys/root/Nowak__1999/Rodentia/Nowak_1999_Pseudomys.csv` | 30 | 1558 |
| Mastacomys | `mastacomys/root/Nowak__1999/Rodentia/Nowak_1999_Mastacomys.csv` | 8 | 1561 |
| Leggadina | `leggadina/root/Nowak__1999/Rodentia/Nowak_1999_Leggadina.csv` | 7 | 1562 |
| Notomys | `notomys/root/Nowak__1999/Rodentia/Nowak_1999_Notomys.csv` | 21 | 1563 |
| Golunda | `golunda/root/Nowak__1999/Rodentia/Nowak_1999_Golunda.csv` | 5 | 1564 |
| Hadromys | `hadromys/root/Nowak__1999/Rodentia/Nowak_1999_Hadromys.csv` | 4 | 1565 |
| Bandicota | `bandicota/root/Nowak__1999/Rodentia/Nowak_1999_Bandicota.csv` | 19 | 1566 |
| Nesokia | `nesokia/root/Nowak__1999/Rodentia/Nowak_1999_Nesokia.csv` | 7 | 1567 |
| Erythronesokia | `erythronesokia/root/Nowak__1999/Rodentia/Nowak_1999_Erythronesokia.csv` | 3 | 1568 |
| Millardia | `millardia/root/Nowak__1999/Rodentia/Nowak_1999_Millardia.csv` | 19 | 1568 |
| Cremnomys | `cremnomys/root/Nowak__1999/Rodentia/Nowak_1999_Cremnomys.csv` | 9 | 1569 |
| Srilankamys | `srilankamys/root/Nowak__1999/Rodentia/Nowak_1999_Srilankamys.csv` | 3 | 1570 |
| Dacnomys | `dacnomys/root/Nowak__1999/Rodentia/Nowak_1999_Dacnomys.csv` | 3 | 1570 |
| Diomys | `diomys/root/Nowak__1999/Rodentia/Nowak_1999_Diomys.csv` | 4 | 1570 |
| Chiromyscus | `chiromyscus/root/Nowak__1999/Rodentia/Nowak_1999_Chiromyscus.csv` | 3 | 1571 |
| Niviventer | `niviventer/root/Nowak__1999/Rodentia/Nowak_1999_Niviventer.csv` | 8 | 1571 |
| Maxomys | `maxomys/root/Nowak__1999/Rodentia/Nowak_1999_Maxomys.csv` | 13 | 1573 |
| Leopoldamys | `leopoldamys/root/Nowak__1999/Rodentia/Nowak_1999_Leopoldamys.csv` | 7 | 1574 |
| Berylmys | `berylmys/root/Nowak__1999/Rodentia/Nowak_1999_Berylmys.csv` | 9 | 1575 |
| Mastomys | `mastomys/root/Nowak__1999/Rodentia/Nowak_1999_Mastomys.csv` | 16 | 1576 |
| Myomys | `myomys/root/Nowak__1999/Rodentia/Nowak_1999_Myomys.csv` | 10 | 1577 |
| Praomys | `praomys/root/Nowak__1999/Rodentia/Nowak_1999_Praomys.csv` | 16 | 1578 |
| Hylomyscus | `hylomyscus/root/Nowak__1999/Rodentia/Nowak_1999_Hylomyscus.csv` | 12 | 1579 |
| Heimyscus | `heimyscus/root/Nowak__1999/Rodentia/Nowak_1999_Heimyscus.csv` | 5 | 1579 |
| Malacomys | `malacomys/root/Nowak__1999/Rodentia/Nowak_1999_Malacomys.csv` | 7 | 1580 |
| Thallomys | `thallomys/root/Nowak__1999/Rodentia/Nowak_1999_Thallomys.csv` | 11 | 1581 |
| Thamnomys | `thamnomys/root/Nowak__1999/Rodentia/Nowak_1999_Thamnomys.csv` | 5 | 1582 |
| Grammomys | `grammomys/root/Nowak__1999/Rodentia/Nowak_1999_Grammomys.csv` | 13 | 1583 |
| Stenocephalemys | `stenocephalemys/root/Nowak__1999/Rodentia/Nowak_1999_Stenocephalemys.csv` | 4 | 1584 |
| Oenomys | `oenomys/root/Nowak__1999/Rodentia/Nowak_1999_Oenomys.csv` | 9 | 1585 |
| Lamottemys | `lamottemys/root/Nowak__1999/Rodentia/Nowak_1999_Lamottemys.csv` | 2 | 1586 |
| Lophuromys | `lophuromys/root/Nowak__1999/Rodentia/Nowak_1999_Lophuromys.csv` | 15 | 1586 |
| Zelotomys | `zelotomys/root/Nowak__1999/Rodentia/Nowak_1999_Zelotomys.csv` | 7 | 1588 |
| Colomys | `colomys/root/Nowak__1999/Rodentia/Nowak_1999_Colomys.csv` | 4 | 1589 |
| Nilopegamys | `nilopegamys/root/Nowak__1999/Rodentia/Nowak_1999_Nilopegamys.csv` | 3 | 1589 |
| Acomys | `acomys/root/Nowak__1999/Rodentia/Nowak_1999_Acomys.csv` | 11 | 1590 |
| Uranomys | `uranomys/root/Nowak__1999/Rodentia/Nowak_1999_Uranomys.csv` | 7 | 1592 |
| Malpaisomys | `malpaisomys/root/Nowak__1999/Rodentia/Nowak_1999_Malpaisomys.csv` | 3 | 1593 |
| Hybomys | `hybomys/root/Nowak__1999/Rodentia/Nowak_1999_Hybomys.csv` | 10 | 1593 |
| Typomys | `typomys/root/Nowak__1999/Rodentia/Nowak_1999_Typomys.csv` | 4 | 1594 |
| Dephomys | `dephomys/root/Nowak__1999/Rodentia/Nowak_1999_Dephomys.csv` | 4 | 1595 |
| Rhabdomys | `rhabdomys/root/Nowak__1999/Rodentia/Nowak_1999_Rhabdomys.csv` | 18 | 1595 |
| Lemniscomys | `lemniscomys/root/Nowak__1999/Rodentia/Nowak_1999_Lemniscomys.csv` | 14 | 1596 |
| Pelomys | `pelomys/root/Nowak__1999/Rodentia/Nowak_1999_Pelomys.csv` | 7 | 1597 |
| Desmomys | `desmomys/root/Nowak__1999/Rodentia/Nowak_1999_Desmomys.csv` | 2 | 1598 |
| Mylomys | `mylomys/root/Nowak__1999/Rodentia/Nowak_1999_Mylomys.csv` | 4 | 1599 |
| Stochomys | `stochomys/root/Nowak__1999/Rodentia/Nowak_1999_Stochomys.csv` | 6 | 1599 |
| Aethomys | `aethomys/root/Nowak__1999/Rodentia/Nowak_1999_Aethomys.csv` | 14 | 1600 |
| Canariomys | `canariomys/root/Nowak__1999/Rodentia/Nowak_1999_Canariomys.csv` | 0 | 1601 |
| Dasymys | `dasymys/root/Nowak__1999/Rodentia/Nowak_1999_Dasymys.csv` | 9 | 1602 |
| Arvicanthis | `arvicanthis/root/Nowak__1999/Rodentia/Nowak_1999_Arvicanthis.csv` | 19 | 1603 |
| Mus | `mus/root/Nowak__1999/Rodentia/Nowak_1999_Mus.csv` | 31 | 1604 |
| Muriculus | `muriculus/root/Nowak__1999/Rodentia/Nowak_1999_Muriculus.csv` | 2 | 1608 |
| Leptomys | `leptomys/root/Nowak__1999/Rodentia/Nowak_1999_Leptomys.csv` | 4 | 1608 |
| Paraleptomys | `paraleptomys/root/Nowak__1999/Rodentia/Nowak_1999_Paraleptomys.csv` | 3 | 1609 |
| Xeromys | `xeromys/root/Nowak__1999/Rodentia/Nowak_1999_Xeromys.csv` | 4 | 1609 |
| Hydromys | `hydromys/root/Nowak__1999/Rodentia/Nowak_1999_Hydromys.csv` | 14 | 1611 |
| Pseudohydromys | `pseudohydromys/root/Nowak__1999/Rodentia/Nowak_1999_Pseudohydromys.csv` | 4 | 1612 |
| Microhydromys | `microhydromys/root/Nowak__1999/Rodentia/Nowak_1999_Microhydromys.csv` | 4 | 1613 |
| Neohydromys | `neohydromys/root/Nowak__1999/Rodentia/Nowak_1999_Neohydromys.csv` | 4 | 1613 |
| Parahydromys | `parahydromys/root/Nowak__1999/Rodentia/Nowak_1999_Parahydromys.csv` | 5 | 1613 |
| Crossomys | `crossomys/root/Nowak__1999/Rodentia/Nowak_1999_Crossomys.csv` | 4 | 1614 |
| Mayeromys | `mayeromys/root/Nowak__1999/Rodentia/Nowak_1999_Mayeromys.csv` | 3 | 1616 |
| Idiurus | `idiurus/root/Nowak__1999/Rodentia/Nowak_1999_Idiurus.csv` | 6 | 1618 |
| Zenkerella | `zenkerella/root/Nowak__1999/Rodentia/Nowak_1999_Zenkerella.csv` | 2 | 1619 |
| Anomalurus | `anomalurus/root/Nowak__1999/Rodentia/Nowak_1999_Anomalurus.csv` | 7 | 1619 |
| Pedetes | `pedetes/root/Nowak__1999/Rodentia/Nowak_1999_Pedetes.csv` | 15 | 1620 |
| Pectinator | `pectinator/root/Nowak__1999/Rodentia/Nowak_1999_Pectinator.csv` | 9 | 1622 |
| Felovia | `felovia/root/Nowak__1999/Rodentia/Nowak_1999_Felovia.csv` | 6 | 1623 |
| Massoutiera | `massoutiera/root/Nowak__1999/Rodentia/Nowak_1999_Massoutiera.csv` | 7 | 1623 |
| Ctenodactylus | `ctenodactylus/root/Nowak__1999/Rodentia/Nowak_1999_Ctenodactylus.csv` | 15 | 1624 |
| Graphiurus | `graphiurus/root/Nowak__1999/Rodentia/Nowak_1999_Graphiurus.csv` | 12 | 1626 |
| Glirulus | `glirulus/root/Nowak__1999/Rodentia/Nowak_1999_Glirulus.csv` | 7 | 1627 |
| Muscardinus | `muscardinus/root/Nowak__1999/Rodentia/Nowak_1999_Muscardinus.csv` | 16 | 1628 |
| Myoxus | `myoxus/root/Nowak__1999/Rodentia/Nowak_1999_Myoxus.csv` | 17 | 1629 |
| Dryomys | `dryomys/root/Nowak__1999/Rodentia/Nowak_1999_Dryomys.csv` | 12 | 1631 |
| Chaetocauda | `chaetocauda/root/Nowak__1999/Rodentia/Nowak_1999_Chaetocauda.csv` | 6 | 1632 |
| Eliomys | `eliomys/root/Nowak__1999/Rodentia/Nowak_1999_Eliomys.csv` | 10 | 1632 |
| Myomimus | `myomimus/root/Nowak__1999/Rodentia/Nowak_1999_Myomimus.csv` | 4 | 1633 |
| Selevinia | `selevinia/root/Nowak__1999/Rodentia/Nowak_1999_Selevinia.csv` | 5 | 1634 |
| Georychus | `georychus/root/Nowak__1999/Rodentia/Nowak_1999_Georychus.csv` | 15 | 1636 |
| Cryptomys | `cryptomys/root/Nowak__1999/Rodentia/Nowak_1999_Cryptomys.csv` | 26 | 1637 |
| Heliophobius | `heliophobius/root/Nowak__1999/Rodentia/Nowak_1999_Heliophobius.csv` | 7 | 1639 |
| Bathyergus | `bathyergus/root/Nowak__1999/Rodentia/Nowak_1999_Bathyergus.csv` | 15 | 1640 |
| Heterocephalus | `heterocephalus/root/Nowak__1999/Rodentia/Nowak_1999_Heterocephalus.csv` | 22 | 1642 |
| Trichys | `trichys/root/Nowak__1999/Rodentia/Nowak_1999_Trichys.csv` | 4 | 1644 |
| Atherurus | `atherurus/root/Nowak__1999/Rodentia/Nowak_1999_Atherurus.csv` | 14 | 1644 |
| Hystrix | `hystrix/root/Nowak_1999/Rodentia/Nowak_1999_Hystrix.csv` | 23 | 1645 |
| Petromus | `petromus/root/Nowak__1999/Rodentia/Nowak_1999_Petromus.csv` | 8 | 1649 |
| Thryonomys | `thryonomys/root/Nowak__1999/Rodentia/Nowak_1999_Thryonomys.csv` | 14 | 1650 |
| Echinoprocta | `echinoprocta/root/Nowak__1999/Rodentia/Nowak_1999_Echinoprocta.csv` | 2 | 1652 |
| Coendou | `coendou/root/Nowak__1999/Rodentia/Nowak_1999_Coendou.csv` | 16 | 1652 |
| Sphiggurus | `sphiggurus/root/Nowak__1999/Rodentia/Nowak_1999_Sphiggurus.csv` | 4 | 1655 |
| Erethizon | `erethizon/root/Nowak__1999/Rodentia/Nowak_1999_Erethizon.csv` | 18 | 1656 |
| Lagostomus | `lagostomus/root/Nowak__1999/Rodentia/Nowak_1999_Lagostomus.csv` | 21 | 1659 |
| Lagidium | `lagidium/root/Nowak__1999/Rodentia/Nowak_1999_Lagidium.csv` | 19 | 1661 |
| Chinchilla | `chinchilla/root/Nowak__1999/Rodentia/Nowak_1999_Chinchilla.csv` | 18 | 1662 |
| Dinomys | `dinomys/root/Nowak__1999/Rodentia/Nowak_1999_Dinomys.csv` | 7 | 1663 |
| Microcavia | `microcavia/root/Nowak__1999/Rodentia/Nowak_1999_Microcavia.csv` | 17 | 1665 |
| Galea | `galea/root/Nowak__1999/Rodentia/Nowak_1999_Galea.csv` | 18 | 1666 |
| Cavia | `cavia/root/Nowak__1999/Rodentia/Nowak_1999_Cavia.csv` | 29 | 1667 |
| Kerodon | `kerodon/root/Nowak__1999/Rodentia/Nowak_1999_Kerodon.csv` | 7 | 1669 |
| Dolichotis | `dolichotis/root/Nowak__1999/Rodentia/Nowak_1999_Dolichotis.csv` | 22 | 1670 |
| Hydrochaeris | `hydrochaeris/root/Nowak__1999/Rodentia/Nowak_1999_Hydrochaeris.csv` | 26 | 1672 |
| Dasyprocta | `dasyprocta/root/Nowak__1999/Rodentia/Nowak_1999_Dasyprocta.csv` | 12 | 1674 |
| Myoprocta | `myoprocta/root/Nowak__1999/Rodentia/Nowak_1999_Myoprocta.csv` | 15 | 1676 |
| Agouti | `agouti/root/Nowak__1999/Rodentia/Nowak_1999_Agouti.csv` | 17 | 1676 |
| Ctenomys | `ctenomys/root/Nowak__1999/Rodentia/Nowak_1999_Ctenomys.csv` | 22 | 1678 |
| Octodon | `octodon/root/Nowak__1999/Rodentia/Nowak_1999_Octodon.csv` | 15 | 1681 |
| Octodontomys | `octodontomys/root/Nowak__1999/Rodentia/Nowak_1999_Octodontomys.csv` | 10 | 1682 |
| Octomys | `octomys/root/Nowak__1999/Rodentia/Nowak_1999_Octomys.csv` | 3 | 1683 |
| Tympanoctomys | `tympanoctomys/root/Nowak__1999/Rodentia/Nowak_1999_Tympanoctomys.csv` | 3 | 1683 |
| Spalacopus | `spalacopus/root/Nowak__1999/Rodentia/Nowak_1999_Spalacopus.csv` | 6 | 1683 |
| Aconaemys | `aconaemys/root/Nowak__1999/Rodentia/Nowak_1999_Aconaemys.csv` | 7 | 1685 |
| Abrocoma | `abrocoma/root/Nowak__1999/Rodentia/Nowak_1999_Abrocoma.csv` | 12 | 1686 |
| Proechimys | `proechimys/root/Nowak__1999/Rodentia/Nowak_1999_Proechimys.csv` | 35 | 1688 |
| Hoplomys | `hoplomys/root/Nowak__1999/Rodentia/Nowak_1999_Hoplomys.csv` | 6 | 1689 |
| Euryzygomatomys | `euryzygomatomys/root/Nowak__1999/Rodentia/Nowak_1999_Euryzygomatomys.csv` | 5 | 1690 |
| Clyomys | `clyomys/root/Nowak__1999/Rodentia/Nowak_1999_Clyomys.csv` | 4 | 1690 |
| Carterodon | `carterodon/root/Nowak__1999/Rodentia/Nowak_1999_Carterodon.csv` | 2 | 1692 |
| Thrichomys | `thrichomys/root/Nowak__1999/Rodentia/Nowak_1999_Thrichomys.csv` | 15 | 1693 |
| Mesomys | `mesomys/root/Nowak__1999/Rodentia/Nowak_1999_Mesomys.csv` | 3 | 1693 |
| Lonchothrix | `lonchothrix/root/Nowak__1999/Rodentia/Nowak_1999_Lonchothrix.csv` | 2 | 1694 |
| Isothrix | `isothrix/root/Nowak__1999/Rodentia/Nowak_1999_Isothrix.csv` | 3 | 1695 |
| Diplomys | `diplomys/root/Nowak__1999/Rodentia/Nowak_1999_Diplomys.csv` | 5 | 1695 |
| Echimys | `echimys/root/Nowak__1999/Rodentia/Nowak_1999_Echimys.csv` | 6 | 1696 |
| Makalata | `makalata/root/Nowak__1999/Rodentia/Nowak_1999_Makalata.csv` | 6 | 1697 |
| Dactylomys | `dactylomys/root/Nowak__1999/Rodentia/Nowak_1999_Dactylomys.csv` | 8 | 1698 |
| Kannabateomys | `kannabateomys/root/Nowak__1999/Rodentia/Nowak_1999_Kannabateomys.csv` | 5 | 1699 |
| Olallamys | `olallamys/root/Nowak__1999/Rodentia/Nowak_1999_Olallamys.csv` | 2 | 1700 |
| Chaetomys | `chaetomys/root/Nowak__1999/Rodentia/Nowak_1999_Chaetomys.csv` | 3 | 1700 |
| Heteropsomys | `heteropsomys/root/Nowak__1999/Rodentia/Nowak_1999_Heteropsomys.csv` | 0 | 1701 |
| Brotomys | `brotomys/root/Nowak__1999/Rodentia/Nowak_1999_Brotomys.csv` | 0 | 1702 |
| Boromys | `boromys/root/Nowak__1999/Rodentia/Nowak_1999_Boromys.csv` | 0 | 1703 |
| Mesocapromys | `mesocapromys/root/Nowak__1999/Rodentia/Nowak_1999_Mesocapromys.csv` | 3 | 1703 |
| Mysateles | `mysateles/root/Nowak__1999/Rodentia/Nowak_1999_Mysateles.csv` | 3 | 1704 |
| Capromys | `capromys/root/Nowak__1999/Rodentia/Nowak_1999_Capromys.csv` | 13 | 1705 |
| Geocapromys | `geocapromys/root/Nowak__1999/Rodentia/Nowak_1999_Geocapromys.csv` | 12 | 1706 |
| Hexolobodon | `hexolobodon/root/Nowak__1999/Rodentia/Nowak_1999_Hexolobodon.csv` | 0 | 1708 |
| Rhizoplagiodontia | `rhizoplagiodontia/root/Nowak__1999/Rodentia/Nowak_1999_Rhizoplagiodontia.csv` | 0 | 1708 |
| Plagiodontia | `plagiodontia/root/Nowak__1999/Rodentia/Nowak_1999_Plagiodontia.csv` | 11 | 1708 |
| Isolobodon | `isolobodon/root/Nowak__1999/Rodentia/Nowak_1999_Isolobodon.csv` | 0 | 1709 |
| Quemisia | `quemisia/root/Nowak__1999/Rodentia/Nowak_1999_Quemisia.csv` | 1 | 1710 |
| Elasmodontomys | `elasmodontomys/root/Nowak__1999/Rodentia/Nowak_1999_Elasmodontomys.csv` | 0 | 1711 |
| Amblyrhiza | `amblyrhiza/root/Nowak__1999/Rodentia/Nowak_1999_Amblyrhiza.csv` | 2 | 1711 |
| Clidomys | `clidomys/root/Nowak__1999/Rodentia/Nowak_1999_Clidomys.csv` | 1 | 1712 |
| Myocastor | `myocastor/root/Nowak__1999/Rodentia/Nowak_1999_Myocastor.csv` | 20 | 1712 |

Pending human RA — assembled from the per-genus builds, which are
themselves pending human RA against the printed page.
