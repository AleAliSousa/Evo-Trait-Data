# Nowak_1999_Allenopithecus_snapshot.R
#
# Snapshot for item Nowak_1999_Allenopithecus: the genus
# ALLENOPITHECUS account in Nowak, R. M. (1999) Walker's Mammals of
# the World, 6th edition, Johns Hopkins University Press, printed
# pp. 576-577 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Allenopithecus_pp576-577.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: FIVE section blocks following the account's
# own structure and printed positions -- "heading" (p. 576: the
# order/family/genus line, the common name, the single-species line
# and the taxonomy paragraph), "description" (p. 576: the measurements
# and colour paragraph and the Groves (1989) differences paragraph),
# "ecology" (p. 576: the baboon-resemblance and Gautier troops
# paragraph), "plate_577" (the p. 577 photo caption, followed as
# printed by the two sentences about the National Zoo captives) and
# "reproduction" (p. 577: the closing paragraph -- the birth weight,
# the weaning age, the longevity record and the status sentences).
#
# Printed forms kept exactly as printed:
# - The measurement ranges stand with the plain hyphens of the page
#   ("400-510 mm", "350-520 mm"), as transcribed.
# - The Groves (1989) paragraph prints "there is some facial
#   elongation" TWICE (once before the molar-teeth clause and once
#   after it). The duplication is a feature of the printed text and
#   stands twice here; it is not a transcription error.
# - The p. 577 caption block includes, as printed, the two sentences
#   about the National Zoo captives that follow the caption line.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, ecology, plate_577,
#                 reproduction
#   locator       "Nowak 1999, Allenopithecus account, pp. 576-577"
#                 on every row
#   section_text  the section's account text, verbatim, "\n" between
#                 lines
#
# Freeze rule: if the snapshot CSV already exists with different bytes, this
# script stops; a human must reconcile and replace it deliberately.
#
# Who read the values: AI assistant (Buddy), 2026-12-08, from the BookReader
# page images, per the method note above.
# Human visual check of snapshot: Pending human RA.

sections <- list(
  heading = paste(c(
    "sha256:29471c001cc36d58|private:Nowak__1999/Primates/Nowak_1999_Allenopithecus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:f0a242275daa708f|private:Nowak__1999/Primates/Nowak_1999_Allenopithecus_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:7657264ed2bfea22|private:Nowak__1999/Primates/Nowak_1999_Allenopithecus_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  plate_577 = paste(c(
    "sha256:7038a0c515afa060|private:Nowak__1999/Primates/Nowak_1999_Allenopithecus_snapshot.csv#section=plate_577"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:2931985842da0f2f|private:Nowak__1999/Primates/Nowak_1999_Allenopithecus_snapshot.csv#section=reproduction"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Allenopithecus account, pp. 576-577",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Allenopithecus_snapshot.csv")
render <- function(path) {
  con <- file(path, open = "wb")
  writeBin(as.raw(c(0xEF, 0xBB, 0xBF)), con)
  utils::write.csv(frozen_source, con, row.names = FALSE,
                   fileEncoding = "UTF-8")
  close(con)
}
if (file.exists(out)) {
  tmp <- tempfile(fileext = ".csv")
  render(tmp)
  existing <- readBin(out, "raw", n = file.info(out)$size)
  fresh <- readBin(tmp, "raw", n = file.info(tmp)$size)
  unlink(tmp)
  if (!identical(existing, fresh)) {
    stop("Snapshot already exists with different content: ", out,
         " -- reconcile by hand; the frozen snapshot is not overwritten.")
  }
  message("Snapshot unchanged: ", out)
} else {
  render(out)
  message("Wrote snapshot: ", out, " (", nrow(frozen_source), " sections)")
}
