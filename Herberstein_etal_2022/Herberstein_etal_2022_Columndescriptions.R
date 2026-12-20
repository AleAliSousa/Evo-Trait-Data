# Herberstein et al. (2022), AnimalTraits. Reads only this item's frozen workbook.
args <- grep("^--file=", commandArgs(FALSE), value = TRUE)
script <- if (length(args) == 1L) sub("^--file=", "", args) else sys.frame(1)$ofile
folder <- dirname(normalizePath(script, mustWork = TRUE))
base <- dirname(folder)
item_name <- tools::file_path_sans_ext(basename(script))
final.dataframe <- as.data.frame(readxl::read_excel(
  file.path(folder, paste0(item_name, "_snapshot.xlsx")), sheet = "Column descriptions"))
stopifnot(nrow(final.dataframe) == 43L)

write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")), row.names = FALSE, na = "")
if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(base, "_helpers", "item_registry.R")))) source(file.path(base, "_helpers", "item_registry.R"), local = FALSE)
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
stopifnot(!is.na(item_encoded), nzchar(item_encoded), !grepl("_$", item_encoded))
write.table(final.dataframe, file.path(base, "__Public", "comparative-data", paste0(item_encoded, ".tsv")),
            sep = "\t", quote = TRUE, qmethod = "double", row.names = FALSE, na = "")
cat(item_name, ": ", nrow(final.dataframe), " rows; ", ncol(final.dataframe), " columns\n", sep = "")
