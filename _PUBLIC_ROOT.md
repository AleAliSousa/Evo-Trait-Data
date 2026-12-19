# Root of the public repository Evo-Trait-Data

This file marks the top folder of the repository.

Scripts, helpers and tools look for this file to find the root of the repository: they walk up from their own
folder until they find a folder that holds `_PUBLIC_ROOT.md`. The helpers `_helpers/item_registry.R` and
`_helpers/item_registry.py` do this in `evom1_repo_root()`.

Do not delete this file. Do not rename it. Do not move it. Do not copy it into another folder.

The file holds no data. It was added in step 52c (December 2026). Before that step, scripts recognised the root by
a registry workbook.
