# Nowak_1999_Leontopithecus_snapshot.R
#
# Snapshot for item Nowak_1999_Leontopithecus: the genus
# LEONTOPITHECUS account in Nowak, R. M. (1999) Walker's Mammals of
# the World, 6th edition, Johns Hopkins University Press, printed
# pp. 567-569 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Leontopithecus_pp567-569.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: THIRTEEN section blocks following the
# account's own structure and printed positions -- "heading" (p. 567:
# the order/family/genus line and author line, and the common name),
# "taxonomy" (p. 567: the four-species paragraph), "taxonomy_note"
# (p. 567: the Leontideus / Hershkovitz paragraph), "description"
# (p. 567: the measurements and pelage paragraph), "habitat" (p. 567:
# the forest-preference paragraph, ending mid-word at the page turn),
# "plate_568" (the p. 568 photo caption, printed between the
# fragments), "habitat_568" (p. 568: the paragraph's continuation),
# "ecology" (p. 568: the long paragraph carrying the densities, home
# ranges, territory sizes, group sizes and the whole reproduction
# set), "status" (p. 568: the endangered paragraph), "rosalia"
# (p. 568: the L. rosalia paragraph, ending mid-word at the page
# turn), "rosalia_569" (p. 569: the paragraph's continuation),
# "chrysomelas" (p. 569: the L. chrysomelas paragraph) and "caissara"
# (p. 569: the closing L. caissara paragraph).
#
# Printed forms kept exactly as printed:
# - Place names stand unaccented as printed (Sao Paulo, Parana,
#   Sao Joao); no diacritic is supplied.
# - Two breaks cross page turns mid-word: the habitat paragraph
#   breaks at pp. 567-568 ("... They are primarily in-" /
#   "sectivorous and frugivorous ...") with the p. 568 photo caption
#   between the fragments, and the rosalia paragraph breaks at
#   pp. 568-569 ("The total wild popula-" / "tion of L. rosalia
#   ..."). The fragments stand in their own blocks at their printed
#   positions (the Callimico / Avahi / Arctocebus page-turn
#   precedent).
# - The home-range and territory figures print their unit with the
#   book's full stop ("up to 200 ha.", "average 75 ha."); the stops
#   stand in the snapshot text.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, taxonomy_note, description,
#                 habitat, plate_568, habitat_568, ecology, status,
#                 rosalia, rosalia_569, chrysomelas, caissara
#   locator       "Nowak 1999, Leontopithecus account, pp. 567-569"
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
    "sha256:8d2102adab36dcf5|private:Nowak__1999/Primates/Nowak_1999_Leontopithecus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:f7c3224e4a0a0efa|private:Nowak__1999/Primates/Nowak_1999_Leontopithecus_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  taxonomy_note = paste(c(
    "sha256:b07a60fd72bcd9fc|private:Nowak__1999/Primates/Nowak_1999_Leontopithecus_snapshot.csv#section=taxonomy_note"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:3652942b8650d6f7|private:Nowak__1999/Primates/Nowak_1999_Leontopithecus_snapshot.csv#section=description"
  ), collapse = "\n"),
  habitat = paste(c(
    "sha256:45c677cf40805c89|private:Nowak__1999/Primates/Nowak_1999_Leontopithecus_snapshot.csv#section=habitat"
  ), collapse = "\n"),
  plate_568 = paste(c(
    "sha256:fce92b67999ae0a9|private:Nowak__1999/Primates/Nowak_1999_Leontopithecus_snapshot.csv#section=plate_568"
  ), collapse = "\n"),
  habitat_568 = paste(c(
    "sha256:a0d170e54d3416a6|private:Nowak__1999/Primates/Nowak_1999_Leontopithecus_snapshot.csv#section=habitat_568"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:6ceb3918feb7ff33|private:Nowak__1999/Primates/Nowak_1999_Leontopithecus_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:4f244cf1f002291c|private:Nowak__1999/Primates/Nowak_1999_Leontopithecus_snapshot.csv#section=status"
  ), collapse = "\n"),
  rosalia = paste(c(
    "sha256:da0cabc25b9a0e02|private:Nowak__1999/Primates/Nowak_1999_Leontopithecus_snapshot.csv#section=rosalia"
  ), collapse = "\n"),
  rosalia_569 = paste(c(
    "sha256:91dfd629a86b36f0|private:Nowak__1999/Primates/Nowak_1999_Leontopithecus_snapshot.csv#section=rosalia_569"
  ), collapse = "\n"),
  chrysomelas = paste(c(
    "sha256:1563de8bd3bc8f99|private:Nowak__1999/Primates/Nowak_1999_Leontopithecus_snapshot.csv#section=chrysomelas"
  ), collapse = "\n"),
  caissara = paste(c(
    "sha256:9852efb0a91766a6|private:Nowak__1999/Primates/Nowak_1999_Leontopithecus_snapshot.csv#section=caissara"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Leontopithecus account, pp. 567-569",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Leontopithecus_snapshot.csv")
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
