# Nowak_1999_Hypogeomys_snapshot.R
#
# Snapshot for item Nowak_1999_Hypogeomys: the genus HYPOGEOMYS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed p. 1437 (volume 2).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0002nowa_d2q4).
# This account was transcribed from the PAGE IMAGE only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Hypogeomys_p1437.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: FIVE section blocks for a SINGLE-PAGE account.
# The account is a single-species genus account (H. antimena) with no
# per-species sections; the blocks follow the account's own paragraph
# structure -- "heading" (the photo caption, which PRECEDES the genus
# heading on the printed page, then the heading and the common name),
# "description" (the occurrence, measurement and pelage paragraph),
# "ecology" (the habitat, burrow and diet paragraph),
# "social_reproduction" (the Cook et al. 1991 social-unit, territory and
# density paragraph, with the captive gestation and litter sentences) and
# "status" (the decline and range paragraph).
#
# Printed oddities kept exactly as printed:
# - The tail length "210-50 mm" is a DESCENDING range, evidently a
#   misprint; it stands verbatim and the reader carries it with no
#   numeric bounds.
# - The gestation "around 102-38 days" is likewise a descending range
#   as printed; kept verbatim, no numeric bounds.
# - The weight is printed in GRAMS ("about 1,000-1,500 grams"); the
#   reader converts it to kilograms under AdultBodyMass_kg with the
#   gram wording preserved (the Sus birth-weight precedent).
# - The territory (about 3.5 ha) and the density (48/ha) are printed
#   in hectares and are carried in hectares (HomeRange_ha; the
#   PopulationDensity_n_per_ha form of the Petaurus item), with no
#   conversion.
# - Ranges keep the transcription's en dashes and comma thousands
#   separators, as printed.
# - The printed list gives NO author/year for the single species: only
#   the genus heading ("HYPOGEOMYS Grandidier, 1869") carries
#   author/year.
# - The heading prints the family as MURIDAE, as in 1999; the modern
#   placement (Nesomyidae) stands in the worklist only, not here.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, ecology, social_reproduction,
#                 status
#   locator       "Nowak 1999, Hypogeomys account, p. 1437" on every row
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
    "sha256:0bb0e978cb38d95f|private:Nowak__1999/Rodentia/Nowak_1999_Hypogeomys_snapshot.csv#section=heading"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:8a46e273abcfecff|private:Nowak__1999/Rodentia/Nowak_1999_Hypogeomys_snapshot.csv#section=description"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:0a25d80345a919ee|private:Nowak__1999/Rodentia/Nowak_1999_Hypogeomys_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  social_reproduction = paste(c(
    "sha256:ea7701d4346002b5|private:Nowak__1999/Rodentia/Nowak_1999_Hypogeomys_snapshot.csv#section=social_reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:025bf4281c30e3de|private:Nowak__1999/Rodentia/Nowak_1999_Hypogeomys_snapshot.csv#section=status"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Hypogeomys account, p. 1437",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Hypogeomys_snapshot.csv")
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
