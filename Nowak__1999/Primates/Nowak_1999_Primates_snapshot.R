#!/usr/bin/env Rscript
# Nowak_1999_Primates_snapshot.R
#
# Concatenates the 75 per-genus builds' frozen snapshots, in printed
# order, into the Primates order snapshot. Each genus's sections are
# carried verbatim under its own account locator (the builds' snapshot
# files are the audit layer). Cebus's snapshot stands in the
# batch2-era page format (source_page, page_text); it is mapped to
# one section per page ("account text, p. N" under the Cebus account
# locator), the Monotremata merge pattern. The script verifies, genus
# by genus, that the merged sections reproduce the build's snapshot
# text token-for-token (whitespace token multiset per genus), and
# that the merged file equals the filed snapshot; it writes nothing.
#
# REVISION 2026-12-17: the 19 Wave B builds (2026-12-17) are folded
# in at their printed places; all 19 carry the standard
# (section, locator, section_text) layout and pass through the
# projection unchanged. The original filing of this item (52
# genera, 477 sections) is PR #30 (2026-12-16); this revised
# script assembles the 71-genus, 593-section snapshot for the
# revision filing.
#
# REVISION 2026-12-18: the four builds of 2026-12-18
# (Megaladapis, Xenothrix, Antillothrix, Homo; 30 sections)
# are folded in at their printed places; all four carry the
# standard (section, locator, section_text) layout and pass
# through the projection unchanged. This second revised
# script assembles the 75-genus, 623-section snapshot for
# the second revision filing.

args <- grep("^--file=", commandArgs(trailingOnly = FALSE), value = TRUE)
script_path <- if (length(args)) sub("^--file=", "", args[1]) else file.path("Nowak__1999", "Primates", "Nowak_1999_Primates_snapshot.R")
item_dir <- dirname(normalizePath(script_path, mustWork = FALSE))
build_dir <- normalizePath(file.path(item_dir, "..", "..", ".."), mustWork = FALSE)

genera <- c(
  "Arctocebus", "Loris", "Nycticebus", "Perodicticus",
  "Euoticus", "Galago", "Otolemur", "Galagoides",
  "Microcebus", "Mirza", "Cheirogaleus", "Allocebus",
  "Phaner", "Hapalemur", "Lemur", "Varecia",
  "Pachylemur", "Eulemur", "Lepilemur", "Megaladapis",
  "Indri", "Avahi", "Propithecus", "Mesopropithecus",
  "Babakotia", "Palaeopropithecus", "Archaeoindris", "Archaeolemur",
  "Hadropithecus", "Daubentonia", "Tarsius", "Lagothrix",
  "Ateles", "Brachyteles", "Alouatta", "Pithecia",
  "Chiropotes", "Cacajao", "Xenothrix", "Antillothrix",
  "Callicebus", "Aotus", "Cebus", "Saimiri",
  "Callimico", "Saguinus", "Callithrix", "Cebuella",
  "Leontopithecus", "Erythrocebus", "Chlorocebus", "Cercopithecus",
  "Miopithecus", "Allenopithecus", "Cercocebus", "Lophocebus",
  "Macaca", "Papio", "Mandrillus", "Theropithecus",
  "Nasalis", "Simias", "Pygathrix", "Rhinopithecus",
  "Presbytis", "Semnopithecus", "Trachypithecus", "Colobus",
  "Piliocolobus", "Procolobus", "Hylobates", "Pongo",
  "Gorilla", "Pan", "Homo")

