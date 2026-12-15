# Nowak_1999_Callithrix_snapshot.R
#
# Snapshot for item Nowak_1999_Callithrix: the genus CALLITHRIX account
# in Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 564-566 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Callithrix_pp564-566.md and this
# script embeds it verbatim. Words hyphenated across line breaks were
# joined by the transcriber, except the word split across the
# pp. 564-566 page turn (see below). Running heads are not part of the
# blocks (the p. 565 running head "CALLITHRIX" is not embedded).
#
# Layout of this snapshot: FIVE section blocks following the account's
# own paragraph structure -- "heading" (the order/family line, the
# genus heading, the common name, the 17-species list and the
# systematics paragraph, all p. 564), "description" (p. 564: the single
# long paragraph of measurements, pelage, habitat, diet, groups and
# home ranges, social system, vocal repertoire and scent glands,
# ending mid-word at the foot of p. 564 with "Data cited by Hayssen,
# Van Tienhoven, and Van Tien-"), "plate_565" (the p. 565 plate
# caption), "reproduction" (p. 566: the continuation "hoven (1993)
# indicate that...", the jacchus reproduction set, the litter-size
# sentence, the young-carrying sentence and the genus life-span
# sentence) and "status" (p. 566: the closing status paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with en dashes ("180\u2013300 mm",
#   "0.5\u201328.0 ha."), and the en dashes stand as printed; comma
#   thousands separators ("2,500 individuals") likewise.
# - The Hayssen-cited sentence breaks across the pp. 564-566 page turn
#   mid-word ("Van Tien-" / "hoven (1993)"), with the plate page
#   between the fragments; the fragments stand in their own blocks at
#   their printed positions, the plate block between them.
# - The gestation of C. jacchus stands in its compressed printed form
#   "130\u201350 days"; see the reader for how it is carried.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, plate_565, reproduction, status
#   locator       "Nowak 1999, Callithrix account, pp. 564-566" on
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
    "sha256:e5bd099fc1beb2d6|private:Nowak__1999/Primates/Nowak_1999_Callithrix_snapshot.csv#section=heading"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:7251427d28c20191|private:Nowak__1999/Primates/Nowak_1999_Callithrix_snapshot.csv#section=description"
  ), collapse = "\n"),
  plate_565 = paste(c(
    "sha256:c127e7887d07ea41|private:Nowak__1999/Primates/Nowak_1999_Callithrix_snapshot.csv#section=plate_565"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:0aa33962d2b57193|private:Nowak__1999/Primates/Nowak_1999_Callithrix_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:1a24b42d7393d882|private:Nowak__1999/Primates/Nowak_1999_Callithrix_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Callithrix account, pp. 564-566",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Callithrix_snapshot.csv")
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
