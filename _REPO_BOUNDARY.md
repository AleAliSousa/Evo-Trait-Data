# The public/private boundary

**Canonical definition of what belongs in which of the two repositories, updated 2026-09-05 and amended on
17 December 2026 (step 51c and step 53, both below).**
Section 7 (here) and `README__comparison_migration.md` (private) record *how* the split
happened on 2026-08-19; sections 1–6 define *where things go from now on*. Where they disagree,
sections 1–6 win.

**2026-09-05 rule change (corrected on 17 December 2026: see the step 53 amendment below; this paragraph is kept
as the record of that date): every check now lives in the restricted repo, regardless of whether its
inputs are public.** The earlier rule sent an all-public-input check beside what it audits, in the
public repo; that distinction is gone. No check/comparison folder belongs in the public repo any
more, full stop — see section 3's placement table. This moved `__cerebellum_protocol_comparison`,
`__energetics_comparison`, `__flow_comparison`, and five sensory-paper `comparison/` folders
(`Heffner_Heffner_1992_a`, `Heffner_etal_2020`, `Koay_etal_1998`, `Kirk_Kay_2004`,
`Veilleux_Kirk_2014`) into `restricted_checks/`, and retroactively resolves open question 1 below:
the "six publishable audits" question is moot, because publishability of the inputs no longer
decides where a check lives.

**Amendment, step 51c (17 December 2026): passive checks of public files may live in the public
`_checks/`.** A check that only reads files of this repository and writes nothing but its own report
(see `_checks/README.md`) may live in this repository's `_checks/`; every other check stays in the
restricted repo, as above. When `____TODO/` was split by role, the owner decided that its eight figure and
text snapshot verifiers (`_checks/verify_figure_*.py`, `_checks/verify_text_snapshot_audit.py`) and the new
`_checks/check_audit_chain.py` stay in the public `_checks/`. Some of those verifiers also read private
source files, only through `evom1_source_file(...)` (invariant I2). Their command-line report writing is
planned to become opt-in in a later step. The folder they audit is now
`_audits/figure_snapshot_2026-12/` (formerly `____TODO/`; `_audits/README.md`). The `____TODO/` named in the 2026-09-05
addendum in section 7 is a dated record of the folder as it then was.

**Amendment, step 53 (17 December 2026): the comparison rule, as the owner stated it.** The sentence of
2026-09-05 above, "No check/comparison folder belongs in the public repo any more, full stop", said more than was
meant. The owner's statement of 17 December 2026 is the rule from now on:

