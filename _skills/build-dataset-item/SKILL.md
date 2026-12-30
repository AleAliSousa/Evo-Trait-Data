---
name: build-dataset-item
description: Build, snapshot, and register a dataset item from a paper's table, figure, text, or digital supplement in the Evo-Trait-Data repo. Use to build a dataset item, add a new paper folder, add a source/table, make a snapshot, or run the audit/build/validate tool layer in _tools/dataset_builder/. Triggers on "build a dataset item", "new paper folder", "add a source", "add a table", "snapshot", "frozen source", "public TSV", "__ReadMe.xlsx registry", "Item encoded", "Item name".
---

# Build Dataset Item

Build a registered item from a table, figure, text, or digital supplement.
Every item follows **source → frozen representation → analysis CSV/TSV**. This file is the lean
entry point; the three references carry every procedural detail and should be
read (not re-derived) whenever a step below needs more than a sentence:

- `references/__HOWTO_make_a_snapshot.md` — what a snapshot is, fidelity
  checklist, choosing the format (evidence, not product), constructed
  snapshots from figures/text, extraction methods (download / scrape /
  tabulapdf / Adobe export / manual)
- `references/__HOWTO_build_a_dataset_file.md` — the full 11-section pipeline:
  folder layout, reformat script pattern, units, species harmonisation,
  comparison/QA, definitions schema, primary/secondary flagging, merges
- `references/__HOWTO_name_an_item.md` — the naming guide: the three names of an
  item and the rule, the identifier and its encoding, how to write the Item
  number, the suffix of each kind of file, letter case, the written
  exceptions, how to rename an item

The repo copies under `_skills/build-dataset-item/references/` are canonical;
when the repo is mounted, read those — an installed bundle may lag behind them.

## Snapshot and analysis representations

Freeze the evidence needed to audit the extraction. Keep a published table's
form or its untouched digital file. For figures retain the identified panels,
series and extracted coordinates or values, then replot them. For text retain
the relevant wording and location of each supporting passage.

