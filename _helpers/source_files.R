## =============================================================================
## _helpers/source_files.R  --  resolve the PRIVATE source repository from this one
## =============================================================================
##
## Publisher-origin files (article and book PDFs, journal supplements, web captures, EBRAINS and
## Ecological Archives downloads) are not kept in this public repository. They live in the private
## repository **Evo-Trait-Data-sources**, under the same `<paper folder>/<file>` relative paths
## (plain Git, no LFS). `_SOURCE_DISPOSITION/private_source_register.csv` lists every such file
## (path, bytes, sha256, tier). Frozen inputs that stay public (born-digital snapshots, registered
## supplements, open-repository deposits) are still in this tree. Verbatim published text (the Nowak 1999 page
## transcriptions and snapshots, the Hayssen `line_verbatim` lines, other source-wording columns) is private too since
## step 48: see `evom1_verbatim_file()` at the end of this file.
##
## This file is the ONE sanctioned way for a public script to read the sources root
## (`_REPO_BOUNDARY.md`, invariant I2). The served route (`__compiled/`) and the apps never do.
##
##   source(file.path(base, "_helpers", "source_files.R"))
##   pdf <- evom1_source_file("Baron_etal_1996", "baron_etal_1996 book Comparative Neurobiology.pdf")
##
## Resolution order for `evom1_source_file(paper, name, ...)`:
##   1. the file in THIS public tree (so the same script runs before and after the move, and for the
##      frozen inputs that stay public);
##   2. the file in the sources root.
## Resolution order for the sources root:
##   1. the EVOM1_SOURCES environment variable (set it in ~/.Renviron);
##   2. the sibling of this repo: <parent of this repo>/Evo-Trait-Data-sources (the repositories sit side by side).
## No other location is tried. A candidate is accepted only if it holds the marker file `_SOURCES_ROOT.md`.
##
## If the file is in neither place the call stops with a message that BEGINS with exactly
##   PRIVATE SOURCE NOT MOUNTED: <paper>/<name>
## and `_run_all_scripts_v2.R` logs such a script as SKIPPED, not FAILED.
## `evom1_verbatim_file(paper, name, ...)` (end of file) is the variant for verbatim-class files: sources root first,
## and a redacted twin in this tree is never returned.
## =============================================================================

.evom1_sources_marker <- "_SOURCES_ROOT.md"
.evom1_sources_not_mounted <- "PRIVATE SOURCE NOT MOUNTED: "

## Directory this file was sourced from (NA when it was not sourced with source()).
.evom1_source_files_dir <- local({
  out <- NA_character_
  for (i in rev(seq_len(sys.nframe()))) {
    f <- tryCatch(get0("ofile", envir = sys.frame(i), inherits = FALSE), error = function(e) NULL)
    if (is.character(f) && length(f) == 1L && basename(f) == "source_files.R" && file.exists(f)) {
      out <- dirname(normalizePath(f)); break
    }
  }
  out
})

## Root of this public repository: the parent of `_helpers/` when sourced; otherwise the nearest
## ancestor of the working directory (or of the running script) that holds the marker file _PUBLIC_ROOT.md (step 52c).
evom1_public_root <- function() {
  if (!is.na(.evom1_source_files_dir) &&
      file.exists(file.path(dirname(.evom1_source_files_dir), "_PUBLIC_ROOT.md")))
    return(dirname(.evom1_source_files_dir))
  d <- normalizePath(getwd(), mustWork = FALSE)
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) {
    f <- sub("^--file=", "", a[1])
    if (file.exists(f)) d <- dirname(normalizePath(f))
  }
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
}

## Where the sources root is expected when EVOM1_SOURCES is not set (named in every "not mounted" message).
.evom1_expected_sources <- function() {
  here <- evom1_public_root()
  if (is.na(here)) "<parent of this repository>/Evo-Trait-Data-sources" else file.path(dirname(here), "Evo-Trait-Data-sources")
}