1. Unpublished data is not compared in public. That was the purpose of the rule.
2. A comparison within one paper is done in this, the main repository, beside the item.
3. A comparison between different papers whose inputs are all published is wanted in public, through a standard
   pipeline. That pipeline does not exist yet. Until it exists, such a comparison stays in the restricted
   repository (the owner's answer of the same day).
4. A check goes where its most restricted input is (invariant I1, unchanged).

Section 3's placement table, invariant I4 and open question 1 in section 6 carry the amended text. For a
comparison within one paper this also replaces "every other check stays in the restricted repo" in the step 51c
amendment above. No file was moved by this amendment: the moves of 2026-08-19 and 2026-09-05 stand, and the
paragraphs that record them (the 2026-09-05 note above and section 7) are kept as written.

---

## 1. The two repositories

The names differ by one letter. That is the single most common source of a broken path, so both are
spelled out here and nowhere else should be trusted from memory.

| | public | private |
|---|---|---|
| folder | `Evo-Trait-Data` — **Trait**, singular | `Evo-Trait-Data-restricted` — **Trait**, singular |
| remote | `github.com/AleAliSousa/Evo-Trait-Data` (public) | `github.com/AleAliSousa/Evo-Trait-Data-restricted` (private) |
| in the owner's setup (one layout, not a rule) | `…/OneDrive-AllenInstitute/Evo-Trait-Data` | `…/OneDrive-AllenInstitute/Evo-Trait-Data-restricted` |
| recognised by | `_PUBLIC_ROOT.md` at its root | `_paths.R` at its root |
| found from the other side by | `_paths.R` → `evom1_repo()`, override `EVOM1_REPO` | `_helpers/restricted_data.R` → `evom1_restricted()`, override `EVOM1_RESTRICTED` |
| sweep runner | `_run_all_scripts_v2.R` | `run_all_restricted_checks.R` |

The repositories sit side by side in `OneDrive-AllenInstitute/` (`Evo-Trait-Data`, `Evo-Trait-Data-restricted`,
`Evo-Trait-Data-sources`, `Evo-Trait-Data-large`, `TraitExplorer`). Both resolvers look for the sibling folder
and nowhere else; if your layout differs, set both variables in `~/.Renviron` rather than editing either resolver:

```
EVOM1_REPO=/Users/<you>/…/OneDrive-AllenInstitute/Evo-Trait-Data
EVOM1_RESTRICTED=/Users/<you>/…/OneDrive-AllenInstitute/Evo-Trait-Data-restricted
```

## 2. What each repository is for

**Public — the build.** Every step from a frozen source snapshot to a citable public table, plus the
registry and keys that name them. Its contents are, by construction, publishable: a reader can follow
any value from the public TSV back to its source table, figure or passage.

**Private — the evidence that cannot be published.** Two kinds: checks whose inputs are not public,
and source data that is not ours to release. Nothing here is needed to *rebuild* the public data; it
is needed to *trust* it.

### The one test

> Could this file be pushed to a public GitHub repository today, without asking anyone's permission?

**Yes** → public repo. **No** → private repo. **Not sure** → private repo, and record the open
question as a row in `_triage_comparison_inputs.csv` so the doubt is visible rather than forgotten.

Note what the test is *not* about: file size, tidiness, or whether the work is finished. A messy
half-built public table belongs in the public repo. A beautifully finished audit of someone's
unpublished spreadsheet does not.

## 3. Placement, by kind of artefact

| artefact | repo | path |
|---|---|---|
| frozen representation of publishable evidence from a table, figure or text, including a source-native data file | public | `<Paper>/` |
| reader / build script | public | `<Paper>/<Paper>_<Item>.R` |
| analysis CSV | public | `<Paper>/<Paper>_<Item>.csv` |
| DOI-coded public TSV | public | `__Public/comparative-data/<encoded>_<item>.tsv` |
| definitions file, item README | public | `<Paper>/reference_tables/<Item name>_definitions.csv` and `<Paper>/<Item name>.README.md` (naming guide: `_skills/build-dataset-item/references/__HOWTO_name_an_item.md`) |
| registry record (citation → item → filename; one file per item since step 52) | public | `<item directory>/reference_tables/<stem>_registry.csv`. The two registry workbooks and `_checks/registry_snapshot.csv` left the repository in step 52c; `_tools/registry/assemble_registry.py --export` writes a workbook to read, `__Registry_view.xlsx`, ignored by git (`_tools/registry/README.md`) |
| the compiled table and its outputs | public | `__compiled/` (the `__merging_<domain>/` folders no longer exist) |
| decision to skip, supersede, or exclude a source | public | `_SOURCE_DISPOSITION_REGISTER.md` (generated; the entries are the `*_disposition.csv` records and the notes in `_SOURCE_DISPOSITION/decision_history/`) |
| species / specimen / taxonomy keys | public | `_keys/` |
| **check, passive, of public files only** (reads this repository, writes only its own report; step 51c) | public | `_checks/` |
| **check or comparison within one paper, every input public** (step 53) | public | beside the item in `<Paper>/`: the item reader's own `table_checks`, and `<Paper>/internal_checks/` for a check across items of the paper (build HOWTO §7a and §7b) |
| **check or comparison within one paper, with an unpublished or otherwise restricted input** | private | `restricted_checks/<Paper>/comparison/` |
| **comparison between different papers, every input published** (step 53) | private until the standard public comparison pipeline exists; public after that, through the pipeline | `restricted_checks/_cross_table/<a>_vs_<b>/` for now |
| **comparison between different papers, with an unpublished or otherwise restricted input** | private | `restricted_checks/_cross_table/<a>_vs_<b>/` |
| source data that cannot be published | private | `unpublished_data/____Unpublished__<Set>/` |
| material being cleaned up before promotion | private | `_<name>_staging/` |
| sweep log, folder audit, cleanup manifest | either | `_checks/` of that repo |

A check's *result* is public even when the check is not: the paper's README in the public repo states
what the audit found ("verified against the comparison CSV: 0 value mismatches"), and the script and
report that produced it live privately. That asymmetry is deliberate — the claim is citable, the
working material stays where it is allowed to be.

## 4. Four invariants

**I1 — A check goes where its most restricted input is.** One unpublishable input makes the whole
comparison unpublishable, however published the other inputs are. This is the rule that decides the
hard cases; the placement table above is just its consequences.

**I2 — Exactly two reads cross the boundary, each through one helper.** A public build may read
`unpublished_data/` of the restricted repository, and only through `_helpers/restricted_data.R`
(`evom1_restricted_file(...)`), never a hardcoded path. Since step 42 a public script may also read the
publisher-origin source files of the private source repository `Evo-Trait-Data-sources`, and only through
ONE helper: `evom1_source_file(paper, name)` in `_helpers/source_files.R` (R) or its Python twin
`_helpers/sources_root.py`, never a hardcoded path and never the sources root directly. The served route
(`__compiled/`) and the apps never read either root: a build with every publisher file removed is
byte-identical. No public script may read anything under `restricted_checks/`. Currently **no** build crosses
into the restricted repository: the one that did, `DosSantos_etal_2020/DosSantos_etal_2020_unpublished.R`, moved
to the private repo on 2026-11-21 when the cell-counts merge returned to the published Table 1.

**I3 — Nothing private writes into the public repo.** Private checks read the public data and write
their reports next to themselves. A private script that needs to change a public file is a request for
a public commit, not a write.

**I4 — The shared folder names are names, not content.** 42 paper folders exist in both repos under
the same name. The public `<Paper>/` holds the build and, since the amendment of 17 December 2026 (step 53),
checks and comparisons within that paper whose inputs are all public. It never holds a comparison with
unpublished data, and it holds no comparison between different papers until the standard public pipeline
exists. The private `restricted_checks/<Paper>/` holds checks and their inputs and never a build artefact. If the same
CSV appears on both sides, one of them is wrong. *(Until 17 December 2026 the second sentence read: "The public
`<Paper>/` holds the build and never a `comparison/` folder".)*

**I5 — A derivative of a restricted source is not automatically publishable.** Each restricted source
carries a ReadMe in the private repo stating the conditions it was shared under. Read it before
publishing anything built from it. This is a permission question, not a technical one.

## 5. The repo root is not a scratch directory

The root of either repository holds only what this document and its README list. Anything else is an
accident, and accidents at the root get committed.

They arrive one of two ways. A script that writes to a **relative** path writes into the *runner's*
working directory, not its own — which is why both sweep runners now run each script with its own
folder as `cwd`, and print any new root-level entry when they finish. And an unrelated R session
whose `cwd` happens to be a repo root will leave its own debris there: on 2026-08-19,
`tools::testInstalledBasic()` / `testInstalledPackages()` deposited **74 files** (`reg-tests-*.pdf`,
`PS-*.ps`, `pdf-*.pdf`, `multicore*.Rout.fail`, `utils.tar*`, `pkg.utf8/`, …) in the private repo's
root, and they reached its first commit. Inventory in
`Evo-Trait-Data-restricted/_checks/junk_removed_20260819.csv`, and the resolution in
`_checks/PUSH_NOTE_20260819.md`.

Both `.gitignore` files now carry root-anchored patterns for that family of names, but note what that
does and does not do: **`.gitignore` has no effect on a file git already tracks.** It stops the next
accident; it does not clean up this one. Removing already-committed debris takes a `git rm` plus,
if it should never have been in the history at all, a rewrite of the commits that carry it.

If you run a package or R-installation check, `setwd()` to `/tmp` first. Neither repo root is a
working directory.

### Known extras at the root (inventory of step 50, 16 December 2026)

Entries at the root that this document did not list. Nothing was deleted or moved; each needs an owner decision (move, ignore or keep and name here).

| entry | what it is | size | suggested handling |
|---|---|---|---|
| `out/` | one file, `ecology_conflicts_pagel_vs_elton.csv` (Pagel vs EltonTraits ecology conflicts) | 12 KB | move to `_checks/` or ignore |
| `one-route-per-trait-plan.md` | plan of 22 Nov 2026 to retire the `__merging_*` folders (those folders no longer exist) | 12 KB | move to `____TODO/` (now `_audits/figure_snapshot_2026-12/`, renamed in step 51c) or the restricted repository |
| `repo-restructure-plan.md` | draft plan of 18 Nov 2026, "not scheduled" | 7 KB | move to `____TODO/` (now `_audits/figure_snapshot_2026-12/`, renamed in step 51c) or the restricted repository |
| `Püschel_etal_2026_sources_to_get (updated 2026-11-24).xlsx` | workbook of sources still to obtain (the restricted repository has `restricted_checks/Püschel_etal_2026/`) | 69 KB | move to `____TODO/` (now `_audits/figure_snapshot_2026-12/`, renamed in step 51c) or the restricted repository |
| `__Finder/` | data-discovery Shiny app (README, `app.R`, `data/`; only the coverage tab is built; spec in `_APP_PLAN.md`) | 6 files, 4.7 MB | keep and list as a second app, or move |
| `_audits/` | records of the figure and snapshot audits, formerly `____TODO/` (split by role in step 51c, 17 December 2026): the 733 records (ledgers, hash-checked captures, retrieval logs, hand-off notes) are in `_audits/figure_snapshot_2026-12/`; the verifiers (`verify_figure_*.py`, `verify_text_snapshot_audit.py`) moved to `_checks/`, the five audit tools to `_tools/`, the two libraries to `_helpers/` (the owner's to-do notes and seven dated audit records had moved to the private repository in step 51b) | 733 files in `_audits/figure_snapshot_2026-12/`, 15 scripts | kept: new name, same content; see `_audits/README.md` |
| `_other_sources_metab_correlates_candidates/` | one CSV of literature candidates | 87 KB | move to `____TODO/` (now `_audits/figure_snapshot_2026-12/`, renamed in step 51c) |

Also at the root and not examined in step 50: `____EvoTrait_Table/`, `__ShinyApp_moved/` (the forwarding page of the old app address), `_run_all_scripts.sh`, `_run_all_scripts_v3.py`, `_COMMON_CALCULATIONS.md`, `_DATAPOINT_PROVENANCE_PLAN.md`, `_UNCLASSIFIED_VARIABLES_SUMMARY.md`. Added by step 50: `licenses/` (the ENIGMA BSD-3-Clause notice, `ENIGMA_BSD-3-Clause.txt`; `THIRD_PARTY.md` table D refers to it).

## 6. Open questions this boundary does not yet settle

These are live ambiguities, not rules. Each needs a decision; none should be resolved by guessing.

1. **REOPENED 2026-12-17 (step 53) — the six publishable audits.** The amendment of 17 December 2026 makes the
   publishability of a check's inputs decide again where the check lives. For `Baron_etal_1996`, `Kazu_etal_2015`,
   `Lewitus_etal_2014`, `Smaers_etal_2011`, `Turner_etal_2016` and `deSousa_etal_2009` the question is therefore
   open again, in this form: an audit within one paper whose inputs are all public belongs in this repository
   beside the item; an audit that compares different papers stays in `restricted_checks/` until the standard
   public pipeline exists. Which of the six is which has not been examined, and step 53 moved nothing. The same
   holds for `Baron_etal_1996_overlap_taxonomy_audit.R`, described below: it is no longer settled that its audit
   output belongs in `restricted_checks/Baron_etal_1996/`. Each case needs a human decision.

   *Record of 2026-09-05, kept as written:* **RESOLVED (moot) 2026-09-05 — the six publishable audits.** Publishability of a check's inputs
   no longer decides where it lives (see the 2026-09-05 rule change at the top of this file); every
   check stays in `restricted_checks/`, so `Baron_etal_1996`, `Kazu_etal_2015`, `Lewitus_etal_2014`,
   `Smaers_etal_2011`, `Turner_etal_2016`, `deSousa_etal_2009` are correctly where they already sat
   and there is nothing to move. **New open item found while applying that rule:**
   `Baron_etal_1996_overlap_taxonomy_audit.R` still sits in the public `Baron_etal_1996/` folder (not
   a `comparison/` folder, so it wasn't caught by the 2026-09-05 sweep) and does double duty: it
   writes `Baron_etal_1996_taxonomy_crosswalk.csv` (a build input the merge may consume) alongside
   `Baron_etal_1996_overlap_audit.csv`/`_species_overlap_audit.csv` (audit reports, all-public-input,
   which under the new rule belong in `restricted_checks/Baron_etal_1996/`). Needs a human decision
   on whether to split the script (crosswalk stays public, audit output moves) or move it whole and
   have the merge read the crosswalk across the boundary via `_helpers/restricted_data.R`.

2. **`__merging_<domain>/checks/` does not exist.** Both migration READMEs name it as the home for
   public cross-source checks, but no such folder is present; in practice the DeCasien comparisons sit
   directly in `__merging_volumes/` and the energetics checks in `__energetics_comparison/`. Either
   create the folders or amend the rule to "beside the merge".

3. **`output/` in the private repo is undefined.** Its one occupant,
   `output/bush_allman_v1_comparison/`, tests Bush & Allman 2004b Table 1 against the unpublished
   Wisconsin workbook and Frahm 1984 — by I1 and the cross-publication rule that is
   `restricted_checks/_cross_table/BushAllman_2004b_vs_Wisconsin_unpublished/`. It landed at
   `output/` because the script was pasted into a session whose `cwd` was the repo root. Move it and
   `output/` stops existing as a concept.

4. **`checks/` and `_checks/` both exist in the public repo**, one letter apart. `checks/` holds two
   empty directories and is untracked; `_checks/` is the real one. Fold and delete.

5. **`SFI dataset/` in the private repo** (OCR QC pages, strips, and reviewer JSON) predates the
   split and is unrelated to it. It needs the one test applied and a home named.

### Resolved since the migration

- **Specimen registry boundary (resolved 2026-08-20).** Public, citable specimen identity and
  taxonomy now live in `_keys/specimen_crosswalk/`; restricted collection records, source material,
  full notes, and the pre-split archive live in the private repo's `specimen_registry/`. The public
  `SPECIMEN_INFORMATION_BOUNDARY.md` and `split_manifest_2026-08-19.csv` record the per-file split.

## 7. History of the split

*A migration record, not a rule book. Sections 1–6 define where a new file belongs; where this
section disagrees with them, they win. This section was the standalone file
`__COMPARISON_MOVED.md` until it was merged here on 2026-10-08; its git history is under that name.*

**2026-08-19.** Every `<Paper>/comparison/` folder was moved out of this repository into the private
companion repo **`Evo-Trait-Data-restricted`** — note the singular *Trait*; on this machine it sits
at `…/OneDrive-AllenInstitute/Evo-Trait-Data-restricted`, beside this repo
— under `restricted_checks/<Paper>/comparison/`. 43 folders, 214 files.

**Why.** This repository is public. The comparison folders held working QA material that was never
meant to be published: hand-digitised copies of other people's printed tables, author-supplied
spreadsheets, and in a few cases unpublished data belonging to other researchers.

**What this repo keeps.** The build chain is complete: frozen source → `.R` → analysis CSV →
DOI-coded public TSV → `definitions.csv` → README. Each paper's README still states what its audit
found (for example "verified against the comparison CSV: 0 value mismatches"); the script and report
that produced that statement now live in the private repo.

The post-migration dependency audit found three aggregate/check scripts that had treated comparison copies
as build inputs. They now read the equivalent canonical public tables instead:
`__flow_comparison/Seymour_Boyer_flow_combined.R` reads
`Boyer_Harrington_2019/Boyer_Harrington_2019_SOMTableS6.csv`, and
`__energetics_comparison/energetics_comparison.R` reads
`Kaufman__2004/Kaufman__2004_TableA15.csv`. In addition,
`__energetics_comparison/heiss_wholebrain_check.R` now reads the published whole-brain benchmark
directly from `Karbowski__2007/Karbowski__2007_TableS2.csv`. The two output-producing scripts were
run after the change and reproduced their prior outputs byte-for-byte; the console-only Heiss check
reproduced the same 0.31 µmol/g/min and 428.55 µmol/min benchmark values. Remaining mentions of the
old paths are historical README/code comments or private-audit pointers, not public build reads.

**Where to look for the evidence.** `Evo-Trait-Data-restricted/README__comparison_migration.md`
explains how the audits run now (`_paths.R`, `EVOM1_REPO`), and `MIGRATED_INDEX.csv` there lists all
214 moved files with their SHA-256.

**History.** 195 of the 216 files had already been committed here, so they remain reachable in this
repository's git history; the move only keeps them out of future commits. Whether to rewrite history
is an open decision, recorded in the private repo's migration README.

Two repository-level leftovers were found outside the paper `comparison/` folders. The obsolete
`_tools/mirror_new_comparisons.py` sandbox mirror was removed because its canonical R checks are in
the private repo. `_checks/check_Zilles_Rehkämper_1988_provenance.R` and its generated report depend
on the restricted comparison CSVs; they moved together to
`restricted_checks/_cross_table/Zilles_Rehkämper_1988_provenance/` and were removed here.
*(Retired in the private repo on 2026-08-20. What the audit established — that a `Pongo` value in a
pre-1988 formatted CSV traces back to Zilles & Rehkämper 1988 — now lives in
`Zilles_Rehkämper_1988/Zilles_Rehkämper_1988_Table12-2.README.md`, so no paper README points at
the deleted report.)*

**Restricted *source* files, not just checks.** A few sources cannot live here either — data another
researcher supplied privately. Those sit in the private repo under `unpublished_data/`, and the build
that needs one reaches it through **`_helpers/restricted_data.R`** (`evom1_restricted_file(...)`), which
resolves the private repo from `EVOM1_RESTRICTED` or the default layout and stops with an explanatory
message if it is not mounted. Current cases: Carol MacLeod's neocortex workbooks, and the Dos Santos
et al. 2020 authors' microglia spreadsheet. Since 2026-11-21 nothing public reads the latter: the merge
uses the published Table 1 with errata found from the publication itself, and both the table built
from the spreadsheet and the check against it live in the private repo's `restricted_checks/_cross_table/`.
Two individual values from the spreadsheet are public by curator decision, each named as such: the
cortex total cells of two primates, as proposed values in `DosSantos_etal_2020_errata.csv` (E007, E008).

### 2026-09-05 addendum: repair after a manual move, and a boundary-rule change

The standalone record `__COMPARISON_MOVED.md` (now this section), `____TODO/`, the four public
specimen notes under `_keys/specimen_crosswalk/`, and three top-level cross-publication checks
(`__cerebellum_protocol_comparison`, `__energetics_comparison`, `__flow_comparison`) were moved by
hand into `Evo-Trait-Data-restricted`, alongside a correct move/rename of
`____Sensory_audiovisual` to `unpublished_data/____Unpublished__Sensory_audiovisual/`. That record,
`____TODO/`, and the public specimen notes have been moved back here, since none of them are checks.
Separately, the user changed the check-placement rule: **every check now lives in the restricted
repo regardless of whether its inputs are public** (see the rule-change note at the top of this file
and section 3). Under that rule the three cross-publication checks above stay in the restricted repo
(their path resolution was broken by the move and has been fixed there), and five more public
`comparison/` folders — `Heffner_Heffner_1992_a`, `Heffner_etal_2020`, `Koay_etal_1998`,
`Kirk_Kay_2004`, `Veilleux_Kirk_2014` — moved into `restricted_checks/` alongside them. Two of those
needed live-code fixes rather than a plain move: `Heffner_Heffner_1992_a`'s comparison script was
rewired to resolve the public repo via `_paths.R` and the restricted input via its new
`unpublished_data/____Unpublished__Sensory_audiovisual/` path; `Heffner_etal_2020_Figure3_mirror.py`
had its restricted-input check extracted into a new standalone script in the restricted repo,
leaving only the public build behind. A genuine data-loss bug was also found and fixed in passing:
12 real (non-placeholder) files were left behind under a stale
`unpublished_data/____Sensory_audiovisual/` during the rename to
`____Unpublished__Sensory_audiovisual/`; they were recovered and moved into the correctly-named
tree. One further boundary item was flagged but not resolved:
`Baron_etal_1996_overlap_taxonomy_audit.R` (public repo) writes both a build-relevant crosswalk CSV
and an audit-report CSV from one script — see section 6, item 1.

### 2026-12-17 addendum: the comparison rule corrected (step 53)

On 17 December 2026 the owner corrected the rule recorded in the 2026-09-05 addendum above ("every check now
lives in the restricted repo regardless of whether its inputs are public"). The purpose had been that unpublished
data is not compared in public. From this date: a comparison within one paper is done in this repository beside
the item; a comparison between different papers with published inputs is wanted in public through a standard
pipeline, and stays in the restricted repository until that pipeline exists; a check goes where its most
restricted input is (I1, unchanged). The header, section 3, I4 and section 6 item 1 carry the amended text.
Nothing was moved: the folders moved on 2026-08-19 and 2026-09-05 remain in `restricted_checks/`, and the text of
this section above this addendum is unchanged.

---

## 8. Publisher sources (step 42)

Added 2026-12-11 (owner's decisions of 11 December 2026). Publisher-origin files are not kept in this public
repository; they live in the private repository `Evo-Trait-Data-sources`.

**What leaves.** Every publisher-origin file: article and book PDFs, publisher supplements, journal full texts,
web captures and the EBRAINS downloads whose licence is not recorded as open (the
non-commercial / no-derivatives deposits of Dickscheid et al. 2021, Palomero-Gallagher et al. and Hansen et al. 2022,
and every file without licence evidence in this repository's own records). The Ecological Archives data papers
are not in this list (see "What stays"). The register of what left is
`_SOURCE_DISPOSITION/private_source_register.csv` (path, bytes, sha256, tier); there are no per-folder pointer
files. A public sentence that became false says: "held in the private source repository: <relative path>".

**What stays.**
- the frozen inputs of the items (born-digital snapshots, registered supplements and the other source-native
  data files that an item reader opens as its frozen input);
- open-repository deposits with a recorded identifier (their licence line is added later);
- the Ecological Archives data papers (Ernest 2003, Jones 2009 = PanTHERIA, Myhrvold 2015 = Amniote, Wilman 2014). The owner decided in
  step 48 that Amniote and PanTHERIA stay public as "licence unconfirmed"; `THIRD_PARTY.md` table C records the facts found and lists Ernest 2003
  and Wilman 2014 with the same status. Their frozen items and analysis files stay; the published whole-file download of Amniote
  (`Myhrvold_etal_2015/Data_Files/Amniote_Sparse_Table_Aug_2015.csv`) is held in the sources repository.

The Nowak 1999 page transcriptions no longer stay public: section "Verbatim published text (step 48)" below.

**Where.** A new private repository, plain Git, no LFS, same `<paper folder>/<file>` relative paths. Local folder
`~/Library/CloudStorage/OneDrive-AllenInstitute/Evo-Trait-Data-sources` (a sibling of the restricted
repository), marker file `_SOURCES_ROOT.md`, environment variable `EVOM1_SOURCES` (set it in `~/.Renviron` only if
the repository is not beside the others; Python scripts read only the shell environment, not `~/.Renviron`).

**The one-helper rule (I2).** A public script reads a source file only through `evom1_source_file(paper, name)`
(`_helpers/source_files.R`; Python: `_helpers/sources_root.py`). The helper returns the file in this tree if it is
there (so one script runs before and after the move, and for the frozen inputs that stay) and otherwise the file in
the sources root. If neither has it, the script stops with a message that begins `PRIVATE SOURCE NOT MOUNTED:
<paper>/<name>`; `_run_all_scripts_v2.R` logs such a script as SKIPPED, not FAILED. A snapshot maker that needs the
PDF therefore stops cleanly where the private repository is absent. The route and the apps never call the helper,
and a script never builds a path into the sources root by hand. Directory trees of downloads
(`evom1_source_dir`) and listings by file-name pattern (`evom1_source_list`, Python `evom1_source_glob`) go through
the same helper file.

## Verbatim published text (step 48)

Added 2026-12-15 (owner's decisions of 15 December 2026). Text printed in a publication and copied word for word is private too:
the Nowak 1999 page transcriptions (`Nowak__1999/_capture_transcriptions/`) and Literature Cited pages
(`Nowak__1999/_references/lit_cited_*`), the unredacted Nowak snapshots, the Hayssen `line_verbatim` lines, the other source-wording
columns, the publisher figure crops and the publisher-style supplements. They are held in `Evo-Trait-Data-sources` at the same
relative path, with tier `T4_verbatim_text` in its `MANIFEST.csv`. `MANIFEST.csv` is a generated file (step 52b). The owner's build
writes it from the files of the sources repository and from the two public registers `_SOURCE_DISPOSITION/private_source_register.csv`
and `_SOURCE_DISPOSITION/verbatim_redaction_register.csv`. Nobody edits it by hand.

- Files that leave without a replacement (the transcriptions, the Literature Cited pages, the figure crops, the supplements) are
  listed in `_SOURCE_DISPOSITION/private_source_register.csv`; each Nowak page has one line in `Nowak__1999/VERBATIM_INDEX.csv`.
- Files that must keep their rows and keys here stay as **redacted twins**: every redacted cell is `sha256:<16 hex>` (the Nowak
  snapshots add `|private:<path>#<key>`), page references, keys, values and every other column unchanged.
  `_SOURCE_DISPOSITION/verbatim_redaction_register.csv` lists each twin with the sha256 of the private and the public file. A twin is
  always generated from the private file; never edit one by hand. Since step 52b the register is generated from per-item pieces
  (`<item directory>/reference_tables/<stem>_redaction.csv`) by `_tools/registry/assemble_redaction_register.py`; it is never
  edited by hand.
- A script that needs the text calls `evom1_verbatim_file(paper, name)` (`_helpers/source_files.R`; Python `_helpers/sources_root.py`):
  the sources root first, and a redacted twin is never returned. Without the sources root it stops with
  `PRIVATE SOURCE NOT MOUNTED: <paper>/<name>` and the sweep logs it SKIPPED. The 78 Nowak genus readers read their snapshot this way.
  Scripts that only pass a wording column through (Hayssen order scripts, item readers) run on the twin and write the redacted form.
- `_checks/check_no_publisher_files.py`: R9 (a twin has the registered sha256), R10 (a registered redacted column holds only
  tokens), R11 (no Nowak transcription or Literature Cited file is tracked or addable); `--private DIR` also verifies the private copies.
- The item registry (main table) (the `Hayssen_etal_1993_*` rows) and `__ReadMeAddON.xlsx` (the `Nowak_1999_*` rows) hold item names and file types,
  not the text; their rows point to the register above (the workbooks themselves are not edited by this step).
  Since step 52 (17 December 2026) these rows are kept as per-item registry records with the same cells; since step 52c the two
  workbooks are no longer in the repository (`_tools/registry/README.md`).
- `EVOM1_SOURCES`: R reads `~/.Renviron`; Python scripts read only the shell environment (export it in `~/.zshrc` too). Neither is
  needed while `Evo-Trait-Data-sources` sits beside this repository.

## Where to look next

- Section 7 above — what moved on 2026-08-19, and the git-history caveat
- `_skills/build-dataset-item/references/__HOWTO_build_a_dataset_file.md` — the per-folder build procedure
- `_skills/build-dataset-item/references/__HOWTO_name_an_item.md` — the naming guide (names of paper folders, items and files)
- `_SOURCE_DISPOSITION_REGISTER.md` — which sources are skipped, superseded, or excluded, and why (generated; the entries are the
  `*_disposition.csv` records and the notes in `_SOURCE_DISPOSITION/decision_history/`)
- `_helpers/restricted_data.R` — the sanctioned read of the restricted repository; `_helpers/source_files.R` and
  `_helpers/sources_root.py` — the sanctioned read of the private source repository (section 8)
- private `README__comparison_migration.md` — the migration record and the triage table
- private `_triage_comparison_inputs.csv` — publishable vs restricted, per folder
