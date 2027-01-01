## Andersen_etal_2003_Table1.R -- Table 1 clinical data -> analysis CSV + public TSV
## 19 men individually plus the printed Mean (CV) row, journal p. 357.
## Frozen source: Andersen_etal_2003_Table1_snapshot.csv as printed (two missing cells kept blank).
## Data role: PRIMARY. Observation level: individual subject (Mean row: group summary).
##
## Andersen, B. B., Gundersen, H. J. G., & Pakkenberg, B. (2003). Aging of the human cerebellum: A stereological study. Journal of Comparative Neurology, 466, 356–365. https://doi.org/10.1002/cne.10884
##
options(scipen = 999)
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- local({ d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_PUBLIC_ROOT.md"))) stop("No _PUBLIC_ROOT.md found above ", folder, call. = FALSE)
  d })
snap_file <- file.path(folder, paste0(item_name, "_snapshot.csv"))
if (!file.exists(snap_file)) stop("Frozen snapshot missing: ", snap_file, call. = FALSE)

snap <- utils::read.csv(snap_file, header = FALSE, colClasses = "character",
                        check.names = FALSE, na.strings = "", encoding = "UTF-8")
stopifnot(grepl("TABLE 1", snap[2, 1]), snap[3, 1] == "Age years", nrow(snap) == 24)
num <- function(x) suppressWarnings(as.numeric(gsub(",", "", x, fixed = TRUE)))
ind <- snap[4:22, ]; mn <- as.character(snap[23, ])
mean_vals <- num(sub(" .*", "", mn[2:7])); cv_vals <- num(gsub(".*\\((.*)\\)", "\\1", mn[2:7]))
final.dataframe <- data.frame(
  subject_order = c(1:19, NA), row_type = c(rep("individual", 19), "printed mean (CV)"),
  age_years = c(num(ind[[1]]), mean_vals[1]), height_cm = c(num(ind[[2]]), mean_vals[2]),
  body_weight_kg = c(num(ind[[3]]), mean_vals[3]), brain_weight_g = c(num(ind[[4]]), mean_vals[4]),
  cerebellum_weight_g = c(num(ind[[5]]), mean_vals[5]), fixation_days = c(num(ind[[6]]), mean_vals[6]),
  cause_of_death_as_printed = c(ind[[7]], NA),
  cv_age = c(rep(NA, 19), cv_vals[1]), cv_height = c(rep(NA, 19), cv_vals[2]),
  cv_body_weight = c(rep(NA, 19), cv_vals[3]), cv_brain_weight = c(rep(NA, 19), cv_vals[4]),
  cv_cerebellum_weight = c(rep(NA, 19), cv_vals[5]), cv_fixation = c(rep(NA, 19), cv_vals[6]),
  sex = "male", species_as_published = "Homo sapiens",
  observation_level = c(rep("individual subject", 19), "group summary"),
  source_locator = "Table 1, journal p. 357", stringsAsFactors = FALSE)
## Table check: printed Mean/CV row against the 19 individual rows (values kept as printed).
cols <- c("age_years","height_cm","body_weight_kg","brain_weight_g","cerebellum_weight_g","fixation_days")
table_checks <- do.call(rbind, lapply(seq_along(cols), function(i) {
  x <- final.dataframe[[cols[i]]][1:19]; x <- x[!is.na(x)]
  obs_m <- mean(x); obs_cv <- stats::sd(x) / obs_m
  data.frame(check_id = paste0(cols[i], c("_mean", "_cv")), basis = "Table 1 printed Mean (CV) row",
             observed = round(c(obs_m, obs_cv), 4), printed = c(mean_vals[i], cv_vals[i]),
             difference = round(c(obs_m, obs_cv) - c(mean_vals[i], cv_vals[i]), 4),
             tolerance = c(0.6, 0.02),
             status = ifelse(abs(c(obs_m, obs_cv) - c(mean_vals[i], cv_vals[i])) <= c(0.6, 0.02), "agree", "reported"),
             note = "", stringsAsFactors = FALSE)
}))
print(table_checks)

## ---- Write the analysis CSV ----
write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")

## ---- Public TSV: Item encoded from the registry record, through the helper ----
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) { d <- getwd(); while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d) }
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
item_encoded <- evom1_item_encoded(item_name)
tsv_path <- file.path(base, "__Public", "comparative-data", paste0(item_encoded, ".tsv"))
utils::write.table(final.dataframe, tsv_path, sep = "\t", row.names = FALSE, na = "",
                   fileEncoding = "UTF-8")
message("Wrote public TSV: ", tsv_path)

## ---- Validate (when the dataset-builder tools are present and loadable) ----
loader <- file.path(base, "_tools", "dataset_builder", "load_dataset_builder.R")
if (file.exists(loader)) {
  ok <- tryCatch({ source(loader); TRUE }, error = function(e) {
    message("dataset_builder validation skipped (tool layer not loadable here: ",
            conditionMessage(e), ")"); FALSE })
  if (ok) tryCatch(print(validate_dataset_item(
    csv_file           = file.path(folder, paste0(item_name, ".csv")),
    tsv_file           = tsv_path,
    readme_file        = file.path(folder, paste0(item_name, ".README.md")),
    definitions_file   = file.path(folder, "reference_tables", paste0(item_name, "_definitions.csv")),
    frozen_source_file = snap_file,
    registry           = suppressMessages(evom1_registry_items(table = "main", na_empty = TRUE)),
    item_name          = item_name,
    item_encoded       = item_encoded)), error = function(e)
    message("dataset_builder validation skipped (tool layer not loadable here: ",
            conditionMessage(e), ")"))
}
message(item_name, ": ", nrow(final.dataframe), " rows (19 men + printed Mean row)")
