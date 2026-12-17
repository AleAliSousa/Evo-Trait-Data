#!/usr/bin/env Rscript
# registry_snapshot.R
# step 52 (17 December 2026): _checks/registry_snapshot.csv is now written by _tools/registry/assemble_registry.py from the per-item registry records (same format); this script is left in place and reads the generated __ReadMe.xlsx.
# -----------------------------------------------------------------------------
# A git-trackable CSV copy of __ReadMe.xlsx Sheet1, so a row that disappears
# leaves a trace.
#
# WHY THIS EXISTS
#   The workbook loses whole rows. Six were found gone on 2026-08-20 -- two
#   Zilles, two Young, Upham, Winkler -- and one of them (Upham) had written its
#   TSV at 12:20 that same morning, during the sweep, so the row was alive at
#   12:20 and gone by mid-afternoon. Nothing recorded the loss: the workbook is
#   binary, so `git diff` says only "__ReadMe.xlsx changed", and the merges that
#   depended on those rows either halted with an unhelpful message or silently
#   read the wrong file. A plain-text snapshot makes the same loss show up as a
#   deleted line in a diff you can actually read.
#
# WHAT IT WRITES
#   _checks/registry_snapshot.csv          every cell of Sheet1, as text
#   _checks/registry_snapshot_changes.csv  what moved since the last run
#
#   Rows are sorted by Item name, NOT left in sheet order, because Sheet1
#   re-sorts itself -- an unsorted dump would show every re-sort as a huge diff
#   and bury the one line that matters. Every value is read as text so a year
#   never turns into 1988.0 and a diff never fires on number formatting.
#
# WHAT IT DOES ON A DELETION
#   Prints a banner naming every Item name that vanished, and records it in the
#   changes file. It does NOT fail: this runs inside a ~300-script sweep, and a
#   deliberate removal should not halt the run. The banner plus `git diff
#   _checks/registry_snapshot.csv` is the signal.
#
# step 50 (16 December 2026) -- three changes to what is written, none to the sheet:
#   * Line endings inside a cell are normalised to LF before anything is compared or written. Excel stores a
#     cell break as CR+LF or LF depending on how it was typed; 20 cells differed from the committed snapshot
#     by that alone, and git (text=auto) rewrites CR+LF on commit, so the difference was never real.
#   * _checks/registry_snapshot_overrides.csv (optional) replaces ONE named cell in the snapshot text where the
#     workbook still holds a sentence that is known to be stale (columns: registry_key, column,
#     workbook_text_starts_with, value, reason). The override is applied only while the workbook cell still
#     starts with the stale text. When the workbook has been corrected (the cell already equals `value`) the
#     script says the line can be deleted; when the workbook holds something else, the override is NOT applied
#     and the workbook text is kept. The workbook itself is never touched. An override is a deliberate
#     departure from "every cell as text": keep the file short and give each line a reason.
#   * The run no longer depends on the locale. It switches the character locale to UTF-8 at the start (or stops
#     with a message), and reads the previous snapshot as UTF-8. In the C locale the removed-row banner used to
#     stop the script, every non-ASCII key counted as removed and write.csv wrote "e-acute" as <U+00E9>.
#   * The text of a cell is what readxl returns: leading and trailing blanks are trimmed (trim_ws), a formula
#     error such as #N/A is empty. That was always so; it is written down here because the snapshot is a copy of
#     the workbook text, not of the XML.
#
# Read-only with respect to the workbook. Runs in run_all_scripts_v2.R by
# virtue of living here; within _checks/ it sorts after file_list.R, which is
# what you want -- file_list.R fills Sheet1's generated E:M columns, so
# snapshotting afterwards records the settled values rather than blanks that
# would show up as a spurious change on the next run.
# -----------------------------------------------------------------------------

suppressPackageStartupMessages(library(readxl))

