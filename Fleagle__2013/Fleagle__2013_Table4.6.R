## Fleagle, J. G. (2013). Primate adaptation and evolution (3rd ed.). Academic Press.
## ISBN 9780123786326. Chapter 4, Table 4.6 (Recently Extinct Malagasy Lemurs), printed p. 74.
## Build: frozen snapshot -> analysis CSV (+ public TSV). See __HOWTO_build_a_dataset_file.md
##
## This table differs from the other Fleagle tables: it lists RECENTLY EXTINCT
## (subfossil) Malagasy lemurs, with a single unsexed Mass column (no M/F split)
## and no common names. Masses are published ESTIMATES for extinct taxa.
## Extinct taxa/groups are marked "(!)" in the book (footnote: "! - Extinct");
## the marker is preserved in Species_as_printed / Group_printed. Masses print
## with thousands commas in some rows only; commas are stripped for the numeric
## column and preserved in BodyMass_as_printed. The book is a literature
## compilation: all values are SECONDARY. The snapshot was TRANSCRIBED from a
## rendered image of the printed page; the PDF text layer was used only to
## locate the table, never for values.

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder       <- dirname(.sp)
item_name    <- "Fleagle__2013_Table4.6"
dataset_root <- local({ d<-folder
  while (dirname(d)!=d && !file.exists(file.path(d,"_PUBLIC_ROOT.md"))) d<-dirname(d)
  if (file.exists(file.path(d,"_PUBLIC_ROOT.md"))) d else NA_character_ })
setwd(folder)
snapshot_csv   <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv      <- file.path(folder, paste0(item_name, ".csv"))
public_tsv_dir <- file.path(dataset_root, "__Public", "comparative-data")

snap <- read.csv(snapshot_csv, colClasses = "character", check.names = FALSE,
                 na.strings = NULL, encoding = "UTF-8")
dat <- snap[snap$Species != "", , drop = FALSE]

overrides <- c("(!) P. julliyi" = "Pachylemur jullyi", "M. granddieri" = "Megaladapis grandidieri",
               "Archaeoindris fontoynonti" = "Archaeoindris fontoynontii")
clean <- sub(" \\(!\\) ", " ", sub("^\\(!\\) ", "", dat$Species))
genus <- NA_character_; spec_ep <- NA_character_
expand_one <- function(p) {
  toks <- strsplit(p, " ", fixed = TRUE)[[1]]
  if (grepl("^[A-Z]\\.$", toks[1])) toks[1] <- genus else genus <<- toks[1]
  if (length(toks) >= 2L && grepl("^[a-z]\\.$", toks[2])) toks[2] <- spec_ep else if (length(toks) >= 2L) spec_ep <<- toks[2]
  paste(toks, collapse = " ")
}
species <- vapply(clean, expand_one, character(1), USE.NAMES = FALSE)
hit <- dat$Species %in% names(overrides)
species[hit] <- unname(overrides[dat$Species[hit]])

mass <- ifelse(dat$Mass_g == "-", NA_real_, suppressWarnings(as.numeric(gsub(",", "", dat$Mass_g, fixed = TRUE))))
imi <- ifelse(dat$IntermembralIndex == "-", NA_real_, suppressWarnings(as.numeric(dat$IntermembralIndex)))

extra_notes <- c("(!) P. julliyi" = "Printed as 'P. julliyi'; accepted spelling Pachylemur jullyi.",
                 "M. granddieri" = "Printed as 'M. granddieri'; accepted spelling Megaladapis grandidieri.",
                 "Archaeoindris fontoynonti" = "Printed as 'Archaeoindris fontoynonti'; accepted spelling Archaeoindris fontoynontii.")
notes <- character(nrow(dat))
for (i in seq_len(nrow(dat))) {
  ns <- "Recently extinct (subfossil) taxon; body mass is a published estimate."
  if (grepl("(!)", dat$Species[i], fixed = TRUE)) ns <- paste(ns, "Species marked extinct ('!') in the source.")
  if (dat$Species[i] %in% names(extra_notes)) ns <- paste(ns, unname(extra_notes[dat$Species[i]]))
  notes[i] <- ns
}

out <- data.frame(
  Species = species,
  Species_as_printed = dat$Species,
  Group_printed = dat$Group_printed,
  IntermembralIndex = imi,
  BodyMass_g = mass,
  BodyMass_as_printed = dat$Mass_g,
  Notes = notes,
  stringsAsFactors = FALSE, check.names = FALSE)

stopifnot(nrow(out) == 16L, !anyNA(out$Species),
          all(out$IntermembralIndex[!is.na(out$IntermembralIndex)] >= 50 &
              out$IntermembralIndex[!is.na(out$IntermembralIndex)] <= 160))
stopifnot(out$IntermembralIndex[out$Species == "Megaladapis edwardsi"] == 120,
          out$BodyMass_g[out$Species == "Archaeoindris fontoynontii"] == 200000)
options(scipen = 999); write.csv(out, final_csv, row.names = FALSE, na = "")
library(readxl)
ie <- NA_character_
for (book in c("main", "addon")) {
  if (is.na(ie) && file.exists(file.path(dataset_root, "_PUBLIC_ROOT.md"))) {
    if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(dataset_root, "_helpers", "item_registry.R")))) source(file.path(dataset_root, "_helpers", "item_registry.R"), local = FALSE)
    if (!exists("evom1_item_encoded", mode = "function")) local({
      a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
      o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
      d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
      while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
      if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) { d <- getwd(); while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d) }
      if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
      source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
    })
    fc <- evom1_registry_items(table = book, na_empty = TRUE)
    h <- fc$`Item encoded`[match(item_name, fc$`Item name`)]
    if (length(h) && !is.na(h)) ie <- h
  }
}
if (is.na(ie)) stop("No Item encoded for ", item_name, " (register Fleagle 2013 Table4.6 in the item registry (AddON table))")
dir.create(public_tsv_dir, recursive = TRUE, showWarnings = FALSE)
write.table(out, file.path(public_tsv_dir, paste0(ie, ".tsv")), sep = "\t", row.names = FALSE, na = "")
message("Wrote ", nrow(out), " taxa -> ", ie, ".tsv")
