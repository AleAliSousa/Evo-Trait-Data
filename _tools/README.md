# `_tools/` — things that change something

**The rule: a tool acts. If it only looks and reports, it belongs in
[`_checks/`](../_checks/README.md).**

The two folders drifted together because a check and a tool both end up writing a
file. The distinction is *what* they write: a check writes its own report, a tool
writes the repo — a registry record, a paper folder, a `__Public/` TSV, a merge
output.

Neither folder uses the `__` prefix. That prefix marks things in the repo **root**,
to separate them from the paper folders; inside a subfolder it means nothing. Two
dated one-offs still carry it for historical reasons.

Sourced libraries used to live here too. They now have their own folder,
[`_helpers/`](../_helpers/README.md), because they are neither checks nor tools:
nothing in here is `source()`d by anything else *except* `dataset_builder/`
(below) — its four files are a self-contained library sourced through their
own entry point, not run as standalone scripts, and nothing in `_helpers/` is
meant to be run.

## `dataset_builder/` — a sourced library, deliberately bundled here

`dataset_builder/` is the one exception to "a tool acts, a check only looks."
`audit_dataset_item.R` and `validate_dataset_item.R` only look and report —
by the letter of the rule above they'd belong in `_checks/`. They stay here
because they are load-bearing components of `build_dataset_item.R`, which
does act (it runs a build script and writes files), and splitting a
four-file library that always loads as one unit across two folders would
cost more clarity than it buys. If that changes — if audit/validate grow
uses outside the builder — split them into `_checks/` then.

| File | Role |
|---|---|
| `load_dataset_builder.R` | entry point — `source()` this one file; it locates its own directory and sources the other three in dependency order, plus exposes `repo_root()` |
| `validate_dataset_item.R` | checks the 7 hard invariants for one dataset item |
| `audit_dataset_item.R` | pre-build audit against the 4-file convention; flags orphan TSVs |
| `build_dataset_item.R` | runs the item's build script, then calls `validate_dataset_item()` |

Not in the sweep — it is a sourced library with no side effects of its own;
`run_all_scripts_v2.R` skips the whole folder (see its `SKIP_PATTERNS`). Full
usage: `_skills/build-dataset-item/SKILL.md`.

## Action scripts — run deliberately

| Script | Does | In the sweep? |
|---|---|---|
| `file_list.R` | **stopped by a guard since step 52**: it wrote into the registry workbook `__ReadMe.xlsx`, which left the repository in step 52c, so it stops with a message that names the tools in `registry/`. Before step 52 it filled Sheet1's generated `E:M` columns and their cached values, rebuilt the `AUTO_Public_TSV_FileList` sheet from the TSV directory and reported orphan TSVs; the registry is now the record files, and `registry/assemble_registry.py --export` writes a workbook to read | was: yes — idempotent. Since step 52 it stops at its guard |
| `restore_registry_rows.R` | puts back registry rows that have gone missing, and clears a stranded value in column C | yes — idempotent, skips rows already present |
| `registry_apply.R` | **stopped by a guard since step 52** (it wrote into the registry workbook `__ReadMe.xlsx`, which left the repository in step 52c); use `registry/apply_edits.py`, which applies a list of edits to the registry records. Before step 52 it applied a CSV of registry edits (`edit` one cell, located by Item name; `new` row) to Sheet1 of `__ReadMe.xlsx`; a dry run unless `--apply`. Before it wrote it copied the workbook to `<Evo-Trait-Data-restricted>/_checks/registry_backups/` (found through `EVOM1_RESTRICTED`, else the sibling folder; `--backup-dir=DIR` overrode, a folder inside this repository was refused) and it stopped without writing if it found no such folder | **no** — skipped; it needed an explicit changes CSV |
| `audit_folders.py` | paper folders without a paper PDF, without frozen source data, or without a registry row; writes `_checks/folder_audit.csv` (names in NFC) | via `_run_all_scripts_v3.py` |
| `snapshot_freeze.R` | freezes the `*_snapshot.*` files of items with a dated check in the field "Human visual check of snapshot" of their registry record; CLI `status / lock / verify / restore`; used by `run_all_scripts_v2.R` | `lock` writes `_checks/snapshot_freeze/` only; never edits a snapshot (`restore` puts frozen bytes back) |
| `build_cortical_layer_definitions.R` | regenerates the cortical-layer definition tables | yes |
| `__update_remaining_builds_20260815.R` | one-off registration; finds its rows with `match()` on Item name, so re-running is safe | yes |
| `__edit_all_directories.R` | mass find/replace and rename across the repo | **no** — skipped; run deliberately |
| `deploy_moved_page.R` | deploys the "moved" page (`__ShinyApp_moved/`) to the old address of the Shiny app, after checking that the new app answers HTTP 200 and asking you to type `yes`; then sets the smallest instance size. Run once, by hand, from a terminal: `Rscript _tools/deploy_moved_page.R` (`--dry-run` = checks only) | **no** — skipped, together with the whole `__ShinyApp_moved/` folder; never run in a sweep |
| `__rename_cell_counts_20261104.R` | one-off (owner decisions 4 Nov 2026): gives the fractionator cell-count merge its final name, `cell_counts_isotropic_fractionator` (from `cellcounts`, or the interim hand rename `cell_counts`), turns every `cellcounts` inside it into `cell_counts_isotropic_fractionator` (file and R object names, notes), renames the imputation folder to `cell_counts`, and updates every reference elsewhere; **dry run by default** | yes, as a dry run — idempotent once applied; apply deliberately |
| `__register_cortical_layer_builds_20260815.R` | one-off registration of three cortical-layer builds | **no** — skipped; see the warning below |

