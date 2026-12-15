# Nowak_1999_Pan_snapshot.R
#
# Snapshot for item Nowak_1999_Pan: the genus PAN account in Nowak,
# R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 622-626 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Pan_pp622-626.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: FIFTEEN section blocks following the
# account's own structure and printed positions -- "heading" (p. 622:
# the order/family/genus line, the common name, the two-species list,
# the generic-name controversy paragraph and the Napier and Napier
# 1967 diagnostic paragraph, which carries the "no tail" statement),
# "troglodytes_description" (p. 622: the species heading and the
# measurements paragraph, ending mid-sentence at the page turn with
# "(Dandelot in"), "plate_623" (the p. 623 photo caption),
# "troglodytes_ecology" (p. 623: the continuation "Meester and Setzer
# 1977). ...", the tool-use paragraph and the diurnal/diet
# paragraph), "troglodytes_community" (p. 624: the densities,
# communities and home-range paragraph), "plate_624" (the p. 624
# photo caption), "troglodytes_social" (p. 624: the inter-community
# and fusion-fission paragraph and the promiscuity paragraph, the
# latter ending mid-sentence at the page turn with "prevent
# lower-"), "troglodytes_social_625" (p. 625: the
# continuation "ranking males from mating with her. ..."),
# "troglodytes_reproduction" (p. 625: the Goodall / Van
# Lawick-Goodall reproduction and life-history paragraph),
# "troglodytes_status" (p. 625: the troglodytes status paragraph),
# "paniscus" (p. 625: the species heading and the description
# paragraph), "plate_625" (the paniscus photo caption),
# "paniscus_social" (p. 626: the Kano and Mulavwa community
# paragraph), "paniscus_reproduction" (p. 626: the Neugebauer
# reproduction paragraph) and "paniscus_status" (p. 626: the closing
# status paragraph). The two species-section headings stand at the
# heads of their blocks, as printed.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("635\u2013940 mm",
#   "0.05\u201326.00/sq km"), and the dashes stand as transcribed;
#   the two gestation figures stand in their compressed printed forms
#   "202\u201361 days" (troglodytes) and "220\u201330 days" (paniscus);
#   see the reader for how they are carried.
# - Two sentences break across page turns: the troglodytes
#   description breaks mid-sentence at the pp. 622-623 turn ("(Dandelot
#   in" / "Meester and Setzer 1977). ...", with the p. 623 caption
#   between the fragments), and the social paragraph breaks
#   mid-sentence at the pp. 624-625 turn ("prevent lower-" /
#   "ranking males ..."). The fragments stand in their own blocks at
#   their printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, troglodytes_description, plate_623,
#                 troglodytes_ecology, troglodytes_community,
#                 plate_624, troglodytes_social, troglodytes_social_625,
#                 troglodytes_reproduction, troglodytes_status,
#                 paniscus, plate_625, paniscus_social,
#                 paniscus_reproduction, paniscus_status
#   locator       "Nowak 1999, Pan account, pp. 622-626" on every row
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
    "sha256:428916e89e9a9f97|private:Nowak__1999/Primates/Nowak_1999_Pan_snapshot.csv#section=heading"
  ), collapse = "\n"),
  troglodytes_description = paste(c(
    "sha256:714efcd6a70b00f2|private:Nowak__1999/Primates/Nowak_1999_Pan_snapshot.csv#section=troglodytes_description"
  ), collapse = "\n"),
  plate_623 = paste(c(
    "sha256:ec8e6f74bb486500|private:Nowak__1999/Primates/Nowak_1999_Pan_snapshot.csv#section=plate_623"
  ), collapse = "\n"),
  troglodytes_ecology = paste(c(
    "sha256:daba610d68d496e7|private:Nowak__1999/Primates/Nowak_1999_Pan_snapshot.csv#section=troglodytes_ecology"
  ), collapse = "\n"),
  troglodytes_community = paste(c(
    "sha256:f6a7f114a44a8b6a|private:Nowak__1999/Primates/Nowak_1999_Pan_snapshot.csv#section=troglodytes_community"
  ), collapse = "\n"),
  plate_624 = paste(c(
    "sha256:b5dfca8bb4cecfd0|private:Nowak__1999/Primates/Nowak_1999_Pan_snapshot.csv#section=plate_624"
  ), collapse = "\n"),
  troglodytes_social = paste(c(
    "sha256:18d49d17b5e99356|private:Nowak__1999/Primates/Nowak_1999_Pan_snapshot.csv#section=troglodytes_social"
  ), collapse = "\n"),
  troglodytes_social_625 = paste(c(
    "sha256:45e32583c9c14c02|private:Nowak__1999/Primates/Nowak_1999_Pan_snapshot.csv#section=troglodytes_social_625"
  ), collapse = "\n"),
  troglodytes_reproduction = paste(c(
    "sha256:b7fc1c75efe84d5a|private:Nowak__1999/Primates/Nowak_1999_Pan_snapshot.csv#section=troglodytes_reproduction"
  ), collapse = "\n"),
  troglodytes_status = paste(c(
    "sha256:59339e6472adda27|private:Nowak__1999/Primates/Nowak_1999_Pan_snapshot.csv#section=troglodytes_status"
  ), collapse = "\n"),
  paniscus = paste(c(
    "sha256:6f075f9d2fec0bb9|private:Nowak__1999/Primates/Nowak_1999_Pan_snapshot.csv#section=paniscus"
  ), collapse = "\n"),
  plate_625 = paste(c(
    "sha256:6cbbefed2c7a2293|private:Nowak__1999/Primates/Nowak_1999_Pan_snapshot.csv#section=plate_625"
  ), collapse = "\n"),
  paniscus_social = paste(c(
    "sha256:7785cc8b72a2b952|private:Nowak__1999/Primates/Nowak_1999_Pan_snapshot.csv#section=paniscus_social"
  ), collapse = "\n"),
  paniscus_reproduction = paste(c(
    "sha256:c4534bbb45c1ef3d|private:Nowak__1999/Primates/Nowak_1999_Pan_snapshot.csv#section=paniscus_reproduction"
  ), collapse = "\n"),
  paniscus_status = paste(c(
    "sha256:580a32765ecabdf0|private:Nowak__1999/Primates/Nowak_1999_Pan_snapshot.csv#section=paniscus_status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Pan account, pp. 622-626",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Pan_snapshot.csv")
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
