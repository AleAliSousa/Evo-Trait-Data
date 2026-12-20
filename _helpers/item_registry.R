## =============================================================================
## _helpers/item_registry.R  --  read the item registry (step 52c, 18 December 2026)
## =============================================================================
##
## The item registry is one record file per item:
##     <item directory>/reference_tables/<stem>_registry.csv        (two columns: field,value)
## This helper is the ONE way for an R script to read the registry. It reads the record files themselves.
## It does not read a registry workbook or any other generated view, and it does not need the
## private repositories. Base R only (the package stringi is used for Unicode NFC when it is installed, as in
## _helpers/source_files.R). The Python twin is _helpers/item_registry.py.
##
##   evom1_repo_root()                 the root folder of this repository (one path)
##   evom1_item_encoded(item_name)     'Item encoded' of one or more items (character vector of the same length)
##   evom1_item_record(item_name)      the whole record of ONE item as a named list (field -> text)
##   evom1_registry_items()            the table of all items (data frame, every column text)
##
## LOADING LINES for a script (the script does not need to know the root; they work with Rscript, with source(),
## when the path holds a space, and after a setwd() to a folder of this repository; the line with getwd() was added in
## step 52c part 3 for that last case, and scripts without it keep working when they load the helper before a setwd()):
##
##   if (!exists("evom1_item_encoded", mode = "function")) local({
##     a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
##     o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
##     d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
##     while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
##     if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) { d <- getwd(); while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d) }
##     if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
##     source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
##   })
##   item_encoded <- evom1_item_encoded(item_name)
##
## WHAT HAPPENS WHEN SOMETHING IS WRONG
##   no record has the Item name          must_exist = TRUE (default): stop.   must_exist = FALSE: NA
##   the record has an empty Item encoded must_exist = TRUE (default): stop.   must_exist = FALSE: NA
##   more than one record has the name    stop (the message lists the record files) whenever the helper reads more
##                                        than one record to answer: a lookup that scans a folder or the tree, and
##                                        always evom1_registry_items(). A lookup that the path rule answers reads one
##                                        file and does not search for a second record. The guards against two records
##                                        with one name are _tools/registry/new_record.py and assemble_registry.py.
## must_exist = FALSE gives what the old lookup in the workbook gave
## (`filecodes$"Item encoded"[match(item_name, filecodes$"Item name")]`: NA for an item that is not registered and
## NA for an empty cell). A script that was written for the workbook therefore keeps its own lines after the
## lookup (its own stop, warning or fallback code) and behaves as before. A new script uses the default.
##
## HOW A RECORD IS FOUND (fast rule first)
##   1. the path rule: <paper folder>/reference_tables/<Item name>_registry.csv, where <paper folder> is the longest
##      top-level folder F such that the Item name is F or starts with F_ (one small file is read);
##   2. the records of that paper folder, any depth, matched on the field 'Item name';
##   3. the records of the whole tree, matched on the field 'Item name' (read once per call).
## A new record is seen at once: nothing has to be assembled first.
## =============================================================================

.evom1_root_marker   <- "_PUBLIC_ROOT.md"        # the file that marks the root of this repository
.evom1_record_dir    <- "reference_tables"
.evom1_record_suffix <- "_registry.csv"

## Directory this file was sourced from (NA when it was not sourced with source()).
.evom1_item_registry_dir <- local({
  out <- NA_character_
  for (i in rev(seq_len(sys.nframe()))) {
    f <- tryCatch(get0("ofile", envir = sys.frame(i), inherits = FALSE), error = function(e) NULL)
    if (is.character(f) && length(f) == 1L && basename(f) == "item_registry.R" && file.exists(f)) {
      out <- dirname(normalizePath(f)); break
    }
  }
  out
})

## TRUE in the C (POSIX) locale: R then cannot translate text that is marked UTF-8 and holds a non-ASCII letter.
.evom1_plain_locale <- function() !isTRUE(l10n_info()[["UTF-8"]]) && !isTRUE(l10n_info()[["Latin-1"]])

