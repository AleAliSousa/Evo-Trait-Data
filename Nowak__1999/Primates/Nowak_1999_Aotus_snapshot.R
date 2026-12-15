# Nowak_1999_Aotus_snapshot.R
#
# Snapshot for item Nowak_1999_Aotus: the genus AOTUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 551-553 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Aotus_pp551-553.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: NINE section blocks following the account's
# own structure and printed positions -- "heading" (p. 551: the
# order/family/genus line and author line, the common name, the
# two-species-groups intro sentence, and the gray-neck and red-neck
# species lists), "taxonomy" (p. 551: the long paragraph of competing
# taxonomic arrangements, which ends mid-sentence at the page turn
# with "In contrast, Groves (in Wilson and Reeder 1993),"),
# "plate_552" (the p. 552 photo caption, which heads the page),
# "taxonomy_552" (p. 552: the continuation of the taxonomy
# paragraph), "description" (p. 552: the measurements and description
# paragraph), "ecology" (p. 552: the habitat, density and territory
# paragraph), "ecology_553" (p. 553: the group-composition paragraph),
# "reproduction" (p. 553: the birth-season and captive-reproduction
# paragraph, closing with the Jones longevity record) and "status"
# (p. 553: the closing paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("240\u2013370 mm",
#   "8\u2013242 individuals"), and the dashes stand as transcribed;
#   the gestation stands in its compressed printed form
#   "133\u201341 days" (see the reader for its expansion to 133-141).
# - One break crosses the pp. 551-552 turn: the taxonomy paragraph
#   breaks mid-sentence ("In contrast, Groves (in Wilson and
#   Reeder 1993)," / "Hershkovitz (1977), and Schneider et al.
#   (1993) considered ...") with the p. 552 caption between the
#   fragments. The fragments stand in their own blocks at their
#   printed positions.
# - The territories sentence prints its periods inside the figures'
#   abbreviations: "averaging 9.2 ha. in rainforests and 5 ha. in dry
#   forest" stands exactly so.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, plate_552, taxonomy_552,
#                 description, ecology, ecology_553, reproduction,
#                 status
#   locator       "Nowak 1999, Aotus account, pp. 551-553" on every row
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
    "sha256:1147ce0b38d59165|private:Nowak__1999/Primates/Nowak_1999_Aotus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:5aa60e9fa20b7024|private:Nowak__1999/Primates/Nowak_1999_Aotus_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  plate_552 = paste(c(
    "sha256:b3c6b39e4e52d776|private:Nowak__1999/Primates/Nowak_1999_Aotus_snapshot.csv#section=plate_552"
  ), collapse = "\n"),
  taxonomy_552 = paste(c(
    "sha256:c16ced6f25132fec|private:Nowak__1999/Primates/Nowak_1999_Aotus_snapshot.csv#section=taxonomy_552"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:3f534fcfa8066438|private:Nowak__1999/Primates/Nowak_1999_Aotus_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:216dd7afaef76a5b|private:Nowak__1999/Primates/Nowak_1999_Aotus_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  ecology_553 = paste(c(
    "sha256:15312ced6e59edd7|private:Nowak__1999/Primates/Nowak_1999_Aotus_snapshot.csv#section=ecology_553"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:b4c98029abfea45c|private:Nowak__1999/Primates/Nowak_1999_Aotus_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:721858837fa0e979|private:Nowak__1999/Primates/Nowak_1999_Aotus_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Aotus account, pp. 551-553",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Aotus_snapshot.csv")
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
