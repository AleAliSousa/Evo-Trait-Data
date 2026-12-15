# Nowak_1999_Nycticebus_snapshot.R
#
# Snapshot for item Nowak_1999_Nycticebus: the genus NYCTICEBUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 497-498 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Nycticebus_pp497-498.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: NINE section blocks following the account's
# own structure and printed positions -- "heading" (p. 497: the
# order/family/genus line and author line, the common name, and the
# two-species list), "taxonomy" (p. 497: the Mindanao-records paragraph
# and the pygmaeus-as-subspecies paragraph), "description" (p. 497: the
# measurements and colour paragraph, which breaks off mid-word at the
# page turn with "varying"), "plate_497" (the p. 497 photo caption,
# printed at the foot of the page), "plate_498" (the p. 498 photo
# caption, printed at the head of p. 498 before the split paragraph's
# completion), "description_498" (p. 498: the continuation -- "ing from
# almost white ..." -- and the hand and foot paragraph),
# "ecology" (p. 498: the habitat and behaviour paragraph, opening with
# the account's framing sentence that the remainder "is taken from
# Lekagul and McNeely (1977) and applies to N. coucang"),
# "reproduction" (p. 498: the first part of the account's long closing
# paragraph -- social structure, the two captive colonies, the
# Zimmermann observations, litter size, birth weight, weaning, both
# maturity ages and the fathers' hostility at 12-14 months) and
# "status" (p. 498: the rest of that paragraph -- the Jones longevity
# record, the MacKinnon habitat and population estimates, the China
# decline and the closing status sentences). The closing paragraph is
# one paragraph in print; it is split at a sentence boundary so the
# longevity and status matter stands in its own block (the
# Brachyteles split-paragraph precedent), and the captions stand at
# their printed positions, so no token is gained or lost.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("265\u2013380 mm",
#   "375\u20132,000 grams", "180\u2013210 mm", "29\u201345 days",
#   "1\u20135 days", "185\u201397 days", "5\u20137 months",
#   "18\u201324 months", "12\u201314 months"), and the dashes stand as
#   transcribed; the gestation stands in its compressed printed form
#   "185\u201397 days" (see the reader for its expansion to 185-197).
# - The birth weight stands in its literally printed form
#   "30{endash}60 grams": the book prints the characters {endash}
#   where the en dash belongs, a typesetting error in the original.
#   The snapshot keeps the printed form untouched; the reader carries
#   the figures as 30-60 grams and documents the error.
# - The tail prints no measurement: "The tail is vestigial in this
#   genus" stands in the description block, and no tail row is
#   carried by the reader (see the reader).
# - One break crosses the pp. 497-498 turn: the colour paragraph
#   breaks mid-word ("varying" / "ing from almost white ..."), with
#   both photo captions standing between the fragments at their
#   printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, plate_497, plate_498,
#                 description_498, ecology, reproduction, status
#   locator       "Nowak 1999, Nycticebus account, pp. 497-498" on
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
    "sha256:22a7132b7f6c0fee|private:Nowak__1999/Primates/Nowak_1999_Nycticebus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:491ccafc1261ffda|private:Nowak__1999/Primates/Nowak_1999_Nycticebus_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:d0b8b29569e4d718|private:Nowak__1999/Primates/Nowak_1999_Nycticebus_snapshot.csv#section=description"
  ), collapse = "\n"),
  plate_497 = paste(c(
    "sha256:47b4c217fe690e84|private:Nowak__1999/Primates/Nowak_1999_Nycticebus_snapshot.csv#section=plate_497"
  ), collapse = "\n"),
  plate_498 = paste(c(
    "sha256:58bdf2c492927528|private:Nowak__1999/Primates/Nowak_1999_Nycticebus_snapshot.csv#section=plate_498"
  ), collapse = "\n"),
  description_498 = paste(c(
    "sha256:cbc489aca254ea73|private:Nowak__1999/Primates/Nowak_1999_Nycticebus_snapshot.csv#section=description_498"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:db182b29a1ac4576|private:Nowak__1999/Primates/Nowak_1999_Nycticebus_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:5b3e6bc557f9c98c|private:Nowak__1999/Primates/Nowak_1999_Nycticebus_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:ddec9ca5b2ea61ca|private:Nowak__1999/Primates/Nowak_1999_Nycticebus_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Nycticebus account, pp. 497-498",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Nycticebus_snapshot.csv")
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
