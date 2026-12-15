# Nowak_1999_Xenuromys_snapshot.R
#
# Snapshot for item Nowak_1999_Xenuromys: the genus XENUROMYS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 1551-1552 (volume 2).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0002nowa_d2q4).
# This account was transcribed from the PAGE IMAGE only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Xenuromys_pp1551-1552.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: SEVEN section blocks. The account is a
# single-species genus account (X. barbatus) with no per-species
# sections; the blocks follow the account's own paragraph structure --
# "heading" (order/family line, genus heading and common name),
# "occurrence" (the single-species statement and the specimen
# localities paragraph), "description" (the measurements and pelage
# paragraph), "tate_quote" (the Tate 1951b quotation paragraph),
# "habitat" (the Flannery 1985 distribution, habits and diet paragraph,
# which ends mid-sentence at the foot of p. 1551), "plate_1551" (the
# photo caption, which stands at the foot of p. 1551 at that
# mid-sentence position) and "status" (the p. 1552 continuation and
# close: the dentary sentence completed, the rarity and IUCN sentence).
#
# Printed oddities kept exactly as printed:
# - The tail length "220-84 mm" is a REVERSED range, evidently a
#   misprint (presumably for 220-284); it stands verbatim and the
#   reader carries it with no numeric bounds.
# - The weight is printed in GRAMS ("900-1,100 grams"); the reader
#   converts it to kilograms under AdultBodyMass_kg with the gram
#   wording preserved (the Sus birth-weight precedent).
# - All three measurements rest on small samples of MALE specimens,
#   with the sample sizes printed in the sentence itself (head-body
#   of five, tail of four, weight of three); the sex and the sample
#   size stand in each row's qualifier.
# - Ranges keep the transcription's en dashes and comma thousands
#   separators, as printed.
# - The printed account gives NO author/year for the single species:
#   only the genus heading ("XENUROMYS Tate and Archbold, 1941")
#   carries author/year.
# - The heading prints the family as MURIDAE, as in 1999.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, occurrence, description, tate_quote,
#                 habitat, plate_1551, status
#   locator       "Nowak 1999, Xenuromys account, pp. 1551-1552" on
#                 every row
#   section_text  the section's account text, verbatim, "\n" between
#                 lines
#
# Freeze rule: if the snapshot CSV already exists with different bytes, this
# script stops; a human must reconcile and replace it deliberately.
#
# Who read the values: AI assistant (Buddy), 2026-12-08, from the BookReader
# page image, per the method note above.
# Human visual check of snapshot: Pending human RA.

sections <- list(
  heading = paste(c(
    "sha256:d1dc4a6153a0ae66|private:Nowak__1999/Rodentia/Nowak_1999_Xenuromys_snapshot.csv#section=heading"
  ), collapse = "\n"),
  occurrence = paste(c(
    "sha256:a21d49fb5005c538|private:Nowak__1999/Rodentia/Nowak_1999_Xenuromys_snapshot.csv#section=occurrence"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:5834fd2f8fe41e70|private:Nowak__1999/Rodentia/Nowak_1999_Xenuromys_snapshot.csv#section=description"
  ), collapse = "\n"),
  tate_quote = paste(c(
    "sha256:f792eded6a5849cc|private:Nowak__1999/Rodentia/Nowak_1999_Xenuromys_snapshot.csv#section=tate_quote"
  ), collapse = "\n"),
  habitat = paste(c(
    "sha256:0fa29654c6f8ef38|private:Nowak__1999/Rodentia/Nowak_1999_Xenuromys_snapshot.csv#section=habitat"
  ), collapse = "\n"),
  plate_1551 = paste(c(
    "sha256:ac971fcc9e6ae698|private:Nowak__1999/Rodentia/Nowak_1999_Xenuromys_snapshot.csv#section=plate_1551"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:963264ef5e2c3438|private:Nowak__1999/Rodentia/Nowak_1999_Xenuromys_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Xenuromys account, pp. 1551-1552",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Xenuromys_snapshot.csv")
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