## The sources root, or NA (with a warning unless quiet) when it is not mounted.
evom1_sources <- function(quiet = FALSE) {
  is_src <- function(p) !is.na(p) && nzchar(p) && file.exists(file.path(p, .evom1_sources_marker))
  env <- Sys.getenv("EVOM1_SOURCES", "")
  if (nzchar(env)) {
    env <- path.expand(env)
    if (is_src(env)) return(normalizePath(env))
    if (!quiet) warning("EVOM1_SOURCES is set to '", env, "' but no ", .evom1_sources_marker, " is there.")
  }
  here <- evom1_public_root()
  if (!is.na(here)) {
    cand <- file.path(dirname(here), "Evo-Trait-Data-sources")   # the sibling; no other layout is tried
    if (is_src(cand)) return(normalizePath(cand))
  }
  if (!quiet) warning("The private repo Evo-Trait-Data-sources is not mounted (looked for ", .evom1_expected_sources(),
                      "); set EVOM1_SOURCES or clone it beside this one.")
  NA_character_
}

.evom1_not_mounted <- function(rel, root) {
  stop(.evom1_sources_not_mounted, rel, "\n",
       if (is.na(root))
         paste0("  The private repository Evo-Trait-Data-sources is not reachable (looked for ", .evom1_expected_sources(), ").\n",
                "  Set EVOM1_SOURCES=/path/to/Evo-Trait-Data-sources (or add it to ~/.Renviron).")
       else paste0("  Not in the sources root either: ", file.path(root, rel)),
       call. = FALSE)
}

## Full path to a source file: the public tree first, then the sources root.
##   must_exist = TRUE  (default): stop with 'PRIVATE SOURCE NOT MOUNTED: <paper>/<name>' if neither has it.
##   must_exist = FALSE: never stops; returns the path that exists, else the public-tree path (which does
##                       not exist, so a caller's own file.exists() guard keeps working).
evom1_source_file <- function(paper, name, ..., must_exist = TRUE) {
  rel <- file.path(paper, name, ...)
  pub <- evom1_public_root()
  p_pub <- if (is.na(pub)) rel else file.path(pub, rel)
  if (file.exists(p_pub)) return(p_pub)
  root <- evom1_sources(quiet = TRUE)
  if (!is.na(root) && file.exists(file.path(root, rel))) return(file.path(root, rel))
  if (!must_exist) return(p_pub)
  .evom1_not_mounted(rel, root)
}

## A source DIRECTORY (a downloaded tree such as ebrains_downloads/). The sources root first when it
## holds the directory, else the public tree. Use only for a directory whose files all moved together.
##   must_exist = FALSE: never stops; when neither place has the directory it returns the sources-root path
##   if the root is mounted (so a downloader creates the tree there), else the public path.
evom1_source_dir <- function(paper, ..., must_exist = TRUE) {
  rel <- file.path(paper, ...)
  root <- evom1_sources(quiet = TRUE)
  if (!is.na(root) && dir.exists(file.path(root, rel))) return(file.path(root, rel))
  pub <- evom1_public_root()
  p_pub <- if (is.na(pub)) rel else file.path(pub, rel)
  if (dir.exists(p_pub)) return(p_pub)
  if (!must_exist) return(if (!is.na(root)) file.path(root, rel) else p_pub)   # a downloader writes into the sources root
  .evom1_not_mounted(rel, root)
}

## list.files() over both places: the union of the public folder and the sources-root folder
## (a name present in both is listed once, the public one). Same arguments as list.files(), plus
## must_exist = TRUE: stop with 'PRIVATE SOURCE NOT MOUNTED: <paper>/<files matching pattern>' when nothing matches.
evom1_source_list <- function(paper, ..., pattern = NULL, full.names = FALSE, ignore.case = FALSE, must_exist = FALSE) {
  rel <- file.path(paper, ...)
  pub <- evom1_public_root()
  roots <- c(if (!is.na(pub)) pub, evom1_sources(quiet = TRUE))
  out <- character(); seen <- character()
  for (r in roots) {
    d <- file.path(r, rel)
    if (!dir.exists(d)) next
    f <- list.files(d, pattern = pattern, full.names = FALSE, ignore.case = ignore.case)
    f <- f[!(f %in% seen)]; seen <- c(seen, f)
    out <- c(out, if (full.names) file.path(d, f) else f)
  }
  ## must_exist = TRUE: an empty result stops with the fixed prefix (the name part shows the pattern), as for a file
  if (must_exist && !length(out))
    .evom1_not_mounted(file.path(rel, paste0("<files matching ", if (is.null(pattern)) "*" else pattern, ">")), evom1_sources(quiet = TRUE))
  out
}

