# `_tools/` — things that change something

**The rule: a tool acts. If it only looks and reports, it belongs in
[`_checks/`](../_checks/README.md).**

The two folders drifted together because a check and a tool both end up writing a
file. The distinction is *what* they write: a check writes its own report, a tool
writes the repo — `__ReadMe.xlsx`, a paper folder, a `__Public/` TSV, a merge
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
| `file_list.R` | fills Sheet1's generated `E:M` columns and their cached values; rebuilds the `AUTO_Public_TSV_FileList` sheet from the TSV directory; reports orphan TSVs | yes — idempotent |
| `restore_registry_rows.R` | puts back registry rows that have gone missing, and clears a stranded value in column C | yes — idempotent, skips rows already present |
| `registry_apply.R` | applies a CSV of registry edits (`edit` one cell, located by Item name; `new` row) to Sheet1 of `__ReadMe.xlsx`; a dry run unless `--apply`. Before it writes it copies the workbook to `<Evo-Trait-Data-restricted>/_checks/registry_backups/` (found through `EVOM1_RESTRICTED`, else the sibling folder; `--backup-dir=DIR` overrides, a folder inside this repository is refused) and it stops without writing if it finds no such folder | **no** — skipped; it needs an explicit changes CSV |
| `audit_folders.py` | paper folders without a paper PDF, without frozen source data, or without a registry row; writes `_checks/folder_audit.csv` (names in NFC) | via `_run_all_scripts_v3.py` |
| `snapshot_freeze.R` | freezes the `*_snapshot.*` files of items with a dated check in `__ReadMe.xlsx` → "Human visual check of snapshot"; CLI `status / lock / verify / restore`; used by `run_all_scripts_v2.R` | `lock` writes `_checks/snapshot_freeze/` only; never edits a snapshot (`restore` puts frozen bytes back) |
| `build_cortical_layer_definitions.R` | regenerates the cortical-layer definition tables | yes |
| `__update_remaining_builds_20260815.R` | one-off registration; finds its rows with `match()` on Item name, so re-running is safe | yes |
| `__edit_all_directories.R` | mass find/replace and rename across the repo | **no** — skipped; run deliberately |
| `deploy_moved_page.R` | deploys the "moved" page (`__ShinyApp_moved/`) to the old address of the Shiny app, after checking that the new app answers HTTP 200 and asking you to type `yes`; then sets the smallest instance size. Run once, by hand, from a terminal: `Rscript _tools/deploy_moved_page.R` (`--dry-run` = checks only) | **no** — skipped, together with the whole `__ShinyApp_moved/` folder; never run in a sweep |
| `__rename_cell_counts_20261104.R` | one-off (owner decisions 4 Nov 2026): gives the fractionator cell-count merge its final name, `cell_counts_isotropic_fractionator` (from `cellcounts`, or the interim hand rename `cell_counts`), turns every `cellcounts` inside it into `cell_counts_isotropic_fractionator` (file and R object names, notes), renames the imputation folder to `cell_counts`, and updates every reference elsewhere; **dry run by default** | yes, as a dry run — idempotent once applied; apply deliberately |
| `__register_cortical_layer_builds_20260815.R` | one-off registration of three cortical-layer builds | **no** — skipped; see the warning below |

A tool that stays in the sweep must be **idempotent**: running it twice must do
nothing the second time. Two here are not, and are in `run_all_scripts_v2.R`'s
`SKIP_PATTERNS` with the reason recorded next to the pattern.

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

`__ReadMe.xlsx` Sheet1 **re-sorts itself**. A hard-coded row number is therefore a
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
does. Append with the last populated row computed at run time, as
`restore_registry_rows.R` does.

## Division of labour on `__ReadMe.xlsx`

Only `file_list.R` writes columns `E:M`. It validates every formula against the
canonical family and **stops** rather than overwrite a non-canonical one, so
anything else that adds a row writes only `A:D` plus the descriptive columns and
then defers to it:

```
Rscript _tools/restore_registry_rows.R         # or any script that adds a row
Rscript _tools/file_list.R                     # fills E:M, refreshes caches
Rscript _checks/check_item_name_resolution.R   # confirm, expect exit 0
```

Until `file_list.R` runs, a newly added row has no Item name and no merge can see
it. `check_item_name_resolution.R` reports exactly that.

## One thing to decide

`restore_registry_rows.R` runs in the sweep, which makes it a safety net — a lost
row is put back automatically. It also means a **deliberately** deleted row will
be resurrected on the next sweep. If that is not wanted, add it to
`SKIP_PATTERNS`; by the letter of the rule above ("run deliberately") it arguably
belongs there already.
