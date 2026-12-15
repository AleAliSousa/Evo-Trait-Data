# Nowak_1999_Callimico_snapshot.R
#
# Snapshot for item Nowak_1999_Callimico: the genus CALLIMICO account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 559-560 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Callimico_pp559-560.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: TEN section blocks following the account's
# own structure and printed positions -- "heading" (p. 559: the
# order/family/genus line and author line, and the common name),
# "taxonomy" (p. 559: the single-species paragraph), "description"
# (p. 559: the measurements and pelage paragraph), "morphology"
# (p. 559: the facial-appearance and dental paragraph), "habitat"
# (p. 559: the forest-preference paragraph), "ecology" (p. 559: the
# northwestern Bolivia study paragraph -- home ranges and group sizes),
# "reproduction_559" (p. 559: the births and reproduction paragraph,
# ending mid-word at the page turn), "plate_560" (the p. 560 photo
# caption, printed between the fragments), "reproduction_560" (p. 560:
# the paragraph's continuation -- sexual maturity and the longevity
# record) and "status" (p. 560: the closing paragraph).
#
# Printed forms kept exactly as printed:
# - The compressed ranges stand as printed: head and body length
#   "210\u201334 mm" and the gestation range "139\u201380 days". The
#   reader expands both (the Galagoides / Saguinus compressed-form
#   precedent); the printed forms stand in value_as_printed.
# - One break crosses the pp. 559-560 turn: the reproduction paragraph
#   breaks mid-word ("... Weaning is completed by 12 weeks and sex-" /
#   "ual maturity is attained at 18\u201324 months ...") with the
#   p. 560 photo caption between the fragments. The fragments stand in
#   their own blocks at their printed positions (the Avahi /
#   Arctocebus page-turn precedent).
# - The caption names the animal "Goeldi's marmoset", the heading
#   "Goeldi's Monkey"; both stand as printed.
# - The vocalisation stands as transcribed with its quotation marks
#   ("truuu", three u's).
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, morphology, habitat,
#                 ecology, reproduction_559, plate_560, reproduction_560,
#                 status
#   locator       "Nowak 1999, Callimico account, pp. 559-560" on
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
    "sha256:d09b906edde97cc7|private:Nowak__1999/Primates/Nowak_1999_Callimico_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:dd6d666481884c03|private:Nowak__1999/Primates/Nowak_1999_Callimico_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:0681de650a53b62e|private:Nowak__1999/Primates/Nowak_1999_Callimico_snapshot.csv#section=description"
  ), collapse = "\n"),
  morphology = paste(c(
    "sha256:cc856eea228dbc0e|private:Nowak__1999/Primates/Nowak_1999_Callimico_snapshot.csv#section=morphology"
  ), collapse = "\n"),
  habitat = paste(c(
    "sha256:68380c4cfc77ae11|private:Nowak__1999/Primates/Nowak_1999_Callimico_snapshot.csv#section=habitat"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:04e74cd6e9dc6a4c|private:Nowak__1999/Primates/Nowak_1999_Callimico_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  reproduction_559 = paste(c(
    "sha256:363329b5b6fc90d5|private:Nowak__1999/Primates/Nowak_1999_Callimico_snapshot.csv#section=reproduction_559"
  ), collapse = "\n"),
  plate_560 = paste(c(
    "sha256:b1157106522dc7af|private:Nowak__1999/Primates/Nowak_1999_Callimico_snapshot.csv#section=plate_560"
  ), collapse = "\n"),
  reproduction_560 = paste(c(
    "sha256:d69563eff7c94fad|private:Nowak__1999/Primates/Nowak_1999_Callimico_snapshot.csv#section=reproduction_560"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:18cc2c1cb5167d1c|private:Nowak__1999/Primates/Nowak_1999_Callimico_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Callimico account, pp. 559-560",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Callimico_snapshot.csv")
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
