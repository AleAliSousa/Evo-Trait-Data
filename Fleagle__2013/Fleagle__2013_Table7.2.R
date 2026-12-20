## Fleagle, J. G. (2013). Primate adaptation and evolution (3rd ed.). Academic Press.
## ISBN 9780123786326. Chapter 7, Table Table7.2 (Infraorder Catarrhini, Family HOMINIDAE), printed p. 161.
## Build: frozen snapshot -> analysis CSV (+ public TSV). See __HOWTO_build_a_dataset_file.md
##
## The book is a literature compilation (textbook): all values are SECONDARY.
## The snapshot was TRANSCRIBED from a rendered image of the printed page
## (section 0a invariant 1 — the frozen source is the hand-verified snapshot);
## the PDF text layer was used only to locate the table, never for values.
## Dashes are printed dashes (no value reported); genuinely blank cells stay
## blank in the snapshot and are distinguished in the *_as_printed columns.
## Species printed in abbreviated form (e.g. "H. lar") are expanded against the
## genus sequence of the table; the printed form is preserved in
## Species_as_printed. Masses are in grams as printed under the "Mass (g)"
## heading, male (M) and female (F) columns separate.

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
item_name    <- "Fleagle__2013_Table7.2"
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
overrides <- c("P. abelli" = "Pongo abelii", "G. b. graueri" = "Gorilla beringei graueri")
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
  if (v == "-" || v == "") return(c(NA_real_, ""))
  if (grepl("\u2013", v, fixed = TRUE)) return(c(NA_real_, "range"))
  if (v == "10.933") return(c(10933, "10.933"))
  c(suppressWarnings(as.numeric(v)), "")
}
mm <- t(vapply(dat$Mass_M_g, parse_mass, character(2)))
mf <- t(vapply(dat$Mass_F_g, parse_mass, character(2)))
imi <- ifelse(dat$IntermembralIndex == "-", NA_real_, suppressWarnings(as.numeric(dat$IntermembralIndex)))

extra_notes <- c("G. g. diehli" = "Masses printed as 166 (M) and 93 (F) under a Mass (g) heading; three orders of magnitude below the other gorilla rows and apparently kilograms as printed — values entered exactly as printed.")
notes <- character(nrow(dat))
for (i in seq_len(nrow(dat))) {
  ns <- character(0)
  if (grepl(" or ?", dat$Species[i], fixed = TRUE))
    ns <- c(ns, paste0("Species printed as '", dat$Species[i], "'; generic placement queried in the source."))
  if (dat$Species[i] %in% names(extra_notes)) ns <- c(ns, unname(extra_notes[dat$Species[i]]))
  if (isTRUE(mm[i, 2] == "range")) ns <- c(ns, paste0("Male mass printed as a range (", dat$Mass_M_g[i], " g); no single value entered."))
  if (isTRUE(mf[i, 2] == "range")) ns <- c(ns, paste0("Female mass printed as a range (", dat$Mass_F_g[i], " g); no single value entered."))
  if (isTRUE(mm[i, 2] == "10.933") || isTRUE(mf[i, 2] == "10.933"))
    ns <- c(ns, "Mass printed as '10.933' (period as thousands separator); read as 10933 g.")
  if (dat$Species[i] == "P. abelli") ns <- c(ns, "Printed as 'P. abelli'; accepted spelling Pongo abelii.")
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

stopifnot(nrow(out) == 12L, !anyNA(out$Species),
          all(out$IntermembralIndex[!is.na(out$IntermembralIndex)] >= 50 &
              out$IntermembralIndex[!is.na(out$IntermembralIndex)] <= 160))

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
if (is.na(ie)) stop("No Item encoded for ", item_name, " (register Fleagle 2013 Table7.2 in the item registry (AddON table))")
dir.create(public_tsv_dir, recursive = TRUE, showWarnings = FALSE)
write.table(out, file.path(public_tsv_dir, paste0(ie, ".tsv")), sep = "\t", row.names = FALSE, na = "")
message("Wrote ", nrow(out), " taxa -> ", ie, ".tsv")