## The snapshot is UTF-8 text. In the C/POSIX locale write.csv would write every non-ASCII character as <U+00E9>:
## switch the character locale first, or stop rather than write a damaged file.
if (!isTRUE(l10n_info()[["UTF-8"]])) {
  for (loc in c("en_US.UTF-8", "C.UTF-8", "en_GB.UTF-8", "UTF-8"))
    if (nzchar(suppressWarnings(Sys.setlocale("LC_CTYPE", loc)))) break
  if (!isTRUE(l10n_info()[["UTF-8"]]))
    stop("registry_snapshot.R needs a UTF-8 locale and could not switch to one; run it with LC_ALL=en_US.UTF-8.", call. = FALSE)
}

HERE <- local({
  argv <- commandArgs(FALSE)
  f <- sub("^--file=", "", argv[grep("^--file=", argv)])
  if (length(f) == 1L && nzchar(f)) return(dirname(normalizePath(f)))
  sf <- tryCatch(dirname(normalizePath(sys.frames()[[1]]$ofile)), error = function(e) NULL)
  if (!is.null(sf)) return(sf)
  normalizePath(getwd())
})
root_dir <- local({
  d <- HERE
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else HERE
})
readme_xlsx  <- file.path(root_dir, "__ReadMe.xlsx")
snapshot_csv <- file.path(HERE, "registry_snapshot.csv")
changes_csv  <- file.path(HERE, "registry_snapshot_changes.csv")
overrides_csv <- file.path(HERE, "registry_snapshot_overrides.csv")

## Cell line breaks: CR+LF and a lone CR become LF (see the header).
norm_eol <- function(v) gsub("\r\n|\r", "\n", v)

## col_types = "text" throughout: a faithful copy, and it stops readxl coercing
## years and counts into doubles that would render as 1988.0 in the CSV.
sheet <- read_excel(readme_xlsx, sheet = "Sheet1", col_types = "text",
                    .name_repair = "minimal")
sheet <- as.data.frame(sheet, stringsAsFactors = FALSE, check.names = FALSE)
for (j in seq_along(sheet)) {
  v <- as.character(sheet[[j]])
  v[is.na(v)] <- ""
  sheet[[j]] <- norm_eol(v)
}

item  <- if ("Item name" %in% names(sheet)) sheet[["Item name"]] else rep("", nrow(sheet))
cite  <- sheet[[1]]

## Row identity. Item name is the natural key, but planned rows have none yet and
## a duplicated Item name is possible (Young et al. 2013 was registered twice
## before column B was used to separate them), so fall back to the citation and
## number any remaining collisions. Deterministic, which is the only requirement.
key <- ifelse(nzchar(item), item,
              paste0("(no item name) ", substr(cite, 1, 60)))
dup <- ave(seq_along(key), key, FUN = seq_along)
key <- ifelse(dup > 1L, paste0(key, " #", dup), key)

keep <- nzchar(trimws(cite)) | nzchar(trimws(item))
sheet <- sheet[keep, , drop = FALSE]
key   <- key[keep]

ord   <- order(key, method = "radix")
sheet <- sheet[ord, , drop = FALSE]
key   <- key[ord]
out   <- cbind(registry_key = key, sheet, stringsAsFactors = FALSE)

# ---- overrides (optional; see the header) -----------------------------------
override_notes <- character()
if (file.exists(overrides_csv)) {
  ov <- read.csv(overrides_csv, colClasses = "character", check.names = FALSE,
                 na.strings = character(0), encoding = "UTF-8")
  need <- c("registry_key", "column", "workbook_text_starts_with", "value", "reason")
  if (!all(need %in% names(ov)))
    stop(basename(overrides_csv), " must have the columns: ", paste(need, collapse = ", "))
  for (i in seq_len(nrow(ov))) {
    k <- ov$registry_key[i]; cn <- ov$column[i]; val <- norm_eol(ov$value[i])
    guard <- norm_eol(ov$workbook_text_starts_with[i])
    r <- match(k, out$registry_key)
    if (is.na(r) || !(cn %in% names(out)) || cn == "registry_key") {
      override_notes <- c(override_notes, sprintf(
        "override NOT applied (row or column not found): %s / %s", k, cn))
      next
    }
    cur <- out[[cn]][r]
    if (identical(cur, val)) {
      override_notes <- c(override_notes, sprintf(
        "override not needed (the workbook cell already holds the value; delete this line): %s / %s", k, cn))
    } else if (nzchar(guard) && startsWith(cur, guard)) {
      out[[cn]][r] <- val
      override_notes <- c(override_notes, sprintf(
        "override applied (the workbook cell still holds the stale text): %s / %s", k, cn))
    } else {
      override_notes <- c(override_notes, sprintf(
        "override NOT applied (the workbook cell holds other text than the guard; the workbook text is kept): %s / %s", k, cn))
    }
  }
}

