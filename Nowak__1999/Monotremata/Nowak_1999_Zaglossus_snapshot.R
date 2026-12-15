# Nowak_1999_Zaglossus_snapshot.R
#
# Snapshot for item Nowak_1999_Zaglossus: the genus ZAGLOSSUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 11-12 (volume 1).
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026). This account was transcribed from
# the PAGE IMAGES only, because this scan's BookReader text layer is
# corrupted (it drops small words and genus names and invents figures and
# whole species lists). An earlier text-layer harvest draft of this
# account -- which listed three Zaglossus species on a Flannery and
# Groves (1998) taxonomy and gave a 21-day gestation -- is superseded by
# this transcription in full: the printed account treats Zaglossus as a
# single species, Z. bruijni, and gives no gestation figure. Line-break
# hyphenations were joined by the transcriber. Running heads and the
# photo caption on p. 12 are not part of the block. The account name is
# printed bruijni (single i in the species epithet as set here); the
# snapshot keeps the printed spelling.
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
  "11" = paste(c(
    "sha256:12dbe9c5aca4f180|private:Nowak__1999/Monotremata/Nowak_1999_Zaglossus_snapshot.csv#source_page=11"
  ), collapse = "\n"),
  "12" = paste(c(
    "sha256:14b7da71a46fc777|private:Nowak__1999/Monotremata/Nowak_1999_Zaglossus_snapshot.csv#source_page=12"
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

out <- file.path(item_dir, "Nowak_1999_Zaglossus_snapshot.csv")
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
