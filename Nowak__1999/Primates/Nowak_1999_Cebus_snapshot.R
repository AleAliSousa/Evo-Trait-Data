# Nowak_1999_Cebus_snapshot.R
#
# Snapshot for item Nowak_1999_Cebus: the genus CEBUS account in Nowak, R. M.
# (1999) Walker's Mammals of the World, 6th edition, Johns Hopkins University
# Press, printed pp. 553-555 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026). The BookReader page text was taken
# page by page and two OCR misreads were corrected against the page images
# ("estrus lasts 2-4 days", OCR "24 days"; "C. o. kaapori", OCR "C. 0.
# kaapori"). Misprints in the book itself are kept as printed: "110-20 ha.",
# "quadripeligics", "C. alibifrons trinitatis". Line-break hyphens were
# joined by the transcriber. Running heads are not part of the block.
# Page 554 is a photo plate; its captions are the whole of that page's text.
#
# The frozen snapshot is a CSV with one row per printed page:
#   source_page  printed book page
#   page_text    the page's account text, verbatim, "\n" between paragraphs
#
# Freeze rule: if the snapshot CSV already exists with different bytes, this
# script stops; a human must reconcile and replace it deliberately.
#
# Who read the values: AI assistant (Buddy), 2026-12-06, from the BookReader
# pages, with the visual checks noted above.
# Human visual check of snapshot: Pending human RA.

printed <- list(
  "553" = paste(c(
    "sha256:0d756e0ccf5cdae6|private:Nowak__1999/Primates/Nowak_1999_Cebus_snapshot.csv#source_page=553"
  ), collapse = "\n"),
  "554" = paste(c(
    "sha256:a13eb4ba0bf973b9|private:Nowak__1999/Primates/Nowak_1999_Cebus_snapshot.csv#source_page=554"
  ), collapse = "\n"),
  "555" = paste(c(
    "sha256:19f47bc6fcd888c1|private:Nowak__1999/Primates/Nowak_1999_Cebus_snapshot.csv#source_page=555"
  ), collapse = "\n")
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

snap <- data.frame(
  source_page = as.integer(names(printed)),
  page_text = unname(unlist(printed)),
  stringsAsFactors = FALSE
)

csv_escape <- function(x) {
  needs <- grepl('["\r\n,]', x)
  x <- gsub('"', '""', x, fixed = TRUE)
  ifelse(needs, paste0('"', x, '"'), x)
}
lines_out <- c(
  "source_page,page_text",
  paste(snap$source_page, csv_escape(snap$page_text), sep = ",")
)
content <- paste0(paste(lines_out, collapse = "\n"), "\n")

out <- file.path(item_dir, "Nowak_1999_Cebus_snapshot.csv")
if (file.exists(out)) {
  existing <- readBin(out, "raw", n = file.info(out)$size)
  fresh <- c(as.raw(c(0xEF, 0xBB, 0xBF)), charToRaw(enc2utf8(content)))
  if (!identical(existing, fresh)) {
    stop("Snapshot already exists with different content: ", out,
         " -- reconcile by hand; the frozen snapshot is not overwritten.")
  }
  message("Snapshot unchanged: ", out)
} else {
  con <- file(out, open = "wb")
  writeBin(as.raw(c(0xEF, 0xBB, 0xBF)), con)
  writeBin(charToRaw(enc2utf8(content)), con)
  close(con)
  message("Wrote snapshot: ", out, " (", nrow(snap), " pages)")
}
