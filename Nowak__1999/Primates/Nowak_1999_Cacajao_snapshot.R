# Nowak_1999_Cacajao_snapshot.R
#
# Snapshot for item Nowak_1999_Cacajao: the genus CACAJAO account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 547-548 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Cacajao_pp547-548.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: EIGHT section blocks following the account's
# own structure and printed positions -- "heading" (p. 547: the
# order/family/genus line and author line, and the common name),
# "taxonomy" (p. 547: the two-species paragraph and list),
# "plate_547" (the p. 547 photo caption), "description" (p. 548: the
# measurements and head paragraph), "coloration" (p. 548: the
# subspecies colour paragraph), "ecology" (p. 548: the long closing
# paragraph's habitat, activity, diet, group-size and colony-hierarchy
# matter, through "... without apparent injury."), "reproduction"
# (the same paragraph's breeding matter, from "The breeding season
# ..." through the Jones longevity record) and "status" (the same
# paragraph's conservation matter, from "Both species of Cacajao are
# listed ..." to the end of the account). The closing passage is one
# printed paragraph; it stands in three blocks split at sentence
# boundaries, so no token is gained or lost (the Brachyteles
# closing-paragraph precedent).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("300\u2013570 mm",
#   "125\u2013210 mm", "2.7\u20133.5 kg", "30\u201350", "14\u201348 days"),
#   and the dashes stand as transcribed.
# - Spellings stand as printed, including "vermillion", "ouakary",
#   "ucayali" and "novaesi"; "appendix 1 of the CITES" stands with
#   the printed Arabic numeral.
# - The account begins mid-page on p. 547, in the right-hand column,
#   after the end of the Chiropotes account, and ends on p. 548; the
#   following genus is XENOTHRIX. No word or number in the account
#   needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, plate_547, description,
#                 coloration, ecology, reproduction, status
#   locator       "Nowak 1999, Cacajao account, pp. 547-548" on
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
    "sha256:6fb6c89d3fd44bb8|private:Nowak__1999/Primates/Nowak_1999_Cacajao_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:3f9ddf0a175aee2a|private:Nowak__1999/Primates/Nowak_1999_Cacajao_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  plate_547 = paste(c(
    "sha256:78993bde4cb3c94e|private:Nowak__1999/Primates/Nowak_1999_Cacajao_snapshot.csv#section=plate_547"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:d357d57e5911dc50|private:Nowak__1999/Primates/Nowak_1999_Cacajao_snapshot.csv#section=description"
  ), collapse = "\n"),
  coloration = paste(c(
    "sha256:6186ceda2d73ac7e|private:Nowak__1999/Primates/Nowak_1999_Cacajao_snapshot.csv#section=coloration"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:05761bb46cb28782|private:Nowak__1999/Primates/Nowak_1999_Cacajao_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:3b27a3bda138be77|private:Nowak__1999/Primates/Nowak_1999_Cacajao_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:d52fbbf22d7ec68f|private:Nowak__1999/Primates/Nowak_1999_Cacajao_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Cacajao account, pp. 547-548",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Cacajao_snapshot.csv")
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
