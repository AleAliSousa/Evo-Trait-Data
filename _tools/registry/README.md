# `_tools/registry/` — the item registry (step 52)

Since step 52 (17 December 2026) an item is registered by its own **record file**. Since step 52c (December 2026) the
registry has **no generated file in git**: the two registry workbooks and the text snapshot left the repository, scripts
read the records through `_helpers/item_registry.R` and `_helpers/item_registry.py`, and a workbook to read is written
on request (`__Registry_view.xlsx`, ignored by git). This file describes the record, the tools and the
procedure for one new item. Since step 52b the redaction register and the source disposition register are generated
views as well, and `MANIFEST.csv` of the sources repository is a generated file (sections below). The header of each
tool is the authority for its arguments; `--help` prints it.

## What is what

| thing | where | written by |
|---|---|---|
| registry record, one per item | `<item directory>/reference_tables/<stem>_registry.csv` | the person or session that adds or changes the item |
| whole-source decisions (the rows of the former `SOURCE_DISPOSITION` sheet) | `_SOURCE_DISPOSITION/registry_source_disposition.csv` | the owner |
| `__Registry_view.xlsx`, the reading workbook (`Sheet1`: every item, with the column `registry_table`; `SOURCE_DISPOSITION`; `AUTO_Public_TSV_FileList`) | repository root; ignored by git; never committed | `assemble_registry.py --export`, on request |
| known differences between the public TSV files and the records | `_tools/registry/public_tsv_known_differences.csv` | step 52c wrote the first list; step 52d reviewed it (each line that stays has its reason); after that the owner |
| names that differed from the naming rule until step 54 | `_tools/registry/legacy_name_rule_exceptions.csv` | the step 52 migration; it holds no item since step 54 (the naming step); nothing is added |
| written exceptions of the file-name checks (step 54) | `_tools/registry/file_name_exceptions.csv` | step 54; one line per record whose files keep another stem (kind `stem`) or per file that keeps its name (kind `file`), each with its reason; a line that no longer applies is an error; tests: `python3 _tools/registry/test_file_name_check.py` |
| redaction piece of an item (step 52b) | `<item directory>/reference_tables/<stem>_redaction.csv` | the session that adds or changes a twin of that item, with `add_redaction_row.py` |
| redaction piece of a folder (twins that fit no single item) | `<folder>/reference_tables/<folder name>_redaction.csv` | the same helper; it chooses this piece by itself |
| redaction rows of twins outside paper folders | `_SOURCE_DISPOSITION/verbatim_redaction_other.csv` | the owner |
| listed redaction exceptions | `_tools/registry/redaction_exceptions.csv` | the owner |
| `_SOURCE_DISPOSITION/verbatim_redaction_register.csv` | `_SOURCE_DISPOSITION/` | `assemble_redaction_register.py` only |
| decision record of one item (step 52b) | `<item directory>/reference_tables/<stem>_disposition.csv` (beside the item's registry record, same stem) | the session or person who records the decision, with `new_disposition_record.py` |
| decision record of a whole source | `<paper folder>/reference_tables/<Paper>_source_disposition.csv` | the owner |
| decision record of an entry without a paper folder | `_SOURCE_DISPOSITION/decisions_without_folder/<key>_disposition.csv` or `<key>_source_disposition.csv` | the owner |
| history note | `_SOURCE_DISPOSITION/decision_history/<date>_<label>.csv` | the session or person who changes a disposition |
| frame of the disposition register (title, rules, vocabulary, section titles, table headers) | `_SOURCE_DISPOSITION/register_frame.md` | the owner, by hand |
| `_SOURCE_DISPOSITION_REGISTER.md` | repository root | `assemble_disposition_register.py` only |

**The two generated views are never edited by hand** (the redaction register and the disposition register): not in an
editor, not by a script, not by a patch. A hand edit is lost at the next assembly, and the `--check` of the view's
assembler reports it. The reading workbook `__Registry_view.xlsx` can be opened in Excel to read, filter and sort. A
change saved into it changes nothing in the registry and is lost when the workbook is written again: edit the record.

## The record

- Path: `<item directory>/reference_tables/<stem>_registry.csv`. `<item directory>` is the folder that holds the
  item's files (for the Nowak order and genus items, the sub-folder). `<stem>` is the `Item name`, letter for letter:
  the files of an item carry it exactly. The few written exceptions (the Nowak 1999 and Schlenska 1974 items, whose
  files have one underscore after the author) are in the naming guide, section 10.
- UTF-8 without a byte-order mark, LF line ends, a final newline.
- Two columns with the header line `field,value`. Quoting as in RFC 4180, only where a value needs it (a comma,
  a double quote or a line break inside the value).
- Lines, in this order: `record_version` (value `1`); `registry_table` (`main` or `addon`: the two tables of the
  registry, which were the two workbooks until step 52c); then the registry columns in workbook order, the field being the header text exactly as
  in the workbook's header row. An empty cell keeps its line, with an empty value.
- Text is stored as the registry snapshot stores it: LF inside a value, no leading or trailing blanks.

The 42 registry columns, in workbook order:

| column | field (header text, exactly) | note |
|---|---|---|
| A | `Citation (APA 7th-Annotated)` | entered by hand; the names are derived from these four |
| B | `sequence` | entered by hand; the names are derived from these four |
| C | `DOI if different from article or doi Alt` | entered by hand; the names are derived from these four |
| D | `Item number` | entered by hand; the names are derived from these four |
| E | `1st Author` | derived; a record of the step 52 migration holds what the workbook held then; `new_record.py` computes it by the rule |
| F | `other author(s)` | derived; a record of the step 52 migration holds what the workbook held then; `new_record.py` computes it by the rule |
| G | `year` | derived; a record of the step 52 migration holds what the workbook held then; `new_record.py` computes it by the rule |
| H | `Publication name` | derived; a record of the step 52 migration holds what the workbook held then; `new_record.py` computes it by the rule |
| I | `DOI (or Alt)` | derived; a record of the step 52 migration holds what the workbook held then; `new_record.py` computes it by the rule |
| J | `Item name` | derived by the rule; stored and enforced |
| K | `Item encoded` | derived by the rule; stored and enforced |
| L | `Public TSV match from AUTO_Public_TSV_FileList (generated by _tools/file_list.R; do not edit manually)` | **not stored in a record**: the assembler computes it from the TSV files on disk |
| M | `DOI URL` | derived; a record of the step 52 migration holds what the workbook held then; `new_record.py` computes it by the rule |
| N | `Item full original title` |  |
| O | `Source format (table, figure, text; legibility notes)` |  |
| P | `Source filetype (pdf, xlsx, csv…)` |  |
| Q | `N.B.` |  |
| R | `Progress stage` |  |
| S | `Snapshot frozen date (script is frozen OR no script / manual)` |  |
| T | `Snashot locked` |  |
| U | `Snapshot filename (only if not <Item name>_snapshot)` |  |
| V | `Snapshot filetype (csv, xlsx, tsv…)` |  |
| W | `Source URL (if not DOI URL)` |  |
| X | `Flags pre-addressed` |  |
| Y | `Flags possible` |  |
| Z | `Flags active (skips)` |  |
| AA | `Topic` |  |
| AB | `Taxon` | entered by hand; the names are derived from these four |
| AC | `Main Trait(s)` |  |
| AD | `Other Trait(s)` |  |
| AE | `Material type (e.g. histological, MRI)` |  |
| AF | `Method` |  |
| AG | `Measure type` |  |
| AH | `Team` |  |
| AI | `Collection` |  |
| AJ | `Data role (primary/secondary/both)` |  |
| AK | `Source (if secondary)` |  |
| AL | `recommendation` |  |
| AM | `Human visual check of snapshot` |  |
| AN | `Data series` |  |
| AO | `Series role` |  |
| AP | `role other than data (metadata, internal check, cross-check)` |  |

An invented example (not an item of this repository), first lines only:

```
field,value
record_version,1
registry_table,main
Citation (APA 7th-Annotated),"Example, A. B., & Sample, C. (2099). An invented title. Journal of Examples, 1(1), 1–10. https://doi.org/10.0000/example.2099.001"
sequence,
DOI if different from article or doi Alt,
Item number,Table 1
1st Author,Example
other author(s),Sample
year,2099
Publication name,Example_Sample_2099
DOI (or Alt),10.0000%2Fexample.2099.001
Item name,Example_Sample_2099_Table1
Item encoded,10.0000%2Fexample.2099.001_Table1
```

The other fields follow, one line each.

## Names

`Item name` and `Item encoded` are derived from four fields: the citation, `sequence`, the DOI override
(`DOI if different from article or doi Alt`) and `Item number`. The rule is the one that `_tools/file_list.R`
applied (`derive_formula_values()`); the assembler carries it in Python. Both names are **stored** in the record
and **enforced**: the assembler recomputes them for every record and stops, writing nothing, when a stored name
differs from the rule. A wrong name is therefore caught before a public TSV is written under it.

**Which DOI names an item (owner's rule of 20 December 2026).** When a paper has an article DOI, the article DOI
names every item of the study. This holds also when the data are in a data repository (Zenodo, Dryad, OSF,
figshare): the dataset DOI then goes into the field `Source URL (if not DOI URL)`, not into the DOI override.
A dataset DOI names an item only when the work has no article DOI.

Since step 54 (the naming step, December 2026) no record differs from the rule. The 24 names that were listed in
`legacy_name_rule_exceptions.csv` were repaired, and the list holds no item. A record that fails the rule is an
error. Nothing is added to the list.

The rule in words, worked examples, how to write the `Item number`, the names of the files of an item, letter case,
the written exceptions and the procedure for a rename are in the naming guide:
`_skills/build-dataset-item/references/__HOWTO_name_an_item.md`.

## Tools

| tool | what it does |
|---|---|
| `assemble_registry.py` | Reads every `*_registry.csv` record and the disposition table and validates them: duplicate `Item name` or `Item encoded`; two names equal ignoring case or Unicode form; a record whose file name does not match its placement; since step 54 also a file stem that is not the Item name with exact letter case, a file that carries the Item name in another letter case, a README named `<Item name>.md` or `<Item name>_README.md`, and an item-level definitions file beside the script, unless the record or the file is listed in `file_name_exceptions.csv`; unknown or missing field lines; the naming rule. On any failure it exits non-zero. It writes nothing: since step 52c the registry has no generated file. |
| `assemble_registry.py --export` | Validates, then writes the reading workbook `__Registry_view.xlsx` at the root (or into `--outdir DIR`). `Sheet1` holds every item, main and addon, with the 42 registry columns and, last, the column `registry_table`; `SOURCE_DISPOSITION` and `AUTO_Public_TSV_FileList` are as they were in `__ReadMe.xlsx`. Values only (every cell text), sorted by `Item name`. Two runs on the same tree give byte-identical files. git ignores the file; nobody commits it and no script reads it. |
| `assemble_registry.py --check` | Writes nothing. Validates, and compares the public TSV files with the records: every `__Public/comparative-data/*.tsv` is named by the `Item encoded` of a record, and every record with an `Item encoded` has its public file (the TSV, or a file named exactly like the code: see below). A difference that is not listed in `public_tsv_known_differences.csv` is an error; a listed line that no longer applies is reported, to be deleted. |
| `new_record.py` | Writes the record of a new item from its citation, DOI, item number and descriptive fields, and computes the two names by the rule. |
| `apply_edits.py` | Applies a list of edits (item, field, new value; the format of the existing `registry_changes_*.csv` lists) to the records, all or nothing. |

**The public file of a record (step 52d).** For `--check`, a record with an `Item encoded` is satisfied by the TSV
`__Public/comparative-data/<Item encoded>.tsv`, or by a file of that folder named exactly `<Item encoded>`. The
second form is for an item whose public file is not a table: the tree of `Isler_etal_2008_Tree.nex` is the file
`10.1016%2Fj.jhevol.2008.08.004_Tree.nex`. Column L of the reading workbook still shows only a TSV. A record that
has an `Item encoded` and, on purpose, no public file (data files that are not itemised, trees kept outside the
public folder, an item on hold, a reference-only item) is listed in `public_tsv_known_differences.csv` with its
reason (columns `kind,name,reason`; `kind` is `tsv_without_record` with the file name, or `record_without_tsv`
with the `Item name`). `--check` reports a listed line that no longer applies: delete that line.

The assembler needs only the Python 3 standard library. `_tools/file_list.R` and `_tools/registry_apply.R` stop at
a guard that names these tools: they wrote into the registry workbooks, which left the repository in step 52c.

## Procedure for one new item

1. Freeze the evidence and write the item script as `_skills/build-dataset-item/SKILL.md` describes.
2. Write the record with `new_record.py` (citation, DOI override if there is one, item number, descriptive fields).
   Set `registry_table` to `main`, or to `addon` (the Nowak items are `addon`).
3. Run `python3 _tools/registry/assemble_registry.py` in your working copy. It validates every record, the new one
   among them, and writes nothing. If it stops, correct the record.
4. Build the item. The item script gets `Item encoded` from the record through the helper (`evom1_item_encoded()`
   of `_helpers/item_registry.R` or `_helpers/item_registry.py`) and writes the public TSV under that name.
5. If the item has a redacted twin, or changes a disposition, do the steps of the two sections on the registers below.
6. Commit the record with the item's files. **Do not commit a generated view**: restore the two before the
   commit, and do not use `git add -A`. A pull request never contains them. The reading workbook
   `__Registry_view.xlsx` is ignored by git; never force it into a commit.

       git restore -- _SOURCE_DISPOSITION/verbatim_redaction_register.csv _SOURCE_DISPOSITION_REGISTER.md

7. The owner's build on `main` (`build_views.py`, below) checks the registry records and assembles the two views; the
   owner commits the views.

Two sessions that add different items write different record files, so they do not edit the same file.

## Changing a field of an existing item

The owner changes a field in one of two ways:

- edit the value in the item's record (keep the line, the quoting and the LF line ends); or
- write a list of edits and apply it with `apply_edits.py`.

Then run the assembler. A change to the citation, `sequence`, the DOI override or `Item number` changes the names:
`Item name` and `Item encoded` in the record, the item's files and the public TSV have to change with it, or the
assembler stops. The procedure for such a rename is in the naming guide, section 12.

## The redaction register (step 52b)

A redacted twin is a public file in which printed text was replaced by `sha256:<16 hex>` tokens. Its unredacted
original is in the private repository `Evo-Trait-Data-sources` at the same relative path. Each twin has one row
in the redaction register (11 columns: `path`, `class`, `redacted_columns`, `n_cells_redacted`, `bytes_private`,
`sha256_private`, `bytes_public`, `sha256_public`, `private_path`, `partial_rule`, `n_cells_partial`).

The rows are stored in pieces. A piece has the header line of the register and the rows of its twins, sorted by
`path` (UTF-8, LF line ends, a final newline).

| piece | holds the rows of |
|---|---|
| `<item directory>/reference_tables/<stem>_redaction.csv` | the files of that directory whose name starts with `<stem>` (the stem of the item's registry record), and the item's public TSV |
| `<folder>/reference_tables/<folder name>_redaction.csv` | twins of that folder that fit no single item (for example the Hayssen family accounts) |
| `_SOURCE_DISPOSITION/verbatim_redaction_other.csv` | twins that are in no paper folder; kept by the owner |

`_tools/registry/redaction_exceptions.csv` (kept by the owner) lists the rows that the rule cannot place
(`placement`) and files that hold a token and are not twins (`not_a_twin`).

| tool | what it does |
|---|---|
| `assemble_redaction_register.py` | Reads every piece. Validates first: the form of each piece; each path once; the placement of each row; the size and SHA-256 of every public twin, computed from disk; the tokens in the redacted columns; that every file with a token has a row. On any problem it exits 1 and writes nothing. Otherwise it writes the register, sorted by `path`. |
| `assemble_redaction_register.py --check` | Writes nothing. Exits 1 if the register differs from what the pieces give, or if validation fails. |
| `assemble_redaction_register.py --private DIR` | Also verifies `bytes_private` and `sha256_private` against the files of the sources folder `DIR`. The owner's build uses it. |
| `add_redaction_row.py` | Computes the row of ONE new twin from the public file and its unredacted original, and writes it into the right piece. It needs only that one original (`--private-file`), not the whole sources folder. It refuses when the facts cannot be computed. `--update` computes the row again after a twin was made again. |

Steps for one new twin:

1. Write the registry record of the item first (`new_record.py`): the piece is named after it.
2. Put the unredacted original into `Evo-Trait-Data-sources` at the same relative path as the twin (the file only; see
   the section on `MANIFEST.csv`).
3. Write the row. Use the class that rows of the same kind have (a Nowak order snapshot: `NOWAK_SNAPSHOT_CSV`, column
   `section_text`). The tool computes the sizes, the two SHA-256 values and the cell counts; do not type them.

       python3 _tools/registry/add_redaction_row.py --path <twin> --class <CLASS> --redacted-columns "<column>" --private-file <the original>

4. Run `python3 _tools/registry/assemble_redaction_register.py`, then `python3 _checks/check_no_publisher_files.py`
   (it must print OK).
5. Commit the piece with the item's files. Do not commit the register.

Two sessions that add different items write different pieces, so they do not edit the same file. Two sessions
that add twins to the same item, or shared files to the same folder, can still meet in one piece: do such work
in one pull request at a time.

The owner keeps `_SOURCE_DISPOSITION/verbatim_redaction_other.csv` and `_tools/registry/redaction_exceptions.csv`, and
writes by hand the row of a twin whose facts the helper cannot compute (a `.md` or `.xlsx` twin): all 11 fields, the
row in its place by `path`. To change a decision of an existing row (`class`, `redacted_columns`, `partial_rule`),
the owner edits the row in its piece and runs the assembler. A document must not hold a real token (the letters
sha256, a colon and 16 hexadecimal digits): the assembler would report it as a file with a token and no row.

## The source disposition register (step 52b)

`_SOURCE_DISPOSITION_REGISTER.md` is a generated view. It is written only by `assemble_disposition_register.py`, from
one record file per entry and the frame `_SOURCE_DISPOSITION/register_frame.md`. Nobody edits the register by hand,
by script or by patch. Search the register before you scaffold, delete, export or wire a source (rule 1 of the
register); this has not changed.

A record is a two-column file `field,value` (UTF-8, LF line ends, a final newline), like a registry record. The
header of `assemble_disposition_register.py` lists the fields and every rule.
`_SOURCE_DISPOSITION/registry_source_disposition.csv` is not part of this: it stays the owner's table. The assembler
only prints which whole sources are in one place and not in the other.

| tool | what it does |
|---|---|
| `assemble_disposition_register.py` | Validates the frame and every record, then writes the register. On any error it exits 1 and writes nothing. |
| `assemble_disposition_register.py --check` | Writes nothing. Exits 1 if the register differs from what the records give, or if validation fails. |
| `new_disposition_record.py` | Writes ONE new record: a decision (a row of one of the register's tables) or a history note. It refuses a pull request number and a workbook row number in any value. `--list-blocks` prints the blocks of the frame and their columns. `--dry-run` prints the record and writes nothing. |

Most new items need nothing here. **A session writes a disposition record, and a history note, only when a
disposition changes**: an item or a source is skipped, superseded, held, or kept out of a merge.

1. For each item whose disposition changes, write one decision record. Example for an item that has a registry
   record (the record becomes `<item directory>/reference_tables/<stem>_disposition.csv`):

       python3 _tools/registry/new_disposition_record.py \
           --block item_or_merge_level_decisions__decision_2 \
           --beside <item directory>/reference_tables/<stem>_registry.csv \
           --set "source item=<Item name>" --set "level=item" \
           --set 'disposition=`SUPERSEDED` — <short status text>' \
           --set "reason / replacement=<why, and what replaces it>" \
           --set "evidence=<link or path>"

   For an item without a registry record use `--paper-folder <folder> --stem <Paper>_<item>` in place of `--beside`.
   Put a value that holds backticks in single quotes, as above: inside double quotes the shell would run the
   backticked word as a command.
2. Write one history note for the change (one note for the whole pull request is enough). A registration that
   supersedes nothing gets no note; its details belong in the item's README.

       python3 _tools/registry/new_disposition_record.py \
           --block decision_history__history_paragraph_1 \
           --date <YYYY-MM-DD> --label "<short label>" --text "<what changed and why>"

3. Run `python3 _tools/registry/assemble_disposition_register.py` in your working copy to see the register with your
   entries, then run it with `--check`.
4. Commit the record files with the item's files. Do not commit `_SOURCE_DISPOSITION_REGISTER.md`.
5. Do not write a pull request number or a workbook row number into a record. The tools refuse both: git links a
   record to its pull request, and workbook rows move.

The owner adds a whole-source decision with
`new_disposition_record.py --block additional_whole_source_decisions__decision_2 --source-of <paper folder> --set ...`
(for a source without a paper folder: `--without-folder <key> --whole-source`). To change an entry the owner edits the
value in its record (keep the line, the quoting and the LF line ends), runs the assembler and adds a history note.
A record of an old decision is never deleted (rule 2 of the register). To change a rule, a title or the vocabulary
the owner edits the frame and runs the assembler; the marker lines `<!-- disposition records: ... -->` stay as they are.

## `MANIFEST.csv` of the sources repository (step 52b)

`MANIFEST.csv` of the private repository `Evo-Trait-Data-sources` is a generated file. Only the owner's build writes
it. A session that lodges an unredacted original adds the file only, at the same relative path as the public twin, in
a commit that holds only the new original or originals. It adds a file once and never changes or replaces a file that
is already there. It does not touch `MANIFEST.csv`, `README.md` or `make_manifest.py` of that repository, never runs
`make_manifest.py --write` and never uses `--allow-change`. A session that has both repositories on disk can run,
before its pull request, in a public working copy whose redaction register holds the new row:

    python3 <sources>/make_manifest.py --root <sources> --public <public> --check --allow-pending

The last line must be `OK (N pending)`; the new original is one of the N. If it ends in `problem(s)`, stop and ask the
owner. No document states a count of the manifest: `make_manifest.py --check` prints the counts.

## The owner's build (`build_views.py`)

"The owner's build" in this file and in the other documents means one command: it checks the registry records, writes
the two generated views of this repository and writes the reading workbook.
The owner runs it on the branch `main`, after pull requests were merged:

    python3 _tools/registry/build_views.py --sources <folder of Evo-Trait-Data-sources>

It runs these steps in this order and stops at the first that fails, after that step's own message:

1. `assemble_registry.py --export`, `assemble_redaction_register.py` (with `--private <sources folder>` when `--sources`
   is given) and `assemble_disposition_register.py`: the registry records are validated, the reading workbook and the
   two views are written.
2. The three `--check`s of these tools (for the registry: the records again, and the public TSV files against the records).
3. `_checks/check_no_publisher_files.py` (with `--private <sources folder>` when `--sources` is given).
4. With `--sources`, when `make_manifest.py` of the sources folder has the option `--allow-pending`:
   `make_manifest.py --root <sources folder> --public <this repository> --check --allow-pending`.

Then it lists the generated views that differ from git and prints the `git add` and `git commit` lines for them.
With `--sources` it also prints the two command lines that build `MANIFEST.csv` in the sources repository
(`make_manifest.py --write`, then `make_manifest.py --check`); the owner runs these two there, and they are the owner's
build of `MANIFEST.csv`. **`build_views.py` never commits, never pushes and never writes into the sources folder.** The
owner commits the views on `main` after the build; no session and no pull request commits a generated view.

`build_views.py --check` writes nothing and runs only the checks. In a git checkout the tool refuses to run on a
branch other than `main`. A session that wants to see the views in its own working copy gives `--any-branch`; it
restores the two generated views before its commit (the `git restore` line above) and never commits them.
Between a merged pull request and the next build, `main` can hold redaction pieces and disposition records whose rows
are not in the two views yet; the checks fail in that time, and the build ends it.

## What step 52 did not change

- Until step 52c item scripts read `Item encoded` from `__ReadMe.xlsx` (`Sheet1`, matched on `Item name`). Step 52c
  moved them to the shared helper (`_helpers/item_registry.R`, `_helpers/item_registry.py`) and took both workbooks
  out of the repository.
- The existing `<Item>_registry_row.xlsx` files and `registry_changes_*.csv` lists are kept as records of earlier
  registrations. No new ones are needed.
- `_SOURCE_DISPOSITION/verbatim_redaction_register.csv` and `_SOURCE_DISPOSITION_REGISTER.md` were still edited by hand
  after step 52. Since step 52b both are generated views (sections above), and nobody edits them by hand.
