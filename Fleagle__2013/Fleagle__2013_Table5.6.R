## Fleagle, J. G. (2013). Primate adaptation and evolution (3rd ed.). Academic Press.
## ISBN 9780123786326. Chapter 5, Table Table5.6 (Infraorder Platyrrhini, Family CEBIDAE, Subfamily CALLITRICHINAE (pp. 108–109)), printed p. 108.
## Build: frozen snapshot -> analysis CSV (+ public TSV). See __HOWTO_build_a_dataset_file.md
##
## The book is a literature compilation (textbook): all values are SECONDARY.
## The snapshot was TRANSCRIBED from a rendered image of the printed page
## (section 0a invariant 1 — the frozen source is the hand-verified snapshot);
## the PDF text layer was used only to locate the table, never for values.
## Dashes are printed dashes (no value reported); genuinely blank cells stay
## blank in the snapshot and are distinguished in the *_as_printed columns.
## A single mass value printed CENTRED across the M and F columns is unsexed:
## it sits in Mass_M_g in the snapshot with Mass_F_g blank, and the reader
## enters no sex-specific value for it (see Notes). Species printed in
## abbreviated form (e.g. "C. major") are expanded against the genus sequence
## of the table; the printed form is preserved in Species_as_printed. Masses
## are in grams as printed under the "Mass (g)" heading.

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
item_name    <- "Fleagle__2013_Table5.6"
dataset_root <- local({ d<-folder
  while (dirname(d)!=d && !file.exists(file.path(d,"_PUBLIC_ROOT.md"))) d<-dirname(d)
  if (file.exists(file.path(d,"_PUBLIC_ROOT.md"))) d else NA_character_ })
setwd(folder)
snapshot_csv   <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv      <- file.path(folder, paste0(item_name, ".csv"))
public_tsv_dir <- file.path(dataset_root, "__Public", "comparative-data")

snap <- read.csv(snapshot_csv, colClasses = "character", check.names = FALSE,
                 na.strings = NULL, encoding = "UTF-8")
is_group <- snap$Species == "" & snap$IntermembralIndex == "" & snap$Mass_M_g == "" & snap$Mass_F_g == ""
group <- character(nrow(snap)); cur <- ""
for (i in seq_len(nrow(snap))) { if (is_group[i]) cur <- snap$CommonName[i]; group[i] <- cur }
dat <- snap[!is_group, , drop = FALSE]
grp <- group[!is_group]

## Expand abbreviated species names against the table's genus sequence.
overrides <- c("M. chrysoleucus" = "Mico chrysoleucos")
genus <- NA_character_; spec_ep <- NA_character_
expand_one <- function(p) {
  base <- sub(" or \\?.*$", "", p)
  toks <- strsplit(base, " ", fixed = TRUE)[[1]]
  if (grepl("^[A-Z]\\.$", toks[1])) toks[1] <- genus else genus <<- toks[1]
  if (length(toks) >= 2L && grepl("^[a-z]\\.$", toks[2])) toks[2] <- spec_ep else if (length(toks) >= 2L) spec_ep <<- toks[2]
  paste(toks, collapse = " ")
}
species <- vapply(dat$Species, expand_one, character(1), USE.NAMES = FALSE)
hit <- dat$Species %in% names(overrides)
species[hit] <- unname(overrides[dat$Species[hit]])

parse_mass <- function(v) {
  if (v == "-") return(c(NA_real_, ""))
  if (v == "") return(c(NA_real_, "blank"))
  if (startsWith(v, "?")) return(c(NA_real_, "queried"))
  if (grepl("\u2013", v, fixed = TRUE) || grepl("^[0-9.]+-[0-9.]+$", v)) return(c(NA_real_, "range"))
  if (grepl(" \\(", v)) return(c(as.numeric(sub(" .*", "", v)), "paren"))
  c(suppressWarnings(as.numeric(v)), "")
}
mm <- t(vapply(dat$Mass_M_g, parse_mass, character(2)))
mf <- t(vapply(dat$Mass_F_g, parse_mass, character(2)))
imi <- ifelse(dat$IntermembralIndex == "-", NA_real_, suppressWarnings(as.numeric(dat$IntermembralIndex)))
is_unsexed  <- dat$Mass_F_g == "" & dat$Mass_M_g != "" & dat$Mass_M_g != "-"
is_blankrow <- dat$IntermembralIndex == "" & dat$Mass_M_g == "" & dat$Mass_F_g == ""
mm[is_unsexed, 1] <- NA_character_