# ---- compare with the previous run ------------------------------------------
prev <- if (file.exists(snapshot_csv)) {
  p <- read.csv(snapshot_csv, colClasses = "character", check.names = FALSE,
                na.strings = character(0), encoding = "UTF-8")
  for (j in seq_along(p)) p[[j]] <- norm_eol(p[[j]])
  p
} else NULL

changes <- data.frame(change = character(), registry_key = character(),
                      column = character(), was = character(), now = character(),
                      stringsAsFactors = FALSE)
removed <- character()

if (is.null(prev)) {
  cat("registry_snapshot: no previous snapshot -- writing the first one.\n")
} else {
  prev_key <- prev[["registry_key"]]
  removed  <- setdiff(prev_key, key)
  added    <- setdiff(key, prev_key)

  if (length(removed))
    changes <- rbind(changes, data.frame(change = "ROW REMOVED", registry_key = removed,
                                         column = "", was = "", now = "",
                                         stringsAsFactors = FALSE))
  if (length(added))
    changes <- rbind(changes, data.frame(change = "row added", registry_key = added,
                                         column = "", was = "", now = "",
                                         stringsAsFactors = FALSE))

  ## Cell-level changes on rows present in both, for columns present in both.
  both <- intersect(prev_key, key)
  cols <- intersect(names(prev), names(out))
  cols <- setdiff(cols, "registry_key")
  if (length(both) && length(cols)) {
    pi <- match(both, prev_key); ni <- match(both, key)
    for (cn in cols) {
      a <- as.character(prev[[cn]])[pi]
      b <- as.character(out[[cn]])[ni]
      a[is.na(a)] <- ""; b[is.na(b)] <- ""
      d <- which(a != b)
      if (length(d))
        changes <- rbind(changes, data.frame(
          change = ifelse(nzchar(a[d]) & !nzchar(b[d]), "CELL EMPTIED", "cell changed"),
          registry_key = both[d], column = cn, was = a[d], now = b[d],
          stringsAsFactors = FALSE))
    }
  }
}

write.csv(out, snapshot_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
write.csv(changes, changes_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")

# ---- report ------------------------------------------------------------------
for (m in override_notes) cat("registry_snapshot: ", m, "\n", sep = "")
emptied <- sum(changes$change == "CELL EMPTIED")
cat(sprintf("registry_snapshot: %d row(s) x %d column(s) -> %s\n",
            nrow(out), ncol(out) - 1L, basename(snapshot_csv)))

if (length(removed)) {
  cat("\n")
  cat(strrep("=", 78), "\n", sep = "")
  cat(sprintf("  %d REGISTRY ROW(S) DISAPPEARED FROM __ReadMe.xlsx SINCE THE LAST SNAPSHOT\n",
              length(removed)))
  cat(strrep("=", 78), "\n", sep = "")
  for (k in sort(removed, method = "radix")) cat("  - ", k, "\n", sep = "")
  cat("\n  If any of them has a TSV in __Public/comparative-data, the merges will read\n")
  cat("  the wrong file or halt. Restore with _tools/restore_registry_rows.R, then\n")
  cat("  confirm with _checks/check_item_name_resolution.R.\n")
  cat("  `git diff ", basename(snapshot_csv), "` shows exactly what the rows held.\n\n", sep = "")
} else if (!is.null(prev)) {
  cat("registry_snapshot: no rows removed.\n")
}
if (emptied)
  cat(sprintf("registry_snapshot: %d cell(s) went from a value to empty -- see %s\n",
              emptied, basename(changes_csv)))
if (nrow(changes))
  cat(sprintf("registry_snapshot: %d change(s) recorded in %s\n",
              nrow(changes), basename(changes_csv)))