## =============================================================================
## Verbatim-class files (step 48, owner's decisions of 15 December 2026)
## =============================================================================
## Text printed in a publication and copied word for word (the Nowak 1999 snapshots and page transcriptions,
## the Hayssen `line_verbatim` lines, the other source-wording columns, figure crops) is private. The file that
## must keep its rows and keys in this tree is a REDACTED twin at the same relative path: every redacted cell is
## `sha256:<16 hex>` (Nowak snapshots add `|private:<path>#<key>`), listed in
## `_SOURCE_DISPOSITION/verbatim_redaction_register.csv`. The unredacted original is in the sources root at the
## same relative path.
##
##   snap <- evom1_verbatim_file("Nowak__1999", "Primates/Nowak_1999_<Genus>_snapshot.csv")
##
## Resolution order for `evom1_verbatim_file(paper, name, ...)` is the REVERSE of `evom1_source_file()`:
##   1. the file in the sources root (the verbatim text);
##   2. the file in THIS tree, but only if it is not a redacted twin (so one script runs before and after the
##      move). A twin is recognised by the verbatim register and by its content (a `sha256:<16 hex>` token).
## A redacted twin is never returned. If no unredacted copy is reachable the call stops with a message that
## BEGINS with exactly `PRIVATE SOURCE NOT MOUNTED: <paper>/<name>` (the sweep logs the script SKIPPED).
##   must_exist = FALSE: never stops; returns the path of an unredacted copy, else NA_character_.

.evom1_verbatim_register_rel <- "_SOURCE_DISPOSITION/verbatim_redaction_register.csv"
.evom1_token_regex <- "sha256:[0-9a-f]{16}([|\",\t\r\n]|$)"

.evom1_nfc <- function(x) {
  x <- enc2utf8(as.character(x))
  if (requireNamespace("stringi", quietly = TRUE)) stringi::stri_trans_nfc(x) else x
}

## Paths (relative, NFC) listed in the verbatim register of THIS tree; character(0) when there is no register.
.evom1_verbatim_register_paths <- function() {
  pub <- evom1_public_root()
  if (is.na(pub)) return(character())
  f <- file.path(pub, .evom1_verbatim_register_rel)
  if (!file.exists(f)) return(character())
  reg <- tryCatch(utils::read.csv(f, colClasses = "character", fileEncoding = "UTF-8-BOM", check.names = FALSE),
                  error = function(e) NULL)
  if (is.null(reg) || !("path" %in% names(reg))) return(character())
  .evom1_nfc(reg$path)
}

## TRUE when the public file `p` (relative path `rel`) is a redacted twin.
.evom1_is_redacted <- function(p, rel = NA_character_) {
  if (!is.na(rel) && .evom1_nfc(rel) %in% .evom1_verbatim_register_paths()) return(TRUE)
  n <- suppressWarnings(file.size(p))
  if (is.na(n) || n == 0) return(FALSE)
  x <- tryCatch(readChar(p, min(n, 200000), useBytes = TRUE), error = function(e) "")
  grepl(.evom1_token_regex, x, useBytes = TRUE)
}

.evom1_verbatim_not_mounted <- function(rel, root) {
  env <- Sys.getenv("EVOM1_SOURCES", "")
  stop(.evom1_sources_not_mounted, rel, "\n",
       "  The copy of this file in the public repository is REDACTED (sha256 tokens); the verbatim text is in the private repository Evo-Trait-Data-sources.\n",
       if (is.na(root)) {
         paste0("  The private repository is not reachable (looked for ", .evom1_expected_sources(), ").\n",
                if (nzchar(env)) paste0("  EVOM1_SOURCES is set to '", env, "' but no ", .evom1_sources_marker, " is there.\n") else "",
                "  Set EVOM1_SOURCES=/path/to/Evo-Trait-Data-sources (or add it to ~/.Renviron).")
       } else paste0("  Not in the sources root either: ", file.path(root, rel)),
       call. = FALSE)
}

evom1_verbatim_file <- function(paper, name, ..., must_exist = TRUE) {
  rel <- file.path(paper, name, ...)
  root <- evom1_sources(quiet = TRUE)
  if (!is.na(root) && file.exists(file.path(root, rel))) return(file.path(root, rel))
  pub <- evom1_public_root()
  p_pub <- if (is.na(pub)) rel else file.path(pub, rel)
  if (file.exists(p_pub) && !.evom1_is_redacted(p_pub, rel)) return(p_pub)
  if (!must_exist) return(NA_character_)
  .evom1_verbatim_not_mounted(rel, root)
}
