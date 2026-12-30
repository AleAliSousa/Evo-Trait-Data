# Stephan_etal_1988_TABLE1.R
#
# Stephan, H., Baron, G., & Frahm, H. D. (1988). Comparative size of brains and brain
# components. In H. D. Steklis & J. Erwin (Eds.), Comparative Primate Biology, Vol. 4:
# Neurosciences (pp. 1-38). New York: Alan R. Liss.  (__ReadMe item: Stephan_etal_1988 /
# Item number "TABLE 1"; identifier ISBN:0845140000 in the item registry.)
#
# Table 1 = Body Weights (BoW, g), Brain Weights (BrW, mg) and Encephalization Indexes (EI)
# of Tenrecinae, Scandentia and the 45 primate species whose brain structures were measured,
# with ecoethological codes for the primates (activity / diet / locomotion / references).
# Output comes from the snapshot only.
#
# Snapshot layout (matches the printed Table 1): one leading "species" column carrying the
# grade headers as rows (Tenrecinae, Scandentia, Prosimians, Simians) and the species
# ("<code> <binomial>"), followed by BoW, BrW, EI and the four ecoethological columns; two
# footnote rows at the foot. Header: row1 caption, row2 tier-1 (BoW|BrW|EI|Ecoethological),
# row3 tier-2 ((g)|(mg)|(1)|(2)|(3)|(4)); data from row 4. Numbers are printed with thousands
# commas (e.g. 1,330,000) -- parse_number() strips them.
#
# Input  : Stephan_etal_1988_TABLE1_snapshot.xlsx       sheet: Table1
# Outputs: Stephan_etal_1988_TABLE1.csv                 one row per species (52)
#          <ISBN>_TABLE1.tsv in __Public/comparative-data/  (named from the item registry)

suppressPackageStartupMessages({
  library(readxl); library(tidyverse); library(stringr)
})
## ---- paths: self-contained (Rscript or RStudio; full repo or lone folder) ----
## NOTE: the previous `if (rstudioapi::isAvailable()) setwd(...)` guard silently did nothing
## when run non-interactively via Rscript (as in run_all_scripts_v2.R), leaving the working
## directory at the repo root and breaking every relative path below.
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

snapshot_file  <- "Stephan_etal_1988_TABLE1_snapshot.xlsx"
snapshot_sheet <- "Table1"
output_file    <- "Stephan_etal_1988_TABLE1.csv"
header_rows    <- 3L

pos <- c("species_disp","BoW","BrW","EI","activity","diet","locomotion","refs")
num <- function(x) parse_number(as.character(x), na = c("", "-", "NA", "n.a.", "__"))

raw <- read_excel(snapshot_file, sheet = snapshot_sheet, col_names = FALSE, col_types = "text")
dat <- raw %>% slice(-(seq_len(header_rows)))
names(dat)[seq_along(pos)] <- pos

final.dataframe <- dat %>%
  filter(!is.na(species_disp), !is.na(num(BoW))) %>%   # species rows = numeric BoW (drops grade-header & footnote rows)
  transmute(
    Stephan_code        = str_extract(species_disp, "^\\d{4}"),
    Species             = str_squish(str_remove(species_disp, "^\\d{4}\\s*")),
    BoW_g               = num(BoW),
    BrW_mg              = num(BrW),
    EI                  = num(EI),
    activity            = na_if(str_squish(replace_na(activity, "")), ""),
    diet_category       = na_if(str_squish(replace_na(diet, "")), ""),
    locomotion          = na_if(str_squish(replace_na(locomotion, "")), ""),
    ecoethology_refs    = na_if(str_replace_all(replace_na(refs, ""), "\\s+", ""), ""),
    source              = "Stephan_etal_1988"
  )

options(scipen = 999)

## ---- SAVE: local CSV + identifier-named TSV in the shared database folder ----
## Local CSV is NEVER gated on `base` (a lone copied folder still gets output);
## the shared TSV write is guarded on `base` (repo root, resolved in the path block).
write.csv(final.dataframe, file = paste0(item_name, ".csv"), row.names = FALSE)
message("Wrote ", item_name, ".csv  (", nrow(final.dataframe), " rows)")

tsv_dir <- file.path(base, "__Public/comparative-data")
# __ReadMe 'Item name' is a formula (strips spaces/underscores from the Item number, e.g.
# "TABLE 1" -> "Stephan_etal_1988_TABLE1"); match on a case/separator-insensitive key.
norm_key     <- function(x) tolower(gsub("[ _]", "", as.character(x)))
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
  filecodes <- evom1_registry_items(table = "main", na_empty = TRUE)
  filecodes$"Item encoded"[match(norm_key(item_name), norm_key(filecodes$"Item name"))]
} else NA_character_

if (is.na(item_encoded) || !nzchar(item_encoded)) {
  warning("No 'Item encoded' (identifier) found for '", item_name, "' in the item registry; TSV copy skipped.")
} else if (!dir.exists(path.expand(tsv_dir))) {
  warning("Shared folder not found: ", tsv_dir, "; TSV copy skipped.")
} else {
  write.table(final.dataframe, file = file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE)
  message("Wrote ", file.path(tsv_dir, paste0(item_encoded, ".tsv")))
}

message("Rows: ", nrow(final.dataframe),
        " | primates with ecoethological codes: ", sum(!is.na(final.dataframe$activity)))
