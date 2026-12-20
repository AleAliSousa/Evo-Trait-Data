## Frozen publication snapshot -> analysis CSV -> registry-authoritative public TSV.
options(scipen = 999)
.sp <- local({
  for (fr in rev(sys.frames())) {
    p <- fr$ofile; if (is.null(p)) p <- fr$file
    if (is.character(p) && length(p) == 1L && grepl("\\.R$", p) && file.exists(p)) return(normalizePath(p))
  }
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1L])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run the saved item script with Rscript, source(), or RStudio Source.")
})
folder <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- folder
while (dirname(base) != base && !file.exists(file.path(base, "_PUBLIC_ROOT.md"))) base <- dirname(base)
num <- function(x) as.numeric(gsub(",", "", x, fixed = TRUE))
raw <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), skip = 1L, check.names = FALSE, colClasses = "character", na.strings = "", stringsAsFactors = FALSE)
raw <- raw[!is.na(raw[[1L]]) & grepl("^(Soma area|TDL|MSL|DSC|DSN|DSD)", raw[[1L]]), , drop = FALSE]
context <- utils::read.csv(file.path(folder, "reference_tables", paste0(item_name, "_sample_context.csv")), check.names = FALSE, stringsAsFactors = FALSE, na.strings = "")
stopifnot(nrow(raw) == 6L, nrow(context) == 3L, identical(names(raw)[2:4], context$table_column_as_published))
final.dataframe <- context
names(final.dataframe)[names(final.dataframe) == "traced_neurons_n"] <- "traced_neurons.n"
names(final.dataframe)[names(final.dataframe) == "biological_specimens_n"] <- "biological_specimens.n"
codes <- c("Soma_Area.um2","Total_dendritic_Length.um","Mean_segment_Length.um","Dendritic_segments.n","Dendritic_spines.n","Dendritic_spine_Density.n_per_um")
for (j in seq_len(nrow(raw))) {
  parts <- strsplit(as.character(unlist(raw[j, 2:4], use.names = FALSE)), " ± ", fixed = TRUE)
  stopifnot(all(lengths(parts) == 2L))
  final.dataframe[[paste0(codes[j], "_mean")]] <- vapply(parts, function(x) num(x[1L]), numeric(1), USE.NAMES = FALSE)
  final.dataframe[[paste0(codes[j], "_SD")]] <- vapply(parts, function(x) num(x[2L]), numeric(1), USE.NAMES = FALSE)
}
final.dataframe$source <- item_name

utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")), row.names = FALSE, na = "NA")
item_encoded <- NA_character_
if (requireNamespace("readxl", quietly = TRUE) && file.exists(file.path(base, "_PUBLIC_ROOT.md"))) {
  if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(base, "_helpers", "item_registry.R")))) source(file.path(base, "_helpers", "item_registry.R"), local = FALSE)
  if (!exists("evom1_item_encoded", mode = "function")) local({
    a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
    o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
    d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
    while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
    if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
    source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
  })
  i <- unname(evom1_item_encoded(item_name, must_exist = FALSE))
  if (!is.na(i)) item_encoded <- i
}
if (length(item_encoded) == 1L && !is.na(item_encoded) && nzchar(item_encoded) && !grepl("_$", item_encoded)) {
  out <- file.path(base, "__Public", "comparative-data")
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  utils::write.table(final.dataframe, file.path(out, paste0(item_encoded, ".tsv")), sep = "\t", row.names = FALSE, quote = TRUE, na = "NA")
} else warning("Analysis CSV built; public TSV withheld until owner registration and Item encoded recalculation. No proposed identifier is treated as registry authority.")
message(item_name, ": ", nrow(final.dataframe), " analysis rows")
