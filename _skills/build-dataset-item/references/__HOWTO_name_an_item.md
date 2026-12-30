# How to name a paper folder, an item and its files

This is the one naming guide of the repository. Read it before you name a paper folder, an item or a file of an item.
Other documents point here. They do not repeat the rules.

The guide describes the repository after step 54 (the naming step, December 2026). Every count in it was computed
for that state. The rule itself did not change in step 54: it is the rule that the registry tools have enforced since
step 52. Step 54 repaired the names that did not follow it.

## 1. In short

1. An item has three names: the **Publication name**, the **Item name** and the **code**. Nobody types them. The
   registry tools compute them from four typed fields of the item's record.
2. Type the citation in APA form, with the DOI link at its end. Type the Item number as the paper prints it, for
   example `Table 1`. Leave `sequence` empty unless the same authors have a second paper in the same year.
3. Do not type an underscore in the Item number. Where two parts must stay apart, type a hyphen or a dot.
4. An item taken from running text has the Item number `Text`, or a section word before it: `Results Text`.
5. Every file of the item starts with the Item name, letter for letter. Then comes the suffix of its kind, for
   example `_snapshot.csv` or `.README.md` (section 8).
6. The public file of the item is `__Public/comparative-data/<code>.tsv`.
7. Never rename an item whose data are served. Its name is a value inside the built files (section 11).
8. To rename any other item, follow section 12. Change the record first.

## 2. The three names

| name | registry field | made of | where you see it |
|---|---|---|---|
| Publication name | `Publication name` | first author, other author(s), year, sequence letter | the name of the paper folder |
| Item name | `Item name` | Publication name, `_`, Item number without blanks | the start of every file name of the item |
| code | `Item encoded` | identifier (DOI or other), `_`, Item number without blanks | the public file `__Public/comparative-data/<code>.tsv` |

The repository holds 1,589 items after step 54. Each has one registry record,
`<item directory>/reference_tables/<Item name>_registry.csv` (for 90 records the file has
another stem: section 10). The 1,589 Item names are all different, also
when letter case is ignored. The same holds for the 1,589 codes. The records give 719
Publication names, in 719 paper folders. Every paper folder is named exactly like
its Publication name.

## 3. The rule

The rule is the function `derive_names()` in `_tools/registry/assemble_registry.py`. This section says in words what
that function does. If the words and the function ever differ, the function is right, and this section must be
corrected.

You type four fields. The tools compute the rest.

| typed field | what to type |
|---|---|
| `Citation (APA 7th-Annotated)` | the full citation in APA form. The year stands in the first pair of round brackets. The DOI link `https://doi.org/...` is the last thing in the citation. |
| `sequence` | empty, or one letter (`a`, `b`, `c`) for papers of the same authors and year |
| `DOI if different from article or doi Alt` | empty when the DOI at the end of the citation names the item. Otherwise the identifier that names the item (section 5). |
| `Item number` | what the paper calls the table, figure or file (section 6) |

**Year.** The text inside the first pair of round brackets of the citation. In all 1,589
records this is a year of four digits.

**First author.** The text before the first comma of the citation: the family name of the first author. Hyphens and
blanks are removed. Apostrophes are removed from the Publication name. Accents stay. Examples: Dos Santos gives
`DosSantos_etal_2017`; Avelino-de-Souza gives `AvelinodeSouza_etal_2024`; O'Kusky gives `OKusky_Colonnier_1982`;
Almécija gives `Almécija_etal_2015`. 27 Publication names hold a
letter with an accent or another letter outside the plain alphabet.

**Other author(s).** There are three cases.

- One author: this part is empty. The Publication name then has two underscores in a row: `Schenker__2007`
  (104 Publication names).
- Two authors: the family name of the second author, without hyphens and blanks: `Cavada_GoldmanRakic_1989_a`
  (177 Publication names).
- Three or more authors, or a citation that says "et al." or holds the sign "…": the word `etal`
  (438 Publication names).

**Sequence.** When the field `sequence` holds a letter, the Publication name ends with `_` and that letter.
41 Publication names end in `_a`, `_b` or `_c`.
3 older names end in a Roman number, because the papers are numbered parts
(`Nudo_Masterton_1990_III`). Use the letter when the
same first author, the same other-author part and the same year would give one Publication name for two different
papers. For a new second paper, give the new paper the next free letter (`b` when the first paper has no letter).
Do not rename the first paper when one of its items is served (section 11): 3 second papers have the letter
`b` while the first paper has no letter, for example `Heffner_Heffner_1985` and `Heffner_Heffner_1985_b`.

