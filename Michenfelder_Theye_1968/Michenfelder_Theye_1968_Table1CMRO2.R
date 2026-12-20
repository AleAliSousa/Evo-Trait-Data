# Locate this reader for Rscript, source() and the repository dataset builder.
expected <- "Michenfelder_Theye_1968_Table1CMRO2.R"
script <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value=TRUE)[1])
for (frame in rev(sys.frames())) {
  candidates <- c(character(), if (is.character(frame$ofile)) frame$ofile, if (is.character(frame$file)) frame$file)
  paths <- candidates[stringi::stri_trans_nfc(basename(candidates)) == expected]
  if (length(paths)) {
    script <- paths[1]
    break
  }
}
script <- normalizePath(script, mustWork = TRUE)
folder <- dirname(script)
root <- dirname(folder)
item_name <- tools::file_path_sans_ext(basename(script))
grid <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), header = FALSE,
                 colClasses = "character", na.strings = NULL, fileEncoding = "UTF-8")
stopifnot(grid[2, 4] == "Brain", startsWith(grid[3, 4], "CMR"), ncol(grid) == 5L)
summaries <- c("Mean", "SD", "SE")
rows <- which(grepl("^[0-9]+$", grid[[1]]) | grid[[1]] %in% summaries)
s <- grid[rows, ]
labels <- s[[1]]
dogs <- grepl("^[0-9]+$", labels)
counts <- sum(dogs)
value <- as.numeric(sub("^±", "", s[[4]]))
stopifnot(!anyNA(value), !anyDuplicated(labels), all(summaries %in% labels))
final.dataframe <- data.frame(
  Species_as_printed = "dogs", condition = labels, measure = "CMRO₂ corrected to 37 °C",
  value = value, state = "", unit = "mL O₂/100 g/min",
  statistic = ifelse(dogs, "individual", labels), uncertainty = NA_real_, uncertainty_type = "",
  n = ifelse(dogs, 1L, counts), source_record = seq_along(rows), source_column = grid[3, 4],
  as_printed = s[[4]], ref_key = "", data_role = "primary", Species = "Canis lupus familiaris",
  source_snapshot_row = rows, source_column_group = grid[2, 4],
  dog_id = ifelse(dogs, labels, ""), observation_level = ifelse(dogs, "dog", "cohort summary"),
  n_unit = "dogs", stringsAsFactors = FALSE)
individual <- value[dogs]
computed <- c(mean(individual), stats::sd(individual), stats::sd(individual)/sqrt(counts))
printed <- value[match(summaries, labels)]
table_checks <- data.frame(check_id=summaries, basis="Dog estimates at 37 °C",
  observed=computed, printed=printed, difference=computed-printed, tolerance=0.005,
  status=ifelse(abs(computed-printed) <= 0.005, "pass", "mismatch"),
  note="Half a unit of the last decimal printed in Table 1.")

if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(root, "_helpers", "item_registry.R")))) source(file.path(root, "_helpers", "item_registry.R"), local = FALSE)
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
item_encoded <- unname(evom1_item_encoded(item_name, must_exist = FALSE))
stopifnot(!is.na(item_encoded))
stopifnot(!is.na(item_encoded), nzchar(item_encoded))
utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
          row.names=FALSE, na="", fileEncoding="UTF-8")
utils::write.table(final.dataframe, file.path(root, "__Public", "comparative-data", paste0(item_encoded, ".tsv")),
            sep="\t", row.names=FALSE, quote=TRUE, na="", fileEncoding="UTF-8")
