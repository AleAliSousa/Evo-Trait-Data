# Nowak_1999_Microcebus_snapshot.R
#
# Snapshot for item Nowak_1999_Microcebus: the genus MICROCEBUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 505-507
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Microcebus_pp505-507.md and this
# script embeds it verbatim. Words hyphenated across line breaks were
# joined by the transcriber. Running heads are not part of the blocks.
#
# Layout of this snapshot: SIX section blocks following the account's
# own paragraph structure -- "heading" (p. 505: the order/family line,
# the genus heading, the author line, the common name, the 3-species
# list, and the first fragment of the systematics paragraph, which the
# page turn splits mid-sentence), "plate_506" (the p. 506 photo
# caption, printed between the two fragments of that sentence),
# "description" (p. 506: the systematics continuation, the
# measurements paragraph, the habitat paragraph, and the
# torpor-and-diet paragraph), "ecology" (p. 506: the density,
# home-range and group paragraph), "reproduction" (p. 506: the
# vocalizations and reproduction paragraph) and "status" (pp. 506-507:
# the closing conservation paragraph, split across the page turn
# mid-word -- "vulnera-" / "ble." -- the two fragments standing as
# separate lines, as filed).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with plain hyphens
#   ("125-50 mm", "39-98 grams", "1,300-2,600/sq km"), and the
#   hyphens stand as printed.
# - The head-body length of M. murinus and M. rufus is printed in
#   DESCENDING order, "usually 125-50 mm"; it stands as printed and
#   is never reordered or corrected (see the reader).
# - The systematics paragraph breaks across the pp. 505-506 page
#   turn mid-sentence ("...M. coquereli, is" / "here assigned to the
#   separate genus Mirza..."), with the photo caption printed
#   between the fragments; the fragments and the caption stand at
#   their printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, plate_506, description, ecology,
#                 reproduction, status
#   locator       "Nowak 1999, Microcebus account, pp. 505-507" on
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
    "sha256:d6c26379859303f5|private:Nowak__1999/Primates/Nowak_1999_Microcebus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  plate_506 = paste(c(
    "sha256:3bc25535e3da0b7e|private:Nowak__1999/Primates/Nowak_1999_Microcebus_snapshot.csv#section=plate_506"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:0cd5965913123d99|private:Nowak__1999/Primates/Nowak_1999_Microcebus_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:0dbe65b46715a58b|private:Nowak__1999/Primates/Nowak_1999_Microcebus_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:4a1f03b874dee0f8|private:Nowak__1999/Primates/Nowak_1999_Microcebus_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:22aff2889b50411e|private:Nowak__1999/Primates/Nowak_1999_Microcebus_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Microcebus account, pp. 505-507",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Microcebus_snapshot.csv")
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