**Publication name** = first author + `_` + other author(s) + `_` + year, then `_` + sequence when there is one.

**Identifier.** The field `DOI if different from article or doi Alt` when it is filled. Otherwise the text after
`https://doi.org/` in the citation. 1,324 records take it from the citation,
265 from the field. In the identifier the rule replaces four characters: `/` becomes
`%2F`, `:` becomes `%3A`, `<` becomes `%3C`, `>` becomes `%3E`. Nothing else is changed. The result is stored in
the field `DOI (or Alt)`.

**Item number, as used in the names.** The rule removes every blank and every underscore from the field
`Item number`. It changes nothing else. Letter case stays as typed. A hyphen, a dot and every other character stay.

**Item name** = Publication name + `_` + Item number without blanks and underscores.

**code** = identifier with the four replacements + `_` + Item number without blanks and underscores.

Both names are stored in the record. `python3 _tools/registry/assemble_registry.py` computes them again for every
record and stops when a stored name differs from the rule. After step 54 no record differs
(0 of 1,589). The old list of names that differed,
`_tools/registry/legacy_name_rule_exceptions.csv`, holds no item any more. Nothing may be added to it.

## 4. Six worked examples

All six are items of the repository after step 54.

| what the example shows | typed: authors and year | typed: `sequence` | typed: DOI field | typed: `Item number` | Publication name | Item name | code |
|---|---|---|---|---|---|---|---|
| three authors; DOI at the end of the citation | Barger, N., Stefanacci, L., & Semendeferi, K. (2007) ... https://doi.org/10.1002/ajpa.20684 | (empty) | (empty) | `TABLE 1` | `Barger_etal_2007` | `Barger_etal_2007_TABLE1` | `10.1002%2Fajpa.20684_TABLE1` |
| second paper of the same two authors and year: sequence letter | Heffner, R. S., & Heffner, H. E. (1985) ... https://doi.org/10.1016/0378-5955(85)90100-5 | `b` | (empty) | `audiogram` | `Heffner_Heffner_1985_b` | `Heffner_Heffner_1985_b_audiogram` | `10.1016%2F0378-5955(85)90100-5_audiogram` |
| no DOI: a PubMed number names the item | Stephan, H., Baron, G., & Frahm, H. D. (1982) ... | (empty) | `PMID:7161483` | `Table 1` | `Stephan_etal_1982` | `Stephan_etal_1982_Table1` | `PMID%3A7161483_Table1` |
| the data are in a data repository: the ARTICLE DOI names the item | Grabowski, M., Kopperud, B. T., Tsuboi, M., & Hansen, T. F. (2023) ... https://doi.org/10.1093/sysbio/syac075 | (empty) | (empty) | `Data File S1 Brain Body` | `Grabowski_etal_2023` | `Grabowski_etal_2023_DataFileS1BrainBody` | `10.1093%2Fsysbio%2Fsyac075_DataFileS1BrainBody` |
| many authors (the citation holds "…"); parts of the Item number kept apart by hyphens | Sun, D., Ching, C. R. K., ... … Bearden, C. E. (2020) ... https://doi.org/10.1038/s41380-018-0078-5 | (empty) | (empty) | `ENIGMA-CaseControls-CortSurf` | `Sun_etal_2020` | `Sun_etal_2020_ENIGMA-CaseControls-CortSurf` | `10.1038%2Fs41380-018-0078-5_ENIGMA-CaseControls-CortSurf` |
| one author (two underscores); a thesis without DOI; a dot in the table number | Schenker, N. M. (2007) ... | (empty) | `qt7br1r08t` | `Table3.1a` | `Schenker__2007` | `Schenker__2007_Table3.1a` | `qt7br1r08t_Table3.1a` |

Notes on the examples.

- Example 1: the Item number was typed in capitals, so the names carry `TABLE1`. This item is served. Its name
  cannot change (section 11).
