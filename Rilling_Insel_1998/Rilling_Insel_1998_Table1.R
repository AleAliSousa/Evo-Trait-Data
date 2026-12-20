## ---- paths: self-contained (Rscript or RStudio; full repo or lone folder) ----
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)             # Rscript file.R
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path                    # RStudio: Source
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path  # RStudio: Run
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder <- paper_dir <- dirname(.sp)                                   # this paper's folder
item_name <- table_name <- tools::file_path_sans_ext(basename(.sp))  # = file name (matches the item registry)
base <- dataset_root <- local({                                      # repo root; NA if run as a lone folder
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
setwd(folder)

library(dplyr)
library(readxl)
library(readr)
library(stringr)

snapshot_csv   <- file.path(paper_dir, paste0(table_name, "_snapshot.csv"))
final_csv      <- file.path(paper_dir, paste0(table_name, ".csv"))
public_tsv_dir <- file.path(dataset_root, "__Public", "comparative-data")

# ------------------------------------------------------------
# Species lookup
# ------------------------------------------------------------

binom <- c(
  "H. sapiens"      = "Homo sapiens",
  "P. paniscus"     = "Pan paniscus",
  "P. troglodytes"  = "Pan troglodytes",
  "G. gorilla"      = "Gorilla gorilla",
  "P. pygmaeus"     = "Pongo pygmaeus",
  "H. lar"          = "Hylobates lar",
  "P. cynocephalus" = "Papio cynocephalus",
  "M. mulatta"      = "Macaca mulatta",
  "C. atys"         = "Cercocebus atys",
  "C. apella"       = "Cebus apella",
  "S. sciureus"     = "Saimiri sciureus"
)

nth_number <- function(x, i) {
  nums <- str_extract_all(gsub(",", "", as.character(x)), "-?[0-9]+\\.?[0-9]*")
  
  vapply(
    nums,
    function(v) {
      if (length(v) >= i) as.numeric(v[i]) else NA_real_
    },
    numeric(1)
  )
}

int_value <- function(x) {
  as.integer(str_extract(as.character(x), "[0-9]+"))
}

# ------------------------------------------------------------
# Read and clean table
# ------------------------------------------------------------

raw <- read.csv(snapshot_csv, skip = 2, header = FALSE, colClasses = "character",
                check.names = FALSE, fileEncoding = "UTF-8")

names(raw) <- c(
  "sp_abbrev",
  "common_name",
  "males",
  "females",
  "body_kg",
  "brain_cc",
  "cerebellum_cc"
)

clean <- raw %>%
  mutate(sp_abbrev = str_squish(sp_abbrev)) %>%
  filter(sp_abbrev %in% names(binom)) %>%
  transmute(
    species              = unname(binom[sp_abbrev]),
    species_abbrev       = sp_abbrev,
    common_name          = str_squish(common_name),
    
    n_males              = int_value(males),
    n_females            = int_value(females),
    
    body_weight_kg       = nth_number(body_kg, 1),
    body_weight_kg_SEM   = nth_number(body_kg, 2),
    
    brain_volume_cc      = nth_number(brain_cc, 1),
    brain_volume_cc_SEM  = nth_number(brain_cc, 2),
    
    cerebellum_volume_cc     = nth_number(cerebellum_cc, 1),
    cerebellum_volume_cc_SEM = nth_number(cerebellum_cc, 2),
    
    source = "Rilling_Insel_1998"
  )

# ------------------------------------------------------------
# Save local CSV and public TSV
# ------------------------------------------------------------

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

item_encoded <- unname(evom1_item_encoded(table_name, must_exist = FALSE))

if (is.na(item_encoded)) {
  stop("No matching 'Item encoded' found for: ", table_name)
}

write_csv(clean, final_csv)

dir.create(public_tsv_dir, recursive = TRUE, showWarnings = FALSE)

write_tsv(
  clean,
  file.path(public_tsv_dir, paste0(item_encoded, ".tsv"))
)
