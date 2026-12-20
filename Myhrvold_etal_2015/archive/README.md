# Myhrvold_etal_2015/archive

Retired on 14 Dec 2026 (step 45), following the owner's plan of 3 Dec 2026 (`AGENTS.md`, "File size and GitHub") and her decision of 13 Dec 2026.
Nothing here is run or read by any script: the sweep (`_run_all_scripts_v2.R`, rule `(^|/)archive/`) and `_keys/build_variable_catalog.R` skip every `archive/` folder.
The files were moved byte for byte; none was edited.

## What is here
- `Myhrvold_etal_2015_AmnioteDatabaseAug2015.R`, `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.csv.R`, `Myhrvold_etal_2015_AmnioteSparseTableAug2015.csv.R`:
  the scripts of the three whole long-format items. Each class item's script (`...Aug2015<Class>.R`) is a copy of one of them cut to one class.
- `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.csv.README.md`, `Myhrvold_etal_2015_AmnioteSparseTableAug2015.csv.README.md`: the READMEs of the whole References and Sparse items
  (the live READMEs of the class items are `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.README.md` and `...SparseTableAug2015.README.md` in the folder above).
- `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.csv_definitions.csv`, `Myhrvold_etal_2015_AmnioteSparseTableAug2015.csv_definitions.csv`: their definitions.
- `__apply_size_rule_Myhrvold_20261203.R`: the one-off of 3 Dec 2026 that was to build the ten class items, compare them with the whole items and retire the whole items. It was never run.
  It is out of date (it looks for `Data_Files/` in this repository, which moved to the sources repository in step 43, and for ten registry rows that are not in the item registry).
  Its job was done by the step 45 patch after the same comparison was made row by row on 13 Dec 2026 (see `step45_public_NOTES.md`). Do not run it.

## What was removed (Git history keeps all of it)
`Myhrvold_etal_2015_AmnioteDatabaseAug2015.csv`, `Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.csv.csv`, `Myhrvold_etal_2015_AmnioteSparseTableAug2015.csv.csv` (the whole tables, 145 MB),
the public TSVs of the References and Sparse tables (`__Public/comparative-data/10.1890%2F15-0846r.1_AmnioteDatabaseReferencesAug2015.csv.tsv`, `..._AmnioteSparseTableAug2015.csv.tsv`, 111 MB)
and `Myhrvold_etal_2015_AmnioteSparseTableAug2015_snapshot.csv` (34 MB; the four part snapshots rebuild it byte for byte and the original is in the sources repository).
Each class item holds exactly the rows of its whole table, in the same order. To get a whole table back, concatenate the class CSVs (one header line, then the rows of each class) or take it from Git history.

## What stayed
The Database table's public TSV (`__Public/comparative-data/10.1890%2F15-0846r.1_AmnioteDatabaseAug2015.tsv`), because `_keys/build_species_taxonomy.py` reads it, with the registry row
`Myhrvold_etal_2015_AmnioteDatabaseAug2015` that claims it, the Database item's definitions and README, and the Database snapshots. See `Myhrvold_etal_2015/README.md`, "Status on 14 Dec 2026".