- Example 2: the first 1985 paper of the same authors is the folder `Heffner_Heffner_1985`. It has another DOI.
- Example 4 is the owner's rule of 20 December 2026: **when a paper has an article DOI, the article DOI names every
  item of the study.** This holds also when the data are in a data repository (Zenodo, Dryad, OSF, figshare). The
  DOI of the data set goes into the field `Source URL (if not DOI URL)`; for this item it is
  `https://doi.org/10.5061/dryad.2547d7wpg`. A data-set DOI names an item only when the work has no article DOI.
- Example 5 and example 6 were repaired in step 54. Before, the Item numbers held underscores
  (`ENIGMA_CaseControls_CortSurf`, `Table3_1a`). The rule removes underscores, so the names would have become
  `Sun_etal_2020_ENIGMACaseControlsCortSurf` and `Schenker__2007_Table31a`, which reads as Table 31a.

## 5. The identifier and the encoder

**Which identifier.** Use the article DOI when the paper has one (example 4). Type it only as the link at the end
of the citation; leave the DOI field empty. 1,394 of the 1,589 records are named by a
DOI.

When the work has no DOI, type one of these forms into the field `DOI if different from article or doi Alt`.
163 records use them.

| the work has | type this | example in the repository | records |
|---|---|---|---|
| an ISBN (a book) | `ISBN:` and the number, without hyphens and blanks | `ISBN:9780801417535` | 94 |
| a PubMed number | `PMID:` and the number | `PMID:7161483` | 23 |
| a thesis number of UMI or ProQuest | `UMI:` and the number | `UMI:3147447` | 22 |
| a handle | `HDL:` and the handle with its slash | `HDL:1811/3110` | 1 |
| none of these (an old journal article, a report) | short journal name, volume, pages, with colons between them | `JHirnforsch:15:401-408` | 23 |

Type the capital letters and the colon exactly as shown. When a work has no DOI but has a PubMed number, use the
PubMed number, not the journal form. For another kind of work (a conference abstract, a web page, a thesis with no
number), ask the owner before you invent a key: 22 older
records have such keys (section 10). One of them is a book without ISBN, named by its library number:
`OCLC:1340515946`.

**The encoder.** The public files follow the convention of the project `r03ert0/comparative-data`: the name of a
public table begins with the encoded DOI. The code must be safe in a web address. The encoder for new items is the
JavaScript function `encodeURIComponent`. The owner's tool for it is http://meyerweb.com/eric/tools/dencoder/ : paste the identifier,
press "Encode".

The rule in `derive_names()` replaces only the four characters named in section 3. For
1,563 of the 1,589 codes this gives exactly what the encoder gives. So for a new
item do this check:

1. Write the record with `_tools/registry/new_record.py`. It computes the field `DOI (or Alt)`.
2. Paste the identifier into the owner's tool and encode it.
3. If the two texts are equal, go on.
4. If they differ, the identifier holds a character that the rule does not replace (for example `;`, `?`, `#`,
   `&`, `=`, `+` or a blank). Stop and ask the owner. Do not build the item under a code that the encoder would
   write in another way.

Use only letters, digits, the hyphen and the dot in a new Item number (section 6). The encoder changes none of
them, so the Item number is the same text in the Item name and in the code.

## 6. The Item number

The Item number says which table, figure, file or passage of the paper the item is. It is the last part of the Item
name and of the code. 1,588 of the 1,589 records have one.

How to write it for a new item:

1. **Type what the paper prints.** Kind word, then the number or letter as printed: `Table 1`, `Table 12-2`,
   `Table S2`, `Figure 3`, `Appendix 1`. Keep Roman numbers Roman.
2. **You may type the blank.** The rule removes it: `Table 1` and `Table1` give the same names. In
   1,154 records the field holds a blank.
3. **Keep the capital letters of the paper.** Type `TABLE 1` when the paper prints TABLE 1, and `Table 1` when it
   prints Table 1. The rule does not change letter case. This is on purpose: the Item number records how the source
   names its table. So several forms are in use. The Item number starts with `Table` in
   761 items and with `TABLE` in 134 items. It starts with
   `Figure` in 113 items, with `Fig` in 19 items and with
   `FIGURE` in 1 item. A table of a supplement is typed as the paper names it, most
   often `Table S1` (111 items). Never change the letter case of an existing Item number to make names look alike.
4. **Never type an underscore.** The rule removes it and joins the parts. `Table3_1a` would become `Table31a`.
   After step 54 the number of Item names with an underscore inside the Item number is 0.
