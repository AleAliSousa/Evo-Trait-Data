# Nowak_1999_Mandrillus_snapshot.R
#
# Snapshot for item Nowak_1999_Mandrillus: the genus MANDRILLUS account
# in Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 591-592 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Mandrillus_pp591-592.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: EIGHT section blocks following the account's
# own paragraph structure and printed positions -- "heading" (the
# order/family line, the genus heading, the common name, the
# two-species list and the systematics paragraph, all p. 591),
# "description" (p. 591: the measurements paragraph), "pelage"
# (p. 591: the ridges, grooves and coloration paragraph), "ecology"
# (p. 591: the beard, habitat, diet, movement, home-range and social
# unit paragraph, ending mid-word at the foot of p. 591 with "During
# the dry sea-"), "ecology_592" (p. 592: the continuation "son,
# however, ...", the Hoshino and Dixson studies and the Gartlan
# leucophaeus sentence), "reproduction" (p. 592: seasonal
# reproduction, the Carman and Feistner gestation figures, the
# interbirth interval, female maturity, the Hadidian and Bernstein
# estrous medians and the Hill gestation and longevity statements,
# ending "... adapt readily to captivity."), "status" (p. 592: the
# closing status paragraph) and "plate_592" (the photo caption block,
# which stands at the end of the account text as reported, at the
# foot of p. 592).
#
# Printed forms kept exactly as printed:
# - Ranges in this account stand in the transcription with plain
#   hyphens ("610-764 mm", "13-14 months"), and the hyphens stand as
#   transcribed; the sphinx gestation stands in its compressed
#   printed form "168-76 days"; see the reader for how it is carried.
# - The ecology paragraph breaks across the pp. 591-592 page turn
#   mid-word ("dry sea-" / "son"); the fragments stand in their own
#   blocks at their printed positions, and the caption block stands
#   after the account text at its reported position.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, pelage, ecology, ecology_592,
#                 reproduction, status, plate_592
#   locator       "Nowak 1999, Mandrillus account, pp. 591-592" on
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
    "sha256:269b72de90048288|private:Nowak__1999/Primates/Nowak_1999_Mandrillus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:f7b558793e1c5a8f|private:Nowak__1999/Primates/Nowak_1999_Mandrillus_snapshot.csv#section=description"
  ), collapse = "\n"),
  pelage = paste(c(
    "sha256:11701a41d26883fb|private:Nowak__1999/Primates/Nowak_1999_Mandrillus_snapshot.csv#section=pelage"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:8b58aa1a00b2f474|private:Nowak__1999/Primates/Nowak_1999_Mandrillus_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  ecology_592 = paste(c(
    "sha256:3c3295ad0ac42c42|private:Nowak__1999/Primates/Nowak_1999_Mandrillus_snapshot.csv#section=ecology_592"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:53e10f7f0a27e307|private:Nowak__1999/Primates/Nowak_1999_Mandrillus_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:ed82e751a7d3e643|private:Nowak__1999/Primates/Nowak_1999_Mandrillus_snapshot.csv#section=status"
  ), collapse = "\n"),
  plate_592 = paste(c(
    "sha256:88ec51f44ac39672|private:Nowak__1999/Primates/Nowak_1999_Mandrillus_snapshot.csv#section=plate_592"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Mandrillus account, pp. 591-592",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Mandrillus_snapshot.csv")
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
