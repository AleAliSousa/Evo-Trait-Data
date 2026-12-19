#!/usr/bin/env Rscript
# Nowak_1999_Primates.R
#
# Reader for item Nowak_1999_Primates (Nowak 1999, PRIMATES, vol. 1,
# printed pp. 495-631; 75 genera, 1,171 rows expected): assembles the
# order item from the verified per-genus builds, which stay on disk as
# the audit layer. It does not re-extract from the book: the per-genus
# readers remain the extraction record, and this script concatenates
# their outputs in the book's printed order and re-checks them at
# order level (per-order filing, FILING_PLAN.md SS2 steps 3-4).
#
# Printed order: by first printed page of each genus account, pp. 495
# (Arctocebus) to 626 (Homo). The 52 filed genera's first pages are all
# distinct; the 19 Wave B genera folded in by the REVISION of
# 2026-12-17 share first pages with their neighbours, and their
# same-page sequences are resolved from the builds' own layout
# records (see the revised README, "Printed order"). Cebus
# (pp. 553-555) is folded in at its printed place between Aotus
# and Callimico (FILING_PLAN.md S5.3). The original filing of this
# item (52 genera, 980 rows) is PR #30 (2026-12-16); this revised
# script assembles the 71-genus item for the revision filing.
#
# REVISION (2026-12-18): the four genus accounts the
# completeness audit's index sweep found missing from the
# order's coverage of the book (Megaladapis, Xenothrix,
# Antillothrix, Homo -- captured from the page images on
# 2026-12-18 and built the same day; 16 rows, two of the
# builds nil returns) are folded in at their printed places
# by this second re-assembly. The item now covers 75 genera
# and 1,171 rows.
#
# Assembly normalisations (values and citations untouched):
# - All 71 builds stand in the standard 11-column item layout, so the
#   by-name projection below fires on no genus.
# - The population-form retrofit (FILING_PLAN.md S5.2/S9) was applied
#   in the per-genus readers before assembly: the builds predate
#   POPULATION_FORM_SPEC.md, and their readers now carry the keyed
#   labelling step (population_form_retrofit.csv in each genus
#   folder). The rows arrive already labelled; check 2 verifies the
#   prefix on every row. The 19 Wave B builds (2026-12-17) were
#   built with the population-form labelling in place and their
#   rows arrive labelled in the same form.
# - DECIDED standardisation (FILING_PLAN.md SS6.3): GroupSize ->
#   SocialGroupSize during concatenation. The remap fires 7 times:
#   4 in Cebus (C. albifrons 10-35, C. apella 1-20, C. capucinus
#   6-50, C. olivaceus 6-15, all p. 555), as filed, and 3 in the
#   Wave B builds folded in by the 2026-12-17 revision (Euoticus
#   elegantulus "two or three individuals", p. 500; Lepilemur
#   edwardsi "Two or three individuals", p. 522; Rhinopithecus
#   "60-600", p. 597); the four builds folded in by the
#   2026-12-18 second revision carry no GroupSize rows, so
#   the remap does not fire for them; the per-genus audit
#   builds keep the as-built forms.
# - Cebus legacy forms (the Dec 6, 2026 pilot build predates the
#   standard vocabulary): Estrus_d -> EstrusDuration_d;
#   AgeSexualMaturity_female_yr -> SexualMaturityAge_female_yr;
#   AgeSexualMaturity_male_yr -> SexualMaturityAge_male_yr;
#   Lactation_mo -> WeaningAge_mo under the extraction guide's
#   LACTATION RULE, with the printed word carried in the qualifier.
#   AdultBodyMass_g and NeonateBodyMass_g are vocabulary forms (unit
#   follows the value as printed) and stand.
# Table checks are in-memory only (programme rule): they stop the run
# on a hard mismatch. The script verifies the assembled table against
# the filed item CSV and writes the public TSV.

args <- grep("^--file=", commandArgs(trailingOnly = FALSE), value = TRUE)
script_path <- if (length(args)) sub("^--file=", "", args[1]) else file.path("Nowak__1999", "Primates", "Nowak_1999_Primates.R")
item_dir <- dirname(normalizePath(script_path, mustWork = FALSE))
build_dir <- normalizePath(file.path(item_dir, "..", "..", ".."), mustWork = FALSE)
item_name <- "Nowak_1999_Primates"
tsv_name <- "10.56021%2F9780801857898_Primates.tsv"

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

