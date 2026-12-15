# Nowak_1999_Cervus_snapshot.R
#
# Snapshot for item Nowak_1999_Cervus: the genus CERVUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 1102-1113 (volume 2).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0002nowa_d2q4).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-07), because this
# scan's text layer splits the "rn" glyph pair and is not trusted for
# names or figures. The filed transcriptions are
# transcriptions/Rusa_pp1102-1106.md (pp. 1102-1106: genus heading,
# species list, general introduction, subgenus Rusa species) and
# transcriptions/Cervus_pp1106-1113.md (pp. 1106-1113: duvaucelii
# through elaphus); this script embeds them verbatim, one snapshot row
# per printed page. Line-break hyphenations were joined by the
# transcriber. Running heads are not part of the block. Photo captions
# are kept as their own lines for completeness; no statements are
# extracted from them. Two printed words could not be read and are kept
# as "[illegible]" (the verb in the C. n. soloensis sentence, p. 1109,
# and a citation in the hanglu/macneilli summaries, p. 1112); neither
# carries a value. The genus authority is kept as printed
# ("Linnaeus, 1758"). Rusa is a subgenus of Cervus in this edition,
# not a standalone genus; its four species accounts (pp. 1104-1106)
# belong in this one Cervus item.
# p. 1103 is a full-page photo plate with no body text. One sentence
# spans pp. 1102-1104 ("There now is a general consensus" / "that the
# North American wapiti, or elk, once usually classified ..."); one
# sentence spans pp. 1106-1107 ("On the floodplain of a tributary of
# the Ganges in Nepal," / "Schaaf (1978) determined that ..."); each
# page keeps its own fragment verbatim. p. 1106 carries the end of the
# timorensis account, mariannus and alfredi in full, and the start of
# duvaucelii at its foot, in printed order.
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
  "1102" = paste(c(
    "sha256:c5f8da780bde062f|private:Nowak__1999/Artiodactyla/Nowak_1999_Cervus_snapshot.csv#source_page=1102"
  ), collapse = "\n"),
  "1103" = paste(c(
    "sha256:5ee6278ad57451a3|private:Nowak__1999/Artiodactyla/Nowak_1999_Cervus_snapshot.csv#source_page=1103"
  ), collapse = "\n"),
  "1104" = paste(c(
    "sha256:bf74e4336f68c52e|private:Nowak__1999/Artiodactyla/Nowak_1999_Cervus_snapshot.csv#source_page=1104"
  ), collapse = "\n"),
  "1105" = paste(c(
    "sha256:6f72553b84fed712|private:Nowak__1999/Artiodactyla/Nowak_1999_Cervus_snapshot.csv#source_page=1105"
  ), collapse = "\n"),
  "1106" = paste(c(
    "sha256:1aa608e63bd2b1b1|private:Nowak__1999/Artiodactyla/Nowak_1999_Cervus_snapshot.csv#source_page=1106"
  ), collapse = "\n"),
  "1107" = paste(c(
    "sha256:914ad338d29cafda|private:Nowak__1999/Artiodactyla/Nowak_1999_Cervus_snapshot.csv#source_page=1107"
  ), collapse = "\n"),
  "1108" = paste(c(
    "sha256:7110486bf7c93638|private:Nowak__1999/Artiodactyla/Nowak_1999_Cervus_snapshot.csv#source_page=1108"
  ), collapse = "\n"),
  "1109" = paste(c(
    "sha256:13761365a11eab13|private:Nowak__1999/Artiodactyla/Nowak_1999_Cervus_snapshot.csv#source_page=1109"
  ), collapse = "\n"),
  "1110" = paste(c(
    "sha256:6f20a987e599673e|private:Nowak__1999/Artiodactyla/Nowak_1999_Cervus_snapshot.csv#source_page=1110"
  ), collapse = "\n"),
  "1111" = paste(c(
    "sha256:f31f7e53f03f4c41|private:Nowak__1999/Artiodactyla/Nowak_1999_Cervus_snapshot.csv#source_page=1111"
  ), collapse = "\n"),
  "1112" = paste(c(
    "sha256:a8493fa52737ba14|private:Nowak__1999/Artiodactyla/Nowak_1999_Cervus_snapshot.csv#source_page=1112"
  ), collapse = "\n"),
  "1113" = paste(c(
    "sha256:a306906ce858f972|private:Nowak__1999/Artiodactyla/Nowak_1999_Cervus_snapshot.csv#source_page=1113"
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

out <- file.path(item_dir, "Nowak_1999_Cervus_snapshot.csv")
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
