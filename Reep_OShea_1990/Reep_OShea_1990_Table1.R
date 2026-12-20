## Reep RL, O'Shea TJ (1990). Regional brain morphometry and lissencephaly in the Sirenia. Brain Behav Evol 35(4):185-194.
## Table 1: percent volume estimates of the major brain regions in 4 Florida manatees (Trichechus manatus).
##
## Build step only: frozen snapshot -> clean analysis CSV -> DOI-coded public TSV (if registered).
## Snapshot is parameters-as-rows (as printed); the CSV is transposed to one row per specimen + the printed mean row.
##
## Input : Reep_OShea_1990_Table1_snapshot.csv  (transcribed from PDF p.5 = journal p.189; scanned, no text layer)
## Output: <script stem>.csv                 one row per specimen (4) + printed Mean (5)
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
source_name <- sub("_Table[^_]*$", "", item_name)         # <Folder>_Table<N> -> <Folder>
snapshot_csv <- paste0(item_name, "_snapshot.csv")
output_csv  <- paste0(item_name, ".csv")                 # project convention: output derives from script name
base        <- local({                                   # repo root; NA if run as a lone folder
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
setwd(folder)

## ---- read printed grid; create section keys here for analysis ----
grid <- read.csv(snapshot_csv, header = FALSE, check.names = FALSE,
                 stringsAsFactors = FALSE, na.strings = character(0),
                 colClasses = "character", blank.lines.skip = FALSE)
stopifnot(ncol(grid) == 6L, grepl("^Table 1\\.", grid[[1]][1]),
          identical(grid[[2]][2], "Specimen"))
spec <- c(unlist(grid[3, 2:5]), "Mean")
body <- grid[-(1:3), , drop = FALSE]
section <- ""
keys <- character(nrow(body))
for (i in seq_len(nrow(body))) {
  label <- trimws(body[[1]][i])
  if (label %in% c("Telencephalon", "Diencephalon")) section <- label
  if (label %in% c("Brain weight, g", "Sections, n", "Mesencephalon", "Pons", "Cerebellum", "Medulla")) section <- ""
  keys[i] <- if (nzchar(section) && !(label %in% c("Telencephalon", "Diencephalon")))
    paste(section, label, sep = ": ") else label
}
snap <- data.frame(Parameter = keys, body[, 2:6], check.names = FALSE)
names(snap) <- c("Parameter", spec)
num <- function(x) suppressWarnings(as.numeric(gsub(",", "", trimws(as.character(x)))))

g <- function(label) { r <- snap[snap$Parameter == label, , drop = FALSE]; stopifnot(nrow(r) == 1); num(gsub("[()]", "", unlist(r[1, -1]))) }
spec <- names(snap)[-1]                                           # M-412 M-433 M-450 M-387 Mean
clean <- data.frame(
  specimen                 = spec,
  taxon_printed            = "Florida manatees",
  species                  = "Trichechus manatus",                # not printed in the table; from Abstract/Methods (West Indian manatee)
  brain_weight_g           = g("Brain weight, g"),
  sections_n               = g("Sections, n"),
  pct_telencephalon_cortex = g("Telencephalon: Cortex"),
  pct_basal_ganglia_septum = g("Telencephalon: Basal ganglia/septum"),
  pct_amygdala             = g("Telencephalon: Amygdala"),
  pct_telencephalon_total  = g("Telencephalon: Total"),
  cortex_pct_of_telencephalon = g("Telencephalon: (Cerebral cortex as percent telencephalon)"),
  pct_thalamus             = g("Diencephalon: Thalamus"),
  pct_hypothalamus         = g("Diencephalon: Hypothalamus"),
  pct_diencephalon_total   = g("Diencephalon: Total"),
  pct_mesencephalon        = g("Mesencephalon"),
  pct_pons                 = g("Pons"),
  pct_cerebellum           = g("Cerebellum"),
  pct_medulla              = g("Medulla"),
  source                   = source_name,
  stringsAsFactors = FALSE
)
## ---- table check: telencephalon and diencephalon totals; all regions sum to ~100% of brain volume ----
tot <- with(clean, pct_telencephalon_total + pct_diencephalon_total + pct_mesencephalon + pct_pons + pct_cerebellum + pct_medulla)
cat("sum of major divisions (%):", paste(round(tot, 2), collapse = " "), "\n")
cat("cortex+BG+amygdala - telencephalon total:", paste(round(with(clean, pct_telencephalon_cortex + pct_basal_ganglia_septum + pct_amygdala - pct_telencephalon_total), 2), collapse = " "), "\n")

write.csv(clean, output_csv, row.names = FALSE)
cat(nrow(clean), "rows written to", output_csv, "\n")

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
