# Source disposition register

**Canonical decision log for sources or source items that have been reviewed but are not simply
“build and merge.”** Use this file to prevent the cycle of adding, removing, rediscovering, and
re-adding the same paper.

This register does **not** duplicate the data catalog:

- The registry records (`<item>/reference_tables/<stem>_registry.csv`; `__ReadMe.xlsx` is their generated view) remain the citation, item, and public-filename registry.
- `_PROJECT_SCOPE_AND_DATASET_ROADMAP.md` remains the project scope and active build roadmap.
- Source-folder READMEs retain detailed evidence and extraction notes.
- The publisher files of the folders named below (article and supplement PDFs) are held in the private
  source repository, not here: `_SOURCE_DISPOSITION/private_source_register.csv` lists each by path.
  The folders keep their NOTE and README files.
- Verbatim published text (step 48): the Nowak 1999 transcriptions, the figure crops and the publisher-style supplements are in
  `private_source_register.csv` too (tier `T4_verbatim_text` for the text). Files that keep their rows here are redacted twins listed in
  `verbatim_redaction_register.csv`. The registry rows `Hayssen_etal_1993_*` (`__ReadMe.xlsx`) and `Nowak_1999_*`
  (`__ReadMeAddON.xlsx`) name items and file types only; the text behind them is private (see `_REPO_BOUNDARY.md`, step 48).
- This file records only the **decision**, its reason, the preferred alternative, and what evidence
  would justify reconsideration.

## Maintenance rule

1. Search this file before scaffolding, deleting, exporting, or wiring a source.
2. Never delete an old decision. Change the disposition in its record and add a dated history note
   (`_tools/registry/new_disposition_record.py`); this file is generated from the records.
3. Distinguish the level of the decision: whole source, one item/table, one measure, or merge only.
4. A whole-source `DOCUMENTED SKIP`, `SUPERSEDED`, or `OUT OF SCOPE` decision retained locally belongs under `_SOURCE_DISPOSITION/<Publication name>/` and must have a record here and a row in `_SOURCE_DISPOSITION/registry_source_disposition.csv` (the `SOURCE_DISPOSITION` sheet of `__ReadMe.xlsx` is generated from that table). Keep active `PLANNED`/`HOLD` sources and papers with other built items in their normal paper folders; an item-only skip does not move the whole paper. Reconcile any legacy Sheet1 row separately after checking consumers.
5. `EXCLUDED` does not mean “erase the evidence.” It means retain enough citation and reasoning to
   keep the decision reproducible.

## Status vocabulary

| status | meaning |
|---|---|
| `PLANNED` | accepted for a future build; not yet a public dataset |
| `HOLD` | potentially useful, but a named blocker or owner decision prevents action |
| `SEPARATE` | useful and possibly built, but methodologically incompatible with an existing merge |
| `DOCUMENTED SKIP` | reviewed; no new extractable primary data or no defensible standalone build |
| `SUPERSEDED` | a preferred/corrected/upstream source supplies the same role |
| `EXCLUDED FROM MERGE` | source/item may be retained or built, but must not feed the named compilation |
| `OUT OF SCOPE` | does not answer the current project question |

## Whole-source decisions

| source | current disposition | why | preferred source / action | reconsider only if | evidence |
|---|---|---|---|---|---|
<!-- disposition records: whole_source_decisions__decision_1 -->

### Additional whole-source decisions

| source | current disposition | why | preferred source / action | reconsider only if | evidence |
|---|---|---|---|---|---|
<!-- disposition records: additional_whole_source_decisions__decision_1 -->
<!-- disposition records: additional_whole_source_decisions__decision_2 -->

### Item-only decisions from the 36-row review (2026-11-26)

| item | disposition | reason / preferred item |
|---|---|---|
<!-- disposition records: item_only_decisions_from_the_36_row_review_2026_11_26__decision_1 -->

### Active source candidates reviewed 2026-11-26

| source | current disposition | candidate / next action | evidence |
|---|---|---|---|
<!-- disposition records: active_source_candidates_reviewed_2026_11_26__decision_1 -->

## Item- or merge-level decisions

These do not exclude the whole paper. They prevent a particular table, derived result, duplicate,
or incompatible measure from entering a compilation.

Specimen-level duplicate decisions do **not** belong in this table. Record them in
`_keys/specimen_crosswalk/` and the specimen notes, where one animal can be followed across papers.

| source item | level | disposition | reason / replacement | evidence |
|---|---|---|---|---|
<!-- disposition records: item_or_merge_level_decisions__decision_1 -->
<!-- disposition records: item_or_merge_level_decisions__decision_2 -->


## Unresolved disposition conflicts

None after checking Fu et al. 2013 Table 1 on 2026-11-26. That item has a source snapshot, R reader, analysis CSV, and exact public TSV; the old skip/missing-build references are historical.

## Decision history

<!-- disposition records: decision_history__history_paragraph_1 -->
| date | decision |
|---|---|
<!-- disposition records: decision_history__history_row_1 -->

<!-- disposition records: decision_history__history_paragraph_2 -->
