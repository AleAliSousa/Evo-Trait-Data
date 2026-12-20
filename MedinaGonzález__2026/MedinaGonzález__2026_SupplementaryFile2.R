# Medina-González 2026 — Supplementary File 2 (Locomotor Habit Classification and Justification)
# -> analysis CSV + public TSV.
# Frozen source (digital-native, no derived snapshot; §0a invariant 1): the untouched Wiley
# online-article download "jez70069-sup-0002-supplementary_file_2.xlsx", obtained from
# https://onlinelibrary.wiley.com/doi/10.1002/jez.70069.
#
# Granularity: PER-RECORD (182 rows / 77 species), aligned 1:1 by row position with Supplementary
# File 3 (N == ID; verified order/species/habit match exactly). The Locomotor_habit column
# duplicates the one in the Data table; this table's value-add is the per-record Justification.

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
item_name <- "MedinaGonzález__2026_SupplementaryFile2"
src_file  <- evom1_source_file("MedinaGonzález__2026", "jez70069-sup-0002-supplementary_file_2.xlsx")

# ---- species resolver (single source of truth = _keys) ----------------------
key <- read.csv("_keys/Stephan/species_key.csv", stringsAsFactors = FALSE)
ref <- read.csv("_keys/species_reference.csv",   stringsAsFactors = FALSE)$accepted_name
km  <- setNames(key$accepted_name, tolower(trimws(key$variant_name)))
clean_sp <- function(x) trimws(gsub("\\s+", " ", gsub("_", " ", gsub("\\*", "", x))))
resolve <- function(x) {
  c <- clean_sp(x)
  hit <- match(tolower(c), tolower(ref)); if (!is.na(hit)) return(ref[hit])
  a <- km[tolower(c)]; if (!is.na(a)) return(unname(a))
  c
}

raw <- as.data.frame(read_excel(src_file, sheet = "Sheet1", skip = 1, .name_repair = "minimal"),
                     stringsAsFactors = FALSE, check.names = FALSE)
raw <- raw[!is.na(raw$Specie) & nzchar(trimws(raw$Specie)), ]

df <- data.frame(
  Record_ID       = as.integer(raw$"N°"),
  species_sci     = vapply(raw$Specie, resolve, character(1)),
  Species         = clean_sp(raw$Specie),
  Order           = raw$Order,
  Locomotor_habit = trimws(raw[[grep("^Locomotor habit", names(raw), value = TRUE)[1]]]),
  Justification   = trimws(raw$Justification),
  stringsAsFactors = FALSE, check.names = FALSE
)

stopifnot(nrow(df) == 182)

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
  item_encoded <- "10.1002%2Fjez.70069_SupplementaryFile2"  # fallback until registry row is pasted
  warning("Item not yet in the item registry (new row pending owner paste); using proposed encoded name.")
}
tsv_dir <- "__Public/comparative-data/"
if (dir.exists(tsv_dir))
  write.table(df, paste0(tsv_dir, item_encoded, ".tsv"),
              sep = "\t", row.names = FALSE, quote = TRUE, fileEncoding = "UTF-8")

cat("MedinaGonzález__2026_SupplementaryFile2:", nrow(df), "records /", length(unique(df$Species)), "species written\n")
