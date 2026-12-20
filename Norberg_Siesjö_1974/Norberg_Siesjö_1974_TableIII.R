# Locate this reader for Rscript, source() and the repository dataset builder.
expected <- "Norberg_Siesjö_1974_TableIII.R"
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

rows <- which(grepl("\nn = [0-9]+$", s[[1]]))
groups <- sub("\n.*", "", s[[1]][rows])
stopifnot(identical(groups, c("I", "II", "III")))
# The three group descriptions are in the order given in the caption.
caption_groups <- sub(".*normocapnic ", "", s[[1]][1])
caption_groups <- sub(" rats\\..*", "", caption_groups)
group_labels <- strsplit(caption_groups, ", | and ")[[1]]
stopifnot(all(endsWith(group_labels, paste0("(", groups, ")"))))
group_labels <- sub(" \\(.*", "", group_labels)
record <- rep(rows, each = 3L)
cols <- rep(2:4, times = length(rows))
cells <- as.matrix(s)[cbind(record, cols)]
limits <- strsplit(cells, "±", fixed = TRUE)
stopifnot(all(lengths(limits) == 2L))
central <- vapply(limits, `[[`, "", 1L)
primary <- rep(groups != "I", each = 3L)
final.dataframe <- data.frame(
  Species_as_printed = "rats",
  condition = rep(paste(groups, group_labels), each = 3L),
  measure = rep(c("Arteriovenous O₂ difference", "CBF", "CMRO₂"), times = length(rows)),
  value = as.numeric(gsub("*", "", central, fixed = TRUE)), state = "normocapnia",
  unit = rep(c("vol %", "mL/100 g/min", "mL O₂/100 g/min"), times = length(rows)),
  statistic = "group mean", uncertainty = as.numeric(vapply(limits, `[[`, "", 2L)),
  uncertainty_type = "SEM", n = as.integer(sub(".*\nn = ", "", s[[1]][record])),
  source_record = record, source_column = gsub("\n", " / ", as.character(s[2, cols])),
  as_printed = cells, ref_key = ifelse(primary, "", "Eklof1973"),
  data_role = ifelse(primary, "primary", "previously reported group"),
  Species = "Rattus norvegicus", source_column_number = cols,
  study_group = rep(paste("Norberg & Siesjö 1974 group", groups), each = 3L),
  n_basis = "rats", primary_source_locator = ifelse(primary,
    "Norberg & Siesjö 1974, Table III, p. 159",
    "Eklöf et al. 1973, Table I, p. 588, Normocapnic"),
  significance = ifelse(endsWith(central, "**"), "p < 0.01 vs group I",
    ifelse(endsWith(central, "*"), "p < 0.05 vs group I", "")), stringsAsFactors = FALSE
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
