# Nowak_1999_Cercopithecus_snapshot.R
#
# Snapshot for item Nowak_1999_Cercopithecus: the genus CERCOPITHECUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 573-575
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Cercopithecus_pp573-575.md and this
# script embeds it verbatim. Words hyphenated across line breaks were
# joined by the transcriber, except where a word is split across a
# page turn (see below). Running heads are not part of the blocks.
#
# Layout of this snapshot: FIVE section blocks following the account's
# own paragraph structure -- "heading" (p. 573: the order/family line,
# the genus heading, the common name, the 20-species list, and the
# Chlorocebus paragraph that breaks off mid-word at the foot of
# p. 573), "description" (p. 574: the continuation of the Chlorocebus
# paragraph, the measurements paragraph, the pelage paragraph, the
# habitat paragraph and the diet paragraph), "ecology" (p. 574: the
# home-range paragraph, the De Brazza's monkeys photo caption, the six
# social-structure paragraphs, and the territorial paragraph that
# breaks off mid-word at the foot of p. 574), "reproduction" (p. 575:
# the continuation of the territorial paragraph with the vocalization
# count, and the long reproduction paragraph) and "status" (p. 575:
# the IUCN paragraph, the USDI paragraph and the closing paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with plain hyphens
#   ("325-700 mm", "4.1-6.0 ha.", "13-27"), and the hyphens stand as
#   printed; comma thousands separators ("500-1,000 mm",
#   "330-1,001 meters") likewise.
# - Two sentences break across page turns mid-word: the Chlorocebus
#   paragraph ends p. 573 with "have included Al-" and resumes on
#   p. 574 with "lenopithecus, ..."; and the territorial paragraph
#   ends p. 574 with "Rudran (1978) stat-" and resumes on p. 575 with
#   "ed that aggressive interaction ...". The fragments stand in their
#   own blocks at their printed positions.
# - The photo caption on p. 574 stands at its printed position inside
#   the ecology block, in the form in which it stands in the filed
#   transcription (the bracketed "[Photo caption: ...]" line is the
#   transcriber's marker for the caption).
# - The gestation sentence on p. 575 attributes its longest figure to
#   "C. badius", a name that is NOT among the account's 20 listed
#   species; the name stands in the snapshot exactly as printed. See
#   the reader and README for how it is (not) carried.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, ecology, reproduction, status
#   locator       "Nowak 1999, Cercopithecus account, pp. 573-575" on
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
    "sha256:436a99a23b1e8d0f|private:Nowak__1999/Primates/Nowak_1999_Cercopithecus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:d4322914b66dc687|private:Nowak__1999/Primates/Nowak_1999_Cercopithecus_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:54f5907b685b726d|private:Nowak__1999/Primates/Nowak_1999_Cercopithecus_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:00a11e691c7af735|private:Nowak__1999/Primates/Nowak_1999_Cercopithecus_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:a13c51b2b850be34|private:Nowak__1999/Primates/Nowak_1999_Cercopithecus_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Cercopithecus account, pp. 573-575",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Cercopithecus_snapshot.csv")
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
