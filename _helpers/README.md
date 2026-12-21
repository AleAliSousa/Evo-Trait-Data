# `_helpers/` — sourced libraries

**The rule: nothing in here is run. Everything in here is `source()`d.**

These files define functions and stop. Running one standalone does nothing
useful, which is why `run_all_scripts_v2.R` skips the whole folder — before the
split they sat in `_tools/` and the sweep dutifully executed each one to no
effect, which also made them look like tools you could invoke.

Third category alongside [`_checks/`](../_checks/README.md) (reads and reports)
and [`_tools/`](../_tools/README.md) (changes something on demand). A helper does
neither on its own; it is machinery the other two and the paper builds borrow.

## What is here

| Helper | Provides | Sourced by |
|---|---|---|
| `openxlsx_compat.R` | `openxlsx_compatible_copy()` — made the former registry workbook `__ReadMe.xlsx` readable by openxlsx (the workbook left the repository in step 52c). OneDrive rewrites the workbook in two ways openxlsx 4.2.8 cannot parse (a prefixed `x:workbook` namespace, and a legacy cell note expanded into AlternateContent), and there is a dangling drawing relationship that defeats openpyxl too. Never edits the source; returns either the original path or a normalised temp copy. | `_tools/file_list.R`, `_tools/restore_registry_rows.R`, and the two dated registration tools |
| `cortical_layers_source_common.R` | shared build steps for the cortical-layer sources | `Jacobs_etal_2015`, `Jacobs_etal_2016`, `Johnson_etal_2016`, `Peruffo_etal_2019` table builds |
| `restricted_data.R` | `evom1_restricted()` / `evom1_restricted_file()` — the **only sanctioned read across the public/private boundary**. Resolves the private repo from `EVOM1_RESTRICTED` or the default layout and stops with an explanatory message if it is not mounted. See `REPO_BOUNDARY.md`. | no build at present (`DosSantos_etal_2020_unpublished.R`, its one caller, moved to the private repo on 2026-11-21) |
| `source_files.R` / `sources_root.py` | `evom1_sources()` / `evom1_source_file(paper, name)` (+ `evom1_source_dir`, `evom1_source_list`, Python `evom1_source_glob`, `evom1_register`; step 48: `evom1_verbatim_file`, Python `evom1_verbatim_register`) — the **only sanctioned read of the private source repository** `Evo-Trait-Data-sources` (publisher PDFs, supplements, downloads; `_REPO_BOUNDARY.md` I2 and section 8). The file in this tree wins, else the sources root (except `evom1_verbatim_file`: the sources root wins and a redacted twin is never returned) (`EVOM1_SOURCES`, marker `_SOURCES_ROOT.md`); if neither has it the call stops with `PRIVATE SOURCE NOT MOUNTED: <paper>/<name>` and the sweep logs the script SKIPPED. Never used by `__compiled/` or the apps. | the snapshot makers, item readers, checks and tools that name a moved file |
| `item_registry.R` / `item_registry.py` | **the ONE way for a script to read the item registry** (step 52c): `evom1_repo_root()`, `evom1_item_encoded(item_name)`, `evom1_item_record(item_name)`, `evom1_registry_items()`. Reads the per-item record files (`<item directory>/reference_tables/<stem>_registry.csv`) themselves, never a workbook; finds the root by the marker file `_PUBLIC_ROOT.md`. See the section below. | new and revised item scripts; `build_source_table.R`, `build_recent_source.R`, `cortical_layers_source_common.R`; `__compiled/datapoints.R`; `_tools/snapshot_freeze.R`; `_tools/dataset_builder/`; `_tools/audit_folders.py`, `_tools/check_naming.py` |
| `figure_live_registry.py` | Python module (imported, not `source()`d; step 51c, formerly `____TODO/`): `FigureRegistry` reads the item registry (main table) from the records through `item_registry.py` and checks that no record changed during an audit; `historical_workbook_bytes()` | the figure verifiers in `_checks/` and the figure audit tools in `_tools/` |
| `figure_source_review_history.py` | Python module (imported; step 51c, formerly `____TODO/`): finds the byte-verified files from before the 2026-12-02 source reviews through the manifests in `_audits/figure_snapshot_2026-12/reference_captures/` (`captures()`, `prior_path()`, `prior_legacy_path()`, `verify_recorded_edits()`) | the figure verifiers in `_checks/` |