5. **Where two parts must stay apart, type a hyphen or a dot.** Type a dot where the paper prints a dot: Table 3.1a
   is `Table3.1a` (112 items have a dot). Type a hyphen where the paper prints a hyphen, as in
   `Zilles_Rehkämper_1988_Table12-2`, and between words that would be hard to read when joined, as in
   `Sun_etal_2020_ENIGMA-CaseControls-CortSurf` (50 items have a hyphen). The dot and the
   hyphen carry meaning: Table 5.1 is not Table 51.
6. **Use only letters, digits, the hyphen and the dot.** No comma, no bracket, no slash, no accent.
   1,581 of the 1,588 Item numbers follow this.
7. **Two items of one paper must differ by more than letter case.** The registry check refuses two names that are
   equal when letter case is ignored.
8. **Do not leave it empty.**

What the rule removes, in numbers: a blank in 1,154 records and an underscore in
21 records (older items whose field was typed as `Table_S1`; their names are
right, because the rule removed the underscore). In the other records the field is used as typed.

## 7. Items taken from running text

An item whose values come from the running text of the paper has the Item number **`Text`**.

When the paper has more than one text item, or when the section matters, put the section word before it:
**`Results Text`**, **`Discussion Text`**. The names then end in `ResultsText` or `DiscussionText`, for example
`Deegan_Jacobs_2001_ResultsText`. Do not write `TEXT`, `text` or `Text Results`.

After step 54 the repository holds 85 such items: 32 end in `Text` alone,
44 in `ResultsText`, and 52 in all have a section
word or another word before `Text`. Step 54 renamed the 11 items
that were written `TEXT`, `text` or `TextResults`; none of them was served. All other text items kept their names.

The files of a text item follow the same pattern as every other item (section 8): the snapshot of
`Deegan_Jacobs_2001_ResultsText` is `Deegan_Jacobs_2001_ResultsText_snapshot.csv`. There is no special name for a
text snapshot.

The word `Text` in a name is only a name. Whether a source is running text is recorded in the registry field
`Source format (table, figure, text; legibility notes)`. 205 records have a source
format that starts with "text" or "running text"; 148 of them have another Item number (for
example the genus items of Nowak 1999). Do not rename these.

## 8. The files of an item

Every file of an item starts with the Item name, then the suffix of its kind. `<Item name>` below is the Item name,
letter for letter. `<Publication name>` is the name of the paper folder. The item directory is the paper folder
(for the Nowak 1999 items: the sub-folder of the order).

**Standard kinds.** "How many" counts the state after step 54.

