# Nowak_1999_Gorilla_snapshot.R
#
# Snapshot for item Nowak_1999_Gorilla: the genus GORILLA account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 618-622 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Gorilla_pp618-622.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: FOURTEEN section blocks following the
# account's own structure and printed positions -- "heading" (p. 618:
# the order/family/genus line with the author line, and the common
# name), "taxonomy" (p. 618: the single-species paragraph's first
# fragment, ending mid-sentence at the page turn with "... at the"),
# "plate_619" (the p. 619 photo plate caption), "plate_620" (the
# p. 620 photo caption), "taxonomy_620" (p. 620: the taxonomy
# paragraph's continuation, from "mouth of the Congo River." through
# the generic-distinctness discussion), "description" (p. 620: the
# measurements and morphology passage, "When standing on two feet
# ..." through the Napier and Napier skull sentence), "ecology"
# (p. 620: the habitat, locomotion and daily-activity paragraph,
# ending mid-sentence at the page turn with "Goodall and"),
# "ecology_621" (p. 621: the continuation "Groves (1977) stated
# ...", closing the movement and diet matter), "community" (p. 621:
# the densities and home-range passage, through the
# movement-determinant discussion), "social" (p. 621: the
# intragroup-relations, group-size and emigration passage),
# "vocalizations"
# (p. 621: the vocalization and chest-beating passage),
# "reproduction" (p. 621: the breeding-season, reproduction and
# longevity passage, from "According to Schaller (1963), there is
# no evidence ..." through the captive longevity record),
# "status" (p. 621: the captive-breeding and status passage) and
# "status_622" (p. 622: the closing population-estimates paragraph).
# Three printed paragraphs are split at sentence boundaries into
# their subject blocks (the p. 620 taxonomy/description paragraph,
# the p. 621 community/social paragraph, and the p. 621
# vocalizations/reproduction/status paragraph), and two sentences
# break across page turns: the taxonomy sentence at the pp. 618-620
# turn (the p. 619 plate page and the p. 620 caption between the
# fragments) and the ecology sentence at the pp. 620-621 turn. The
# fragments stand in their own blocks at their printed positions, so
# no token is gained or lost (the Brachyteles split-paragraph
# precedent).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes
#   ("1.25\u20131.75 meters", "0.35\u20130.75/sq km",
#   "4\u20138 members"), and the dashes stand as transcribed.
# - The account begins at the foot of p. 618 and ends on p. 622,
#   immediately before the Pan account on the same page (Gorilla
#   precedes Pan in the printed order). Readings checked at the
#   highest magnification in the transcription: the p. 619
#   caption's "not more than 36 hours old" and the chest breadth
#   "508 mm" on p. 620. No word or number in the account needed to
#   be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, plate_619, plate_620,
#                 taxonomy_620, description, ecology, ecology_621,
#                 community, social, vocalizations, reproduction,
#                 status, status_622
#   locator       "Nowak 1999, Gorilla account, pp. 618-622" on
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
    "sha256:d0fa9995e7e7c854|private:Nowak__1999/Primates/Nowak_1999_Gorilla_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:25dacb21bf3acc9a|private:Nowak__1999/Primates/Nowak_1999_Gorilla_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  plate_619 = paste(c(
    "sha256:54eb85810c8d86c9|private:Nowak__1999/Primates/Nowak_1999_Gorilla_snapshot.csv#section=plate_619"
  ), collapse = "\n"),
  plate_620 = paste(c(
    "sha256:5868636c7e57963f|private:Nowak__1999/Primates/Nowak_1999_Gorilla_snapshot.csv#section=plate_620"
  ), collapse = "\n"),
  taxonomy_620 = paste(c(
    "sha256:33987d1f61173f1f|private:Nowak__1999/Primates/Nowak_1999_Gorilla_snapshot.csv#section=taxonomy_620"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:bf59b9ae3e846091|private:Nowak__1999/Primates/Nowak_1999_Gorilla_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:1701eb9bdf7ffb0a|private:Nowak__1999/Primates/Nowak_1999_Gorilla_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  ecology_621 = paste(c(
    "sha256:3acd80ac173e4025|private:Nowak__1999/Primates/Nowak_1999_Gorilla_snapshot.csv#section=ecology_621"
  ), collapse = "\n"),
  community = paste(c(
    "sha256:b4c528c91feccc99|private:Nowak__1999/Primates/Nowak_1999_Gorilla_snapshot.csv#section=community"
  ), collapse = "\n"),
  social = paste(c(
    "sha256:57fdb522c454cc14|private:Nowak__1999/Primates/Nowak_1999_Gorilla_snapshot.csv#section=social"
  ), collapse = "\n"),
  vocalizations = paste(c(
    "sha256:749f0c33a700d516|private:Nowak__1999/Primates/Nowak_1999_Gorilla_snapshot.csv#section=vocalizations"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:7e9f067513d96a7a|private:Nowak__1999/Primates/Nowak_1999_Gorilla_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:5193712f005bbfc1|private:Nowak__1999/Primates/Nowak_1999_Gorilla_snapshot.csv#section=status"
  ), collapse = "\n"),
  status_622 = paste(c(
    "sha256:6504dfe95c901881|private:Nowak__1999/Primates/Nowak_1999_Gorilla_snapshot.csv#section=status_622"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Gorilla account, pp. 618-622",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Gorilla_snapshot.csv")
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