item_paths <- c(
  "arctocebus/root/Nowak_1999/Primates/Nowak_1999_Arctocebus.csv", "loris/root/Nowak_1999/Primates/Nowak_1999_Loris.csv",
  "nycticebus/root/Nowak_1999/Primates/Nowak_1999_Nycticebus.csv", "perodicticus/root/Nowak_1999/Primates/Nowak_1999_Perodicticus.csv",
  "euoticus/root/Nowak__1999/Primates/Nowak_1999_Euoticus.csv", "galago/root/Nowak_1999/Primates/Nowak_1999_Galago.csv",
  "otolemur/root/Nowak_1999/Primates/Nowak_1999_Otolemur.csv", "galagoides/root/Nowak_1999/Primates/Nowak_1999_Galagoides.csv",
  "microcebus/root/Nowak_1999/Primates/Nowak_1999_Microcebus.csv", "mirza/root/Nowak__1999/Primates/Nowak_1999_Mirza.csv",
  "cheirogaleus/root/Nowak_1999/Primates/Nowak_1999_Cheirogaleus.csv", "allocebus/root/Nowak__1999/Primates/Nowak_1999_Allocebus.csv",
  "phaner/root/Nowak_1999/Primates/Nowak_1999_Phaner.csv", "hapalemur/root/Nowak_1999/Primates/Nowak_1999_Hapalemur.csv",
  "lemur/root/Nowak_1999/Primates/Nowak_1999_Lemur.csv", "varecia/root/Nowak_1999/Primates/Nowak_1999_Varecia.csv",
  "pachylemur/root/Nowak__1999/Primates/Nowak_1999_Pachylemur.csv", "eulemur/root/Nowak_1999/Primates/Nowak_1999_Eulemur.csv",
  "lepilemur/root/Nowak__1999/Primates/Nowak_1999_Lepilemur.csv", "megaladapis/root/Nowak__1999/Primates/Nowak_1999_Megaladapis.csv",
  "indri/root/Nowak_1999/Primates/Nowak_1999_Indri.csv", "avahi/root/Nowak_1999/Primates/Nowak_1999_Avahi.csv",
  "propithecus/root/Nowak_1999/Primates/Nowak_1999_Propithecus.csv", "mesopropithecus/root/Nowak__1999/Primates/Nowak_1999_Mesopropithecus.csv",
  "babakotia/root/Nowak__1999/Primates/Nowak_1999_Babakotia.csv", "palaeopropithecus/root/Nowak__1999/Primates/Nowak_1999_Palaeopropithecus.csv",
  "archaeoindris/root/Nowak__1999/Primates/Nowak_1999_Archaeoindris.csv", "archaeolemur/root/Nowak__1999/Primates/Nowak_1999_Archaeolemur.csv",
  "hadropithecus/root/Nowak__1999/Primates/Nowak_1999_Hadropithecus.csv", "daubentonia/root/Nowak_1999/Primates/Nowak_1999_Daubentonia.csv",
  "tarsius/root/Nowak_1999/Primates/Nowak_1999_Tarsius.csv", "lagothrix/root/Nowak_1999/Primates/Nowak_1999_Lagothrix.csv",
  "ateles/root/Nowak_1999/Primates/Nowak_1999_Ateles.csv", "brachyteles/root/Nowak_1999/Primates/Nowak_1999_Brachyteles.csv",
  "alouatta/root/Nowak_1999/Primates/Nowak_1999_Alouatta.csv", "pithecia/root/Nowak_1999/Primates/Nowak_1999_Pithecia.csv",
  "chiropotes/root/Nowak_1999/Primates/Nowak_1999_Chiropotes.csv", "cacajao/root/Nowak_1999/Primates/Nowak_1999_Cacajao.csv",
  "xenothrix/root/Nowak__1999/Primates/Nowak_1999_Xenothrix.csv", "antillothrix/root/Nowak__1999/Primates/Nowak_1999_Antillothrix.csv",
  "callicebus/root/Nowak_1999/Primates/Nowak_1999_Callicebus.csv", "aotus/root/Nowak_1999/Primates/Nowak_1999_Aotus.csv",
  "cebus/root/Nowak_1999/Primates/Nowak_1999_Cebus.csv", "saimiri/root/Nowak__1999/Primates/Nowak_1999_Saimiri.csv",
  "callimico/root/Nowak_1999/Primates/Nowak_1999_Callimico.csv", "saguinus/root/Nowak_1999/Primates/Nowak_1999_Saguinus.csv",
  "callithrix/root/Nowak_1999/Primates/Nowak_1999_Callithrix.csv", "cebuella/root/Nowak__1999/Primates/Nowak_1999_Cebuella.csv",
  "leontopithecus/root/Nowak_1999/Primates/Nowak_1999_Leontopithecus.csv", "erythrocebus/root/Nowak_1999/Primates/Nowak_1999_Erythrocebus.csv",
  "chlorocebus/root/Nowak__1999/Primates/Nowak_1999_Chlorocebus.csv", "cercopithecus/root/Nowak_1999/Primates/Nowak_1999_Cercopithecus.csv",
  "miopithecus/root/Nowak_1999/Primates/Nowak_1999_Miopithecus.csv", "allenopithecus/root/Nowak_1999/Primates/Nowak_1999_Allenopithecus.csv",
  "cercocebus/root/Nowak_1999/Primates/Nowak_1999_Cercocebus.csv", "lophocebus/root/Nowak_1999/Primates/Nowak_1999_Lophocebus.csv",
  "macaca/root/Nowak_1999/Primates/Nowak_1999_Macaca.csv", "papio/root/Nowak_1999/Primates/Nowak_1999_Papio.csv",
  "mandrillus/root/Nowak_1999/Primates/Nowak_1999_Mandrillus.csv", "theropithecus/root/Nowak_1999/Primates/Nowak_1999_Theropithecus.csv",
  "nasalis/root/Nowak_1999/Primates/Nowak_1999_Nasalis.csv", "simias/root/Nowak__1999/Primates/Nowak_1999_Simias.csv",
  "pygathrix/root/Nowak__1999/Primates/Nowak_1999_Pygathrix.csv", "rhinopithecus/root/Nowak__1999/Primates/Nowak_1999_Rhinopithecus.csv",
  "presbytis/root/Nowak__1999/Primates/Nowak_1999_Presbytis.csv", "semnopithecus/root/Nowak_1999/Primates/Nowak_1999_Semnopithecus.csv",
  "trachypithecus/root/Nowak_1999/Primates/Nowak_1999_Trachypithecus.csv", "colobus/root/Nowak_1999/Primates/Nowak_1999_Colobus.csv",
  "piliocolobus/root/Nowak__1999/Primates/Nowak_1999_Piliocolobus.csv", "procolobus/root/Nowak_1999/Primates/Nowak_1999_Procolobus.csv",
  "hylobates/root/Nowak_1999/Primates/Nowak_1999_Hylobates.csv", "pongo/root/Nowak_1999/Primates/Nowak_1999_Pongo.csv",
  "gorilla/root/Nowak_1999/Primates/Nowak_1999_Gorilla.csv", "pan/root/Nowak_1999/Primates/Nowak_1999_Pan.csv",
  "homo/root/Nowak__1999/Primates/Nowak_1999_Homo.csv")

