# Myhrvold et al. 2015 — Amniote life-history database

Myhrvold, N. P., Baldridge, E., Chan, B., Sivam, D., Freeman, D. L., & Ernest, S. K. M. (2015). An amniote life-history database to perform comparative analyses with birds, mammals, and reptiles. *Ecology* 96(11), 3109. https://doi.org/10.1890/15-0846R.1 (Ecological Archives E096-269)

## Items
Since 3 Dec 2026, three of the database's tables are built as one item per class. As single items their files were 32–73 MiB, over the 25 MiB kept in Git (`AGENTS.md`, "File size and GitHub"). Class is how the paper itself groups the data (its supplementary tables are per class). In the sparse table, birds are split again, into perching birds (Passeriformes) and all other bird orders, because all birds together would still be 33.7 MiB. Each new item holds exactly the single item's rows for its part, in the same order.

| Table | Items | Frozen source | README |
|---|---|---|---|
| values, each with its reference (`Amniote_Database_Aug_2015.csv` + `Amniote_Database_References_Aug_2015.csv`) | `Myhrvold_etal_2015_AmnioteDatabaseAug2015Aves`, `…Mammalia`, `…Reptilia` | the two snapshots below, shared | `Myhrvold_etal_2015_AmnioteDatabaseAug2015.README.md` |
| per-cell references (`Amniote_Database_References_Aug_2015.csv`) | `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015Aves`, `…Mammalia`, `…Reptilia` | `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015_snapshot.csv`, shared | `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.README.md` |
| literature records (`Amniote_Sparse_Table_Aug_2015.csv`) | `Myhrvold_etal_2015_AmnioteSparseTableAug2015AvesNonPasseriformes`, `…AvesPasseriformes`, `…Mammalia`, `…Reptilia` | `<Item name>_snapshot.csv`: four parts of the published file | `Myhrvold_etal_2015_AmnioteSparseTableAug2015.README.md` |
| record counts and ranges (`Amniote_Range_Count_Aug_2015.csv`) | `Myhrvold_etal_2015_AmnioteRangeCountAug2015.csv` (unchanged; 19.3 MiB) | its snapshot | its README |

The value snapshots are `Myhrvold_etal_2015_AmnioteDatabaseAug2015_snapshot.csv` and `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015_snapshot.csv` (4.5 and 14.1 MiB). Each class item reads the rows of its class.

Who reads which item:
- Nothing reads the ten class items now. `__merging_life_history` and `__merging_supplementary`, which once read the value item for mammals (`Myhrvold_etal_2015_AmnioteDatabaseAug2015Mammalia`), no longer exist; no route file lists a class item (`__compiled/item_columns.csv` has only `Myhrvold_etal_2015_cell_references`).
- `_keys/build_species_taxonomy.py` reads the public TSV of the Database table, `__Public/comparative-data/10.1890%2F15-0846r.1_AmnioteDatabaseAug2015.tsv` (the same rows as the three Database class items; see "Status on 14 Dec 2026").
- `_keys/same_data.R` reads the cell-reference parts in `reference_tables/` (unchanged).

## Size of each item
Rows and size of each analysis CSV, counted from the single items' files on 3 Dec 2026. Each public TSV is the same size as its CSV or up to 0.11 MiB smaller.

| Item | Rows | MiB |
|---|--:|--:|
| `Myhrvold_etal_2015_AmnioteDatabaseAug2015Aves` | 54,348 | 14.8 |
| `Myhrvold_etal_2015_AmnioteDatabaseAug2015Mammalia` | 33,662 | 10.6 |
| `Myhrvold_etal_2015_AmnioteDatabaseAug2015Reptilia` | 25,095 | 7.0 |
| `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015Aves` | 54,348 | 15.2 |
| `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015Mammalia` | 33,662 | 10.8 |
| `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015Reptilia` | 25,091 | 7.1 |
| `Myhrvold_etal_2015_AmnioteSparseTableAug2015AvesNonPasseriformes` | 71,358 | 18.1 |
| `Myhrvold_etal_2015_AmnioteSparseTableAug2015AvesPasseriformes` | 61,073 | 15.6 |
| `Myhrvold_etal_2015_AmnioteSparseTableAug2015Mammalia` | 88,227 | 23.7 |
| `Myhrvold_etal_2015_AmnioteSparseTableAug2015Reptilia` | 58,801 | 15.5 |