A tool that stays in the sweep must be **idempotent**: running it twice must do
nothing the second time. Two here are not, and are in `run_all_scripts_v2.R`'s
`SKIP_PATTERNS` with the reason recorded next to the pattern.

## `registry/` — the item registry (step 52)

Since step 52 (17 December 2026) an item is registered by its record file,
`<item directory>/reference_tables/<stem>_registry.csv`. Since step 52c the registry has no generated file in git:
`__ReadMe.xlsx`, `__ReadMeAddON.xlsx` and `_checks/registry_snapshot.csv` left the repository, and
`registry/assemble_registry.py --export` writes a workbook to read (`__Registry_view.xlsx`, ignored by git). Since step 52b
`_SOURCE_DISPOSITION/verbatim_redaction_register.csv` and `_SOURCE_DISPOSITION_REGISTER.md` are generated views as well:
their rows and entries are small files beside the items. Record format,
tools and the procedure for one new item: [`registry/README.md`](registry/README.md).

| Script | Does |
|---|---|
| `registry/assemble_registry.py` | validates every record and writes nothing; `--export` also writes the reading workbook `__Registry_view.xlsx` (ignored by git); `--check` also compares the public TSV files with the records and exits non-zero on an error |
| `registry/new_record.py` | writes the record of a new item from its citation, DOI, item number and descriptive fields; computes `Item name` and `Item encoded` by the naming rule |
| `registry/apply_edits.py` | applies a list of edits (item, field, new value) to the records, all or nothing |
| `registry/assemble_redaction_register.py` | step 52b: validates every redaction piece and every public twin, then writes the redaction register; `--check` writes nothing; `--private DIR` also verifies the private originals |
| `registry/add_redaction_row.py` | step 52b: computes the register row of one new redacted twin from the public file and its unredacted original, and writes it into the piece of its item |
| `registry/assemble_disposition_register.py` | step 52b: validates the frame and every disposition record, then writes `_SOURCE_DISPOSITION_REGISTER.md`; `--check` writes nothing |
| `registry/new_disposition_record.py` | step 52b: writes one new decision record or one history note of the disposition register |
| `registry/build_views.py` | step 52b: the owner's build in one command. It runs the three assemblers, their three `--check`s and `_checks/check_no_publisher_files.py`, stops at the first failure, and prints the `git add` and `git commit` lines for the views that changed. It never commits and never pushes. `--check` runs only the checks |

`file_list.R` and `registry_apply.R` (table above) stop at a guard. Three scripts that this file names are not in
the tree at the step 52 base commit: `restore_registry_rows.R`, `__update_remaining_builds_20260815.R` and
`__register_cortical_layer_builds_20260815.R`. Their rows above and the sections below that name them are kept as
the record of how the workbook was maintained before step 52.

## Figure and snapshot audit tools (step 51c)

Five scripts of the former `____TODO/` audit folder (17 December 2026; the records they read and write are in `_audits/figure_snapshot_2026-12/`, see `_audits/README.md`). All Python, none is in the sweep, all use the helpers in `_helpers/`. Two of them have `check_` in their names but write files, so they live here and keep their names (renaming is a later decision).

