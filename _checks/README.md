# `_checks/` — passive reporting

**The rule: a check reads and reports. It never changes the repo.**

Writing its own report into this folder is not "changing the repo" — that is the
output. What a check must not do is touch `__ReadMe.xlsx`, a paper folder, a
`__Public/` TSV, or a merge output. If you find yourself wanting to fix something
from in here, the fix belongs in [`_tools/`](../_tools/README.md) and the check
should name the tool in its output instead.

Consequences of the rule, and why it is worth keeping:

- **Safe to run at any time**, in any order, without a backup.
- **Runs in the sweep.** `run_all_scripts_v2.R` picks up every `.R` here (except
  the two exhaustive scans, `find_csv_tsv_creators.R` and `find_orphan_R_scripts.R`,
  which it skips), so a check is exercised on every full run without anyone
  remembering it exists.
- **Exit status is the signal.** Non-zero means "something is wrong", which puts
  the check in `script_failures_only.csv` (a local file, not committed: see
  "Local files that are not committed" below) where it will be seen.

## What is here

| Script | Reports on |
|---|---|
| `check_item_name_resolution.R` | every item name a merge asks for resolves to a TSV that exists; orphaned TSVs; rows added without running `_tools/file_list.R` |
| `registry_snapshot.R` | writes a plain-text copy of `__ReadMe.xlsx` Sheet1 and names any row that has vanished since the last run. Cell line breaks are normalised to LF; the few cells listed in `registry_snapshot_overrides.csv` are replaced while the workbook still holds the stale text they name (step 50). Since step 52 the committed `registry_snapshot.csv` is written by `_tools/registry/assemble_registry.py` from the registry records; this script is left in place |
| `find_csv_tsv_creators.R` | which script creates each CSV/TSV, and which data files have no creator. **Run by hand, output not committed** (about 18 minutes on one core; the sweep skips it) |
| `find_orphan_R_scripts.R` | scripts with no data input or output, and the script-to-data-file map. **Run by hand, output not committed** (it had not finished after 65 minutes on one core; the sweep skips it) |
| `check_compiled_current.R` | `__compiled/compiled_long.csv.gz`, the one table both apps read, is what the merges and keys produce today: rebuilds it into a temporary folder and fails if the committed file differs |
| `check_label_renames.R` | `__compiled/label_renames.csv`, the register of renamed and retired labels, agrees with the table: no registered old label is served (nor a trait of `datapoints.csv.gz`), every target is served, no two renames give one name, no loop (`--before=FOLDER`: a rename's new name was not already served before the step) |
| `check_label_names.R` | the naming convention (a label names the trait, never the source): no served label carries a source and year tag (`_Dunn2018`, `_deCastro2025`) unless `label_name_allow.csv` lists it (today the labels of the step-35 pooling groups, each with a reason and a due step); `--exclude=FILE` leaves out labels that another hook of the same step still fixes; `--list` shows every tagged label |
| `check_region_columns.R` | the five Region Comparison columns of the table (step 39): every served cell of the eight datasets has a region and a measure, none outside them has a value; `_keys/vocabulary/region_labels.csv` covers every served label under its table dataset and its cell-morphology rows equal `cell_morphology_labels.csv` (else run `python3 _keys/sync_region_labels.py`); the columns equal the key row by row (layer and cell type blank only where the key says so); `region` is what the Region Comparison tab takes as the label's structure; `n_printed` equals the recomputation from `datapoints.csv.gz`. Reads only |
| `check_species_labels.R` | `__compiled/species_label_decisions.csv`, the register of the step-36, step-37 and step-38 species-name audits (869 labels; step 38 changes the rows of the labels that lost their only served value), agrees with the table and the data points: no label it moved is still a Species label, every target is a Species label of the table or of `species_reference.csv` (a filed name: a Subspecies value), no two entries collide, a removed label has data points and none served, a renamed label keeps its printed name in the data points. |
| `check_cell_count_methods.R` | the counting-method tables in `_keys/cell_count_methods/`: ids resolve, values are in the vocabulary, accepted rows cite accepted reviews, exclusions carry a reason and evidence |
| `shiny_taxonomy_sources.py` | traces every remaining Shiny Unknown label to its publication, extracted source table and original column; writes a full CSV and a paper-grouped HTML list without changing source data |
| `check_file_sizes.py` | files Git tracks, or `git add -A` would add, that are over 100 MiB, which GitHub refuses in a push. It lists files over 50 MiB as allowed (Git warns), and the `.OUTSIDE_REPO.txt` notes of files kept in the OneDrive large-file folder (`AGENTS.md`, "File size and GitHub"). `--history` adds large files already in a commit. Give it the restricted repo's path to check that one. Python, so run it yourself before a commit; it writes nothing |
| `check_no_publisher_files.py` | no publisher-origin file is in the public repository (step 42): no tracked or addable `.pdf` (the exception list is empty: no PDF stays public since step 43, the two documentation PDFs of open deposits went to the private sources repository); no path of `_SOURCE_DISPOSITION/private_source_register.csv` is present; the register is well formed; the root `.gitignore` keeps PDFs out (also tested with `git check-ignore`); no tracked file is matched by an ignore rule (a forced add); warns about publisher-style names that are not on `_SOURCE_DISPOSITION/public_source_native_allowlist.csv`. Step 48 adds R9 (a redacted twin listed in `_SOURCE_DISPOSITION/verbatim_redaction_register.csv` has the registered sha256), R10 (every non-empty cell of a registered redacted column is `sha256:<16 hex>`, optionally with the private pointer) and R11 (no Nowak transcription or Literature Cited file is tracked or addable; the root `.gitignore` keeps them out); `--private DIR` also verifies the private copies of the twins and the rows of `Nowak__1999/VERBATIM_INDEX.csv`. `--private DIR` also checks every register row against the private sources repository (size and SHA-256); `--abs-paths` lists public text files that name an absolute `/Users/` path. Python, standard library only; exit 1 on a failure; wired into `_run_all_scripts_v3.py` |
| `_tools/registry/build_views.py --check` | the five generated views are what their records give (step 52b). It runs four checks and stops at the first that fails: `_tools/registry/assemble_registry.py --check` (the two workbooks and `registry_snapshot.csv`); `_tools/registry/assemble_redaction_register.py --check` (the redaction register: form of every piece, each path once, placement, size and SHA-256 of every public twin from disk, tokens in the redacted columns, no file with a `sha256:<16 hex>` token without a row); `_tools/registry/assemble_disposition_register.py --check` (the disposition register); and `check_no_publisher_files.py`. With `--sources DIR` it also verifies the private originals. In a git checkout it runs on `main`, or elsewhere with `--any-branch`. Python, standard library only; exit 1 on a failure; it writes nothing with `--check` |
| `verify_figure_snapshot_audit.py`, `verify_figure_matrix_format.py`, `verify_figure_metadata.py`, `verify_figure_temporal_ring.py`, `verify_figure_infant_followup.py`, `verify_figure_supplement_followup.py`, `verify_figure_wayback_followup.py`, `verify_text_snapshot_audit.py` | the figure and text snapshot audit (formerly `____TODO/verify_*.py`; moved here in step 51c, 17 December 2026; the records they check are in `_audits/figure_snapshot_2026-12/`, see `_audits/README.md`). `verify_figure_snapshot_audit.py` is the umbrella: it imports and calls the temporal-ring, infant, matrix-format, wayback and supplement verifiers. They import the libraries in `_helpers/` (`figure_live_registry.py`, `figure_source_review_history.py`) and, for `verify_figure_metadata.py`, the tools `audit_figure_metadata.py` and `standardize_figure_metadata.py` in `_tools/`. Python; run from any directory, e.g. `python3 _checks/verify_figure_snapshot_audit.py`. **Not yet passive:** run from the command line, each writes its `*_verification.json` report into `_audits/figure_snapshot_2026-12/`, and `verify_figure_infant_followup.py` also rewrites a table in `Chugani_etal_1987/reference_tables/`; `verify_figure_matrix_format.py` and `verify_figure_snapshot_audit.py` run `git show HEAD:` on the ledger, so commit before running them; some verifiers read private source files through `evom1_source_file(...)` and stop with `PRIVATE SOURCE NOT MOUNTED`. Making the report writing opt-in is a later step; the move changed no behaviour |
| `check_audit_chain.py` | the hash chain of the audit records (step 51c): every sha256 cell of a CSV or JSON file in `_audits/figure_snapshot_2026-12/` is paired with the path cell of its row and compared with the file now at that path: match, stale (the file differs from the recorded hash: an older state, or a redacted twin whose recorded hash is that of the private original) or unresolvable here (the file is in a private repository or no longer exists). It asserts the counts and the per-file table against the baseline measured when the folder was split. Read-only: it writes nothing inside the repository unless `--write-report` is given (then `_checks/audit_chain_report.csv`). Python, standard library only; exit 1 if a count differs |

Committed outputs worth knowing about:

- `registry_snapshot.csv` — Sheet1 as text, sorted by Item name. This is the
  point of the whole exercise: `__ReadMe.xlsx` is binary, so a lost row shows up
  in git as "file changed". Here it shows up as a deleted line. Since step 52 it is a generated view written
  by `_tools/registry/assemble_registry.py`: never edit it by hand, and never commit it from a session that adds
  an item (the owner's build on `main` commits it; `_tools/registry/README.md`).
- `registry_snapshot_changes.csv` — what moved on the last run. Every run
  overwrites it, so a second run in a row shows nothing: read it before running
  the script again.
- `registry_snapshot_overrides.csv` — optional, one line per cell of the snapshot
  that must differ from the workbook because the workbook still holds a stale
  sentence (columns `registry_key`, `column`, `workbook_text_starts_with`, `value`,
  `reason`). The override is used only while the workbook cell still starts with
  the stale text; the run reports each line as applied, not needed (delete the
  line) or not applied (the workbook cell says something else; its text is kept).
  Today: the Dell et al. 2016 Table 4 N.B. cell.
- `folder_audit.csv` — one row per paper folder, written by `_tools/audit_folders.py`
  (run by `_run_all_scripts_v3.py`; `python3 _tools/audit_folders.py`, 4 seconds).
  Names are written in Unicode NFC whatever form the file system returns.

Local files that are **not committed** (the root `.gitignore` lists each name:
they hold the absolute paths of one machine or quote script lines, so they are
stale at once; run the generator when you want one):

- `script_execution_log.csv`, `script_execution_log.previous.csv`,
  `script_failures_only.csv` — written by `_run_all_scripts_v2.R` (and
  `_run_all_scripts.sh`) at the repo root, not by anything in here.
- `csv_tsv_candidate_creators.csv`, `csv_tsv_no_candidate_script_found.csv` —
  `Rscript _checks/find_csv_tsv_creators.R`.
- `r_script_data_file_associations.csv`, `orphan_R_scripts_no_csv_tsv_association.csv`,
  `orphan_R_scripts_no_data_io_signals.csv` — `Rscript _checks/find_orphan_R_scripts.R`.
- `__ReadMe_backup_<stamp>.xlsx` — the copy of `__ReadMe.xlsx` that
  `_tools/registry_apply.R --apply` makes before it writes. It no longer goes
  into this folder (25 of them, 22 MB, had been committed): the tool writes to
  `<Evo-Trait-Data-restricted>/_checks/registry_backups/`, found through
  `EVOM1_RESTRICTED` (or the sibling folder), and stops if it cannot find it.

Not in this repository any more:

- `R_vs_python_builders.{md,csv}` — the record of the 2026-08-07 decision to
  retire the Python builders (a `.py` goes only once its R twin is proven
  equal). It lived in `_archive/script_repairs/`; that folder was deleted in
  step 3 and none of the five commits of this repository holds it, so the
  record is **lost** here. The rule stays: a `.py` builder is retired only
  once its R twin reproduces the frozen output.

## What belongs here — and what does not

`_checks/` holds **only checks that will run again, and the latest output of
each run** (overwritten every time). Two other kinds of file land here by
default and should not stay:

- **One-off investigations** (a search for papers, an intake batch, an
  inventory, a dated audit). While the work is live, its report can sit here.
  When it is finished or superseded, remove its scripts and reports from this
  folder; git history keeps them. There is no `_archive/` folder any more (it was
  deleted in step 3). A one-off that must stay available but is not for
  publication goes to the private companion repository
  (`Evo-Trait-Data-restricted`, where `other_checks/` holds such scripts), with a
  short README saying what it was for.
- **Files about one paper or merge** go to that folder (e.g. Püschel worklists
  in `Püschel_etal_2026/`, the body-ecology name-repair table in
  `__merging_body_ecology/`).

Tool state that a `_tools/` script reads or appends to stays where the tool
expects it, even though it is not a check output. That covers
`paper_citations.csv`, `paper_pdf_provenance.csv`, `registry_pending.csv` and
`snapshot_freeze/`.

## Known duplication, deliberately not fixed yet

Nine places in the merge and check layer implement "resolve an item name to a
TSV", and **they do not agree**. The three `__merging_volumes` scripts match
case-insensitively with `enc_override` fallbacks; `__merging_gyrification` and
`__merging_cortical_areas` match exactly with none; `__merging_sleep` warns and
skips where the others stop. So the same registry drift breaks some merges and
not others, which is how a lost row went unnoticed until it happened to hit a
script with strict matching.

The right fix is one sourced helper in `_tools/`. It is not done because it
touches six merge scripts, and the reason it is written down here is so the next
person does not add a tenth implementation by copy-paste.

Note that the ~220 *paper* build scripts also each resolve their own encoding.
That duplication is deliberate — it is what lets one folder be run on its own,
which the RA fork workflow depends on. Leave it alone.
