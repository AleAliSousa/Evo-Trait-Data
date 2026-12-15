# Nowak_1999_Hystrix_snapshot.R
#
# Snapshot for item Nowak_1999_Hystrix: the genus HYSTRIX account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 1645-1649 (volume 2).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0002nowa_d2q4).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Hystrix_pp1645-1649.md and this script
# embeds it verbatim. Words hyphenated across line breaks were joined
# by the transcriber. Running heads are not part of the blocks.
#
# Layout of this snapshot: EIGHT section blocks following the account's
# own paragraph structure -- "heading" (the order/family line, the genus
# heading, the common name and the three-subgenus, eight-species list,
# p. 1645), "thecurus" (the Thecurus paragraph, p. 1646), "acanthion"
# (the Acanthion paragraph, p. 1646), "hystrix_subgenus" (the subgenus
# Hystrix paragraph, split across pp. 1646-1647 mid-word
# ("espe-" / "cially") with the p. 1647 Sumatran porcupine plate caption
# standing between the fragments at its printed position, and closing
# with the H. cristata mammae sentence), "ecology" (the habitat and
# burrow, diet, and call and behaviour paragraphs, p. 1647),
# "reproduction" (the breeding paragraph, p. 1647), "status_europe"
# (the H. cristata-in-Europe controversy, split across the p. 1648
# plate page: the p. 1647 fragment, the p. 1648 plate captions at their
# printed position, and the p. 1649 continuation) and "status" (the
# closing status paragraph, p. 1649, ending "near threatened," -- the
# account end; the next genus, Petromus, begins on p. 1649).
#
# Page furniture: p. 1646 also carries an Atherurus plate above the
# Hystrix text; its caption was not part of the filed transcription and
# so does not stand here. The captions that DO stand in the blocks are
# the account's own Hystrix plate captions (pp. 1647-1648), at their
# printed positions; no statements are taken from captions.
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with plain hyphens
#   ("420-665 mm", "9-16 months"), and the hyphens stand as printed;
#   comma thousands separators ("3,500 meters") likewise.
# - The subgenus Hystrix paragraph breaks across the page turn
#   mid-word ("espe-" / "cially"); the fragments stand as separate
#   lines with the plate caption between them, as printed.
# - The mammae sentence cites "Weir 1974b" while the reproduction
#   paragraph cites "Weir (1974)"; each stands as printed.
# - The account's final sentence ends "near threatened," with a
#   trailing comma, as transcribed; that is the account end.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, thecurus, acanthion, hystrix_subgenus,
#                 ecology, reproduction, status_europe, status
#   locator       "Nowak 1999, Hystrix account, pp. 1645-1649" on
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
    "sha256:a6f317f02fd7e479|private:Nowak__1999/Rodentia/Nowak_1999_Hystrix_snapshot.csv#section=heading"
  ), collapse = "\n"),
  thecurus = paste(c(
    "sha256:d107e59caa86d89b|private:Nowak__1999/Rodentia/Nowak_1999_Hystrix_snapshot.csv#section=thecurus"
  ), collapse = "\n"),
  acanthion = paste(c(
    "sha256:185b698608496e40|private:Nowak__1999/Rodentia/Nowak_1999_Hystrix_snapshot.csv#section=acanthion"
  ), collapse = "\n"),
  hystrix_subgenus = paste(c(
    "sha256:c91c9453937d9e76|private:Nowak__1999/Rodentia/Nowak_1999_Hystrix_snapshot.csv#section=hystrix_subgenus"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:8d50eccf2b040937|private:Nowak__1999/Rodentia/Nowak_1999_Hystrix_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:8b8652b393281cca|private:Nowak__1999/Rodentia/Nowak_1999_Hystrix_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status_europe = paste(c(
    "sha256:b19ef8a0a9ef8578|private:Nowak__1999/Rodentia/Nowak_1999_Hystrix_snapshot.csv#section=status_europe"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:1899b187aba38f1e|private:Nowak__1999/Rodentia/Nowak_1999_Hystrix_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Hystrix account, pp. 1645-1649",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Hystrix_snapshot.csv")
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