The largest, the mammal records (23.7 MiB), is close to the limit; each script stops if a file it writes is over 25 MiB.

## The published download
`Data_Files/Amniote_Sparse_Table_Aug_2015.csv` (the published download, 32.6 MiB) is held in the private sources repository `Evo-Trait-Data-sources` at the same path (read through `evom1_source_file`; this repository git-ignores `Data_Files/`). The four sparse parts in this folder rebuild it byte for byte (checked on 13 Dec 2026: 139,827 records, 34,222,744 bytes, SHA-256 `0e3e41b2...`; both files have LF line ends, as Git stores them). `Myhrvold_etal_2015_AmnioteSparseTableAug2015_slices.csv` lists each part's rows; its `bytes` and `sha256` columns are those of the original with CRLF line ends and do not match the files as Git stores them. Its columns `lf_bytes` and `lf_sha256` (added in step 50) give the size and SHA-256 of each part as stored here and of the whole file as held in the sources repository (34,222,744 bytes, `0e3e41b2...`), all with LF line ends. The whole sparse snapshot that was a copy of the download is removed (step 45).

## Status on 14 Dec 2026 (step 45)
The three whole long-format tables were removed on the owner's decision of 13 Dec 2026. No script reads them, and the ten class items hold exactly their rows (compared row by row before the removal).
- **Removed** (Git history keeps them): `Myhrvold_etal_2015_AmnioteDatabaseAug2015.csv`, `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.csv.csv`, `Myhrvold_etal_2015_AmnioteSparseTableAug2015.csv.csv`; the public TSVs `__Public/comparative-data/10.1890%2F15-0846r.1_AmnioteDatabaseReferencesAug2015.csv.tsv` and `...AmnioteSparseTableAug2015.csv.tsv`; the whole sparse snapshot `Myhrvold_etal_2015_AmnioteSparseTableAug2015_snapshot.csv` (the four part snapshots rebuild it byte for byte, and the original is in the sources repository).
- **Archived** in `archive/` (see its README; the sweep and the variable catalog skip `archive/`): the scripts of the three whole items, the READMEs and definitions of the whole References and Sparse items, and `_tools/__apply_size_rule_Myhrvold_20261203.R` (never run; replaced by this step).
- **Registry** (the item registry): the rows `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.csv` and `Myhrvold_etal_2015_AmnioteSparseTableAug2015.csv` are retired. The row `Myhrvold_etal_2015_AmnioteDatabaseAug2015` stays, because the Database TSV stays: `_keys/build_species_taxonomy.py` reads `__Public/comparative-data/10.1890%2F15-0846r.1_AmnioteDatabaseAug2015.tsv` (the same rows as the three Database class items), and `_checks/check_item_name_resolution.R` reports a public TSV that no registry row claims. That item's script is archived (a sweep would write the removed CSV again); its definitions, README and snapshots stay. To retire the Database TSV as well, point `_keys/build_species_taxonomy.py` (and the two restricted scripts that read the TSV) at the three Database class items, then remove the TSV, the registry row and the definitions file.
- **Not as the 3 Dec plan assumed:** the ten class items are not registered in the item registry, so their scripts have written no public TSV (they skip it when `Item encoded` is missing). Registering them is a separate step.

## Other files
For the reference tables (the cell references in seven parts, the reference keys and the PanTHERIA crosswalks), see "Reference tables" in `Myhrvold_etal_2015_AmnioteDatabaseAug2015.README.md`.
