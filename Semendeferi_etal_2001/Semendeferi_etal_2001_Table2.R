## Semendeferi K, Armstrong E, Schleicher A, Zilles K, Van Hoesen GW (2001),
## Am J Phys Anthropol 114(3):224-241 — "Prefrontal Cortex in Humans and Apes: A Comparative Study of Area 10"
## Table 2: Volumes of the brain and area 10 in all hominoids (mm3). Snapshot -> clean.
options(scipen = 999)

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
folder    <- dirname(.sp)                                # this paper's folder
item_name <- tools::file_path_sans_ext(basename(.sp))    # = file name, matches the item registry
base      <- local({                                     # repo root; NA if run as a lone folder
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
setwd(folder)

snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
csv_file     <- file.path(folder, paste0(item_name, ".csv"))

readme_xlsx <- file.path(base, "_PUBLIC_ROOT.md")
tsv_dir     <- file.path(base, "__Public", "comparative-data")

if (!file.exists(snapshot_csv)) {
  stop("Snapshot CSV not found: ", snapshot_csv)
}

raw <- read.csv(snapshot_csv, check.names = FALSE, stringsAsFactors = FALSE)
binom <- c(Human="Homo sapiens", Chimpanzee="Pan troglodytes", Bonobo="Pan paniscus",
           Gorilla="Gorilla gorilla", Orangutan="Pongo pygmaeus", Gibbon="Hylobates lar")
num <- function(x) as.numeric(gsub(",", "", x))
clean <- data.frame(species = unname(binom[raw$Species]),
                    brain_volume_mm3 = num(raw$Brain),
                    area10_volume_mm3 = num(raw[["Area 10"]]),
                    area10_hemisphere = "right", n = 1L, source = "Semendeferi_etal_2001",
                    note = ifelse(raw$Species == "Gorilla", "area 10 = frontal pole cortex", ""),
                    stringsAsFactors = FALSE)
# Footnotes: brain = total brain (mm3); area 10 = right hemisphere; one individual/species.
# ------------------------------------------------------------
# Local CSV
# ------------------------------------------------------------

write.csv(clean, csv_file, row.names = FALSE)

message(
  item_name,
  ": ",
  nrow(clean),
  " rows written to ",
  basename(csv_file)
)

# ------------------------------------------------------------
# Public TSV: look up encoded item name from the item registry
# ------------------------------------------------------------

if (!file.exists(readme_xlsx)) {
  warning("_PUBLIC_ROOT.md not found: ", readme_xlsx, "; TSV skipped.")
  
} else if (!dir.exists(tsv_dir)) {
  warning("Shared folder not found: ", tsv_dir, "; TSV skipped.")
  
} else {
  if (!requireNamespace("readxl", quietly = TRUE)) {
    stop("Package 'readxl' is required to read the item registry.")
  }
  
  if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(base, "_helpers", "item_registry.R")))) source(file.path(base, "_helpers", "item_registry.R"), local = FALSE)
  if (!exists("evom1_item_encoded", mode = "function")) local({
    a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
    o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
    d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
    while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
    if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) { d <- getwd(); while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d) }
    if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
    source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
  })
  
  item_encoded <- as.character(
    unname(evom1_item_encoded(item_name, must_exist = FALSE))
  )
  
  if (is.na(item_encoded) || !nzchar(item_encoded)) {
    warning(
      "No 'Item encoded' for '",
      item_name,
      "' in the item registry; TSV skipped."
    )
    
  } else {
    tsv_file <- file.path(tsv_dir, paste0(item_encoded, ".tsv"))
    
    write.table(
      clean,
      tsv_file,
      sep = "\t",
      row.names = FALSE,
      quote = FALSE
    )
    
    message("Wrote ", tsv_file)
  }
}