# `_audits/` — records of audits

This folder holds the **records** of audit passes: ledgers, hash manifests, retrieval logs, hand-off notes and
byte-exact captures of files as they were before a pass. Records are evidence, not code: nothing in here is run.
Today it has one audit unit, [`figure_snapshot_2026-12/`](figure_snapshot_2026-12/) (733 files), the figure and
snapshot audit of November and December 2026.

## Former name: `____TODO/`

`figure_snapshot_2026-12/` was the repository-root folder `____TODO/` until step 51c (17 December 2026). The step
split that folder by role and renamed it. **Some older text still says `____TODO/`**: the eight hash-asserted
files listed below were not rewritten (a hash recorded elsewhere would no longer match), and a few historic mentions
name files that no longer exist. Read `____TODO/<name>` as `_audits/figure_snapshot_2026-12/<name>`, except the 15 scripts, which moved by role:

| was `____TODO/…` | is now |
|---|---|
| `verify_figure_temporal_ring.py` | `_checks/verify_figure_temporal_ring.py` |
| `verify_figure_infant_followup.py` | `_checks/verify_figure_infant_followup.py` |
| `verify_figure_matrix_format.py` | `_checks/verify_figure_matrix_format.py` |
| `verify_figure_metadata.py` | `_checks/verify_figure_metadata.py` |
| `verify_figure_supplement_followup.py` | `_checks/verify_figure_supplement_followup.py` |
| `verify_figure_wayback_followup.py` | `_checks/verify_figure_wayback_followup.py` |
| `verify_figure_snapshot_audit.py` | `_checks/verify_figure_snapshot_audit.py` |
| `verify_text_snapshot_audit.py` | `_checks/verify_text_snapshot_audit.py` |
| `standardize_figure_metadata.py` | `_tools/standardize_figure_metadata.py` |
| `audit_figure_metadata.py` | `_tools/audit_figure_metadata.py` |
| `build_figure_snapshot_audit_ledger.py` | `_tools/build_figure_snapshot_audit_ledger.py` |
| `check_figure_internal_arithmetic.py` | `_tools/check_figure_internal_arithmetic.py` |
| `check_figure_source_geometry.py` | `_tools/check_figure_source_geometry.py` |
| `figure_live_registry.py` | `_helpers/figure_live_registry.py` |
| `figure_source_review_history.py` | `_helpers/figure_source_review_history.py` |

The eight verifiers and `_checks/check_audit_chain.py` stay in the public `_checks/` by owner decision
(`_REPO_BOUNDARY.md`, amendment of step 51c); the tools are described in `_tools/README.md`, the libraries in
`_helpers/README.md`.

## What is in `figure_snapshot_2026-12/`

Root of the folder (71 records, the scripts having moved out):

| kind | files |
|---|---|
| Source retrieval logs, attempts and leads (`*_retrievals_*`, `*_leads_*`, `*_attempts_*`, `figure_source_*`, `figure_wayback_*`, `figure_remaining*`) | 22 |
| Hash manifests of inputs before a pass (`*_before_inputs.csv`, `*_unchanged_inputs.csv`, `figure_metadata_preexisting_inputs.json`, `figure_source_geometry_inputs.csv`) | 11 |
| Figure audit ledgers, format and arithmetic checks (`figure_snapshot_audit_ledger.csv`, `figure_*_ledger.csv`, `figure_matrix_format_*`, `figure_format_*`, `figure_internal_arithmetic_checks.csv`, `figure_source_geometry_checks.csv`, `figure_nonreplot_second_pass.csv`) | 9 |
| Verification reports written by the verifiers (`*_verification.json`) | 6 |
| Figure metadata indexes and review queues (`figure_metadata_*`) | 8 |
| Hand-off notes, plans and reviews (Markdown) | 9 |
| Text snapshot audit (`text_snapshot_*`: ledger, claim matrix, crosswalk, internal checks, output diff) and the table snapshot inventory (`table_snapshot_layout_inventory.csv`) | 6 |

`reference_captures/` (656 files) holds byte-exact copies of files as they were at the start of a pass; each
capture is recorded with its sha256 in a manifest, and no script edits one:

| capture | files |
|---|---|
| `reference_captures/ballesteros_strokes_2026-12-02/` | 15 |
| `reference_captures/bc_thesis_before/` | 13 |
| `reference_captures/chugani_unmatched_before/` | 12 |
| `reference_captures/figure_format_before/` | 192 |
| `reference_captures/figure_infant_before/` | 8 |
| `reference_captures/figure_metadata_before/` | 372 |
| `reference_captures/figure_registry_before_intake/` | 1 |
| `reference_captures/figure_temporal_ring_before/` | 11 |
| `reference_captures/heffner_provenance_2026-12-02/` | 9 |
| `reference_captures/koay_overlap_2026-12-02/` | 11 |
| `reference_captures/pet2014_before/` | 12 |

`reference_sources/` (6 files) holds the notes and review logs of the source retrievals; the retrieved publisher files
themselves are not published here (they are in the private sources repository):

| folder | files |
|---|---|
| `reference_sources/figure_infant_followup_2026-12-01/` | 1 |
| `reference_sources/figure_supplement_followup_2026-12-01/` | 3 |
| `reference_sources/heffner_wayback_2005/` | 2 |

## Files that were not rewritten

Eight files still say `____TODO/` in their cells, on purpose: each is hash-asserted by another file, or generated from
one that is. Moving the folder did not change their bytes, so every recorded hash still holds.

- `_audits/figure_snapshot_2026-12/figure_snapshot_audit_ledger.csv` (the live figure audit ledger) and its three captured copies
  `reference_captures/figure_metadata_before/368_figure_snapshot_audit_ledger.csv`,
  `reference_captures/figure_metadata_before/369_figure_source_geometry_inputs.csv` and
  `reference_captures/figure_temporal_ring_before/figure_snapshot_audit_ledger.csv`;
- `reference_captures/koay_overlap_2026-12-02/before/Koay_etal_1998_a/reference_tables/Koay_etal_1998_a_Figure7_wayback_reference.csv`
  and its live twin `Koay_etal_1998_a/reference_tables/Koay_etal_1998_a_Figure7_wayback_reference.csv`;
- `text_snapshot_claim_matrix.csv` (the redacted twin of a private file, registered in
  `_SOURCE_DISPOSITION/verbatim_redaction_register.csv`) and `_keys/figure_metadata.json` (generated from the ledger).

## Same relative path in the private repository

The private sources repository `Evo-Trait-Data-sources` holds 49 files of this audit (retrieved source files, captured
originals and the private original of the claim matrix) under the **same relative path** as here (`_audits/figure_snapshot_2026-12/reference_sources/…`,
`_audits/figure_snapshot_2026-12/reference_captures/…`, `_audits/figure_snapshot_2026-12/text_snapshot_claim_matrix.csv`). The contract of `_helpers/sources_root.py`
(`evom1_source_file(paper, name)`: the file in this tree wins, else `<sources root>/<paper>/<name>`) and the rows of
`_SOURCE_DISPOSITION/private_source_register.csv` rely on it: a move or a rename of this folder is a change of both
repositories, made in the same step.

## Checking the chain

`python3 _checks/check_audit_chain.py` pairs every sha256 cell of the CSV and JSON records here with the path cell of its
row and compares it with the file now at that path. It is read-only and compares the counts with the baseline measured
when the folder was split (`_checks/README.md`).