## Text as UTF-8, in Unicode form NFC (git holds file names in NFC). In the C locale text without a mark is taken
## as UTF-8 bytes (file names and script text are UTF-8 in this repository).
.evom1_reg_nfc <- function(x) {
  x <- as.character(x)
  if (!length(x)) return(x)
  if (.evom1_plain_locale()) Encoding(x) <- ifelse(Encoding(x) == "unknown", "UTF-8", Encoding(x)) else x <- enc2utf8(x)
  if (requireNamespace("stringi", quietly = TRUE)) stringi::stri_trans_nfc(x) else x
}

## A path for a file-system call. In a UTF-8 locale: unchanged. In the C locale the same bytes without the mark.
.evom1_fs <- function(p) {
  if (.evom1_plain_locale()) Encoding(p) <- "unknown"
  p
}

.evom1_is_root <- function(d) file.exists(file.path(d, .evom1_root_marker))

## Root of this repository. Order: `start` (a folder inside the repository); the parent of `_helpers/` when this
## file was source()d; the folder of the running script (Rscript --file=); the working directory; EVOM1_REPO.
## From each of these the nearest folder at or above it that holds the marker file _PUBLIC_ROOT.md is taken.
evom1_repo_root <- function(start = NULL, must_exist = TRUE) {
  up <- function(d) {
    if (is.null(d) || length(d) != 1L || is.na(d) || !nzchar(d)) return(NA_character_)
    d <- normalizePath(d, mustWork = FALSE)
    while (dirname(d) != d && !.evom1_is_root(d)) d <- dirname(d)
    if (.evom1_is_root(d)) d else NA_character_
  }
  cand <- list(start)
  if (!is.na(.evom1_item_registry_dir)) cand <- c(cand, list(dirname(.evom1_item_registry_dir)))
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) {
    f <- gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE)     # Rscript writes a space as ~+~
    if (file.exists(f)) cand <- c(cand, list(dirname(normalizePath(f))))
  }
  cand <- c(cand, list(getwd(), Sys.getenv("EVOM1_REPO", "")))
  for (d in cand) { r <- up(d); if (!is.na(r)) return(r) }
  if (must_exist) stop("Repository root not found: no folder at or above the script or the working directory holds ",
                       .evom1_root_marker, " (and EVOM1_REPO is not set to such a folder).", call. = FALSE)
  NA_character_
}

## One record file -> named character vector (field -> value). RFC 4180, UTF-8, LF; a value may hold line breaks.
.evom1_read_record <- function(path) {
  x <- scan(.evom1_fs(path), what = list("", ""), sep = ",", quote = "\"", quiet = TRUE, na.strings = character(0),
            strip.white = FALSE, blank.lines.skip = FALSE, multi.line = FALSE, encoding = "UTF-8",
            fileEncoding = "", comment.char = "", allowEscapes = FALSE)
  if (length(x[[1]]) < 2L || x[[1]][1] != "field" || x[[2]][1] != "value")
    stop("Not a registry record (the first line must be field,value): ", path, call. = FALSE)
  v <- x[[2]][-1]; names(v) <- x[[1]][-1]
  Encoding(v) <- "UTF-8"
  v
}

## Every record file of the tree, or of one top-level folder (`within`). The rule of
## _tools/registry/assemble_registry.py: top-level folders whose name does not start with '_' or '.', any depth,
## the files <dir>/reference_tables/*_registry.csv.
.evom1_record_files <- function(root, within = NULL) {
  tops <- if (is.null(within)) {
    t <- list.files(.evom1_fs(root), full.names = FALSE, include.dirs = TRUE, no.. = TRUE)
    t <- t[!startsWith(t, "_") & !startsWith(t, ".")]
    t[dir.exists(.evom1_fs(file.path(root, t)))]
  } else within
  out <- character()
  for (top in tops) {
    d <- .evom1_fs(file.path(root, top))
    direct <- file.path(d, .evom1_record_dir)
    if (dir.exists(direct))
      out <- c(out, list.files(direct, pattern = "_registry\\.csv$", full.names = TRUE))
    subs <- list.dirs(d, full.names = TRUE, recursive = FALSE)
    subs <- subs[basename(subs) != .evom1_record_dir & !startsWith(basename(subs), ".")]
    if (length(subs)) {
      deeper <- list.files(subs, pattern = "_registry\\.csv$", full.names = TRUE, recursive = TRUE)
      out <- c(out, deeper[basename(dirname(deeper)) == .evom1_record_dir])
    }
  }
  out
}

