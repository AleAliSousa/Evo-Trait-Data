# Nowak_1999_Erythrocebus_snapshot.R
#
# Snapshot for item Nowak_1999_Erythrocebus: the genus ERYTHROCEBUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 570-571
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Erythrocebus_pp570-571.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: TEN section blocks following the account's
# own structure and printed positions -- "heading" (p. 570: the
# order/family/genus line with the author line, and the common name),
# "taxonomy" (p. 570: the single-species paragraph, with the
# subgenus-of-Cercopithecus discussion), "description" (p. 570: the
# measurements and morphology paragraph), "ecology" (p. 570: the Hall
# habitat and behaviour paragraph), "home_range" (p. 570: the diet
# paragraph, closing with the Hall and Chism and Rowell home-range
# statements), "social" (p. 570: the long group-size and
# social-structure paragraph), "reproduction_570" (p. 570: the
# reproduction paragraph's first fragment, ending mid-sentence at the
# page turn, "... and that males"), "plate_571" (the p. 571 photo
# caption, printed between the fragments), "reproduction_571"
# (p. 571: the paragraph's continuation, from "reach sexual maturity
# 1-2 years later ..." through the Jones longevity record and the
# pyrrhonotus lore) and "status" (p. 571: the closing paragraph). The
# reproduction paragraph is one printed paragraph split across the
# pp. 570-571 page turn with the plate_571 caption between its
# fragments; the fragments stand at their printed positions, so no
# token is gained or lost (the Arctocebus / Brachyteles
# split-paragraph precedents).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("600\u2013875 mm",
#   "500\u2013750 mm", "7\u201313 kg", "4\u20137 kg", "2\u20133",
#   "7\u201334", "1\u20132 years", "November\u2013January"), and the
#   dashes stand as transcribed.
# - The account begins mid-page on p. 570, after the Cercopithecidae
#   family introduction, and ends in the left-hand column of p. 571;
#   the following genus is CHLOROCEBUS. No word or number in the
#   account needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, ecology,
#                 home_range, social, reproduction_570, plate_571,
#                 reproduction_571, status
#   locator       "Nowak 1999, Erythrocebus account, pp. 570-571" on
#                 every row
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
    "sha256:fae99a4cb2da8aeb|private:Nowak__1999/Primates/Nowak_1999_Erythrocebus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:a0915a57328756b3|private:Nowak__1999/Primates/Nowak_1999_Erythrocebus_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:614e09809d0ba06e|private:Nowak__1999/Primates/Nowak_1999_Erythrocebus_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:47a83049d6cabde0|private:Nowak__1999/Primates/Nowak_1999_Erythrocebus_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  home_range = paste(c(
    "sha256:44d0b9b5907e4dd3|private:Nowak__1999/Primates/Nowak_1999_Erythrocebus_snapshot.csv#section=home_range"
  ), collapse = "\n"),
  social = paste(c(
    "sha256:90cfc79d008c086e|private:Nowak__1999/Primates/Nowak_1999_Erythrocebus_snapshot.csv#section=social"
  ), collapse = "\n"),
  reproduction_570 = paste(c(
    "sha256:fcbd876501321028|private:Nowak__1999/Primates/Nowak_1999_Erythrocebus_snapshot.csv#section=reproduction_570"
  ), collapse = "\n"),
  plate_571 = paste(c(
    "sha256:2e68c9b22ae24d6e|private:Nowak__1999/Primates/Nowak_1999_Erythrocebus_snapshot.csv#section=plate_571"
  ), collapse = "\n"),
  reproduction_571 = paste(c(
    "sha256:e00f66328fe62647|private:Nowak__1999/Primates/Nowak_1999_Erythrocebus_snapshot.csv#section=reproduction_571"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:cf51188db4c59af5|private:Nowak__1999/Primates/Nowak_1999_Erythrocebus_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Erythrocebus account, pp. 570-571",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Erythrocebus_snapshot.csv")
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
