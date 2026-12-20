# Locate this reader for Rscript, source() and the repository dataset builder.
expected <- "Lambertsen_etal_1953_Table1Oxygen.R"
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
# The snapshot is a rectangular printed grid, including its caption, headers and notes.
s <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), header = FALSE,
                     colClasses = "character", na.strings = NULL, fileEncoding = "UTF-8")

row <- which(s[[1]] == "O₂ Consumption (cc/100g/min.)")
groups <- which(startsWith(as.character(s[2, ]), "GROUP "))
stopifnot(length(row) == 1L, length(groups) == 3L)
indices <- rep(groups, each = 3L) + rep(1:3, times = length(groups))
group_names <- rep(as.character(s[2, groups]), each = 3L)
period <- rep(c("initial", "oxygen exposure", "difference"), times = length(groups))
period[2] <- "repeat air"
labels <- as.character(s[3, indices])
cells <- as.character(s[row, indices])
group_ids <- sub("^GROUP ", "", group_names)
final.dataframe <- data.frame(
  Species_as_printed = "men",
  condition = paste(group_names, labels, period, sep = " / "),
  measure = "Cerebral O₂ consumption", value = as.numeric(cells),
  state = period, unit = "mL O₂/100 g/min",
  statistic = ifelse(period == "difference", "paired mean difference", "group mean"),
  uncertainty = NA_real_, uncertainty_type = "",
  n = rep(as.integer(s[row, groups]), each = 3L),
  source_record = row, source_column = paste(group_names, labels, sep = " / "),
  as_printed = cells, ref_key = "", data_role = "primary",
  Species = "Homo sapiens", source_column_number = indices,
  study_group = paste("Lambertsen 1953 group", group_ids),
  n_basis = "men contributing paired measurements",
  stringsAsFactors = FALSE
)
# The paper prints one difference beside each pair of period means.
means <- matrix(final.dataframe$value, nrow = 3L)
difference <- round(means[2, ] - means[1, ], 1L)
table_checks <- data.frame(
  check_id = paste(as.character(s[2, groups]), "O₂ consumption difference"),
  basis = "second printed period minus first", observed = difference,
  printed = means[3, ], difference = difference - means[3, ], tolerance = 0,
  status = ifelse(difference == means[3, ], "pass", "mismatch"),
  note = "At the precision of the printed means."
)
stopifnot(!anyNA(final.dataframe$value), !anyNA(final.dataframe$n))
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
