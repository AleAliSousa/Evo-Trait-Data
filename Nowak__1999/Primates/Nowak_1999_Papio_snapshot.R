# Nowak_1999_Papio_snapshot.R
#
# Snapshot for item Nowak_1999_Papio: the genus PAPIO account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 588-591 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Papio_pp588-591.md and this script
# embeds it verbatim. The account's prose runs pp. 588-590; a final
# Papio illustration caption stands at the top of p. 591, immediately
# above the Mandrillus account, and is included at its printed
# position. Words hyphenated across line breaks were joined by the
# transcriber, except where a word is split across a page or column
# turn (see below). Running heads are not part of the blocks.
#
# Layout of this snapshot: FOURTEEN section blocks following the
# account's own paragraph structure -- "heading" (the order/family/
# genus line, the common name, and the five-species list),
# "systematics" (the authority and systematics paragraph),
# "description" (the measurements paragraph: hamadryas, then the
# pooled set for the other four species), "ecology" (habitat and
# diet), "ranging" (the Wolfheim densities, the group home range,
# and the hamadryas social-organization paragraph that breaks off
# mid-sentence at the foot of p. 588), "plate_589" (the p. 589 photo
# caption), "society_589a" (the continuation of the social paragraph,
# the single-male-units paragraph, and the grooming paragraph that
# breaks off mid-sentence), "society_589b" (the continuation, the
# Sigg clan paragraph, and the three-species social-structure
# paragraph that breaks off mid-sentence), "plate_590" (the p. 590
# photo caption), "behaviour_590" (the continuation and the
# hybrid-zone paragraph), "reproduction_hamadryas" (the Kummer /
# Hayssen / Jones paragraph), "reproduction_other" (the
# other-species reproduction paragraph), "status" (the closing
# paragraph) and "plate_591" (the final caption at the top of
# p. 591).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with en dashes ("610\u2013762 mm",
#   "1.12\u201363.00/sq km", "170\u201373 days"), and the en dashes stand as
#   printed; comma thousands separators ("508\u20131,143 mm") likewise.
# - The gestation of P. hamadryas is printed in the compressed form
#   "170\u201373 days"; the expansion to 170-173 is the reader's, recorded
#   there and in the README -- the snapshot keeps the printed form.
# - Three sentences break across page or column turns and stand as
#   fragments at their printed positions: the social-organization
#   paragraph ends p. 588 with "...the older male bringing up" and
#   resumes on p. 589 with "the rear and accepting or rejecting the
#   indicated direction.", across the plate caption; the grooming
#   paragraph ends "...move along at a fast pace; males" and resumes
#   "usually lag behind..."; the social-structure paragraph ends
#   p. 589 with "A young or" and resumes on p. 590 with "subadult
#   male moves well ahead of the column...", across the plate
#   caption; and the other-species reproduction paragraph breaks
#   mid-word within p. 590 ("from Oc-" / "tober to December."), the
#   fragments standing as separate lines within the block, as
#   transcribed.
# - Quotes stand as straight ASCII, per the filed transcription.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, systematics, description, ecology,
#                 ranging, plate_589, society_589a, society_589b,
#                 plate_590, behaviour_590, reproduction_hamadryas,
#                 reproduction_other, status, plate_591
#   locator       "Nowak 1999, Papio account, pp. 588-591" on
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
    "sha256:10235398d59b3b96|private:Nowak__1999/Primates/Nowak_1999_Papio_snapshot.csv#section=heading"
  ), collapse = "\n"),
  systematics = paste(c(
    "sha256:756f9bdcc8be2ea6|private:Nowak__1999/Primates/Nowak_1999_Papio_snapshot.csv#section=systematics"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:9a352fb197daaeda|private:Nowak__1999/Primates/Nowak_1999_Papio_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:bd7dfa9b5d06cdc8|private:Nowak__1999/Primates/Nowak_1999_Papio_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  ranging = paste(c(
    "sha256:6492f2b447832833|private:Nowak__1999/Primates/Nowak_1999_Papio_snapshot.csv#section=ranging"
  ), collapse = "\n"),
  plate_589 = paste(c(
    "sha256:6250cf4ffd6046a7|private:Nowak__1999/Primates/Nowak_1999_Papio_snapshot.csv#section=plate_589"
  ), collapse = "\n"),
  society_589a = paste(c(
    "sha256:bca5e83da9398410|private:Nowak__1999/Primates/Nowak_1999_Papio_snapshot.csv#section=society_589a"
  ), collapse = "\n"),
  society_589b = paste(c(
    "sha256:cea7e1936015abff|private:Nowak__1999/Primates/Nowak_1999_Papio_snapshot.csv#section=society_589b"
  ), collapse = "\n"),
  plate_590 = paste(c(
    "sha256:fd15814b8f15edec|private:Nowak__1999/Primates/Nowak_1999_Papio_snapshot.csv#section=plate_590"
  ), collapse = "\n"),
  behaviour_590 = paste(c(
    "sha256:c1472cfe3fcb5fbb|private:Nowak__1999/Primates/Nowak_1999_Papio_snapshot.csv#section=behaviour_590"
  ), collapse = "\n"),
  reproduction_hamadryas = paste(c(
    "sha256:eec03cb1f1203d54|private:Nowak__1999/Primates/Nowak_1999_Papio_snapshot.csv#section=reproduction_hamadryas"
  ), collapse = "\n"),
  reproduction_other = paste(c(
    "sha256:31653e232d9dada8|private:Nowak__1999/Primates/Nowak_1999_Papio_snapshot.csv#section=reproduction_other"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:97817fc0cb3623d5|private:Nowak__1999/Primates/Nowak_1999_Papio_snapshot.csv#section=status"
  ), collapse = "\n"),
  plate_591 = paste(c(
    "sha256:4cc6e2852955bf89|private:Nowak__1999/Primates/Nowak_1999_Papio_snapshot.csv#section=plate_591"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Papio account, pp. 588-591",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Papio_snapshot.csv")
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
