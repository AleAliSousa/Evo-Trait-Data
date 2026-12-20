
## Jaeggi et al. (2020) species state sets -- population analysis CSV -> species summary CSV
##
## Depends on Jaeggi_etal_2020_Populations.csv (run Jaeggi_etal_2020_Populations.R first).
## The summary is the SET of states reported across that species' populations, unioned and never
## averaged or reduced to a first/modal state; n_population_records counts records, not animals.

options(scipen = 999)

## ---- 0. Paths: self-locating, so it runs from any working directory ----
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  of <- tryCatch(sys.frames()[[1]]$ofile, error = function(e) NULL)
  if (is.character(of) && length(of) == 1L && nzchar(of)) return(normalizePath(of))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open it in RStudio and click Source.", call. = FALSE)
})
item_dir <- dirname(.sp)
root <- local({
  d <- item_dir
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_PUBLIC_ROOT.md"))) stop("No _PUBLIC_ROOT.md found above ", item_dir, call. = FALSE)
  d
})
folder    <- basename(item_dir)              # species_key source_publication for this paper
item_name <- sub("\\.R$", "", basename(.sp))
csv_path  <- file.path(item_dir, paste0(item_name, ".csv"))
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))

## ---- species guard: every printed name must resolve through this paper's key rows ----
source(file.path(root, "_keys", "resolve_species.R"))
check_species <- function(printed) {
  key <- utils::read.csv(file.path(root, "_keys", "General", "species_key.csv"), stringsAsFactors = FALSE,
                         check.names = FALSE, encoding = "UTF-8")
  if (sum(trimws(key$source_publication) == folder) == 0L)
    stop("No rows for '", folder, "' in _keys/General/species_key.csv", call. = FALSE)
  rs <- resolve_species(printed, source_publication = folder)
  if (any(rs$unresolved))
    stop("printed names that do not resolve: ", paste(unique(printed[rs$unresolved]), collapse = ", "), call. = FALSE)
  invisible(rs)
}

## ---- read the sibling population table ----
pop <- utils::read.csv(file.path(item_dir, paste0(folder, "_Populations.csv")), stringsAsFactors = FALSE,
                       check.names = FALSE, colClasses = "character", na.strings = character(0),
                       encoding = "UTF-8")
if (nrow(pop) != 245L) stop("expected 245 population records, got ", nrow(pop), call. = FALSE)

usort <- function(x) sort(unique(x), method = "radix")   # byte order, stable across locales
sp <- usort(pop$Species)
final.dataframe <- do.call(rbind, lapply(sp, function(s) {
  r <- pop[pop$Species == s, , drop = FALSE]
  data.frame(Species               = s,
             social_states         = paste(usort(r$social_state), collapse = " | "),
             n_population_records  = nrow(r),
             population_ids        = paste(r$population_id, collapse = "; "),
             supporting_references = paste(usort(r$supporting_references), collapse = "; "),
             role                  = "secondary",
             statistic             = "set of reported population states; not a modal species classification",
             stringsAsFactors = FALSE)
}))
if (nrow(final.dataframe) != 100L) stop("expected 100 species, got ", nrow(final.dataframe), call. = FALSE)

## ---- write the analysis CSV ----
utils::write.csv(final.dataframe, csv_path, row.names = FALSE, na = "", fileEncoding = "UTF-8")

## ---- public TSV: Item encoded from the item registry, by Item name ----
## Unregistered items are built anyway: the CSV is written and the TSV waits for a registry row
## (an "NA.tsv" would be worse than none).
if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(root, "_helpers", "item_registry.R")))) source(file.path(root, "_helpers", "item_registry.R"), local = FALSE)
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
nfc <- function(x) if (requireNamespace("stringi", quietly = TRUE)) stringi::stri_trans_nfc(x) else x
item_encoded <- unname(evom1_item_encoded(nfc(item_name), must_exist = FALSE))
if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded) || grepl("_$", item_encoded)) {
  message("No 'Item encoded' in the item registry for ", item_name, " -- CSV written, public TSV skipped.")
} else {
  tsv_path <- file.path(root, "__Public", "comparative-data", paste0(item_encoded, ".tsv"))
  utils::write.table(final.dataframe, tsv_path, sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
  message(item_name, " -> ", tsv_path)
}
message(item_name, ": ", nrow(final.dataframe), " rows written to ", basename(csv_path))