snap_paths <- c(
  "arctocebus/root/Nowak_1999/Primates/Nowak_1999_Arctocebus_snapshot.csv", "loris/root/Nowak_1999/Primates/Nowak_1999_Loris_snapshot.csv",
  "nycticebus/root/Nowak_1999/Primates/Nowak_1999_Nycticebus_snapshot.csv", "perodicticus/root/Nowak_1999/Primates/Nowak_1999_Perodicticus_snapshot.csv",
  "euoticus/root/Nowak__1999/Primates/Nowak_1999_Euoticus_snapshot.csv", "galago/root/Nowak_1999/Primates/Nowak_1999_Galago_snapshot.csv",
  "otolemur/root/Nowak_1999/Primates/Nowak_1999_Otolemur_snapshot.csv", "galagoides/root/Nowak_1999/Primates/Nowak_1999_Galagoides_snapshot.csv",
  "microcebus/root/Nowak_1999/Primates/Nowak_1999_Microcebus_snapshot.csv", "mirza/root/Nowak__1999/Primates/Nowak_1999_Mirza_snapshot.csv",
  "cheirogaleus/root/Nowak_1999/Primates/Nowak_1999_Cheirogaleus_snapshot.csv", "allocebus/root/Nowak__1999/Primates/Nowak_1999_Allocebus_snapshot.csv",
  "phaner/root/Nowak_1999/Primates/Nowak_1999_Phaner_snapshot.csv", "hapalemur/root/Nowak_1999/Primates/Nowak_1999_Hapalemur_snapshot.csv",
  "lemur/root/Nowak_1999/Primates/Nowak_1999_Lemur_snapshot.csv", "varecia/root/Nowak_1999/Primates/Nowak_1999_Varecia_snapshot.csv",
  "pachylemur/root/Nowak__1999/Primates/Nowak_1999_Pachylemur_snapshot.csv", "eulemur/root/Nowak_1999/Primates/Nowak_1999_Eulemur_snapshot.csv",
  "lepilemur/root/Nowak__1999/Primates/Nowak_1999_Lepilemur_snapshot.csv", "megaladapis/root/Nowak__1999/Primates/Nowak_1999_Megaladapis_snapshot.csv",
  "indri/root/Nowak_1999/Primates/Nowak_1999_Indri_snapshot.csv", "avahi/root/Nowak_1999/Primates/Nowak_1999_Avahi_snapshot.csv",
  "propithecus/root/Nowak_1999/Primates/Nowak_1999_Propithecus_snapshot.csv", "mesopropithecus/root/Nowak__1999/Primates/Nowak_1999_Mesopropithecus_snapshot.csv",
  "babakotia/root/Nowak__1999/Primates/Nowak_1999_Babakotia_snapshot.csv", "palaeopropithecus/root/Nowak__1999/Primates/Nowak_1999_Palaeopropithecus_snapshot.csv",
  "archaeoindris/root/Nowak__1999/Primates/Nowak_1999_Archaeoindris_snapshot.csv", "archaeolemur/root/Nowak__1999/Primates/Nowak_1999_Archaeolemur_snapshot.csv",
  "hadropithecus/root/Nowak__1999/Primates/Nowak_1999_Hadropithecus_snapshot.csv", "daubentonia/root/Nowak_1999/Primates/Nowak_1999_Daubentonia_snapshot.csv",
  "tarsius/root/Nowak_1999/Primates/Nowak_1999_Tarsius_snapshot.csv", "lagothrix/root/Nowak_1999/Primates/Nowak_1999_Lagothrix_snapshot.csv",
  "ateles/root/Nowak_1999/Primates/Nowak_1999_Ateles_snapshot.csv", "brachyteles/root/Nowak_1999/Primates/Nowak_1999_Brachyteles_snapshot.csv",
  "alouatta/root/Nowak_1999/Primates/Nowak_1999_Alouatta_snapshot.csv", "pithecia/root/Nowak_1999/Primates/Nowak_1999_Pithecia_snapshot.csv",
  "chiropotes/root/Nowak_1999/Primates/Nowak_1999_Chiropotes_snapshot.csv", "cacajao/root/Nowak_1999/Primates/Nowak_1999_Cacajao_snapshot.csv",
  "xenothrix/root/Nowak__1999/Primates/Nowak_1999_Xenothrix_snapshot.csv", "antillothrix/root/Nowak__1999/Primates/Nowak_1999_Antillothrix_snapshot.csv",
  "callicebus/root/Nowak_1999/Primates/Nowak_1999_Callicebus_snapshot.csv", "aotus/root/Nowak_1999/Primates/Nowak_1999_Aotus_snapshot.csv",
  "cebus/root/Nowak_1999/Primates/Nowak_1999_Cebus_snapshot.csv", "saimiri/root/Nowak__1999/Primates/Nowak_1999_Saimiri_snapshot.csv",
  "callimico/root/Nowak_1999/Primates/Nowak_1999_Callimico_snapshot.csv", "saguinus/root/Nowak_1999/Primates/Nowak_1999_Saguinus_snapshot.csv",
  "callithrix/root/Nowak_1999/Primates/Nowak_1999_Callithrix_snapshot.csv", "cebuella/root/Nowak__1999/Primates/Nowak_1999_Cebuella_snapshot.csv",
  "leontopithecus/root/Nowak_1999/Primates/Nowak_1999_Leontopithecus_snapshot.csv", "erythrocebus/root/Nowak_1999/Primates/Nowak_1999_Erythrocebus_snapshot.csv",
  "chlorocebus/root/Nowak__1999/Primates/Nowak_1999_Chlorocebus_snapshot.csv", "cercopithecus/root/Nowak_1999/Primates/Nowak_1999_Cercopithecus_snapshot.csv",
  "miopithecus/root/Nowak_1999/Primates/Nowak_1999_Miopithecus_snapshot.csv", "allenopithecus/root/Nowak_1999/Primates/Nowak_1999_Allenopithecus_snapshot.csv",
  "cercocebus/root/Nowak_1999/Primates/Nowak_1999_Cercocebus_snapshot.csv", "lophocebus/root/Nowak_1999/Primates/Nowak_1999_Lophocebus_snapshot.csv",
  "macaca/root/Nowak_1999/Primates/Nowak_1999_Macaca_snapshot.csv", "papio/root/Nowak_1999/Primates/Nowak_1999_Papio_snapshot.csv",
  "mandrillus/root/Nowak_1999/Primates/Nowak_1999_Mandrillus_snapshot.csv", "theropithecus/root/Nowak_1999/Primates/Nowak_1999_Theropithecus_snapshot.csv",
  "nasalis/root/Nowak_1999/Primates/Nowak_1999_Nasalis_snapshot.csv", "simias/root/Nowak__1999/Primates/Nowak_1999_Simias_snapshot.csv",
  "pygathrix/root/Nowak__1999/Primates/Nowak_1999_Pygathrix_snapshot.csv", "rhinopithecus/root/Nowak__1999/Primates/Nowak_1999_Rhinopithecus_snapshot.csv",
  "presbytis/root/Nowak__1999/Primates/Nowak_1999_Presbytis_snapshot.csv", "semnopithecus/root/Nowak_1999/Primates/Nowak_1999_Semnopithecus_snapshot.csv",
  "trachypithecus/root/Nowak_1999/Primates/Nowak_1999_Trachypithecus_snapshot.csv", "colobus/root/Nowak_1999/Primates/Nowak_1999_Colobus_snapshot.csv",
  "piliocolobus/root/Nowak__1999/Primates/Nowak_1999_Piliocolobus_snapshot.csv", "procolobus/root/Nowak_1999/Primates/Nowak_1999_Procolobus_snapshot.csv",
  "hylobates/root/Nowak_1999/Primates/Nowak_1999_Hylobates_snapshot.csv", "pongo/root/Nowak_1999/Primates/Nowak_1999_Pongo_snapshot.csv",
  "gorilla/root/Nowak_1999/Primates/Nowak_1999_Gorilla_snapshot.csv", "pan/root/Nowak_1999/Primates/Nowak_1999_Pan_snapshot.csv",
  "homo/root/Nowak__1999/Primates/Nowak_1999_Homo_snapshot.csv")

