# Nowak_1999_Trachypithecus_snapshot.R
#
# Snapshot for item Nowak_1999_Trachypithecus: the genus
# TRACHYPITHECUS account in Nowak, R. M. (1999) Walker's Mammals of
# the World, 6th edition, Johns Hopkins University Press, printed
# pp. 602-604 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Trachypithecus_pp602-604.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: TWENTY-ONE section blocks following the
# account's own structure and printed positions -- "heading" (p. 602:
# the order/family/genus line, the common name, the nine-species list
# in its two subgenera), "taxonomy" (p. 602: the subgenus/synonym
# paragraph, with the Brandon-Jones 1984 views and the senex synonym),
# "description" (p. 602: the measurements paragraph, Brandon-Jones
# 1984), "johnii_ecology" (p. 602), "pileatus_ecology" (p. 602: the
# Stanford 1992 Bangladesh study), "phayrei_ecology" (p. 602),
# "densities" (p. 602: the vetulus densities and the MacKinnon 1986
# cristatus density), "home_ranges" (p. 602: the johnii and vetulus
# home ranges), "vetulus_groups" (p. 602: the vetulus group size, the
# male-takeover passage and the Chivers 1973 obscurus territories),
# "johnii_groups" (p. 602: the johnii group-size paragraph, ending
# mid-sentence at the page turn with "(Bennett"), "plate_603" (the
# p. 603 photo caption), "johnii_groups_603" (p. 603: the continuation
# "and Davies 1994; ..."), "reproduction" (p. 603: the seasonality,
# estrous, interbirth, gestation, litter, birth-weight, maturity and
# cristatus-longevity paragraph), "status" (p. 603: the USDI / IUCN /
# CITES paragraph), "johnii_status" (p. 603), "declines" (p. 603: the
# Khan 1978 peninsular Malaysia declines), "delacouri_status"
# (p. 603), "poliocephalus_status" (p. 603), "leucocephalus_status"
# (p. 603: the Tan 1985 paragraph fragment, ending mid-sentence at the
# page turn with "of Guangxi"), "plate_604" (the p. 604 photo caption)
# and "leucocephalus_status_604" (p. 604: the continuation "Province,
# southeastern China, ...").
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("400\u2013760 mm",
#   "116\u2013327/sq km"), and the dashes stand as transcribed; the
#   obscurus gestation stands in its compressed printed form
#   "140\u201350 days"; see the reader for how it is carried.
# - Two sentences break across page turns: the johnii group-size
#   paragraph breaks mid-sentence at the pp. 602-603 turn ("(Bennett" /
#   "and Davies 1994; ...", with the p. 603 caption between the
#   fragments), and the Tan 1985 paragraph breaks mid-sentence at the
#   pp. 603-604 turn ("of Guangxi" / "Province, southeastern China,
#   ...", with the p. 604 caption between the fragments). The fragments
#   stand in their own blocks at their printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, johnii_ecology,
#                 pileatus_ecology, phayrei_ecology, densities,
#                 home_ranges, vetulus_groups, johnii_groups, plate_603,
#                 johnii_groups_603, reproduction, status, johnii_status,
#                 declines, delacouri_status, poliocephalus_status,
#                 leucocephalus_status, plate_604,
#                 leucocephalus_status_604
#   locator       "Nowak 1999, Trachypithecus account, pp. 602-604" on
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
    "sha256:3096c788e985f987|private:Nowak__1999/Primates/Nowak_1999_Trachypithecus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:ad249423cb7f0ef6|private:Nowak__1999/Primates/Nowak_1999_Trachypithecus_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:a3367186079dd4af|private:Nowak__1999/Primates/Nowak_1999_Trachypithecus_snapshot.csv#section=description"
  ), collapse = "\n"),
  johnii_ecology = paste(c(
    "sha256:bf7733d327d1a7ad|private:Nowak__1999/Primates/Nowak_1999_Trachypithecus_snapshot.csv#section=johnii_ecology"
  ), collapse = "\n"),
  pileatus_ecology = paste(c(
    "sha256:5c84f451feb5c051|private:Nowak__1999/Primates/Nowak_1999_Trachypithecus_snapshot.csv#section=pileatus_ecology"
  ), collapse = "\n"),
  phayrei_ecology = paste(c(
    "sha256:0a173fef46d20a6a|private:Nowak__1999/Primates/Nowak_1999_Trachypithecus_snapshot.csv#section=phayrei_ecology"
  ), collapse = "\n"),
  densities = paste(c(
    "sha256:3f88222038ba262c|private:Nowak__1999/Primates/Nowak_1999_Trachypithecus_snapshot.csv#section=densities"
  ), collapse = "\n"),
  home_ranges = paste(c(
    "sha256:921f7b2bd4a4d815|private:Nowak__1999/Primates/Nowak_1999_Trachypithecus_snapshot.csv#section=home_ranges"
  ), collapse = "\n"),
  vetulus_groups = paste(c(
    "sha256:507822ed5a874cc9|private:Nowak__1999/Primates/Nowak_1999_Trachypithecus_snapshot.csv#section=vetulus_groups"
  ), collapse = "\n"),
  johnii_groups = paste(c(
    "sha256:0d55ad5e205d0023|private:Nowak__1999/Primates/Nowak_1999_Trachypithecus_snapshot.csv#section=johnii_groups"
  ), collapse = "\n"),
  plate_603 = paste(c(
    "sha256:de860113bfb324bb|private:Nowak__1999/Primates/Nowak_1999_Trachypithecus_snapshot.csv#section=plate_603"
  ), collapse = "\n"),
  johnii_groups_603 = paste(c(
    "sha256:fa574a4e53d1f94b|private:Nowak__1999/Primates/Nowak_1999_Trachypithecus_snapshot.csv#section=johnii_groups_603"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:7343cd680c0a4adb|private:Nowak__1999/Primates/Nowak_1999_Trachypithecus_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:b1474f2c71c4c87d|private:Nowak__1999/Primates/Nowak_1999_Trachypithecus_snapshot.csv#section=status"
  ), collapse = "\n"),
  johnii_status = paste(c(
    "sha256:d0d51996aeee3b12|private:Nowak__1999/Primates/Nowak_1999_Trachypithecus_snapshot.csv#section=johnii_status"
  ), collapse = "\n"),
  declines = paste(c(
    "sha256:5fc82e66fb4e53f9|private:Nowak__1999/Primates/Nowak_1999_Trachypithecus_snapshot.csv#section=declines"
  ), collapse = "\n"),
  delacouri_status = paste(c(
    "sha256:1419487f6e2dc5d3|private:Nowak__1999/Primates/Nowak_1999_Trachypithecus_snapshot.csv#section=delacouri_status"
  ), collapse = "\n"),
  poliocephalus_status = paste(c(
    "sha256:3c2c0f93578eb79c|private:Nowak__1999/Primates/Nowak_1999_Trachypithecus_snapshot.csv#section=poliocephalus_status"
  ), collapse = "\n"),
  leucocephalus_status = paste(c(
    "sha256:d0542f43c179fdbf|private:Nowak__1999/Primates/Nowak_1999_Trachypithecus_snapshot.csv#section=leucocephalus_status"
  ), collapse = "\n"),
  plate_604 = paste(c(
    "sha256:7d6a508d2f8a95c8|private:Nowak__1999/Primates/Nowak_1999_Trachypithecus_snapshot.csv#section=plate_604"
  ), collapse = "\n"),
  leucocephalus_status_604 = paste(c(
    "sha256:4b19eeda75b49c4d|private:Nowak__1999/Primates/Nowak_1999_Trachypithecus_snapshot.csv#section=leucocephalus_status_604"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Trachypithecus account, pp. 602-604",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Trachypithecus_snapshot.csv")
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
