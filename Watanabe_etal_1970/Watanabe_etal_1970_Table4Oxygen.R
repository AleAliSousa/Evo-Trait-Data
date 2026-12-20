# Locate this reader for Rscript, source() and the repository dataset builder.
expected <- "Watanabe_etal_1970_Table4Oxygen.R"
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

row <- which(s[[1]] == "O₂ consumption")
nrow_source <- which(s[[1]] == "No. of expts.")
cols <- which(as.character(s[3, ]) != "")
starts <- which(as.character(s[2, ]) != "")
group <- sub("[*†]$", "", as.character(s[2, starts[findInterval(cols, starts)]]))
level <- as.character(s[3, cols])
stopifnot(length(row) == 1L, length(nrow_source) == 1L,
          identical(level, c("Before", "After", "High function", "Intermediate function", "Low function")))
cells <- as.character(s[row, cols])
parts <- strsplit(chartr("·", ".", cells), " ± ", fixed = TRUE)
stopifnot(all(lengths(parts) == 2L))
final.dataframe <- data.frame(
  Species_as_printed = "cat", condition = paste(group, level, sep = ": "),
  measure = s[[1]][row], value = as.numeric(vapply(parts, `[[`, "", 1L)),
  state = level, unit = "µmol O₂/g brain/min", statistic = "group mean",
  uncertainty = as.numeric(sub("‡$", "", vapply(parts, `[[`, "", 2L))),
  uncertainty_type = "SD", n = as.integer(s[nrow_source, cols]),
  source_record = row, source_column = paste(group, level, sep = " / "),
  as_printed = cells, ref_key = "", data_role = "primary", Species = "Felis catus",
  source_column_number = cols, study_group = ifelse(group == "Blood flow disturbance",
    "Disturbance (same cats before and after)", paste("Standard perfusion", level, sep = " / ")),
  n_basis = "perfused cat brains (experiments)",
  significance = ifelse(endsWith(cells, "‡"), "P < 0.1 (vs high function or before flow reduction, as printed)", ""),
  stringsAsFactors = FALSE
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