## The item registry helper (step 52c)

`item_registry.R` and `item_registry.py` read the item registry. The registry is one record file per item:
`<item directory>/reference_tables/<stem>_registry.csv`. The helper reads these files. It does not read a workbook
and it does not need the private repositories.

| function (R and Python) | gives |
|---|---|
| `evom1_repo_root()` | the root folder of the repository: the nearest folder that holds the marker file `_PUBLIC_ROOT.md` |
| `evom1_item_encoded(item_name)` | the `Item encoded` of an item (R: also of several items at once) |
| `evom1_item_record(item_name)` | the whole record of one item (R: a named list; Python: a dict) |
| `evom1_registry_items()` | the table of all items (R: a data frame; Python: a list of dicts); `table = "main"` or `"addon"` selects one registry table |

What the functions do when something is wrong:

- No record has the item name: the call stops and names `_tools/registry/new_record.py`.
- The record has an empty `Item encoded`: the call stops and names the record.
- More than one record has the item name: `evom1_registry_items()` always stops and lists the records. A lookup of
  one item stops when it had to scan a folder or the tree to find the record. A lookup that the path rule answers
  reads one file and does not search for a second record; `_tools/registry/new_record.py` and
  `assemble_registry.py` are the guards that refuse two records with one name.
- With `must_exist = FALSE` (Python: `must_exist=False`) the first two cases give `NA` (Python: `None`) and no stop. This
  is what the old lookup in the workbook gave, so a script that was written for the workbook keeps its own lines
  after the lookup.

A new or revised item script loads the helper with the loading lines that are printed at the top of
`item_registry.R` (Python: at the top of `item_registry.py`) and calls `evom1_item_encoded()`. The loading lines
find `_helpers/` from the script's own place, so the script does not need to know the root. A script must not read a
registry workbook and must not test that one exists.

The root marker `_PUBLIC_ROOT.md` is a small file at the top of the repository. Do not delete, rename or move it.
`source_files.R`, `restricted_data.R`, the sweep (`_run_all_scripts_v2.R`), `_tools/snapshot_freeze.R`,
`_tools/dataset_builder/` and the root tests of `_checks/check_no_publisher_files.py`,
`_tools/registry/assemble_redaction_register.py` and `_tools/registry/add_redaction_row.py` use it.

## Naming

`_helpers` rather than `R/` deliberately. `R/` is the R **package** convention,
where it holds every function definition and `library()` loads it; outside a
package it has come to mean "all the project's R code", which would be wrong here
— the ~220 paper build scripts live in their own folders and are not in here. The
other conventions in circulation are `lib/`, `utils/`, `_functions/` and
`_shared/`; `_helpers` was chosen because it matches the register of its siblings
(`_keys`, `_checks`, `_tools`, `_archive`: single underscore, lowercase,
plain-English plural naming a role).

## Adding one

A file belongs here if, and only if, another script `source()`s it. Anchor the
path from the repo root rather than relative to the caller, so a paper folder and
a tool can both reach it:

```r
source(file.path(root_dir, "_helpers", "openxlsx_compat.R"))
```

If it is useful to run on its own, it is a tool or a check, not a helper.

## Figure-matrix formatting

`figure_matrix_format.R` reads canonical figure matrices through explicit legacy calculation-name mappings and formats item CSV/public-TSV outputs consistently. `figure_matrix_format.py` provides the corresponding read-only mapping for source checks and a layout-only frozen-writer adapter. They read the current item table, never historical measurement captures. Rules and mapping: `_keys/README_figure_matrix_format.md`, `_keys/figure_matrix_layout.json`.
