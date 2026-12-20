# Medina-González 2026 — Supplementary File 1 (source list for joint-angle/excursion extraction
# by species) -> analysis CSV + public TSV + reference_tables copy.
# Frozen source (digital-native, no derived snapshot): the untouched Wiley online-article download
# "jez70069-sup-0001-supplementary_file_1.xlsx".
#
# Registered in the item registry as its own item (Item name = MedinaGonzález__2026_SupplementaryFile1,
# Data role = both) -- built as a full table like Files 2/3, even though its main value is
# provenance documentation (per-row source citations), because the registry now expects a public
# TSV for it. 182 rows / 77 species, but its row order does NOT align with Supplementary Files
# 2/3, and its blank "Source name" cells do not reduce to a clean per-species or
# per-contiguous-block fill (113 contiguous species-runs vs 77 species, 46 runs with no source at
# all) -- kept EXACTLY as printed, no forward-fill, no inferred grouping (never silently corrected).

## step 48: the supplement is read through the helper (public tree first, then the sources root)
if (!exists("evom1_source_file", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  d <- if (length(a)) dirname(normalizePath(sub("^--file=", "", a[1]), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "source_files.R"))) d <- dirname(d)
  h <- file.path(d, "_helpers", "source_files.R")
  if (file.exists(h)) source(h, local = FALSE) else {   # a lone folder without the repository: the file must sit beside the script
    nm <- function(paper, name) stop("PRIVATE SOURCE NOT MOUNTED: ", paper, "/", name, call. = FALSE)
    assign("evom1_source_file", function(paper, name, ..., must_exist = TRUE) {
      p <- file.path(getwd(), name, ...); if (file.exists(p) || !must_exist) p else nm(paper, name) }, envir = globalenv())
    assign("evom1_source_dir", function(paper, ..., must_exist = TRUE) nm(paper, file.path(...)), envir = globalenv())
    assign("evom1_source_list", function(paper, ..., pattern = NULL, full.names = FALSE, ignore.case = FALSE)
      list.files(getwd(), pattern = pattern, full.names = full.names, ignore.case = ignore.case), envir = globalenv())
  }
})
invisible(suppressWarnings(Sys.setlocale("LC_CTYPE", "en_US.UTF-8")))  # non-ASCII paths need a UTF-8 CTYPE locale
library(readxl)

repo <- local({                       # step 44: root of THIS checkout = EVOM1_REPO, else the nearest folder above the script
  d <- Sys.getenv("EVOM1_REPO", "")   # that holds _PUBLIC_ROOT.md; never a fixed path, and no silent fallback
  if (nzchar(d)) d <- path.expand(d) else {
    a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
    d <- if (length(a)) dirname(normalizePath(sub("^--file=", "", a[1]), mustWork = FALSE)) else getwd()
    while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  }
  if (!file.exists(file.path(d, "_PUBLIC_ROOT.md")))
    stop("Cannot locate the Evo-Trait-Data checkout (no _PUBLIC_ROOT.md at or above the script, or at EVOM1_REPO). ",
         "Run the script from inside the repository or set EVOM1_REPO.", call. = FALSE)
  normalizePath(d)
})
setwd(repo)
folder    <- list.files(".", pattern = "^MedinaGonz.*lez__2026$")[1]
item_name <- "MedinaGonzález__2026_SupplementaryFile1"
src_file  <- evom1_source_file("MedinaGonzález__2026", "jez70069-sup-0001-supplementary_file_1.xlsx")

raw <- as.data.frame(read_excel(src_file, sheet = "Hoja1", skip = 1, .name_repair = "minimal"),
                     stringsAsFactors = FALSE, check.names = FALSE)
raw <- raw[!is.na(raw$Specie) & nzchar(trimws(raw$Specie)), ]

df <- data.frame(
  Row_ID      = seq_len(nrow(raw)),
  Order       = raw$Order,
  Species_printed = raw$Specie,   # printed column header is "Specie"; values kept verbatim
  Source_name = raw$"Source name",   # NA/blank kept exactly as printed -- see header note
  stringsAsFactors = FALSE, check.names = FALSE
)

stopifnot(nrow(df) == 182)

# ---- write analysis CSV + DOI-coded public TSV ------------------------------------------------
write.csv(df, file.path(folder, paste0(item_name, ".csv")),
          row.names = FALSE, fileEncoding = "UTF-8")

if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(".", "_helpers", "item_registry.R")))) source(file.path(".", "_helpers", "item_registry.R"), local = FALSE)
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
if (length(item_encoded) == 0 || is.na(item_encoded)) {
  item_encoded <- "10.1002%2Fjez.70069_SupplementaryFile1"  # fallback matching __ReadMe.xlsx row 258
  warning("Item not yet resolved from the item registry cache; using known encoded name.")
}
tsv_dir <- "__Public/comparative-data/"
if (dir.exists(tsv_dir))
  write.table(df, paste0(tsv_dir, item_encoded, ".tsv"),
              sep = "\t", row.names = FALSE, quote = TRUE, fileEncoding = "UTF-8")

# ---- also keep an internal reference_tables copy (used by the paper README / other builds) ----
out_dir <- file.path(folder, "reference_tables")
if (!dir.exists(out_dir)) dir.create(out_dir, recursive = TRUE)
write.csv(df, file.path(out_dir, "MedinaGonzález__2026_references.csv"),
          row.names = FALSE, fileEncoding = "UTF-8")

cat("MedinaGonzález__2026_SupplementaryFile1:", nrow(df), "rows,",
    sum(!is.na(df$Source_name)), "with a source cited, written\n")