The reader writes a local analysis CSV and the corresponding public TSV. Give
each observation interpretable identifiers, fields, units and definitions.
Document any reshaping, conversions and metadata joins so each observation
can be traced to its frozen evidence. [Repository convention](../../AGENTS.md#snapshot-and-analysis-representations)

## Tool layer

```r
source("_tools/dataset_builder/load_dataset_builder.R")
root <- repo_root()

audit_dataset_item(item_dir, item_name = item_name)              # 1. pre-build audit
build_dataset_item(item_dir, item_name, dry_run = TRUE)         # 2. dry run
build_dataset_item(item_dir, item_name, dry_run = FALSE)        # 3. build + validate
```

For an existing paper with a documented shared reader, use its item command.
To check frozen-input coverage and compare registered analysis exports across
the repository, run `python3 _tools/audit_registered_frozen_inputs.py --check-exports`
from the root. [Audit scope](../../_checks/open_build_or_source_decisions_2026-11-26.md#frozen-inputs-for-the-1297-registered-tabular-outputs-2026-12-02)

## Workflow

1. **Audit** — check the requested item’s frozen input, analysis CSV, README
   and definitions. A registry-listed original can itself be a CSV or TSV.
   Identify the file’s role before moving it. The public analysis TSV belongs
   in `__Public/comparative-data/`.
2. **Snapshot** — capture the evidence appropriate to the source using the
   snapshot guide. For a digital-native item the untouched file serves as the
   frozen input under the naming and registry rules below.
3. **Build** — write/extend `<Item>.R` per §3 of the build HOWTO
   (one script per CSV/TSV, named like it; it only *reads* the snapshot):
   read the frozen source, clean, convert to project units, keep the printed
   species name, write the analysis CSV, get `Item encoded` from the registry
   helper (`evom1_item_encoded(item_name)`, after the loading lines printed in §4
   of the build HOWTO and at the top of `_helpers/item_registry.R`; a new script
   never reads or tests `__ReadMe.xlsx`) and write the public TSV to
   `__Public/comparative-data/`. Scripts written before step 52c read a registry
   workbook; step 52c part 2 (19 December 2026) rewrote them to call the helper, and
   the workbooks are no longer in the repository. For a new item, write its
   registry record and run the assembler first (step 6): the helper reads the record
   itself, and a record whose names fail the naming rule stops at the assembler,
   before a TSV is written.
   **Table check, where the table allows it** (rare): if the table prints its
   own totals (a sum row, a 100.00 percentage total) or another relation that
   can be recomputed from its cells, the same reader checks it and leaves the
   results in a `table_checks` data frame. Values are never changed to make a
   check pass; mismatches are warned and kept as printed. Note the check and
   its result in the item's ReadMe (build HOWTO §7a). Keep printed totals in
   the snapshot so the check is possible.
4. **RA visual and script check** — compare the evidence with its source.
For a table, check cells, headings and notes. For a figure, check the extracted
values and replot against the identified panels. For text, check wording,
qualifiers and locations for each claim. Record who checked it, and when, in
the item's registry record (field `Human visual check of snapshot`, e.g. `14102026_AAdS`). A
born-digital source that the authors already tabulated (journal or repository
CSV/XLSX) has no PDF-to-snapshot transcription to inspect: record
`Not applicable: tabulated and digital already` there instead — never a date and
initials. Inspect the analysis CSV/TSV for accidental empty
columns or extraction artefacts, and run the R script from a clean session. Capture
essential untabulated information in `reference_tables/`, `_keys/`, or a separately
named constructed snapshot rather than silently adding it to the published-table
snapshot.
5. **Validate** — `build_dataset_item(..., dry_run = FALSE)` calls
   `validate_dataset_item()` automatically and checks all 7 invariants
   (csv / tsv / readme / definitions / frozen_source / registry_row /
   tsv_name_match, with a trailing-underscore guard on the last one).
   If the reader reported `table_checks`, the builder attaches them as
   `attr(report, "table_checks")` and prints any that did not pass; they do
   not change the invariant statuses. No `table_checks` means not assessed.
6. **Register** — write the item's registry record,
   `<item directory>/reference_tables/<stem>_registry.csv` (one line per registry
   field; record format, tools and the procedure for one new item are in
   `_tools/registry/README.md`). `_tools/registry/new_record.py` writes it and
   computes `Item name` and `Item encoded` by the naming rule. Fields are named by
   the registry header texts. Record the citation, item number, original title, data role, source
   location, progress and applicable analytical metadata.
   - `Source format (table, figure, text; legibility notes)` describes the
     published form and any legibility or extraction notes.
   - `Source filetype (pdf, xlsx, csv…)` is the original file extension.
   - `Snapshot filename (only if not <Item name>_snapshot)` identifies the
     frozen input when its filename differs from the item convention. Record
     the exact filename of a digital-native download read under its own name.
   - `Snapshot filetype (csv, xlsx, tsv…)` is the extension of the frozen input.

   The registry has no generated file in git (step 52c): `__ReadMe.xlsx`,
   `__ReadMeAddON.xlsx` and `_checks/registry_snapshot.csv` left the repository.
   Run `python3 _tools/registry/assemble_registry.py` locally after writing the
   record; it validates every record and writes nothing (the naming rule, a
   duplicate name, a misplaced record stop it). Commit the record. A workbook to
   read (`__Registry_view.xlsx`, from `assemble_registry.py --export`) is ignored
   by git and is never committed. For an
   existing item, change the fields concerned in its record, or hand the owner a
   list of edits (`_tools/registry/apply_edits.py`); retain the owner's sequence, DOI
   override, item number and original title. Names are enforced by the rule
   (naming guide: `references/__HOWTO_name_an_item.md`); since step 54 no name
   differs from it. Do not prepare a new `<Item>_registry_row.xlsx`; the existing
   ones are kept as records of earlier registrations. Verify that `Item encoded`
   equals the public TSV stem.

   Since step 52b two more files are generated views that a session never edits
   and never commits: `_SOURCE_DISPOSITION/verbatim_redaction_register.csv` and
   `_SOURCE_DISPOSITION_REGISTER.md`. If the item has a redacted twin, write its
   row with `_tools/registry/add_redaction_row.py` (the row goes into a piece
   beside the item) and run `_tools/registry/assemble_redaction_register.py`. If
   the item changes a disposition (it supersedes, skips, holds or excludes
   something), write one decision record and one history note with
   `_tools/registry/new_disposition_record.py`; an item that changes no
   disposition writes nothing there. An unredacted original goes to
   `Evo-Trait-Data-sources` as a file only: its `MANIFEST.csv` is generated by the
   owner's build. `python3 _tools/registry/build_views.py --any-branch` assembles
   the two generated views in a working copy and runs the checks; restore the two
   generated views before the commit. The steps are in `_tools/registry/README.md`.

## House rules (live only here)

- **One script per output; snapshot scripts are separate and per item.** Each CSV/TSV is written by its
  own `<Item>.R`, which only reads the snapshot. If an item needs a generated snapshot (scrape / PDF
  extract), it has `<Item>_snapshot.R` (same name + `_snapshot`) that writes only
  `<Item>_snapshot.<ext>`. Not every item has one. Never write the snapshot and the CSV/TSV from one
  script. Give constructed snapshots item-specific names and identify each part when an item
  spans multiple tables or passages. If several items use the same untouched digital file,
  each item identifies its own sheet, range or records. Name a new snapshot script `<Item>_snapshot.R`; the older `*_extract.py` and `*_extract_snapshot.py` scripts keep their names (naming guide, section 8).

- **Item scripts read only their own snapshot; cross-item checks go to `internal_checks/`.** A check
  that needs a sibling item's snapshot lives in `<Paper>/internal_checks/<Item>_internal_check.R` and
  writes `<Item>_internal_check.csv` there (build HOWTO §7b). It is separate from the snapshot and
  CSV/TSV scripts and is not the `-restricted` comparison folder. A sibling read that feeds values
  into the CSV/TSV is a data dependency, not a check: leave it and flag it.
- **R first.** Item scripts (CSV/TSV) are always R. Snapshot scripts are R too; use Python only when a
  snapshot cannot be made in R, and then only for the snapshot (`<Item>_snapshot.py`), never for a
  CSV/TSV. Record why Python was needed in the script header.
- **The committed CSV/TSV is the reference.** If a script's output differs from the committed
  CSV/TSV, the script is fixed to reproduce the committed file, not the other way round, unless the
  owner says otherwise. Values stay true to the source; a correction inside a paper folder is only
  for a typo, an obvious transcription error or a stated fault in the value, and is always recorded
  in the folder (errata row, a comment in the script for something minor, or the ReadMe). Other
  changes or omissions happen downstream, not in the paper folder.
- **Species keys are collection-scoped, not global.** Each collection/lineage
  keeps its own `_keys/<Collection>/species_key.csv` (`Stephan`, `Allman`,
  `HerculanoHouzel`, `Ashwell`, …), with rows keyed by paper token within that
  file. Add your paper's variant-name rows to the key for **the collection
  your paper belongs to** — don't create a new key file, and don't assume a
  single repo-wide key.
- **The DOI override field can override the DOI the naming rule resolves to.** When
  the field `DOI if different from article or doi Alt` (a DOI/figshare/ISBN override;
  column C of `Sheet1` in the reading workbook `__Registry_view.xlsx`) is empty, the rule falls back
  to the citation's own DOI — which is not always the code the built TSV and
  its downstream consumers actually use. Book chapters especially can have
  both a chapter DOI and a wanted ISBN/alternate code: check the field before
  trusting the resolved `Item encoded`, and if you clear or set it, change
  `Item encoded` in the record with it (the assembler stops otherwise) and verify the
  TSV filename and every consumer that cites it still match. Owner's rule of 20 December
  2026: when a paper has an article DOI, the article DOI names every item of the study,
  also an item whose data are in a data repository (Zenodo, Dryad, OSF, figshare), and
  the dataset DOI goes into `Source URL (if not DOI URL)`; a dataset DOI names an item
  only when the work has no article DOI.
- **Never look up a registry row by position — always by `Item name`.** Row
  numbers shift every time a row is inserted; a cached row index silently
  points at the wrong item after the next registry edit. `validate_dataset_item()`
  and `build_dataset_item()` both resolve by name for this reason — do the
  same in any ad-hoc script.
- **Scripts speak the house dialect, and names are derived, never retyped.**
  `item_name` comes from the script's own filename (§3's self-locating
  header), and every related filename — the `_snapshot.*`, the analysis
  `.csv`, the TSV stem — is built from `item_name` / `item_encoded` with
  `paste0()`, never hand-defined a second time. When editing or extending an
  existing script, keep its variable names (`folder`, `base`, `item_name`,
  `item_encoded`, `final.dataframe`) and its output pattern; do not
  introduce parallel names such as `csv_file`, `registry_file`, or
  `tsv_directory` for things the house names already denote.
- **Make the requested edits — and only the requested edits.** If three
  specific changes are asked for, change exactly those three things. No
  added checks, new error handling, renames, reformatting, or structural
  rewrites unless they are the fix or were explicitly requested — small
  diffs review cleanly in Git; a drive-by improvement belongs in a note to
  the owner, not in the patch.
- **Per-row source citations are data: extract them item-scoped and
  join-ready, never as the full bibliography.** When a table's values cite
  sources (reference numbers or author-year), build
  `reference_tables/<Item>_references.csv` with `ref_key` (exactly as the
  data column prints it, one row per cited work), `cited_in_column`,
  `citation` (verbatim bibliography entry), `note` — only the works the item
  actually cites. The analysis CSV keeps the printed keys in their column,
  multi-citations in one cell separated by `"; "`, so the lookup binds later
  (split on `"; "`, join on `ref_key`); record that join in the definitions
  file's Note. When the paper publishes the per-datapoint sources as their
  own table, snapshot and build that table like any other item file and bind
  it the same way. Cited-but-absent entries and year mismatches go in
  `note`, kept verbatim, never silently corrected (Heesy Table 1 cites
  Dunlop et al. (1998); the bibliography prints only 1997). Numbered-ref
  variant: `Iwaniuk_etal_1999`. These lookups are a roadmap for primary
  ingestion — never re-ingest the compiled figures as if primary.
- **Unpublished data is not compared in the public repo** (owner, 17 December 2026;
  this replaces the earlier rule "No comparison folder in the public repo"). A
  comparison within one paper whose inputs are all public is done in this
  repository beside the item (table checks in the reader, `internal_checks/`; build
  HOWTO §7a and §7b). A comparison with an unpublished or otherwise restricted input
  lives in `Evo-Trait-Data-restricted`. A comparison between different papers is
  wanted in public through a standard pipeline that does not exist yet; until it
  exists it stays in `Evo-Trait-Data-restricted`, also when every input is
  published (`_REPO_BOUNDARY.md` §3). A founder item (no
  preexisting `__Public` value to compare against) gets no comparison at
  all. The build writes
  its TSV directly to the repo-level `__Public/comparative-data/` — never a
  nested `__Public/` or `comparison/` inside the paper folder.
- **Digital-native sources skip the transcription; the snapshot copy is
  optional, the registry entry is not.** If
  the source is a journal-supplied CSV/XLSX/TSV you can download and script
  directly, the untouched download *is* the frozen copy — never
  open-and-resave or convert; a re-save risks silent drift (type coercion,
  re-encoding). Either (a) copy-rename it to
  `<Paper>_<locus>_snapshot.<original ext>`, bytes untouched, or (b) keep
  the frozen download under its original filename, list that filename
  in the item's registry record (`Snapshot filename (only if not <Item name>_snapshot)`),
  and ensure the item's `.R` reads that file. Form (b) is allowed only when
  the data used to make the CSV/TSV are publicly available at a URL without a
  paywall; a paywalled or otherwise non-public download takes form (a).
  The item builder resolves the registry-listed input. Check its source identity
  and that the reader uses it. The [snapshot guide](references/__HOWTO_make_a_snapshot.md)
  describes the appropriate capture for each source.
- **Check disk state before building — the registry is the record files.**
  Since step 52c there is no registry workbook in the repository; a copy to read
  (`__Registry_view.xlsx`) may lie at the root, and it can be older than the records.
  Two sessions that add different items write different record files. Before
  running a build, run the assembler so that every record is validated, and re-read
  the current record (don't reuse a value read earlier in the
  session) before trusting `Item encoded`, `Item number`, or any flag field.