## The paper folder of an item name: the longest existing top-level folder F with name == F or name starts with F_.
.evom1_item_folder <- function(root, item_name) {
  parts <- strsplit(item_name, "_", fixed = TRUE)[[1]]
  for (k in rev(seq_along(parts))) {
    f <- paste(parts[seq_len(k)], collapse = "_")
    if (!nzchar(f) || startsWith(f, "_") || startsWith(f, ".")) next
    if (dir.exists(.evom1_fs(file.path(root, f)))) return(f)
  }
  NA_character_
}

.evom1_item_name_of <- function(path) {
  r <- tryCatch(.evom1_read_record(path), error = function(e) NULL)
  if (is.null(r) || is.na(r["Item name"])) NA_character_ else .evom1_reg_nfc(unname(r["Item name"]))
}

.evom1_stop_many <- function(root, item_name, hit)
  stop("More than one registry record has the Item name '", item_name, "':\n  ", paste(.evom1_rel_path(root, hit), collapse = "\n  "),
       "\n  An Item name must be in one record only. Correct the records, then run again.", call. = FALSE)

## Path of the record of ONE item, or NA. Attribute `how`: the tier that answered ("path rule", "folder scan",
## "tree scan"). `cache` (an environment) keeps the index of the whole tree for the other names of the same call.
.evom1_find_record <- function(root, item_name, cache = NULL) {
  item_name <- want <- .evom1_reg_nfc(item_name)
  is_it <- function(p) identical(.evom1_item_name_of(p), want)
  folder <- .evom1_item_folder(root, item_name)
  if (!is.na(folder)) {
    p <- .evom1_fs(file.path(root, folder, .evom1_record_dir, paste0(item_name, .evom1_record_suffix)))
    if (file.exists(p) && is_it(p)) return(structure(p, how = "path rule"))
    cand <- .evom1_record_files(root, within = folder)
    hit <- cand[vapply(cand, is_it, logical(1))]
    if (length(hit) > 1L) .evom1_stop_many(root, item_name, hit)
    if (length(hit) == 1L) return(structure(hit, how = "folder scan"))
  }
  idx <- if (!is.null(cache)) cache$index else NULL
  if (is.null(idx)) {
    f <- .evom1_record_files(root)
    idx <- list(files = f, names = vapply(f, .evom1_item_name_of, character(1), USE.NAMES = FALSE))
    if (!is.null(cache)) cache$index <- idx
  }
  hit <- idx$files[!is.na(idx$names) & vapply(idx$names, identical, logical(1), want)]
  if (length(hit) > 1L) .evom1_stop_many(root, item_name, hit)
  if (length(hit) == 1L) return(structure(hit, how = "tree scan"))
  NA_character_
}

## Paths relative to the root (a path outside the root stays as it is). Vectorised over `path`.
.evom1_rel_path <- function(root, path) {
  r <- normalizePath(.evom1_fs(root), mustWork = FALSE); p <- normalizePath(.evom1_fs(path), mustWork = FALSE)
  inside <- startsWith(p, paste0(r, "/"))
  out <- ifelse(inside, substring(p, nchar(r) + 2L), p)
  Encoding(out) <- "UTF-8"
  out
}

.evom1_no_record <- function(item_name)
  stop("No registry record has the Item name '", item_name, "'.\n",
       "  The record of an item is the file <item folder>/reference_tables/<stem>_registry.csv.\n",
       "  Write it with:  python3 _tools/registry/new_record.py   (see _tools/registry/README.md).", call. = FALSE)