expected_counts <- c(
  11, 13, 12, 15, 13, 17, 18, 34, 20, 10,
  16, 7, 7, 14, 24, 18, 0, 45, 21, 1,
  12, 9, 18, 1, 1, 1, 1, 1, 0, 15,
  15, 19, 18, 13, 38, 13, 12, 11, 0, 0,
  13, 15, 21, 22, 16, 30, 14, 16, 18, 18,
  22, 26, 14, 9, 16, 18, 32, 33, 16, 20,
  22, 7, 10, 18, 13, 23, 20, 20, 11, 7,
  7, 25, 28, 42, 15)

std_cols <- c("species_as_printed", "scope", "variable", "value_as_printed",
              "value_low", "value_high", "unit", "qualifier", "source_page",
              "nowak_source", "data_role")
gs_map <- c(GroupSize = "SocialGroupSize", GroupSize_min = "SocialGroupSize_min",
            GroupSize_max = "SocialGroupSize_max", GroupSize_mean = "SocialGroupSize_mean")
cebus_map <- c(Estrus_d = "EstrusDuration_d",
               AgeSexualMaturity_female_yr = "SexualMaturityAge_female_yr",
               AgeSexualMaturity_male_yr = "SexualMaturityAge_male_yr",
               Lactation_mo = "WeaningAge_mo")
