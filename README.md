# Evo-Trait-Data

Public source, build and merged-data repository of Evo-Trait-Data.

Evo-Trait-Data supplies the organism- and structure-level context for cross-species cell-type, regulatory and genomic work: brain and
body mass, structure volumes, neuron and glia counts, cortical layout, life history, sensory abilities, behaviour and more, with the
published source of every value. It started as the trait resource of the cross-species primary motor cortex (M1) project and now serves
RegX Evo, the group of the Evo M1, Evo V1 and Evo EC projects, and any mammalian comparative brain study, including the species of the
genomics cohort. Named species cohorts (Evo M1, Evo V1, Evo EC, HMBA and the 298-species Genomes cohort) show which traits exist for
the species a project works on.

* **Start here:** [`_README.md`](_README.md) (how a paper folder is organised: source, frozen representation, analysis CSV/TSV),
  [`AGENTS.md`](AGENTS.md) (conventions), `__ReadMe.xlsx` (the dataset registry, as a generated view: an item is registered by its
  record file, see [`_tools/registry/README.md`](_tools/registry/README.md)), [`_REPO_BOUNDARY.md`](_REPO_BOUNDARY.md)
  (what belongs in which repository).
* **The served table:** `__compiled/compiled_long.csv.gz` (one row per served value) with its data points, vocabulary and species registers,
  built by `__compiled/build_compiled.R` from `__compiled/item_columns.csv`.
* **Apps** (they read the table from this repository on GitHub):
  [Evo-Trait-Data app](https://alealisousa.shinyapps.io/evo-trait-data/) (`__ShinyApp/`) and
  [TraitExplorer](https://alealisousa.shinyapps.io/TraitExplorer/) (separate repository `TraitExplorer`).

## Sister repositories and folders

All sit side by side in one parent folder; scripts find each other by that layout (environment variables `EVOM1_*` override it).

| folder | content | visibility |
|---|---|---|
| `Evo-Trait-Data` | this repository | public |
| `Evo-Trait-Data-restricted` | private comparison evidence and unpublished source material | private |
| `Evo-Trait-Data-sources` | publisher-origin files (articles, supplements, as-taken downloads) under the same `<paper folder>/<file>` paths; `_SOURCE_DISPOSITION/private_source_register.csv` lists every file with its size and SHA-256 | private |
| `Evo-Trait-Data-large` | large files that do not belong in Git | local |
| `TraitExplorer` | the TraitExplorer app | public |

## History

This repository was started on 13 December 2026 with a fresh history. The earlier history (September 2023 to December 2026) is kept in a
private archive. Credit for that work is listed in [`CONTRIBUTORS.md`](CONTRIBUTORS.md). Terms of use: see [`LICENSING.md`](LICENSING.md).

## Licence

The code (scripts and apps) is under the MIT licence: see [`LICENSE`](LICENSE). Our compilation of the data (selection, arrangement, identifiers,
harmonisation, notes, registers, keys, own replots, documentation) is under CC BY 4.0: see [`LICENSE-data`](LICENSE-data). Values, tables, files and
text taken from published papers, books, databases and open deposits keep their own licence and copyright and are not licensed by this project;
[`THIRD_PARTY.md`](THIRD_PARTY.md) lists them with what is recorded about each licence, and says which are non-commercial, share-alike or
no-derivatives (outside CC BY) and which are unconfirmed. Book text (Nowak 1999, Hayssen et al. 1993) and other source wording is not in this
repository; the redacted copies hold sha256 tokens (see [`LICENSING.md`](LICENSING.md)). If you reuse a value, cite its original source.
How to cite and an attribution example: [`LICENSING.md`](LICENSING.md) and [`CITATION.cff`](CITATION.cff).