| Script | Does | Writes |
|---|---|---|
| `standardize_figure_metadata.py` | applies reviewed metadata-only repairs to figure matrices; never extracts or recalculates a measurement. `--apply` is required: there is no dry run | figure analysis and snapshot matrices, their `__Public/` TSVs, `_keys/figure_matrix_layout.json`, `reference_tables/*_definitions.csv` |
| `audit_figure_metadata.py` | inventories the figure-ledger items, the common matrices and the additional figure CSVs | `_keys/figure_metadata.json` and the `figure_metadata_*` indexes and review queues in the records folder; re-run it on a scratch copy |
| `build_figure_snapshot_audit_ledger.py` | rebuilds the discovery part of the figure audit ledger; existing review fields are kept by item key | `_audits/figure_snapshot_2026-12/figure_snapshot_audit_ledger.csv`; its output differs from the committed ledger, so re-run it on a scratch copy only |
| `check_figure_internal_arithmetic.py` | arithmetic and identity screens for the figure item CSVs; reads existing outputs only | `_audits/figure_snapshot_2026-12/figure_internal_arithmetic_checks.csv` on every run (no flag), so a run can change a tracked file |
| `check_figure_source_geometry.py` | source-coordinate diagnostics; never digitises or rewrites an item (needs numpy, Pillow, pdfplumber and Poppler `pdfimages`, and the private PDFs) | `figure_source_geometry_checks.csv` and the sha256 manifest `figure_source_geometry_inputs.csv` in the records folder |

The verifiers that check this work are in [`_checks/`](../_checks/README.md).

## Never address a Sheet1 row by number

The table of all items **re-sorts itself** (it is sorted by Item name, in `evom1_registry_items()` and in the reading
workbook, so every new item shifts the rows below it). A hard-coded row number is therefore a
time bomb, and one went off:

`__register_cortical_layer_builds_20260815.R` writes Jacobs, Johnson and Peruffo
into rows **299, 300 and 301** by number, and it used to run on every sweep. After
a re-sort those numbers addressed different sources, so it overwrote them. It also
writes only the fields in its own list, so a column it never names — notably C,
"DOI if different" — kept the *overwritten* row's value. That is how the Zilles &
Rehkämper 1988 ISBN ended up stranded on the Johnson et al. 2016 row, sending
Johnson to a TSV that does not exist while its real one sat unused on disk. It is
also why rows 302 and 303 are duplicate Johnson and Peruffo entries whose Team and
Method still read `Stephan`, `Stephan, Zilles`, `Zilles`, `review` — leftovers of
the rows they replaced.

Find rows with `match()` on Item name, as `__update_remaining_builds_20260815.R`
did. Since step 52 nothing appends a row to a sheet: a new item is a new record file
([`registry/README.md`](registry/README.md)).

## Division of labour on the registry

Since step 52 (17 December 2026) the registry is the per-item registry records
(`<item directory>/reference_tables/<stem>_registry.csv`). Since step 52c (December 2026) `__ReadMe.xlsx`,
`__ReadMeAddON.xlsx` and `_checks/registry_snapshot.csv` are no longer in the repository. A workbook to read
(`__Registry_view.xlsx`) is written whole by `registry/assemble_registry.py --export`; git ignores it and nobody commits it.
`Item name` and `Item encoded` are stored in each record and enforced by the naming rule (the former `E:M`
formulas): a record whose names differ from the rule stops the assembler before anything is written. Since
step 54 the list `registry/legacy_name_rule_exceptions.csv` holds no item. The naming guide is
`_skills/build-dataset-item/references/__HOWTO_name_an_item.md`.

```
python3 _tools/registry/assemble_registry.py           # validates every record; writes nothing
python3 _tools/registry/assemble_registry.py --export  # the same, then writes the reading workbook __Registry_view.xlsx
python3 _tools/registry/assemble_registry.py --check   # validates, and compares the public TSV files with the records
Rscript _checks/check_item_name_resolution.R           # item names against the TSVs on disk
```

A session that adds an item commits the item's record and never the three generated views. Only the owner commits
those, on `main`, after the owner's build (`python3 _tools/registry/build_views.py`), with the two registers that are
generated since step 52b.
The owner changes a field in the record itself or through a list of edits
(`registry/apply_edits.py`). Before step 52 only `file_list.R` wrote columns `E:M`, and a script that added a
row wrote `A:D` plus the descriptive columns and then deferred to it; both ways of writing are closed.
`check_item_name_resolution.R` exits 1 at the step 52 base commit because 50 public TSVs are claimed by no
registry row; that is not caused by step 52.

## One thing to decide

`restore_registry_rows.R` runs in the sweep, which makes it a safety net — a lost
row is put back automatically. It also means a **deliberately** deleted row will
be resurrected on the next sweep. If that is not wanted, add it to
`SKIP_PATTERNS`; by the letter of the rule above ("run deliberately") it arguably
belongs there already.

Step 52 (17 December 2026) settles this: `restore_registry_rows.R` is not in the tree, and the registry is the
record files, not a sheet that can lose a row. An item leaves the registry only when its record file is deleted.
