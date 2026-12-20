# Reproducible copy from frozen snapshot; no silent corrections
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
item_name <- tools::file_path_sans_ext(basename(.sp))
base      <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
setwd(folder)

grid <- read.csv("Krompecher_Lipak_1966_Table2_snapshot.csv", header = FALSE,
                 colClasses = "character", check.names = FALSE, fill = TRUE,
                 stringsAsFactors = FALSE)
stopifnot(ncol(grid) == 6L, startsWith(grid[[1]][1], "TABLE 2."),
          grid[[1]][2] == "Name", nrow(grid) == 43L)
source_rows <- grid[4:42, , drop = FALSE]
names(source_rows) <- c("species_as_printed", "source_author", "body_weight_g",
                        "brain_weight_g", "spinal_cord_weight_g", "brain_spinal_cord_ratio")
# The second specimen rows under Rabbit Race X and Race III have an empty name
# cell in print; repeat that label only in the analysis output.
source_rows$species_as_printed[source_rows$species_as_printed == ""] <- NA_character_
source_rows$species_as_printed <- tidyr::fill(
  source_rows, species_as_printed, .direction = "down")$species_as_printed
for (field in c("body_weight_g", "brain_weight_g", "spinal_cord_weight_g",
                "brain_spinal_cord_ratio")) {
  values <- gsub(",", "", source_rows[[field]], fixed = TRUE)
  values[values %in% c("", "—", "-")] <- NA_character_
  source_rows[[field]] <- as.numeric(values)
}
x <- tibble::as_tibble(source_rows)
x$source_location <- "Table 2, p. 117"
x$data_role <- ifelse(x$source_author == "Krompecher", "primary", "secondary")
readr::write_csv(x, "Krompecher_Lipak_1966_Table2.csv", na = "")
message(item_name, ": ", nrow(x), " rows written")

## ---- public TSV: look up Item encoded from the item registry ----
tsv_dir      <- file.path(base, "__Public", "comparative-data")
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
  warning("No 'Item encoded' for '", item_name, "' in the item registry; TSV skipped.")
} else if (!dir.exists(path.expand(tsv_dir))) {
  warning("Shared folder not found: ", tsv_dir, "; TSV skipped.")
} else {
  write.table(x, file.path(path.expand(tsv_dir), paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE)
  message("Wrote ", file.path(tsv_dir, paste0(item_encoded, ".tsv")))
}
