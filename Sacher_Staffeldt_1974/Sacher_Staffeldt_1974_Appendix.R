## Sacher GA, Staffeldt EF (1974). Relation of gestation time to brain weight for placental
## mammals: implications for the theory of vertebrate growth. Am Nat 108(963):593-615. Appendix table.
##
## Build step only: frozen snapshot -> clean analysis CSV -> DOI-coded public TSV.
## Species are written as published (case normalised); harmonisation to the project key happens downstream.
##
## Input : Sacher_Staffeldt_1974_Appendix_snapshot.csv  (transcribed from the scanned print, pp. 609-612)
## Output: <script stem>.csv                 one row per printed table row (105)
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
source_name <- sub("_Appendix$", "", item_name)           # Sacher_Staffeldt_1974_Appendix -> Sacher_Staffeldt_1974
snapshot_csv <- paste0(item_name, "_snapshot.csv")
output_csv  <- paste0(item_name, ".csv")                 # project convention: output derives from script name
base        <- local({                                   # repo root; NA if run as a lone folder
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
setwd(folder)

## ---- read the frozen snapshot (verbatim headers) ----
grid <- read.csv(snapshot_csv, header = FALSE, skip = 2, fill = TRUE,
                 check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", na.strings = NULL)
names(grid) <- c("Species", "Gest. time", "Litter size", "Neonatal brain weight",
                 "Neonatal body weight", "Adult brain weight", "Adult body weight",
                 "Advancement brain", "Advancement body", "Reference numbers")
group_now <- placenta_now <- NA_character_
records <- list()
for (i in seq_len(nrow(grid))) {
  row <- grid[i,,drop = FALSE]
  if (all(!nzchar(unlist(row[2:10])))) {
    heading <- row$Species
    group_now <- sub(" \\(.*$", "", heading)
    placenta_now <- if (grepl(" \\(", heading)) sub("^.* \\((.*)\\)$", "\\1", heading) else NA_character_
  } else {
    records[[length(records)+1L]] <- data.frame(`Taxon group` = group_now,
                                                `Placental type` = placenta_now,
                                                row, check.names = FALSE)
  }
}
snap <- do.call(rbind, records)
stopifnot(nrow(snap) == 105L)

num <- function(x) suppressWarnings(as.numeric(gsub(",", "", trimws(as.character(x)))))

## printed names are upper case; an asterisk marks the 13 species the authors excluded from their analysis
printed  <- trimws(snap$Species)
excluded <- grepl("\\*\\s*$", printed)
nm       <- trimws(sub("\\*\\s*$", "", printed))
sentence <- paste0(substr(nm, 1, 1), tolower(substring(nm, 2)))

## ---- clean (gestation in days; weights in g, as printed) ----
clean <- data.frame(
  species                = sentence,
  species_as_printed     = printed,
  excluded_from_analysis = excluded,
  taxon_group            = trimws(snap[["Taxon group"]]),
  placental_type         = trimws(snap[["Placental type"]]),
  gestation_days         = num(snap[["Gest. time"]]),
  litter_size            = num(snap[["Litter size"]]),
  neonatal_brain_g       = num(snap[["Neonatal brain weight"]]),
  neonatal_body_g        = num(snap[["Neonatal body weight"]]),
  adult_brain_g          = num(snap[["Adult brain weight"]]),
  adult_body_g           = num(snap[["Adult body weight"]]),
  advancement_brain      = num(snap[["Advancement brain"]]),
  advancement_body       = num(snap[["Advancement body"]]),
  reference_numbers      = trimws(snap[["Reference numbers"]]),
  source                 = source_name,
  stringsAsFactors = FALSE
)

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
