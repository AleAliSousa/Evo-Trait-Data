# Pirlot_Kamiya_1985_Table1.R
#
# Preparation step. Turn the journal-faithful snapshot of Pirlot & Kamiya (1985)
# Table 1 -- "Percentage composition of the Dugong brain" -- into a lean,
# analysis-ready long CSV. Output comes from the snapshot only.
#
# Single specimen (Dugong dugong, n=1). Measures per brain component:
#   volume_mm3            = absolute volume, mm3
#   pct_of_total_brain     = component / total brain volume x 100
#   pct_of_telencephalon   = component / telencephalon volume x 100 (5 telencephalic
#                            components only: N, RH, S, St, H; blank for D, M, C, O)
#
# Input  : Pirlot_Kamiya_1985_Table1_snapshot.csv
# Outputs: Pirlot_Kamiya_1985_Table1.csv      one row per brain component (9 rows)
#          <DOI/ID>_Table1.tsv in __Public/comparative-data/  (registry key)

suppressPackageStartupMessages({
  library(readr); library(dplyr)
})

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
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))              # = "Pirlot_Kamiya_1985_Table1"

component_names <- c(
  N = "neocortex", RH = "rhinencephalon", S = "septum", D = "diencephalon",
  St = "striatum", H = "hippocampus", M = "mesencephalon", C = "cerebellum",
  O = "medulla oblongata"
)

grid <- read_csv(
  file.path(folder, paste0(item_name, "_snapshot.csv")),
  col_names = c("code", "volume", "brain_pct", "tel_pct"),
  col_types = cols(.default = col_character()),
  na = c("", "-")
)
values <- grid[!is.na(grid$volume) & grid$volume != "Volumes", ]
components <- values[!is.na(values$code), ]
total <- values[is.na(values$code), ]
stopifnot(nrow(total) == 1L, !anyDuplicated(components$code),
          setequal(components$code, names(component_names)))

# The neocortex volume has a decimal comma in the scan.
parse_volume <- function(x) as.numeric(chartr(",", ".", x))
result <- components %>%
  transmute(
    species = "Dugong", species_sci = "Dugong dugong", specimen_type = "individual",
    brain_component_code = code, brain_component_name = component_names[code],
    volume_mm3 = parse_volume(volume),
    pct_of_total_brain = as.numeric(brain_pct),
    pct_of_telencephalon = as.numeric(tel_pct),
    total_brain_volume_mm3 = parse_volume(total$volume)
  )

stopifnot(
  abs(sum(result$volume_mm3) - parse_volume(total$volume)) < 0.01,
  abs(sum(result$pct_of_total_brain) - as.numeric(total$brain_pct)) < 0.01,
  abs(sum(result$pct_of_telencephalon, na.rm = TRUE) - as.numeric(total$tel_pct)) < 0.01
)

out_path <- file.path(folder, paste0(item_name, ".csv"))
write_csv(result, out_path)
message("Wrote ", nrow(result), " rows to ", out_path)

## Public TSV (house convention: registry Item encoded = file stem). Added 2026-10-17 after owner decision.
local({
  root <- folder
  while (!file.exists(file.path(root, "_PUBLIC_ROOT.md")) && dirname(root) != root) root <- dirname(root)
  if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(root, "_helpers", "item_registry.R")))) source(file.path(root, "_helpers", "item_registry.R"), local = FALSE)
  if (!exists("evom1_item_encoded", mode = "function")) local({
    a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
    o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
    d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
    while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
    if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
    source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
  })
  enc <- as.character(unname(evom1_item_encoded(item_name, must_exist = FALSE)))
  stopifnot(!is.na(enc))
  stopifnot(!is.na(enc), nzchar(enc), !grepl("_$", enc))
  pub <- file.path(root, "__Public", "comparative-data")
  stopifnot(dir.exists(pub))
  utils::write.table(result, file.path(pub, paste0(enc, ".tsv")), sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
})
