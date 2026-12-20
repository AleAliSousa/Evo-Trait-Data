## Clancy B, Darlington RB, Finlay BL (2001). Translating developmental time across mammalian species.
## Neuroscience 105(1):7-17. Table 2 (journal p. 12): translation table - rat days (PC) matched to the equivalent
## post-conception / postnatal day in 8 other species; macaque and human in three columns (limbic, other, cortex).
##
## Build step only: frozen snapshot -> clean analysis CSV -> DOI-coded public TSV.
##
## Input : Clancy_etal_2001_Table2_snapshot.csv  (transcribed from PDF p.6; 50 printed rows x 13 columns)
## Output: <script stem>.csv   LONG: one row per table row x column that holds a value
##         <Item encoded>.tsv in __Public/comparative-data/  (named from the item registry)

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
folder      <- dirname(.sp)                              # this paper's folder
item_name   <- tools::file_path_sans_ext(basename(.sp))  # = file name, matches the item registry
source_name <- sub("_Table[^_]*$", "", item_name)         # Clancy_etal_2001_Table2 -> Clancy_etal_2001
snapshot_csv <- paste0(item_name, "_snapshot.csv")
output_csv  <- paste0(item_name, ".csv")                 # project convention: output derives from script name
base        <- local({                                   # repo root; NA if run as a lone folder
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
setwd(folder)

## ---- read the frozen snapshot (verbatim headers) ----
grid <- read.csv(snapshot_csv, header = FALSE, check.names = FALSE,
                 stringsAsFactors = FALSE, colClasses = "character",
                 na.strings = c("", "NA"))
stopifnot(nrow(grid) == 54L, ncol(grid) == 13L)
species <- as.character(grid[2L, ])
for (j in seq_along(species)) if (is.na(species[j]) && j > 1L) species[j] <- species[j - 1L]
region <- as.character(grid[3L, ])
gest_label <- as.character(grid[4L, ])
gest <- vapply(species, function(sp) {
  val <- unique(na.omit(gest_label[species == sp]))
  stopifnot(length(val) == 1L)
  as.numeric(sub("^G", "", val))
}, numeric(1L))
snap <- grid[-(1:4), , drop = FALSE]
names(snap) <- paste0("column", seq_len(ncol(snap)))

out <- list()
for (j in seq_along(species)) {
  v <- snap[[j]]; keep <- !is.na(v)
  period <- ifelse(v[keep] == "BIRTH", "birth", ifelse(startsWith(v[keep], "P"), "postnatal", "prenatal"))
  pval <- suppressWarnings(as.numeric(sub("^P", "", v[keep])))          # printed number (PC day or P day)
  pcd  <- ifelse(period == "prenatal", pval, ifelse(period == "birth", gest[j], gest[j] + pval))
  out[[j]] <- data.frame(
    table_row            = which(keep),
    species              = species[j],
    brain_region_class   = region[j],                   # macaque/human only (limbic / other / cortex)
    rat_day_printed      = snap[[1]][keep],             # first column: rat PC day, BIRTH, or P day
    time_printed         = v[keep],
    period               = period,
    time_days_as_printed = pval,                        # NA for BIRTH
    gestation_days       = gest[j],
    PC_day_equivalent    = pcd,                         # DERIVED: prenatal = printed; birth = G; postnatal = G + P
    stringsAsFactors = FALSE)
}
clean <- do.call(rbind, out)
clean$source <- source_name
write.csv(clean, output_csv, row.names = FALSE)

## ---- public TSV: look up the DOI/PMID code from the item registry (don't hardcode) ----
tsv_dir      <- file.path(base, "__Public/comparative-data/")
item_encoded <- if (!is.na(base) && file.exists(file.path(base, "_PUBLIC_ROOT.md"))) {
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
  unname(evom1_item_encoded(item_name, must_exist = FALSE))
} else NA_character_
if (is.na(item_encoded) || !nzchar(item_encoded)) {
  warning("No 'Item encoded' (DOI) for '", item_name, "' in the item registry; TSV skipped.")
} else if (!dir.exists(path.expand(tsv_dir))) {
  warning("Shared folder not found: ", tsv_dir, "; TSV skipped.")
} else {
  write.table(clean, file.path(path.expand(tsv_dir), paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE)
}
