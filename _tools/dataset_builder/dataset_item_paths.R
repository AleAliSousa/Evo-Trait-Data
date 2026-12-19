## Shared file selection for the folder audit and the item builder.
# macOS may return decomposed filenames for registry entries stored in NFC.
.dataset_key <- function(x) stringi::stri_trans_nfc(x)
.dataset_snapshot_extensions <- c("csv", "xlsx", "xls", "tsv", "txt", "doc", "docx", "nex")

## step 52c: the registry is read from the per-item records (_helpers/item_registry.R), not from a workbook.
## Root of the repository for an item folder: `root_dir` when it is given, else the nearest folder at or above
## item_dir that holds the marker file _PUBLIC_ROOT.md. NULL when there is none.
.dataset_root <- function(item_dir, root_dir = NULL) {
  if (!is.null(root_dir)) return(normalizePath(root_dir, mustWork = TRUE))
  directory <- normalizePath(item_dir, mustWork = TRUE)
  repeat {
    if (file.exists(file.path(directory, "_PUBLIC_ROOT.md"))) return(directory)
    if (dirname(directory) == directory) return(NULL)
    directory <- dirname(directory)
  }
}

## The registry as a data frame: one row per item (every item of the registry), the registry headers as column
## names, every column text, NA for an empty value (as the workbook reader gave).
.dataset_registry <- function(root_dir) {
  if (!exists("evom1_registry_items", mode = "function")) {
    cand <- c(file.path(root_dir, "_helpers", "item_registry.R"),
              if (exists(".ldb_dir")) file.path(dirname(dirname(.ldb_dir)), "_helpers", "item_registry.R"))
    cand <- cand[file.exists(cand)]
    if (!length(cand)) stop("_helpers/item_registry.R not found (looked in ", root_dir, ").", call. = FALSE)
    source(cand[1L], local = TRUE)
  }
  evom1_registry_items(root_dir, na_empty = TRUE)
}

## Compare physical files so a symlink or hard link to a writable output
## cannot serve as frozen evidence. Separate copies can have identical bytes.
.dataset_is_output <- function(sources, outputs) {
  outputs <- outputs[!is.na(outputs) & file.exists(outputs)]
  if (!length(sources) || !length(outputs)) return(rep(FALSE, length(sources)))
  paths <- c(sources, outputs)
  info <- fs::file_info(paths, follow = TRUE)
  keys <- normalizePath(paths, mustWork = TRUE)
  identified <- !is.na(info$device_id) & !is.na(info$inode) & info$inode != 0
  keys[identified] <- paste(info$device_id[identified], info$inode[identified], sep = ":")
  keys[seq_along(sources)] %in% keys[-seq_along(sources)]
}

.dataset_source <- function(item_dir, files, item_name, row, outputs) {
  field <- "Snapshot filename (only if not <Item name>_snapshot)"
  declared <- if (nrow(row) && field %in% names(row)) trimws(as.character(row[[field]][1L])) else NA_character_
  # readxl retains literal 'NA' in this registry field; it denotes the default.
  named <- !is.na(declared) && !declared %in% c("", "NA")
  issue <- ""
  if (named) {
    match_filename <- function(name) {
      name <- .dataset_key(name)
      if (dirname(name) == ".") return(files[.dataset_key(basename(files)) == basename(name)])
      files[.dataset_key(files) == .dataset_key(file.path(item_dir, name))]
    }
    filename <- declared
    paths <- match_filename(declared)
    if (!length(paths)) {
      filename <- sub("[[:space:]]+\\(.*\\)[[:space:]]*$", "", declared)
      paths <- match_filename(filename)
      if (!length(paths) && grepl(";", filename, fixed = TRUE))
        issue <- paste0("Multiple declared snapshot/source files for '", item_name, "' require explicit review.")
    }
    # An explicitly scoped source can share a basename with the item output.
    # Keep every other output candidate, including the paper-root CSV, so
    # aliases are still checked by physical identity.
    if (length(paths) == 1L && dirname(filename) != "." && dirname(paths) != item_dir &&
        .dataset_key(basename(paths)) == paste0(item_name, ".csv"))
      outputs <- setdiff(outputs, paths)
  } else {
    names <- paste0(item_name, "_snapshot.", .dataset_snapshot_extensions)
    paths <- files[.dataset_key(basename(files)) %in% names]
  }
  if (any(.dataset_is_output(paths, outputs))) {
    issue <- paste0("Frozen source for '", item_name, "' resolves to an analysis output.")
    paths <- character()
  }
  list(paths = paths, issue = issue)
}