| file | where | what it holds | who writes it | required? | how many |
|---|---|---|---|---|---|
| `<Item name>.R` | item directory | the item script: reads the frozen input, writes the analysis CSV and the public TSV | a person or an AI session | yes, for every built item | 1,512 items |
| `<Item name>.csv` | item directory | the analysis table ("use this") | the item script | yes, for every built item | 1,582 items |
| `<Item name>.README.md` | item directory | source, files, method, checks, omissions | a person or an AI session; `_tools/dataset_builder/render_errata.R` writes the errata block | yes (or one `README.md` for the paper) | 1,358 items |
| `<Item name>_snapshot.<ext>` | item directory | the frozen input: the table as printed, or the table we built from a figure or from text | a person, or the snapshot script | one frozen input for every built item (this file, or the original download named in the record) | 1,172 `.csv`, 274 `.xlsx`, 62 `.tsv` |
| `<Item name>_snapshot.R` | item directory | the snapshot script: writes only the snapshot | a person or an AI session | no; only when code makes the snapshot (`_snapshot.py` only when R cannot do it) | 392 `.R`, 24 `.py` |
| `<Item name>_snapshot_notes.txt` | item directory | notes on a snapshot that we built | a person or an AI session | no | 51 |
| `<Item name>_replot.R`, `<Item name>_replot.png` | item directory | a plot of the item table, to compare with the printed figure | by hand; the plot by the script | yes, for an item taken from a figure | 95 and 95 |
| `<Item name>_registry.csv` | `reference_tables/` | the registry record | `_tools/registry/new_record.py`; changed by hand or by `_tools/registry/apply_edits.py` | yes, for every item | 1,589 |
| `<Item name>_definitions.csv` | `reference_tables/` | the data dictionary: one row per variable, 10 fixed columns | by hand or by the item script | yes, for every built item (or one file for the paper, see below) | 1,296 |
| `<Item name>_references.csv` | `reference_tables/` | the sources that the table cites per row: `ref_key`, `cited_in_column`, `citation`, `note` | by hand or by a script of the folder | no; only when the table cites sources | 229 |
| `<Item name>_redaction.csv` | `reference_tables/` | the redaction piece of the item | `_tools/registry/add_redaction_row.py` | only for an item with a redacted twin | 179 |
| `<Item name>_disposition.csv` | `reference_tables/` | a decision record (skipped, superseded, on hold) | `_tools/registry/new_disposition_record.py` | only when a decision exists | 106 |
| `<Item name>_context.csv` | `reference_tables/` | context that is not in the printed table (sample, sex, age, method) | mostly the item script | no | 55 |
| `<Item name>_species_key_proposed.csv` | `reference_tables/` | proposed rows for a species key; they wait for the owner | an AI session | no | 194 |
| `<Item name>_build.json` | `reference_tables/` | the build specification read by `_helpers/build_source_table.R` | an AI session | only for items built with that helper | 37 |
| `<Item name>_internal_check.R`, `<Item name>_internal_check.csv` | `internal_checks/` | a check of the paper against itself across items, and its result | by hand; the result by the script | no | 77 and 77 |
| `<Publication name>_errata.csv` | `reference_tables/` | the errata list of the paper | by hand, by the rules of `_tools/dataset_builder/ERRATA_CONVENTION.md` | no | 76 |
| `<Publication name>_source_disposition.csv` | `reference_tables/` | a decision about the whole source | the owner | no | 9 |
| `README.md` | paper folder or a sub-folder | the README of the paper or of the sub-folder | a person or an AI session | no | 153 |
| `<code>.tsv` | `__Public/comparative-data/` | the public table of the item | the item script | yes, for every built item | 1,584 |
| `<Item name>_standardized_terms.csv` | under `_keys/vocabulary/` | the term map of an item that enters a merge | by hand | only for such items | 145 |

**The README of an item** is `<Item name>.README.md`: the word README in capitals, a dot before it. Not
`<Item name>_README.md`, not `<Item name>.ReadMe.md`, not `<Item name>.md`. A README with one more word before
the suffix is allowed when a folder needs a second README, as in `Maliković_etal_2025_paper.README.md`.

**The definitions file of an item** is in `reference_tables/`, never beside the script. One definitions file for a
whole paper is allowed. Its name is `<Publication name>_definitions.csv`. 54 papers have
one (26 in `reference_tables/`,
28 beside the scripts). For a new paper put it in `reference_tables/`.

**`_references.csv`, in small letters, is the support file of the table above.** An item whose Item number is
`References` is another thing: it is an item of its own, and its analysis table is, for example,
`Kaskan_etal_2005_References.csv`.

**The folder `reference_tables/` and the suffix `_errata` keep their names** (section 11).

**Support files may have free names.** A support file is named `<Item name>_<free words>.<ext>`, or
`<Publication name>_<free words>.<ext>` when it belongs to the whole paper. There is no closed list of allowed
words. Examples in use: `_axis_calibration.csv`, `_species_lookup.csv`, `_table_checks.csv`, `_data_from_text.csv`.
Keep the Item name at the start, letter for letter, and choose words that say what the file holds. Two kinds of
file may have a name without the Item name: an original download that the record names in the field
`Snapshot filename (only if not <Item name>_snapshot)`, and working files inside a sub-folder of their own.

**Older forms that stay, but are not for new items.**

| older form | how many | what to do today |
|---|---|---|
| `<Item name>_registry_row.xlsx`, `<Publication name>_registry_rows.csv`, `<Publication name>_registry_rows.xlsx`: registration files of the time before step 52 | 327 files | keep them as records; write no new one. The registration of an item is its `_registry.csv` record. |
| snapshot scripts named `<stem>_extract.py` or `<stem>_extract_snapshot.py` | 28 scripts | keep them; name a new snapshot script `<Item name>_snapshot.R` |

## 9. Letter case

A file name carries the Item name **exactly**, with the same capital and small letters. If the Item name is
`Barger_etal_2007_TABLE1`, the files are `Barger_etal_2007_TABLE1.R`, `Barger_etal_2007_TABLE1.csv` and so on.
`Barger_etal_2007_Table1.R` is wrong.

