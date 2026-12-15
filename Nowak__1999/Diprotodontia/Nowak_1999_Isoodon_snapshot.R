# Nowak_1999_Isoodon_snapshot.R
#
# Snapshot for item Nowak_1999_Isoodon: the genus ISOODON account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 73-75 (volume 1).
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026). This account was transcribed from
# the PAGE IMAGES only, because this scan's BookReader text layer is
# corrupted (it drops small words, duplicates paragraphs from other
# accounts, and invents figures). An earlier text-layer harvest draft of
# this account is superseded by this transcription in full. Line-break
# hyphenations were joined by the transcriber. Running heads and the
# photo caption on p. 74 are not part of the block.
# Two things to verify at the human visual check: (1) the order heading
# is transcribed as DIPROTODONTIA; PERAMELIDAE -- an earlier (unreliable)
# text-layer reading gave the order as PERAMELEMORPHIA, so the printed
# heading should be confirmed against the page; the item is filed under
# the order as transcribed. (2) The I. auratus head-body length on p. 74
# reads 210-95 mm as printed -- evidently a misprint for 210-295 mm; it is
# kept as printed and the reader flags it [as printed] with NA bounds.
#
# The frozen snapshot is a CSV with one row per printed page:
#   source_page  printed book page
#   page_text    the page's account text, verbatim, "\n" between paragraphs
#
# Freeze rule: if the snapshot CSV already exists with different bytes, this
# script stops; a human must reconcile and replace it deliberately.
#
# Who read the values: AI assistant (Buddy), 2026-12-07, from the BookReader
# page images, per the method note above.
# Human visual check of snapshot: Pending human RA.

printed <- list(
  "73" = paste(c(
    "sha256:edb7ff6a4cbf8f6d|private:Nowak__1999/Diprotodontia/Nowak_1999_Isoodon_snapshot.csv#source_page=73"
  ), collapse = "\n"),
  "74" = paste(c(
    "sha256:9d1ab8f9be0471b4|private:Nowak__1999/Diprotodontia/Nowak_1999_Isoodon_snapshot.csv#source_page=74"
  ), collapse = "\n"),
  "75" = paste(c(
    "sha256:12e287eb81281646|private:Nowak__1999/Diprotodontia/Nowak_1999_Isoodon_snapshot.csv#source_page=75"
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

out <- file.path(item_dir, "Nowak_1999_Isoodon_snapshot.csv")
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
