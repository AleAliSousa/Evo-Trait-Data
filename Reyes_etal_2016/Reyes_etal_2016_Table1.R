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
raw <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), skip = 3L, check.names = FALSE, colClasses = "character", na.strings = "", stringsAsFactors = FALSE)
raw <- raw[!is.na(raw[[1L]]) & !is.na(raw[[2L]]) & grepl("^[0-9]", raw[[2L]]), , drop = FALSE]
final.dataframe <- data.frame(species_as_published = "Trichechus manatus latirostris", neuron_type_as_published = raw[[1L]], CL2_traced_neurons.n = num(raw[[2L]]), DL1_traced_neurons.n = num(raw[[3L]]), DL4_traced_neurons.n = num(raw[[4L]]), total_traced_neurons.n = num(raw[[5L]]), biological_specimens.n = 1L, data_role = "primary", source = item_name, stringsAsFactors = FALSE, check.names = FALSE)
stopifnot(nrow(final.dataframe) == 10L, all(final.dataframe$total_traced_neurons.n == rowSums(final.dataframe[, 3:5])), sum(final.dataframe$total_traced_neurons.n) == 55L)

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