extra_notes <- c("M. chrysoleucus" = "Printed as 'M. chrysoleucus'; accepted spelling Mico chrysoleucos.", "S. fuscus" = "Common name printed as 'Lessons's saddle-back tamarin' (sic); the row is printed out of alphabetical sequence, after S. imperator.")
notes <- character(nrow(dat))
for (i in seq_len(nrow(dat))) {
  ns <- character(0)
  if (grepl(" or ?", dat$Species[i], fixed = TRUE))
    ns <- c(ns, paste0("Species printed as '", dat$Species[i], "'; generic placement queried in the source."))
  if (dat$Species[i] %in% names(extra_notes)) ns <- c(ns, unname(extra_notes[dat$Species[i]]))
  if (is_blankrow[i]) ns <- c(ns, "No values printed for this species (cells blank in the source).")
  if (is_unsexed[i]) {
    if (isTRUE(mm[i, 2] == "range"))
      ns <- c(ns, paste0("Mass printed as a single unsexed range (", dat$Mass_M_g[i], " g) centred across the M and F columns; no sex-specific value entered."))
    else
      ns <- c(ns, paste0("Mass printed as a single unsexed value (", dat$Mass_M_g[i], " g) centred across the M and F columns; no sex-specific value entered."))
  } else {
    if (isTRUE(mm[i, 2] == "range")) ns <- c(ns, paste0("Male mass printed as a range (", dat$Mass_M_g[i], " g); no single value entered."))
    if (isTRUE(mf[i, 2] == "range")) ns <- c(ns, paste0("Female mass printed as a range (", dat$Mass_F_g[i], " g); no single value entered."))
    if (isTRUE(mm[i, 2] == "queried")) ns <- c(ns, paste0("Male mass printed as '", dat$Mass_M_g[i], "' (queried in the source); no value entered."))
    if (isTRUE(mf[i, 2] == "queried")) ns <- c(ns, paste0("Female mass printed as '", dat$Mass_F_g[i], "' (queried in the source); no value entered."))
    if (isTRUE(mm[i, 2] == "paren")) ns <- c(ns, paste0("Male mass printed as '", dat$Mass_M_g[i], "'; entered as ", mm[i, 1], " g."))
    if (isTRUE(mf[i, 2] == "paren")) ns <- c(ns, paste0("Female mass printed as '", dat$Mass_F_g[i], "'; entered as ", mf[i, 1], " g."))
  }
  notes[i] <- paste(ns, collapse = " ")
}

out <- data.frame(
  Species = species,
  Species_as_printed = dat$Species,
  CommonName = dat$CommonName,
  Group_printed = grp,
  IntermembralIndex = imi,
  BodyMass_M_g = as.numeric(mm[, 1]),
  BodyMass_F_g = as.numeric(mf[, 1]),
  BodyMass_M_as_printed = dat$Mass_M_g,
  BodyMass_F_as_printed = dat$Mass_F_g,
  Notes = notes,
  stringsAsFactors = FALSE, check.names = FALSE)

stopifnot(nrow(out) == 47L, !anyNA(out$Species),
          all(out$IntermembralIndex[!is.na(out$IntermembralIndex)] >= 50 &
              out$IntermembralIndex[!is.na(out$IntermembralIndex)] <= 160))
stopifnot(out$IntermembralIndex[out$Species == "Callimico goeldii"] == 69,
          out$BodyMass_M_g[out$Species == "Cebuella pygmaea"] == 110)
options(scipen = 999); write.csv(out, final_csv, row.names = FALSE, na = "")
## Registry lookup: Sheet1 first, then the AddON register (new lines live there).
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
if (is.na(ie)) stop("No Item encoded for ", item_name, " (register Fleagle 2013 Table5.6 in the item registry (AddON table))")
dir.create(public_tsv_dir, recursive = TRUE, showWarnings = FALSE)
write.table(out, file.path(public_tsv_dir, paste0(ie, ".tsv")), sep = "\t", row.names = FALSE, na = "")
message("Wrote ", nrow(out), " taxa -> ", ie, ".tsv")
