# Smith_etal_2003_MOMv3.3.txt.R
#
# Reformat: frozen source (digital-native download) -> analysis CSV -> public TSV
#
# Source: Smith, F. A., Lyons, S. K., Ernest, S. K. M., Jones, K. E., Kaufman, D. M., Dayan, T.,
# Marquet, P. A., Brown, J. H., & Haskell, J. P. (2003). Body mass of late Quaternary mammals.
# Ecology, 84(12), 3403. Ecological Archives E084-094 (MOM v3.3). https://doi.org/10.1890/02-9003
# Data file MOMv3.3.txt (5,731 records, no header row, tab-delimited ASCII, CR line endings),
# downloaded 2026-12-19 from https://esapubs.org/archive/ecol/E084/094/ .
#
# Frozen source (untouched download, bytes unchanged):
#   Smith_etal_2003_MOMv3.3.txt_snapshot.tsv  = MOMv3.3.txt, copy-renamed
#     (SHA-256 3231cc7da1b5dc7cbed3ce16746fe1a71bc89536271b5ee84095ce87df7089fe)
# The companion metadata.htm (variable definitions, authentication sums, numbered
# reference list) is a publisher web page: it is lodged in Evo-Trait-Data-sources and
# read through evom1_source_file() by the companion script
# Smith_etal_2003_MOMv3.3.txt_references.R, which writes the references table.
# This script only reads the frozen data file.
#
# Base R only. `Item encoded` comes from the registry record through
# _helpers/item_registry.R (step 52c); this script never reads a workbook.

## ---- 0. Paths: self-locating, so it runs from any working directory ----
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1]), mustWork = FALSE))
  for (fr in rev(sys.frames())) {           # a source() frame carries the file in $ofile
    of <- tryCatch(fr$ofile, error = function(e) NULL)
    if (is.character(of) && length(of) == 1L && nzchar(of)) return(normalizePath(of))
  }
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open it in RStudio and click Source.", call. = FALSE)
})
item_dir <- dirname(.sp)
folder    <- basename(item_dir)
item_name <- sub("\\.R$", "", basename(.sp))   # "Smith_etal_2003_MOMv3.3.txt" = registry "Item name"
frozen    <- file.path(item_dir, paste0(item_name, "_snapshot.tsv"))

## ---- Registry: Item encoded from the item's own record (step 52c helper) ----
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
item_encoded <- evom1_item_encoded(item_name)
root <- evom1_repo_root()

# ---- 1. Read the frozen source ----
# MOMv3.3.txt has CR-only line endings and no header row; readLines() splits on
# \r, \n and \r\n. No field contains a tab (the Reference field's quoted lists
# contain commas/semicolons only), so a plain split on \t is exact: every line
# must give the 9 fields of metadata.htm Class IV (Continent, Status, Order,
# Family, Genus, Species, Log Mass, Combined Mass, Reference).
lines <- readLines(frozen, warn = FALSE)
lines <- lines[nzchar(trimws(lines))]
parts <- strsplit(lines, "\t", fixed = TRUE)
if (any(lengths(parts) != 9L)) stop("a line of the frozen file does not have 9 fields", call. = FALSE)
raw <- as.data.frame(do.call(rbind, parts), stringsAsFactors = FALSE)
names(raw) <- c("Continent", "Status", "Order", "Family", "Genus", "species",
                "Log_mass", "Combined_mass", "Reference")
raw$Reference <- sub('^"(.*)"$', "\\1", raw$Reference)   # the file quotes multi-key lists
if (nrow(raw) != 5731L) stop("expected 5,731 records (metadata.htm), got ", nrow(raw), call. = FALSE)

# ---- 2. Table check: metadata.htm 'Authentication procedures' sums ----
# The published sums EXCLUDE the -999 missing codes. Log Mass is printed to two
# decimals, so a tolerance of 0.05 covers the rounding of the published totals;
# Combined Mass is published as an integer over gram values printed to one
# decimal, tolerance 5 g (the file sum differs from the printed total by 2.7 g).
num <- function(x) suppressWarnings(as.numeric(x))
lm  <- num(raw$Log_mass);  cm <- num(raw$Combined_mass)
mk <- function(check_id, basis, observed, printed, tolerance) data.frame(
  check_id = check_id, basis = basis, observed = observed, printed = printed,
  difference = round(observed - printed, 3), tolerance = tolerance,
  status = if (abs(observed - printed) <= tolerance) "pass" else "mismatch",
  note = "", stringsAsFactors = FALSE)
