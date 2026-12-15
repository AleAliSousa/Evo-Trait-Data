# Nowak_1999_Pogonomys_snapshot.R
#
# Snapshot for item Nowak_1999_Pogonomys: the genus POGONOMYS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 1540-1542 (volume 2).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0002nowa_d2q4).
# This account was transcribed from the PAGE IMAGE only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Pogonomys_pp1540-1542.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: TEN section blocks. The account text stands
# entirely on p. 1540; pp. 1541-1542 carry plate captions only, which
# stand in the snapshot at their printed positions as their own blocks
# and carry no statements. The p. 1540 blocks follow the account's own
# paragraph structure -- "heading" (order/family line, genus heading and
# common name), "species_list" (the four-species list), "cape_york" (the
# Cape York discovery paragraph), "chiruromys" (the Chiruromys
# paragraph), "description" (the measurements and pelage paragraph),
# "anatomy" (the climbing-adaptation and mammae paragraph), "habitat"
# (the forest, burrow and diet paragraph) and "social_reproduction" (the
# colonial nesting, litter-size and longevity paragraph).
#
# Printed details kept exactly as printed:
# - The weights are printed in GRAMS ("28-128 grams"; loriae "about
#   95 grams"); the reader converts them to kilograms under
#   AdultBodyMass_kg with the gram wording preserved (the Sus
#   birth-weight precedent).
# - Ranges keep the transcription's en dashes, as printed.
# - The species list gives NO author/year for any species: only the
#   genus heading ("POGONOMYS Milne-Edwards, 1877") carries author/year.
# - P. mollipilosus is named only as a synonym of P. macrourus (in the
#   "cape_york" block); it is not a listed species of the account.
# - Chiruromys, long a subgenus of Pogonomys, is treated in the account
#   as a separate genus and has no statements here.
# - The heading prints the family as MURIDAE, as in 1999.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, species_list, cape_york, chiruromys,
#                 description, anatomy, habitat, social_reproduction,
#                 plate_1541, plate_1542
#   locator       "Nowak 1999, Pogonomys account, pp. 1540-1542" on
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
    "sha256:e80ddd5a28fa47b1|private:Nowak__1999/Rodentia/Nowak_1999_Pogonomys_snapshot.csv#section=heading"
  ), collapse = "\n"),
  species_list = paste(c(
    "sha256:ee13a722d0e0d4b5|private:Nowak__1999/Rodentia/Nowak_1999_Pogonomys_snapshot.csv#section=species_list"
  ), collapse = "\n"),
  cape_york = paste(c(
    "sha256:4f56adfc8f8b8ad7|private:Nowak__1999/Rodentia/Nowak_1999_Pogonomys_snapshot.csv#section=cape_york"
  ), collapse = "\n"),
  chiruromys = paste(c(
    "sha256:ea803175be84fc59|private:Nowak__1999/Rodentia/Nowak_1999_Pogonomys_snapshot.csv#section=chiruromys"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:7de440ad4794bb60|private:Nowak__1999/Rodentia/Nowak_1999_Pogonomys_snapshot.csv#section=description"
  ), collapse = "\n"),
  anatomy = paste(c(
    "sha256:3aa2b62da7c78b39|private:Nowak__1999/Rodentia/Nowak_1999_Pogonomys_snapshot.csv#section=anatomy"
  ), collapse = "\n"),
  habitat = paste(c(
    "sha256:798dea8fd3711e92|private:Nowak__1999/Rodentia/Nowak_1999_Pogonomys_snapshot.csv#section=habitat"
  ), collapse = "\n"),
  social_reproduction = paste(c(
    "sha256:30d4fff147bc7a97|private:Nowak__1999/Rodentia/Nowak_1999_Pogonomys_snapshot.csv#section=social_reproduction"
  ), collapse = "\n"),
  plate_1541 = paste(c(
    "sha256:ec8aff2276319435|private:Nowak__1999/Rodentia/Nowak_1999_Pogonomys_snapshot.csv#section=plate_1541"
  ), collapse = "\n"),
  plate_1542 = paste(c(
    "sha256:7302c072664bb661|private:Nowak__1999/Rodentia/Nowak_1999_Pogonomys_snapshot.csv#section=plate_1542"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Pogonomys account, pp. 1540-1542",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Pogonomys_snapshot.csv")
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