## The whole record of ONE item: a named list, field -> text ('' for an empty value). The names are the field
## names of the record: 'record_version', 'registry_table', then the registry headers exactly as in the registry.
## Attributes: "record_path" (relative to the root) and "found_by". must_exist = FALSE: NULL when there is no record.
evom1_item_record <- function(item_name, root = evom1_repo_root(), must_exist = TRUE, .cache = NULL) {
  if (length(item_name) != 1L || is.na(item_name) || !nzchar(item_name))
    stop("evom1_item_record: give ONE item name (a text that is not empty).", call. = FALSE)
  p <- .evom1_find_record(root, item_name, cache = .cache)
  if (is.na(p)) {
    if (must_exist) .evom1_no_record(item_name)
    return(NULL)
  }
  out <- as.list(.evom1_read_record(p))
  attr(out, "record_path") <- .evom1_rel_path(root, p); attr(out, "found_by") <- attr(p, "how")
  out
}

## 'Item encoded' of each item name: a character vector of the same length, named by the item names.
## must_exist = TRUE (default): stop when an item has no record, or when its 'Item encoded' is empty.
## must_exist = FALSE: NA_character_ for such an item (what match() on the workbook gave).
## More than one record with the same Item name: stop, when the lookup had to scan (see the top of this file).
evom1_item_encoded <- function(item_name, root = evom1_repo_root(), must_exist = TRUE) {
  item_name <- as.character(item_name)
  cache <- new.env(parent = emptyenv())
  out <- vapply(item_name, function(n) {
    if (is.na(n) || !nzchar(n)) {
      if (must_exist) stop("evom1_item_encoded: an item name is empty or NA.", call. = FALSE)
      return(NA_character_)
    }
    r <- evom1_item_record(n, root = root, must_exist = must_exist, .cache = cache)
    if (is.null(r)) return(NA_character_)
    e <- r[["Item encoded"]]
    if (is.null(e) || is.na(e) || !nzchar(e)) {
      if (must_exist) stop("The registry record of '", n, "' has an empty 'Item encoded' (", attr(r, "record_path"), ").\n",
                           "  The public TSV of an item is named by its 'Item encoded', so this item has no public TSV name.",
                           call. = FALSE)
      return(NA_character_)
    }
    e
  }, character(1), USE.NAMES = FALSE)
  Encoding(out) <- "UTF-8"
  stats::setNames(out, item_name)
}

## The table of all items: one row per record, every column text ('' for an empty value), the column names are
## the field names exactly (no name repair), plus 'record_path' (relative to the root). Sorted by 'Item name'
## (by byte, as the assembler sorts). table = "all" (default), "main" or "addon" selects on the field
## 'registry_table'. na_empty = TRUE gives NA for an empty value, as readxl gave for an empty workbook cell
## (for code that tests is.na()). Two records with the same Item name: stop.
evom1_registry_items <- function(root = evom1_repo_root(), table = c("all", "main", "addon"), na_empty = FALSE) {
  table <- match.arg(table)
  files <- .evom1_record_files(root)
  if (!length(files)) stop("No registry record (reference_tables/*_registry.csv) was found under ", root, call. = FALSE)
  recs <- lapply(files, .evom1_read_record)
  fields <- names(recs[[1]])
  bad <- which(!vapply(recs, function(r) identical(names(r), fields), logical(1)))
  if (length(bad)) stop("Registry records whose field lines differ from those of the first record (",
                        length(bad), "), for example: ", paste(utils::head(files[bad], 5), collapse = "; "),
                        ". Run  python3 _tools/registry/assemble_registry.py --check  to see what is wrong.", call. = FALSE)
  m <- matrix(unlist(recs, use.names = FALSE), ncol = length(fields), byrow = TRUE)
  Encoding(m) <- "UTF-8"
  d <- as.data.frame(m, stringsAsFactors = FALSE); names(d) <- fields
  d$record_path <- .evom1_rel_path(root, files)
  d <- d[order(d[["Item name"]], method = "radix"), , drop = FALSE]
  dup <- unique(d[["Item name"]][duplicated(d[["Item name"]])])
  if (length(dup)) stop("More than one registry record has the same Item name: ", paste(dup, collapse = "; "),
                        ". Records: ", paste(d$record_path[d[["Item name"]] %in% dup], collapse = "; "), call. = FALSE)
  if (table != "all") d <- d[d$registry_table == table, , drop = FALSE]
  if (na_empty) d[] <- lapply(d, function(x) { x[!nzchar(x)] <- NA_character_; x })
  rownames(d) <- NULL
  d
}