lact_note <- "printed as a lactation duration ('lactation lasts 9 months'), carried as the weaning age (the Macaca / Callithrix lactation precedents)"

project <- function(df) {
  stopifnot(identical(names(df), std_cols))
  df[, std_cols]
}

blocks <- vector("list", length(genera))
for (i in seq_along(genera)) {
  p <- file.path(build_dir, item_paths[i])
  df <- utils::read.csv(p, stringsAsFactors = FALSE, colClasses = "character",
                        encoding = "UTF-8", check.names = FALSE)
  df <- project(df)
  stopifnot(nrow(df) == expected_counts[i])                       # check 1
  stopifnot(all(startsWith(df$qualifier, "population form:")),    # check 2
            all(df$data_role == "secondary"))
  hit <- df$variable %in% names(gs_map)
  if (any(hit)) df$variable[hit] <- unname(gs_map[df$variable[hit]])
  if (genera[i] == "Cebus") {
    hit <- df$variable %in% names(cebus_map)
    if (any(df$variable == "Lactation_mo"))
      df$qualifier[df$variable == "Lactation_mo"] <-
        paste0(df$qualifier[df$variable == "Lactation_mo"], "; ", lact_note)
    if (any(hit)) df$variable[hit] <- unname(cebus_map[df$variable[hit]])
  }
  df <- df[order(as.integer(df$source_page), df$scope,
                 df$species_as_printed, df$variable, method = "radix"), ]
  blocks[[i]] <- df
}
out <- do.call(rbind, blocks)
rownames(out) <- NULL

# check 3: cross-genus duplicate scan over SPECIES-scope rows (genus
# blocks are contiguous). A species-scope tuple shared by two genera
# would signal a concatenation error. Genus-scope tuples are excluded
# by design: the scan was run over all rows at assembly and found
# exactly seven genus-scope coincidences, all common facts stated
# independently by both accounts -- LitterSize 1 (17 genera),
# HeadBodyLen_mm 300-450 (Avahi, Eulemur), MaxLongevity_yr >18
# (Chiropotes, Otolemur), SocialGroupSize 2-5 (Aotus, Callimico),
# TailLen_mm 0 "no tail" (Hylobates, Pan), TeatNumber "two pairs"
# (Galago, Cheirogaleus) -- and no species-scope coincidence.
block_id <- rep(seq_along(genera), times = expected_counts)
sp_rows <- out$species_as_printed != ""
key <- paste(out$species_as_printed, out$variable, out$value_low,
             out$value_high, out$unit, sep = "\r")
for (k in unique(key[sp_rows][duplicated(key[sp_rows])])) {
  gs <- unique(block_id[sp_rows][key[sp_rows] == k])
  if (length(gs) > 1)
    stop("cross-genus duplicate tuple under genera: ",
         paste(genera[gs], collapse = ", "))
}
cat("check 3 [pass] no species-scope (species, variable, low, high, unit) tuple appears under two genera\n")

## --- compare with the filed table, then write the TSV -----------------
filed <- utils::read.csv(file.path(item_dir, paste0(item_name, ".csv")),
                         stringsAsFactors = FALSE, colClasses = "character",
                         encoding = "UTF-8", check.names = FALSE)
stopifnot(identical(filed[, std_cols], out[, std_cols]))
cat(sprintf("regeneration [pass] %d rows identical in content to the filed item table\n", nrow(out)))

# The public TSV: in the staging tree it sits in the sibling pr-set
# folder; in the repository (reader filed at Nowak__1999/Primates/) it
# sits at __Public/comparative-data/ two levels up.
staging_tsv <- file.path(item_dir, "..", "pr-set", "__Public", "comparative-data", tsv_name)
repo_tsv <- file.path(item_dir, "..", "..", "__Public", "comparative-data", tsv_name)
target <- if (dir.exists(dirname(staging_tsv))) staging_tsv else repo_tsv
# BOM first, then the UTF-8 table (this R build's iconv has no
# "UTF-8-BOM" pseudo-encoding; the byte pattern is written directly).
con <- file(target, open = "wb")
writeBin(as.raw(c(0xEF, 0xBB, 0xBF)), con)
utils::write.table(out, con, sep = "\t", quote = FALSE, row.names = FALSE,
                   fileEncoding = "UTF-8")
close(con)
cat(sprintf("%s: %d statements assembled from %d genus builds (printed order, pp. 495-631).\n",
            item_name, nrow(out), length(genera)))