cont_pub <- c("AF" = 1839.66, "AUS" = 934.58, "EA" = 1560.16, "Insular" = 2118.89,
              "NA" = 1655.91, "Oceanic" = 439.14, "SA" = 2280.37)
cont_obs <- vapply(names(cont_pub), function(k) sum(lm[raw$Continent == k & lm != -999]), numeric(1))
table_checks <- rbind(
  mk("logmass_total", "sum of Log Mass (excluding -999), metadata.htm authentication procedures",
     sum(lm[lm != -999]), 10828.71, 0.05),
  mk("combinedmass_total", "sum of Combined Mass (excluding -999), metadata.htm authentication procedures",
     sum(cm[cm != -999]), 879113624, 5),
  do.call(rbind, lapply(names(cont_pub), function(k) mk(
    paste0("logmass_", k), paste0("sum of Log Mass for Continent = ", k, " (excluding -999)"),
    cont_obs[[k]], cont_pub[[k]], 0.05))))
table_checks$note[table_checks$check_id == "logmass_AF"] <-
  "the one record printed 'Af' (Kerivoula cuprosa) carries -999 masses and enters no sum"
print(table_checks, row.names = FALSE)

# ---- 3. Clean: trim printed names, build the printed binomial ----
for (cl in c("Continent", "Status", "Order", "Family", "Genus", "species"))
  raw[[cl]] <- trimws(raw[[cl]])
final.dataframe <- data.frame(
  Continent = raw$Continent, Status = raw$Status, Order = raw$Order,
  Family = raw$Family, Genus = raw$Genus, species = raw$species,
  Species_Smith2003 = paste(raw$Genus, raw$species),
  stringsAsFactors = FALSE)

# ---- 4. Numeric columns: -999 = missing (metadata.htm Class IV A) ----
# -999 stands in exactly the same records in both mass columns (checked here):
# those records carry status and references but no mass estimate.
if (!identical(which(lm == -999), which(cm == -999)))
  stop("the -999 records of Log Mass and Combined Mass differ", call. = FALSE)
lm[lm == -999] <- NA; cm[cm == -999] <- NA
final.dataframe$Log_mass     <- lm
final.dataframe$Adult_mass_g <- cm   # the source's 'Combined Mass' column

# ---- 5. Reference keys: printed separators vary -> "; " (house separator) ----
# As printed the Reference field mixes "63, 70", "68; 154" and "39. 43"; the
# keys are the printed integers in order. -999 = no source -> blank.
extract_keys <- function(x) {
  if (x == "-999") return("")
  k <- regmatches(x, gregexpr("[0-9]+", x))[[1]]
  if (!length(k)) stop("Reference field with no key: '", x, "'", call. = FALSE)
  paste(k, collapse = "; ")
}
final.dataframe$refs <- vapply(raw$Reference, extract_keys, "")

final.dataframe <- final.dataframe[, c("Continent", "Status", "Order", "Family", "Genus",
                                       "species", "Species_Smith2003", "Log_mass",
                                       "Adult_mass_g", "refs")]

# ---- 6. Write the analysis CSV ----
csv_path <- file.path(item_dir, paste0(item_name, ".csv"))
write.csv(final.dataframe, csv_path, row.names = FALSE, na = "")

# ---- 7. Public TSV under the registry Item encoded ----
tsv_dir  <- file.path(root, "__Public", "comparative-data")
tsv_path <- file.path(tsv_dir, paste0(item_encoded, ".tsv"))
write.table(final.dataframe, tsv_path, sep = "\t", row.names = FALSE, na = "")

if (any(table_checks$status != "pass"))
  stop("authentication-sum table check failed: ",
       paste(table_checks$check_id[table_checks$status != "pass"], collapse = ", "), call. = FALSE)
message("Built ", item_name, ": ", nrow(final.dataframe), " rows -> CSV + ", basename(tsv_path),
        "; ", length(unique(final.dataframe$Species_Smith2003)), " distinct printed binomials; ",
        sum(!is.na(final.dataframe$Adult_mass_g)), " rows with a mass")
