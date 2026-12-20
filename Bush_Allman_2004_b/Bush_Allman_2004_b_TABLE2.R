## Bush EC, Allman JM (2004). Three-dimensional structure and evolution of primate primary visual cortex. Anat Rec A 281A(1):1088-1094.
## TABLE2
##
## Build step only: frozen snapshot -> clean analysis CSV -> DOI-coded public TSV.
## Species are written exactly as published; harmonisation to the project key happens downstream.
##
## Input : Bush_Allman_2004_b_TABLE2_snapshot.csv
## Output: Bush_Allman_2004_b_TABLE2.csv
##         <Item encoded>.tsv in __Public/comparative-data/ (named from the item registry)

options(scipen = 999)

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
folder <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
setwd(folder)

snap <- read.csv("Bush_Allman_2004_b_TABLE2_snapshot.csv", skip = 2L,
                 header = FALSE, col.names = c("species", "magnocellular_count",
                 "magnocellular_coefficient_of_error", "parvocellular_count",
                 "parvocellular_coefficient_of_error"), check.names = FALSE,
                 stringsAsFactors = FALSE, na.strings = c("", "NA", "n.a.", "-", "--"))

stopifnot(nrow(snap) == 3L)
num <- function(x) suppressWarnings(as.numeric(gsub(",", "", trimws(as.character(x)))))

clean <- data.frame(
  species                                   = trimws(snap$species),
  LGN_magnocellular_neuron_count            = num(snap$magnocellular_count),
  LGN_magnocellular_coefficient_of_error    = num(snap$magnocellular_coefficient_of_error),
  LGN_parvocellular_neuron_count            = num(snap$parvocellular_count),
  LGN_parvocellular_coefficient_of_error    = num(snap$parvocellular_coefficient_of_error),
  source                                    = "Bush_Allman_2004_b",
  stringsAsFactors = FALSE
)

stopifnot(nrow(clean) == 3L, !anyDuplicated(clean$species), all(nzchar(clean$species)))

csv_file <- file.path(folder, paste0(item_name, ".csv"))
write.csv(clean, csv_file, row.names = FALSE, na = "NA")
message(item_name, ": ", nrow(clean), " rows written to ", basename(csv_file))

if (is.na(base)) {
  warning("Repository root containing _PUBLIC_ROOT.md not found; TSV skipped.")
} else {
  tsv_dir <- file.path(base, "__Public", "comparative-data")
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
  item_encoded <- unname(evom1_item_encoded(item_name, must_exist = FALSE))
  if (is.na(item_encoded) || !nzchar(item_encoded)) {
    warning("No 'Item encoded' for '", item_name, "' in the item registry; TSV skipped.")
  } else if (!dir.exists(tsv_dir)) {
    warning("Shared folder not found: ", tsv_dir, "; TSV skipped.")
  } else {
    tsv_file <- file.path(tsv_dir, paste0(item_encoded, ".tsv"))
    write.table(clean, tsv_file, sep = "\t", row.names = FALSE, quote = TRUE, na = "NA")
    message("Wrote ", tsv_file)
  }
}
