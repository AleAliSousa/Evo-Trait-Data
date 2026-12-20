## Barger et al. (2012) J. Comp. Neurol. 520(13):3035-3054
## Table 3 — average amygdala neuron numbers per nucleus per species (stereology)
## Corrected build script: frozen snapshot -> analysis CSV (+ public TSV)

## 0. PATHS -- self-contained ------------------------------------------------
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
item_name    <- tools::file_path_sans_ext(basename(.sp))
dataset_root <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})

snapshot_xlsx  <- file.path(folder, paste0(item_name, "_snapshot.xlsx"))
final_csv      <- file.path(folder, paste0(item_name, ".csv"))
public_tsv_dir <- file.path(dataset_root, "__Public", "comparative-data")

## 1. PACKAGES ---------------------------------------------------------------
library(readxl)

## 2. READ FROZEN SNAPSHOT ---------------------------------------------------
snap <- as.data.frame(
  read_excel(snapshot_xlsx, sheet = "Table3", skip = 1, n_max = 5,
             .name_repair = "minimal"),
  check.names = FALSE
)

## 3. REFORMAT -> species rows, absolute counts ------------------------------
species <- sub("\\s*\\([^)]*\\)$", "", names(snap)[2:8])

acc <- c(
  Human = "Homo sapiens",
  Chimpanzee = "Pan troglodytes",
  Bonobo = "Pan paniscus",
  Gorilla = "Gorilla gorilla",
  Orangutan = "Pongo pygmaeus",
  Gibbon = "Hylobatidae sp.",
  Macaque = "Macaca fascicularis"
)

n_spec <- c(Human = 11, Chimpanzee = 5, Bonobo = 4, Gorilla = 5,
            Orangutan = 4, Gibbon = 3, Macaque = 3)

concept <- c(
  Orangutan = "Pongo pygmaeus (s.l.); island/subspecies not stated; pooled n=4",
  Gibbon = "POOLED Hylobatidae: H. muelleri + white-cheeked (Nomascus) + H. lar; decomposable=FALSE"
)

parse_ms <- function(x) {
  x <- as.character(x)
  m  <- as.numeric(sub("\\s*\\(.*$", "", x))
  sd <- as.numeric(gsub(".*\\(([-0-9.]+)\\).*", "\\1", x))
  c(mean = m, sd = sd)
}

out <- data.frame(
  Species = unname(acc[species]),
  Species_Barger2012 = species,
  n_specimens = unname(n_spec[species]),
  taxon_concept = ifelse(species %in% names(concept), unname(concept[species]), ""),
  stringsAsFactors = FALSE,
  check.names = FALSE
)

## Each printed row is one nucleus; columns 2:8 are species, 9 is post hoc text.
nucleus_name <- c(Amygdala = "Amygdala", `Lateral nucleus` = "Lateral",
                  `Basal nucleus` = "Basal",
                  `Accessory basal nucleus` = "AccessoryBasal",
                  `Central nucleus` = "Central")
for (i in seq_len(nrow(snap))) {
  nuc  <- unname(nucleus_name[snap$ROI[i]])
  stopifnot(!is.na(nuc))
  vals <- as.character(unlist(snap[i, 2:8], use.names = FALSE))
  ms   <- t(vapply(vals, parse_ms, numeric(2)))

  stopifnot(nrow(ms) == nrow(out))

  out[[paste0(nuc, "_neurons")]]    <- round(ms[, "mean"] * 1e6)
  out[[paste0(nuc, "_neurons_SD")]] <- round(ms[, "sd"] * 1e6)
}

## 4. WRITE OUTPUTS ----------------------------------------------------------
write.csv(out, final_csv, row.names = FALSE, na = "")

if (!is.na(dataset_root)) {
  ## Public TSV must carry the DOI-coded name from the registry ('Item encoded'), not the
  ## plain item name. (Fixed 2026-08-29: this script wrote Barger_etal_2012_Table3.tsv, which
  ## no registry row can claim — it surfaced as an orphan in check_item_name_resolution.R.)
  if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(dataset_root, "_helpers", "item_registry.R")))) source(file.path(dataset_root, "_helpers", "item_registry.R"), local = FALSE)
  if (!exists("evom1_item_encoded", mode = "function")) local({
    a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
    o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
    d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
    while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
    if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
    source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
  })
  item_encoded <- unname(evom1_item_encoded(item_name, must_exist = FALSE))
  if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded))
    stop("No 'Item encoded' for ", item_name, " in the item registry — fix the registry row first.")
  dir.create(public_tsv_dir, recursive = TRUE, showWarnings = FALSE)
  write.table(
    out,
    file.path(public_tsv_dir, paste0(item_encoded, ".tsv")),
    sep = "\t", row.names = FALSE, quote = FALSE, na = ""
  )
}

message("Wrote: ", final_csv)