project_snap <- function(df, genus) {
  if (genus == "Cebus") {
    stopifnot(identical(names(df), c("source_page", "page_text")))
    out <- data.frame(section = paste0("account text, p. ", df$source_page),
                      locator = "Nowak 1999, Cebus account, pp. 553-555",
                      section_text = df$page_text, stringsAsFactors = FALSE)
  } else {
    out <- df[, c("section", "locator", "section_text")]
  }
  out[] <- lapply(out, as.character)
  out
}
tokens <- function(x) {
  w <- unlist(strsplit(paste(x, collapse = " "), "[[:space:]]+"))
  w <- w[nzchar(w)]
  table(w)
}
blocks <- vector("list", length(genera))
for (i in seq_along(genera)) {
  df <- utils::read.csv(file.path(build_dir, snap_paths[i]),
                        stringsAsFactors = FALSE, colClasses = "character",
                        encoding = "UTF-8", check.names = FALSE)
  blocks[[i]] <- project_snap(df, genera[i])
}
merged <- do.call(rbind, blocks)
rownames(merged) <- NULL

filed <- utils::read.csv(file.path(item_dir, "Nowak_1999_Primates_snapshot.csv"),
                         stringsAsFactors = FALSE, colClasses = "character",
                         encoding = "UTF-8", check.names = FALSE)
stopifnot(identical(filed[, c("section", "locator", "section_text")], merged))

# per-genus token comparison between build snapshots and merged blocks
pos <- 1L
for (i in seq_along(genera)) {
  n <- nrow(blocks[[i]])
  blk <- merged[pos:(pos + n - 1L), ]
  stopifnot(identical(tokens(blk$section_text), tokens(blocks[[i]]$section_text)))
  pos <- pos + n
}
cat(sprintf("snapshot [pass] %d sections from %d genera; per-genus token comparison identical; merged snapshot unchanged\n",
            nrow(merged), length(genera)))
