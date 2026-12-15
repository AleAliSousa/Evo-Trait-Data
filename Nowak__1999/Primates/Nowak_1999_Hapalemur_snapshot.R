# Nowak_1999_Hapalemur_snapshot.R
#
# Snapshot for item Nowak_1999_Hapalemur: the genus HAPALEMUR
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 512-513
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Hapalemur_pp512-513.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: ELEVEN section blocks following the account's
# own structure and printed positions -- "plate_512a" (the first of the
# two p. 512 photo captions, printed ABOVE the account heading),
# "plate_512b" (the second p. 512 caption, also above the heading),
# "heading" (p. 512: the order/family/genus line with the author line,
# and the common name), "taxonomy" (p. 512: the three-species lead-in
# and the species list with distributions, one printed block),
# "description" (p. 512: the measurements and pelage paragraph),
# "anatomy" (p. 512: the wrist-gland paragraph), "ecology" (p. 512:
# the long natural-history paragraph -- the densities, territories,
# group sizes and the alaotrensis figures), "plate_513" (the p. 513
# photo caption, printed between the ecology and reproduction
# paragraphs), "reproduction" (p. 513: the griseus births paragraph,
# through the Jones longevity sentence), "status" (p. 513: the
# conservation paragraph) and "simus_status" (p. 513: the closing
# paragraph on H. simus). The captions stand at their printed
# positions, so no token is gained or lost.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("260\u2013458 mm",
#   "240\u2013560 mm", "1.0\u20132.5 kg", "47\u2013120/sq km",
#   "6\u201315 ha.", "3\u20135", "2\u20136"), and the dashes stand
#   as transcribed.
# - The gestation stands in its COMPRESSED printed form
#   "135\u201350 days"; the expansion to 135-150 happens only in the
#   reader, with the printed form kept in value_as_printed (the
#   Galagoides / Saguinus expansion precedent).
# - "also known subfossil material" stands as printed in the simus
#   distribution (no "from" is printed before "subfossil"); the
#   sentence "extracting juice and pulp with" anomaly of Daubentonia
#   has no counterpart here, and no word or number in the account
#   needed to be marked [illegible].
# - The account runs from p. 512 to p. 513; the following genus is
#   LEMUR, whose account begins on p. 513.
#
# The frozen snapshot is a CSV with one row per section:
#   section       plate_512a, plate_512b, heading, taxonomy,
#                 description, anatomy, ecology, plate_513,
#                 reproduction, status, simus_status
#   locator       "Nowak 1999, Hapalemur account, pp. 512-513" on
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
  plate_512a = paste(c(
    "sha256:0001057eb1cba715|private:Nowak__1999/Primates/Nowak_1999_Hapalemur_snapshot.csv#section=plate_512a"
  ), collapse = "\n"),
  plate_512b = paste(c(
    "sha256:92a05fab2e1bc7b8|private:Nowak__1999/Primates/Nowak_1999_Hapalemur_snapshot.csv#section=plate_512b"
  ), collapse = "\n"),
  heading = paste(c(
    "sha256:4c3d900904899448|private:Nowak__1999/Primates/Nowak_1999_Hapalemur_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:b9dc8050e8594b26|private:Nowak__1999/Primates/Nowak_1999_Hapalemur_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:ad60731b7897dede|private:Nowak__1999/Primates/Nowak_1999_Hapalemur_snapshot.csv#section=description"
  ), collapse = "\n"),
  anatomy = paste(c(
    "sha256:c727944d827d1462|private:Nowak__1999/Primates/Nowak_1999_Hapalemur_snapshot.csv#section=anatomy"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:f57e2d8bb1989396|private:Nowak__1999/Primates/Nowak_1999_Hapalemur_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  plate_513 = paste(c(
    "sha256:92a05fab2e1bc7b8|private:Nowak__1999/Primates/Nowak_1999_Hapalemur_snapshot.csv#section=plate_513"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:1f230717f218071d|private:Nowak__1999/Primates/Nowak_1999_Hapalemur_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:c12942096a9cbbd9|private:Nowak__1999/Primates/Nowak_1999_Hapalemur_snapshot.csv#section=status"
  ), collapse = "\n"),
  simus_status = paste(c(
    "sha256:04baf21219339da3|private:Nowak__1999/Primates/Nowak_1999_Hapalemur_snapshot.csv#section=simus_status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Hapalemur account, pp. 512-513",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Hapalemur_snapshot.csv")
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