Why this matters: on the owner's Mac two names that differ only in letter case are the same file. On GitHub and on
Linux they are two different files. A script that works on the Mac can fail elsewhere.

Before step 54 the files of 33 items carried the Item name in another letter
case. Step 54 gave these files the spelling of the Item name. The Item names did not change, because
26 of these items are served. After step 54 the number of such files in
the paper folders is 0.

The registry check enforces this. `python3 _tools/registry/assemble_registry.py` compares the stem of the files of
every item with its Item name, letter for letter, and stops at a difference. The only items it lets pass are the
ones on the list `_tools/registry/file_name_exceptions.csv` (section 10). Each line of that list has its reason.
Nothing is added to the list without the owner's decision.

## 10. Written exceptions

These are all the places where the repository differs from this guide after step 54. Each stays on purpose. Do not
"repair" one of them without the owner's decision, and do not use one as a model for a new item.

| exception | how many | reason |
|---|---|---|
| Files of the Nowak 1999 items start with `Nowak_1999_` (ONE underscore). The Item names start with `Nowak__1999_` (TWO underscores, because the book has one author). | 88 of the 89 Nowak records; 876 files in the folder start so | Owner's decision of 27 December 2026: leave the files. The private repository `Evo-Trait-Data-sources` holds files of the same names at the same paths. A rename would have to change both repositories and the redaction register. None of these items is served. |
| Files of `Schlenska__1974` start with `Schlenska_1974_` (one underscore). | 2 records; 14 files | The same decision. None is served. |
| Codes that hold a `;` as typed. The encoder would write `%3B`. | 23 codes | Old DOIs of the form `10.1002/(SICI)...CO;2-X`. The public files have had these names for years. |
| Codes that hold a `,` in the Item number. The encoder would write `%2C`. | 3 codes | The Item number holds a comma. The names stay. |
| Identifiers written in an older form: `UMI` and the number without a colon (3); `hdl`, the handle without colon, a hyphen for the slash (5); a journal key without colons (2); one DOI typed in a second letter case (1) | 11 records | A change of the identifier changes the code and the public file. The forms of section 5 are for new items. |
| Identifiers of kinds that have no form for new items: keys of conference abstracts `SfN-...` (7), numbers with another prefix such as `AN:` or `OCLC:` (6), one web address (1), other keys (8) | 22 records | Typed by hand over the years. They stay. For a new work of such a kind ask the owner. |
| Items named by the DOI of a data set (EBRAINS, `10.25493/...`) | 68 records | In these records the data set is the cited work. Step 54 did not check whether an article DOI exists for them. |
| Item numbers with a comma or a round bracket | 7 items | Older items. New Item numbers use only letters, digits, hyphen and dot. |
| A text item whose name does not end in `Text` | 1 item | `Young_etal_2013_a_ResultsTextSurface`: it kept its name. |
| One record with an empty Item number: `Hawrylycz_etal_2012_` | 1 record | The item is on hold. |
| One paper folder without a registry record: `Kuzawa_etal_2014` | 1 folder | Its items are not registered yet. |
| Records that have, on purpose, no public file | 4 records | Listed with reasons in `_tools/registry/public_tsv_known_differences.csv`. |
| README-like files in another form (for example `MacLarnon__1996_Table1.ReadMe.warning.md`) | 7 files | They are not the README of an item. They keep their names. |
| Support files that carry the name of their paper or item in another spelling (underscores or an accent) | 9 files in 3 folders (`GalánAcedo_etal_2019`, `Møhl__1968`, `Weigl__2005`) | Not part of step 54, which repaired letter case only. |
| Files that step 54 could not move, because a file of the new name was there already with other content: one `<Item name>.md` beside its `.README.md` (`Boddy_etal_2012`), and two definitions files beside the script (`deSousa_etal_2010`, `deSousa_etal_2013`) | 3 files | They wait for the owner's decision which of the two files is right. |
| `_references.csv` files beside the script, not in `reference_tables/` | 2 files | A tool reads them at this place (`_tools/dataset_builder/source_match.R`). Step 54 moved definitions files only. |
| Older registration files and `_extract` script names (section 8) | 327 files and 28 scripts | Kept as records of earlier work. |

## 11. What must never be renamed without a data step

A "data step" is a step that is allowed to change the six built files in `__compiled/`. Every other step must leave
them byte for byte as they are.

