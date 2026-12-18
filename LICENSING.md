# Licensing and terms of use

Evo-Trait-Data uses three kinds of terms. The first two are ours to grant; the third belongs to the original sources.

| what | licence | file |
|---|---|---|
| code: R, Python and shell scripts, the Shiny apps (`__ShinyApp/`, and the TraitExplorer repository) | MIT (SPDX `MIT`), Copyright (c) 2026 Alexandra A. de Sousa and contributors | [`LICENSE`](LICENSE) |
| our compilation of the data: the selection and arrangement of the compiled tables, identifiers, harmonisation of names, units and labels, notes, keys, registers, vocabularies, crosswalks, definitions, registry rows, provenance records, own digitisations and replots, quality-control notes, documentation text | Creative Commons Attribution 4.0 International (SPDX `CC-BY-4.0`) | [`LICENSE-data`](LICENSE-data) |
| third-party content: values, tables, figures, text and files taken from published papers, books, databases and open deposits | the licence and copyright of each source, not granted by this project | [`THIRD_PARTY.md`](THIRD_PARTY.md) |

## What the data licence covers and what it leaves out

CC BY 4.0 covers what the project wrote or built: the selection and arrangement of the compiled tables, the species, trait and source
identifiers, the harmonisation of names, units and labels, the vocabularies and crosswalks, the definitions, the registers, our digitisations
and replots of published figures, the quality-control notes, the provenance records and the documentation.

It does not cover the following, which stay under the terms of their sources:

1. Values, tables, figures, text and files that come from published papers, books and databases. A value we transcribed from a paper is
   the original authors' result; we claim no rights in the number itself, and you must cite the original source when you reuse it.
2. Datasets and files of other authors that sit in this repository (open deposits on Dryad, Zenodo, figshare, OSF, GitHub, EBRAINS,
   Ecological Archives and similar, and the database downloads). `THIRD_PARTY.md` lists each one with what this repository records about its
   licence. Three groups are kept apart there: sources recorded as non-commercial, share-alike or no-derivatives (for example the Hansen
   et al. 2022 and Dickscheid et al. 2021 data, the EBRAINS series, and the article tables of Ferrell et al., Sheridan et al. and de Jager et al.),
   which cannot be reused under CC BY; sources whose licence is unconfirmed, for which this project grants nothing; and the one source whose
   licence is stated on a primary page (the Upham et al. 2019 mammal trees, CC0 1.0 on the Dryad dataset page).
3. Frozen copies of published material: files named `*_snapshot.*` and copies of published tables with their layout and footnotes.
4. Files that carry their own licence text, such as `Heuer_etal_2023/LICENSE.author-repository.txt` (Apache-2.0, the authors' repository).

A file that mixes our curation with third-party values (for example a compiled table row) is under CC BY 4.0 for what we added and under
the source's terms for the value. When in doubt, follow the `Source` column back to the original and its licence. The compiled table as a
whole is therefore not "plain CC BY": for many rows the value comes from a dataset whose licence is unconfirmed.

## Source text is not in this repository

The book text of Nowak (1999), *Walker's Mammals of the World* (Johns Hopkins University Press), and of Hayssen et al. (1993), *Asdell's
Patterns of Mammalian Reproduction* (Cornell University Press), and other wording copied from publications, is not in this repository. It
is held in a private repository. Nothing in this repository licenses it, and third-party text is not licensed by this project.

What the public tree keeps instead, and how it is licensed:

1. Redacted twins. A file that has to keep its rows and keys here carries `sha256:<16 hex>` tokens in place of the withheld wording
   (the Nowak snapshots add a pointer to the private path). Page references, keys, extracted values and the other columns are unchanged.
   These files are our derivative records: CC BY 4.0 applies to what we added, not to any source wording that may still stand in them
   (for example clauses of a book inside a value column or a qualifier) and not to the withheld text.
2. The redaction register `_SOURCE_DISPOSITION/verbatim_redaction_register.csv` (one row per twin, with the sha256 of the private and the
   public file) and the Nowak index `Nowak__1999/VERBATIM_INDEX.csv` (one row per withheld page transcription) are part of the provenance of
   the data. They hold paths, sizes and hashes, no source text. The register is generated from per-item pieces
   (`<item directory>/reference_tables/<stem>_redaction.csv`) by `_tools/registry/assemble_redaction_register.py`; it is never
   edited by hand.
3. Extracted values with page references (for example the per-genus and per-order Nowak and Hayssen tables) are our extraction of facts from
   the book, with our own qualifiers and definitions; the licence statements above apply (our selection and notes yes, the original
   values and wording no).

## How to cite

Cite the dataset and, for any individual value, the original paper that reports it (the `Source` column and the paper folder's README give the citation).

    de Sousa, A. A. and contributors. Evo-Trait-Data: Comparative Brain-Trait Data. https://github.com/AleAliSousa/Evo-Trait-Data

[`CITATION.cff`](CITATION.cff) holds the machine-readable citation (GitHub shows it under "Cite this repository"). The record is prepared for
Zenodo (`.zenodo.json`); once a version DOI has been minted, cite the version DOI shown there.

## Attribution example

Plain language, for a figure or table made from this database:

    Data from Evo-Trait-Data (de Sousa, A. A. and contributors; https://github.com/AleAliSousa/Evo-Trait-Data; CC BY 4.0); individual values are from the original studies named in the Source column and must be cited with it.

For code: keep the MIT copyright line and the licence text with any copy or substantial portion of the code.

## History of this file

Copies and forks of this repository taken before the licence files were added carry no licence grant from this project, and neither does
the earlier history that is kept in a private archive. The licence files were added after the history was restarted on 13 December 2026
and the verbatim text was moved to the private repository (15 December 2026).

Questions about reuse: open an issue on this repository.
