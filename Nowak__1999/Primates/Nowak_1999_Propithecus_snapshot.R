# Nowak_1999_Propithecus_snapshot.R
#
# Snapshot for item Nowak_1999_Propithecus: the genus PROPITHECUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 526-529
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in
# the Internet Archive BookReader from a borrowed copy (loan on the
# Sousa archive.org account, December 2026; item
# walkersmammalsof0000nowa). This account was transcribed from the
# PAGE IMAGES only, by a verification-grade browser transcription
# (2026-12-08), because this scan's text layer is not trusted for
# names or figures; the filed transcription is
# transcriptions/Propithecus_pp526-529.md and this script embeds it
# verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: EIGHTEEN section blocks following the
# account's own structure and printed positions -- "heading"
# (p. 526: the order/family/genus line with the author line, and
# the common name), "taxonomy" (p. 526: the three-species
# paragraph), "description" (p. 526: the measurements sentence as
# its own paragraph), "morphology" (p. 526: the fur and head
# paragraph), "ecology_526" (p. 526: the habitat paragraph's first
# fragment, ending mid-sentence at the page turn -- "Sifakas
# inhabit deciduous and evergreen forests and are"),
# "plate_527_verreauxi" (the p. 527 photo caption, printed at the
# top of p. 527 BEFORE the paragraph's continuation),
# "ecology" (p. 527: the continuation, from "diurnal." through the
# density sentence and the remainder-of-account sentence),
# "ranging" (p. 527: the Jolly activity paragraph and the Richard
# paragraph, with the daily distances and the 6.75-8.50 ha group
# home range), "home_ranges" (p. 527: the Jolly 2.2-2.6 ha ranges
# and the diadema and tattersalli ranges), "social" (p. 527: the
# territorial and group paragraph, ending mid-word at the page
# turn -- "... with adult males under-"), "plate_527_tattersalli"
# (the p. 527 photo caption, printed between the social fragments),
# "plate_528_verreauxi" (the p. 528 photo caption, printed at the
# top of p. 528 before the continuation), "social_528" (p. 528:
# the continuation, from "going "roaming" behavior ..." through
# the Richard 1985 sentence), "reproduction" (p. 528: the mating
# season, gestation, birth, weaning, maturity and Jones longevity
# paragraph), "status" (p. 528: the two closing-matter paragraphs
# -- the classifications with the Mittermeier et al. 1992
# population estimates, and the threat paragraph), "captivity"
# (p. 528: the captivity paragraph's first fragment, ending
# mid-sentence with a semicolon), "plate_528_diadema" (the p. 528
# photo caption, printed between the captivity fragments) and
# "captivity_529" (p. 529: the continuation and end of the
# account). The fragments stand in their own blocks at their
# printed positions, so no token is gained or lost (the
# Arctocebus / Indri split-paragraph precedents). The Avahi photo
# caption at the top of p. 526 precedes the PROPITHECUS heading
# and is NOT part of this account; it stands in no block. The
# following genus is MESOPROPITHECUS.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes
#   ("450\u2013550 mm", "50\u2013500/sq km", "6.75\u20138.50 ha.",
#   "1,000\u201310,000"), and the dashes stand as transcribed.
# - The gestation is printed as TWO values joined by "and"
#   ("Gestation periods of 130 and 141 days"), NOT as a range;
#   the reader carries two point rows and no 130-141 range stands.
# - The birth weight is printed "about 40 grams" -- legibly,
#   however low the figure; it stands exactly as printed.
# - "ha." is printed with a full stop after "ha" in the home-range
#   figures ("6.75\u20138.50 ha.", "2.2\u20132.6 ha.",
#   "20 ha. to more than 250 ha.", "9\u201312 ha."), and the full
#   stops stand.
# - Two breaks cross page turns mid-sentence: the habitat
#   paragraph at pp. 526-527 ("... forests and are" / "diurnal.
#   ...") and the captivity paragraph at pp. 528-529 ("... have
#   failed (J.-J. Petter 1975);" / "a few individuals ..."); a
#   third break crosses the pp. 527-528 turn mid-word ("under-" /
#   "going"). The photo captions stand between the fragments at
#   their printed positions.
# - No word or number in the account needed to be marked
#   [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, morphology,
#                 ecology_526, plate_527_verreauxi, ecology,
#                 ranging, home_ranges, social,
#                 plate_527_tattersalli, plate_528_verreauxi,
#                 social_528, reproduction, status, captivity,
#                 plate_528_diadema, captivity_529
#   locator       "Nowak 1999, Propithecus account, pp. 526-529"
#                 on every row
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
    "sha256:f9ad1805010ba14d|private:Nowak__1999/Primates/Nowak_1999_Propithecus_snapshot.csv#section=heading"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "sha256:dc536781f2653bef|private:Nowak__1999/Primates/Nowak_1999_Propithecus_snapshot.csv#section=taxonomy"
  ), collapse = "\n"),
  description = paste(c(
    "sha256:db897b3ef36a5e41|private:Nowak__1999/Primates/Nowak_1999_Propithecus_snapshot.csv#section=description"
  ), collapse = "\n"),
  morphology = paste(c(
    "sha256:1c17e7001b3c479a|private:Nowak__1999/Primates/Nowak_1999_Propithecus_snapshot.csv#section=morphology"
  ), collapse = "\n"),
  ecology_526 = paste(c(
    "sha256:c6a58bd6e0be5d8d|private:Nowak__1999/Primates/Nowak_1999_Propithecus_snapshot.csv#section=ecology_526"
  ), collapse = "\n"),
  plate_527_verreauxi = paste(c(
    "sha256:25a58d5a0dc8ca7c|private:Nowak__1999/Primates/Nowak_1999_Propithecus_snapshot.csv#section=plate_527_verreauxi"
  ), collapse = "\n"),
  ecology = paste(c(
    "sha256:b15081ea83653212|private:Nowak__1999/Primates/Nowak_1999_Propithecus_snapshot.csv#section=ecology"
  ), collapse = "\n"),
  ranging = paste(c(
    "sha256:05ea1fcf08c2af24|private:Nowak__1999/Primates/Nowak_1999_Propithecus_snapshot.csv#section=ranging"
  ), collapse = "\n"),
  home_ranges = paste(c(
    "sha256:6b8d05a62f3231cb|private:Nowak__1999/Primates/Nowak_1999_Propithecus_snapshot.csv#section=home_ranges"
  ), collapse = "\n"),
  social = paste(c(
    "sha256:a1c78b50471ac4a9|private:Nowak__1999/Primates/Nowak_1999_Propithecus_snapshot.csv#section=social"
  ), collapse = "\n"),
  plate_527_tattersalli = paste(c(
    "sha256:289d1976c9716dfc|private:Nowak__1999/Primates/Nowak_1999_Propithecus_snapshot.csv#section=plate_527_tattersalli"
  ), collapse = "\n"),
  plate_528_verreauxi = paste(c(
    "sha256:5e5634dfc16fa2ed|private:Nowak__1999/Primates/Nowak_1999_Propithecus_snapshot.csv#section=plate_528_verreauxi"
  ), collapse = "\n"),
  social_528 = paste(c(
    "sha256:422b89677b130ea3|private:Nowak__1999/Primates/Nowak_1999_Propithecus_snapshot.csv#section=social_528"
  ), collapse = "\n"),
  reproduction = paste(c(
    "sha256:1c06ac26dab3abd9|private:Nowak__1999/Primates/Nowak_1999_Propithecus_snapshot.csv#section=reproduction"
  ), collapse = "\n"),
  status = paste(c(
    "sha256:5aad9526b297ac05|private:Nowak__1999/Primates/Nowak_1999_Propithecus_snapshot.csv#section=status"
  ), collapse = "\n"),
  captivity = paste(c(
    "sha256:7d88c31e1773c43a|private:Nowak__1999/Primates/Nowak_1999_Propithecus_snapshot.csv#section=captivity"
  ), collapse = "\n"),
  plate_528_diadema = paste(c(
    "sha256:5075532704de0716|private:Nowak__1999/Primates/Nowak_1999_Propithecus_snapshot.csv#section=plate_528_diadema"
  ), collapse = "\n"),
  captivity_529 = paste(c(
    "sha256:ee0c36582b9c203f|private:Nowak__1999/Primates/Nowak_1999_Propithecus_snapshot.csv#section=captivity_529"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Propithecus account, pp. 526-529",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Propithecus_snapshot.csv")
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
