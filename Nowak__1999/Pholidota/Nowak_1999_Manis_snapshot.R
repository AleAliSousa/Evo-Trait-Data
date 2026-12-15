# Nowak_1999_Manis_snapshot.R
#
# Snapshot for item Nowak_1999_Manis: the genus MANIS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 1239-1242 (volume 2).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0002nowa_d2q4).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-07), because this
# scan's text layer is not trusted for names or figures. Line-break
# hyphenations were joined by the transcriber. Running heads are not
# part of the block. The account stands in VOLUME 2: the volume 1 index
# entry ("Manis, 186, 1239") points to a passing mention on p. 186 and
# to this account. The preceding genus is Ovis (ends p. 1238); Order
# RODENTIA begins on p. 1243. The account begins at the head of
# p. 1239 and ends on p. 1242 (the remainder of p. 1242 is blank).
# Two pages end and begin mid-sentence: p. 1239's habitat paragraph
# continues on p. 1240 ("have prehensile tails ... the tail trailing")
# and completes at the head of p. 1241 ("behind as a brace"); the
# conservation paragraph of p. 1241 continues at the head of p. 1242
# ("la may have been extirpated in Nigeria ..."). A photo plate stands
# on p. 1240 and a photograph on p. 1241; their captions are
# transcribed here as their own lines, and no statements are extracted
# from them.
#
# TRANSCRIPTION NOTE: the transcription was repaired on 2026-12-07.
# The first filed version abbreviated several paragraphs as bracketed
# summaries (the Edentata history paragraph and the habitat paragraph
# on p. 1239, the winter/summer burrow behaviour sentence on p. 1240,
# the knuckle-walking, defence and diet paragraphs and the first part
# of the conservation/trade paragraph on p. 1241). The block below
# now carries the FULL account text, transcribed verbatim from the
# page images, including the full photo captions. The passages the
# reader extracts were already verbatim in the first version, so the
# built statements table is unchanged by the repair.
#
# Printed oddities kept exactly as printed:
# - The tongue sentence is printed: "The adult can extend its tongue
#   can be extended about 25 cm in the adult" (p. 1239; the doubled
#   construction is the book's).
# - The diet paragraph's ant-bath passage is printed with the phrase
#   "a behaviorism comparable to 'anting' in birds" (p. 1241).
# - The species list spells M. temmincki with a single final "i", as
#   printed (the commonly used spelling is temminckii).
#
# The printed list gives NO author/year per species: only the genus
# and the five subgenera carry author/year. Ranges in this account are
# hyphenated in the transcription (300-880, 280-880, 2.5-33.0, 15-20,
# 50-100, 65-70, 100-500) and are kept so.
#
# The frozen snapshot is a CSV with one row per printed page:
#   source_page  printed book page
#   page_text    the page's account text, verbatim, "\n" between paragraphs
#
# Freeze rule: if the snapshot CSV already exists with different bytes, this
# script stops; a human must reconcile and replace it deliberately.
#
# Who read the values: AI assistant (Buddy), 2026-12-07, from the BookReader
# page images, per the method note above.
# Human visual check of snapshot: Pending human RA.

printed <- list(
  "1239" = paste(c(
    "sha256:1be58a9a9f72f0f5|private:Nowak__1999/Pholidota/Nowak_1999_Manis_snapshot.csv#source_page=1239"
  ), collapse = "\n"),
  "1240" = paste(c(
    "sha256:bd90ba939cfcdeb6|private:Nowak__1999/Pholidota/Nowak_1999_Manis_snapshot.csv#source_page=1240"
  ), collapse = "\n"),
  "1241" = paste(c(
    "sha256:0578fdf4326e93ed|private:Nowak__1999/Pholidota/Nowak_1999_Manis_snapshot.csv#source_page=1241"
  ), collapse = "\n"),
  "1242" = paste(c(
    "sha256:e4146a7ff867bff4|private:Nowak__1999/Pholidota/Nowak_1999_Manis_snapshot.csv#source_page=1242"
  ), collapse = "\n")
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

snap <- data.frame(
  source_page = as.integer(names(printed)),
  page_text = unname(unlist(printed)),
  stringsAsFactors = FALSE
)

csv_escape <- function(x) {
  needs <- grepl('["\r\n,]', x)
  x <- gsub('"', '""', x, fixed = TRUE)
  ifelse(needs, paste0('"', x, '"'), x)
}
lines_out <- c(
  "source_page,page_text",
  paste(snap$source_page, csv_escape(snap$page_text), sep = ",")
)
content <- paste0(paste(lines_out, collapse = "\n"), "\n")

out <- file.path(item_dir, "Nowak_1999_Manis_snapshot.csv")
if (file.exists(out)) {
  existing <- readBin(out, "raw", n = file.info(out)$size)
  fresh <- c(as.raw(c(0xEF, 0xBB, 0xBF)), charToRaw(enc2utf8(content)))
  if (!identical(existing, fresh)) {
    stop("Snapshot already exists with different content: ", out,
         " -- reconcile by hand; the frozen snapshot is not overwritten.")
  }
  message("Snapshot unchanged: ", out)
} else {
  con <- file(out, open = "wb")
  writeBin(as.raw(c(0xEF, 0xBB, 0xBF)), con)
  writeBin(charToRaw(enc2utf8(content)), con)
  close(con)
  message("Wrote snapshot: ", out, " (", nrow(snap), " pages)")
}
