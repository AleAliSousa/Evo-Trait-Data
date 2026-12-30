# Evo-Trait-Data

Public source, build, and merged-data repository of Evo-Trait-Data (aims: see `README.md`). Refer to
the item registry for the dataset registry: an item is registered by its record file,
`<item directory>/reference_tables/<stem>_registry.csv`. Since step 52c there is no registry workbook in the
repository; `_tools/registry/assemble_registry.py --export` writes a workbook to read, `__Registry_view.xlsx`,
which git ignores (see `_tools/registry/README.md`).

Each paper folder keeps the evidence behind its dataset items. Follow
**source → frozen representation → analysis CSV/TSV**. The snapshot preserves
what was extracted from a table, figure or passage. The item reader writes
a local analysis CSV and its public TSV with the identifiers, units and
metadata needed to understand each observation.
[Paper-folder conventions](AGENTS.md#snapshot-and-analysis-representations) ·
[Naming guide](_skills/build-dataset-item/references/__HOWTO_name_an_item.md)

The existing [table inventory](_audits/figure_snapshot_2026-12/table_snapshot_layout_handoff.md),
[figure audit](_audits/figure_snapshot_2026-12/figure_snapshot_audit_handoff.md) and
[text audit](_audits/figure_snapshot_2026-12/text_snapshot_audit_plan.md) record which older items
have been compared with their sources and what still needs review.
The [frozen-input inventory](_checks/open_build_or_source_decisions_2026-11-26.md#frozen-inputs-for-the-1297-registered-tabular-outputs-2026-12-02)
and [analysis export check](_checks/registry_file_balance_2026-11-26.md#analysis-csv-and-public-tsv-parity-2026-12-02)
cover the registered tabular items. Recheck both with
`python3 _tools/audit_registered_frozen_inputs.py --check-exports`.

Private comparison evidence and unpublished source material live in the separate
`Evo-Trait-Data-restricted` repository. See [repository boundary](_REPO_BOUNDARY.md) for the
canonical placement rules (its section 7 is the 2026-08-19 migration record).

Publisher-origin files (article and supplement PDFs, saved web pages, publisher figure images and
machine exports of them) are not kept in this repository. They are held in the separate private
repository `Evo-Trait-Data-sources` under the same `<paper folder>/<file>` paths;
`_SOURCE_DISPOSITION/private_source_register.csv` lists every such file with its size, SHA-256 and
tier. Source-native data files that an item reads as its frozen input stay in the paper folders.

Verbatim published text (book transcriptions, source-wording columns, figure crops) is held there as well. A file that must
keep its rows here is a redacted twin (cells `sha256:<16 hex>`); `_SOURCE_DISPOSITION/verbatim_redaction_register.csv` lists the
twins and [repository boundary](_REPO_BOUNDARY.md) (section "Verbatim published text") states the rule. The register is generated
from per-item pieces (`<item directory>/reference_tables/<stem>_redaction.csv`) by `_tools/registry/assemble_redaction_register.py`;
it is never edited by hand.

Database building is planned in `_PROJECT_SCOPE_AND_DATASET_ROADMAP.md`; apps for searching and
using the data are planned in `_APP_PLAN.md`.

To update the public Shiny app after changing any data, double-click
`__ShinyApp_Update.command` (macOS; on Windows run `Rscript __shinyapp_update.R` in a terminal).
See `__ShinyApp/DEPLOY.md`.