1. **The names of served items.** 627 of the 1,589 Item names and
   435 of the 720 names of paper folders are values inside the built files. They enter through
   `__compiled/item_columns.csv` (columns `item`, `source_publication`, `cites`, `team`). If you change one, the
   built files change. Before any rename, look for the name in `__compiled/item_columns.csv`. If it is there, stop.
2. **The folder name `reference_tables`** and **the suffix `_errata`**. The path of one errata file is written
   inside the built files.
3. **The Item name in the direction "name follows files".** When files and Item name differ, the files take the
   spelling of the Item name. Never the other way round for a served item.

Also kept, by earlier decisions of the owner: every name that starts with `EVOM1_` or `evom1_`, and the root
marker `_PUBLIC_ROOT.md`.

The code of an item is not inside the built files. A change of a code keeps them identical. But the code is the
name of the public file, which the app and other people read by name. So a code changes only by the procedure of
section 12.

## 12. How to rename an item

Rename an item only when its name breaks this guide, or when a typed field was wrong (a wrong year, a wrong table
number). Do it as one small step, in one commit and one push.

1. **Check that the item is not served.** Search `__compiled/item_columns.csv` for the Item name and for the
   Publication name. If you find it, this is a data step: stop and ask the owner.
2. **Change the record first.** Correct the typed field (`Item number`, `sequence`, the DOI field or the citation)
   in the item's record. Then set `Item name`, `Item encoded` and, where it changes, `Publication name` to what the
   rule gives. `python3 _tools/registry/assemble_registry.py` prints the names that the rule gives when a stored
   name differs. Do not type a name that the rule does not give.
3. **Rename the record file and every file of the item** with `git mv`, so that each starts with the new Item
   name: the script, the README, the snapshot, the files in `reference_tables/` and in `internal_checks/`. If the
   Publication name changes, rename the paper folder as well.
4. **Rename the public file** to `__Public/comparative-data/<new code>.tsv` with `git mv`. Its bytes do not
   change.
5. **Correct every mention of the old name in tracked text.** Search the whole repository for the old Item name
   and the old code. Usual places: the item script and README, other scripts of the paper, the redaction piece and
   the disposition record of the item, term maps under `_keys/vocabulary/`, the column `path` of
   `__compiled/item_columns.csv`, a line of `.gitattributes` that names the file, and
   `_tools/registry/public_tsv_known_differences.csv`. Do not change dated records (`_audits/`, dated lists in
   `_checks/`): they keep the old name as history.
6. **Add one line to the list of old and new names**, `__compiled/item_renames.csv`. It stands beside
   `__compiled/label_renames.csv`, the same kind of list for labels. People who saved an old name find the new
   one there.
7. **Run the checks.** `python3 _tools/registry/assemble_registry.py --check` and
   `python3 _checks/check_no_publisher_files.py` must pass. Run the item script: it must write the same analysis
   CSV and the same public TSV under the new names.
8. **Make the app manifest again and push it with the renames.** `Rscript __ShinyApp/build_data.R` writes
   `__ShinyApp/data/source_manifest.csv`. The app reads this manifest and the public files from GitHub when it
   starts. A push that renames a public file without the new manifest breaks the table in the app. The same run
   builds the six files in `__compiled/` again: they must be identical to the committed files.
9. **Think of the other repositories.** If the item has a redacted twin or a private source file, the file in
   `Evo-Trait-Data-sources` has the same path and must follow; this needs the owner's build. Scripts in
   `Evo-Trait-Data-restricted` and the app TraitExplorer (`data_layer.R`) name some item files by their path.

A rename that changes only the letter case of a file name is a special case on a Mac. Use `git mv`, never the
Finder. After such a commit, other working copies must be cloned again; a pull is not enough.

## 13. Other documents

Naming is described here and nowhere else. These documents point to this guide:

- `AGENTS.md` and `_README.md` (conventions of the repository);
- `_tools/registry/README.md` (the record, the tools, the procedure for one new item);
- `_skills/build-dataset-item/SKILL.md`, and beside this guide `__HOWTO_make_a_snapshot.md` and
  `__HOWTO_build_a_dataset_file.md` (how to make a snapshot and how to build an item);
- `_REPO_BOUNDARY.md` (which file belongs in which repository).

If a rule changes, change this guide first. Then correct the function or the check that enforces it, in the same
step.
