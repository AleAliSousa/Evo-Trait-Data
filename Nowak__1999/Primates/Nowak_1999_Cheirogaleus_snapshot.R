# Nowak_1999_Cheirogaleus_snapshot.R
#
# Snapshot for item Nowak_1999_Cheirogaleus: the genus CHEIROGALEUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 507-509
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Cheirogaleus_pp507-509.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: TEN section blocks following the account's
# own structure and printed positions -- "heading" (p. 507: the
# order/family/genus line with the author line, and the common name),
# "taxonomy" (p. 507: the two-species lead-in, ending with a colon at
# the foot of the page), "plate_508a" (the p. 508 photo caption,
# printed between the taxonomy lead-in and the species list it
# introduces), "species_list" (p. 508: the two species with their
# distributions), "taxonomy_note" (p. 508: the Groves crossleyi
# paragraph), "description" (p. 508: the measurements and pelage
# paragraph), "ecology" (p. 508: the long natural-history paragraph's
# first fragment, through "... lactation about 45 days (Hayssen, Van
# Tienhoven, and Van Tienhoven 1993). In a" -- the fragment also
# carries the wild litter-size sentence and the Hayssen C. major
# sentence), "plate_508b" (the p. 508 photo caption, printed between
# the fragments), "reproduction" (p. 509: the paragraph's continuation,
# from "captive colony of C. medius in North Carolina ..." through the
# Jones longevity sentence) and "status" (p. 509: the closing
# sentences, from "According to Richard and Sussman (1975) ..." to the
# end of the account). The natural-history paragraph is one printed
# paragraph split across the pp. 508-509 page turn with the plate_508b
# caption between its fragments; the fragments stand at their printed
# positions, so no token is gained or lost (the Arctocebus /
# Brachyteles split-paragraph precedents).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("167\u2013264 mm",
#   "195\u2013310 mm", "177\u2013600 grams", "75\u2013110/sq km",
#   "2\u20133", "3\u20135", "10\u201314 months"), and the dashes stand
#   as transcribed.
# - "arboreal heights" stands as printed (it reads oddly, but enlarged
#   crops show "heights" clearly); the estrous cycle "19.7 days" was
#   verified against the images (the text layer reads it as "1%7");
#   "in C. major" in the estrus sentence and "captive" in the
#   longevity sentence are present in print though the text layer
#   omits both.
# - The account begins at the foot of p. 507, after the end of the
#   Mirza account, and ends in the left-hand column of p. 509; the
#   following genus is ALLOCEBUS. No word or number in the account
#   needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, plate_508a, species_list,
#                 taxonomy_note, description, ecology, plate_508b,
#                 reproduction, status
#   locator       "Nowak 1999, Cheirogaleus account, pp. 507-509" on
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
    "sha256:a7c89d5d80854a64|private:Nowak__1999/Primates/Nowak_1999_Cheirogaleus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:32694e95dfa4125c|private:Nowak__1999/Primates/Nowak_1999_Cheirogaleus_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  plate_508a = paste(c(
    "sha256:ca9dfa170716790f|private:Nowak__1999/Primates/Nowak_1999_Cheirogaleus_snapshot.csv#section=plate_508a"
  ), collapse = "\n"),
  species_list = paste(c(
    "sha256:3eab89ccbd3c0024|private:Nowak__1999/Primates/Nowak_1999_Cheirogaleus_snapshot.csv#section=species_list"
  ), collapse = "\n"),
  taxonomy_note = paste(c(
    "sha256:a26fef183a763fc9|private:Nowak__1999/Primates/Nowak_1999_Cheirogaleus_snapshot.csv#section=taxonomy_note"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:33672c96b488c7a4|private:Nowak__1999/Primates/Nowak_1999_Cheirogaleus_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:38d2ad3f59aa9e3c|private:Nowak__1999/Primates/Nowak_1999_Cheirogaleus_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  plate_508b = paste(c(
    "sha256:28dd800702328920|private:Nowak__1999/Primates/Nowak_1999_Cheirogaleus_snapshot.csv#section=plate_508b"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:bc74e81b21423b0f|private:Nowak__1999/Primates/Nowak_1999_Cheirogaleus_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:ec0a4e9d0c60b224|private:Nowak__1999/Primates/Nowak_1999_Cheirogaleus_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Cheirogaleus account, pp. 507-509",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Cheirogaleus_snapshot.csv")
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
