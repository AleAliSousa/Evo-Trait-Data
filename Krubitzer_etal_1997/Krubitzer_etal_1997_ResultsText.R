## Krubitzer, Kuenzle & Kaas (1997), JCN 379:399-414 — Results/Discussion text.

options(scipen = 999)
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript or Source in RStudio.", call. = FALSE)
})
folder <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})

raw <- read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), stringsAsFactors = FALSE,
                check.names = FALSE, na.strings = c("", "NA"))
needed <- c("Species", "common_name", "structure", "measure", "printed_value", "unit", "value",
            "value_min", "value_max", "comparator", "value_status", "hemisphere_basis",
            "where_in_paper", "source_text")
stopifnot(nrow(raw) == 8L, all(needed %in% names(raw)))
stopifnot(raw$value[raw$structure == "total neocortex"] == 15,
          raw$value[raw$structure == "PV/S2"] == 1.5,
          raw$value_min[raw$structure == "S1" & raw$measure == "rostrocaudal width"] == 1.2,
          raw$value_max[raw$structure == "S1" & raw$measure == "rostrocaudal width"] == 1.4)

clean <- raw[needed]
clean$data_role <- "primary"
clean$source <- item_name
write.csv(clean, file.path(folder, paste0(item_name, ".csv")), row.names = FALSE, na = "NA")

if (!is.na(base)) {
  if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(base, "_helpers", "item_registry.R")))) source(file.path(base, "_helpers", "item_registry.R"), local = FALSE)
  if (!exists("evom1_item_encoded", mode = "function")) local({
    a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
    o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
    d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
    while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
    if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
    source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
  })
  encoded <- unname(evom1_item_encoded(item_name, must_exist = FALSE))
  if (!is.na(encoded) && nzchar(encoded)) {
    write.table(clean, file.path(base, "__Public", "comparative-data", paste0(encoded, ".tsv")),
                sep = "\t", row.names = FALSE, na = "NA")
  } else {
    warning("Registry row pending for ", item_name, "; public TSV skipped.")
  }
}
message(item_name, ": ", nrow(clean), " rows written")
