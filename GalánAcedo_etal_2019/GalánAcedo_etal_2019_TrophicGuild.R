# Frozen published supplement -> analysis CSV and public TSV.
suppressPackageStartupMessages({library(readxl); library(readr)})
base <- NULL
for (fr in rev(sys.frames())) {
  candidate <- get0("ofile", envir=fr, inherits=FALSE)
  if (is.character(candidate) && length(candidate)==1L && grepl("\\.R$", candidate)) {base <- candidate; break}
}
if (is.null(base)) {
  arg <- grep("^--file=", commandArgs(FALSE), value=TRUE)
  if (length(arg)) base <- sub("^--file=", "", arg[1])
}
if (is.null(base)) stop("Run with Rscript or source()")
base <- normalizePath(base)
folder <- dirname(base)
item_name <- tools::file_path_sans_ext(basename(base))
repo <- dirname(folder)
num <- function(x) suppressWarnings(as.numeric(trimws(as.character(x))))
raw <- read_csv(file.path(folder,paste0(item_name,"_snapshot.csv")),locale=locale(encoding="windows-1252"),col_types=cols(.default=col_character()),na=character(),trim_ws=FALSE,name_repair="minimal",show_col_types=FALSE)
# The unlabeled final source column has three study notes. Preserve it.
names(raw)[names(raw)==""] <- "Unnamed_source_note"
names(raw)[names(raw)=="Species"] <- "Species_source"
names(raw)[names(raw)=="Species (ITIS)"] <- "Species_ITIS"
final.dataframe <- as.data.frame(raw,stringsAsFactors=FALSE)
final.dataframe$Species <- ifelse(raw$Species_source %in% c("","NA","NI"),raw$Species_ITIS,raw$Species_source)
final.dataframe$Species_label_basis <- ifelse(raw$Species_source %in% c("","NA","NI"),"source ITIS column; source Species missing","source Species column")
final.dataframe$Source_row <- seq_len(nrow(raw))+1L
# Preserve source corruption and ranges in original columns. Only strict scalar numbers
# become point values; decimal commas, dates, percentages and prose are NOT guessed.
scalar <- function(v) {ok <- grepl("^[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)$",trimws(v));ifelse(ok,suppressWarnings(as.numeric(v)),NA_real_)}
final.dataframe[["Diet_fruit_pct"]] <- scalar(raw[["Fruit"]]) * 1
final.dataframe[["Diet_fruit_pct"]][final.dataframe[["Diet_fruit_pct"]] < 0 | final.dataframe[["Diet_fruit_pct"]] > 100] <- NA_real_
final.dataframe[["Diet_leaves_pct"]] <- scalar(raw[["Leaves"]]) * 1
final.dataframe[["Diet_leaves_pct"]][final.dataframe[["Diet_leaves_pct"]] < 0 | final.dataframe[["Diet_leaves_pct"]] > 100] <- NA_real_
final.dataframe[["Diet_flowers_pct"]] <- scalar(raw[["Flowers"]]) * 1
final.dataframe[["Diet_flowers_pct"]][final.dataframe[["Diet_flowers_pct"]] < 0 | final.dataframe[["Diet_flowers_pct"]] > 100] <- NA_real_
final.dataframe[["Diet_seeds_pct"]] <- scalar(raw[["Seeds"]]) * 1
final.dataframe[["Diet_seeds_pct"]][final.dataframe[["Diet_seeds_pct"]] < 0 | final.dataframe[["Diet_seeds_pct"]] > 100] <- NA_real_
final.dataframe[["Diet_animal_pct"]] <- scalar(raw[["Animal"]]) * 1
final.dataframe[["Diet_animal_pct"]][final.dataframe[["Diet_animal_pct"]] < 0 | final.dataframe[["Diet_animal_pct"]] > 100] <- NA_real_
final.dataframe[["Diet_gums_pct"]] <- scalar(raw[["Gums"]]) * 1
final.dataframe[["Diet_gums_pct"]][final.dataframe[["Diet_gums_pct"]] < 0 | final.dataframe[["Diet_gums_pct"]] > 100] <- NA_real_
final.dataframe[["Diet_nectar_pct"]] <- scalar(raw[["Nectar"]]) * 1
final.dataframe[["Diet_nectar_pct"]][final.dataframe[["Diet_nectar_pct"]] < 0 | final.dataframe[["Diet_nectar_pct"]] > 100] <- NA_real_
final.dataframe[["Diet_other_pct"]] <- scalar(raw[["Other"]]) * 1
final.dataframe[["Diet_other_pct"]][final.dataframe[["Diet_other_pct"]] < 0 | final.dataframe[["Diet_other_pct"]] > 100] <- NA_real_
final.dataframe[["N_groups_numeric"]] <- scalar(raw[["N_groups"]]) * 1
final.dataframe[["Mean_group_size"]] <- scalar(raw[["Mean_individuals"]]) * 1
final.dataframe[["Study_months"]] <- scalar(raw[["Study_duration_months"]]) * 1
final.dataframe[["Refs_keys"]] <- gsub(", *", "; ",raw[["Refs"]])
write_csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")), na="")
if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(repo, "_helpers", "item_registry.R")))) source(file.path(repo, "_helpers", "item_registry.R"), local = FALSE)
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
item_encoded <- unname(evom1_item_encoded(item_name, must_exist = FALSE))
if (is.na(item_encoded)) stop("Register this item in the item registry")
stopifnot(!is.na(item_encoded), nzchar(item_encoded), !grepl("_$", item_encoded))
dir.create(file.path(repo,"__Public","comparative-data"),recursive=TRUE,showWarnings=FALSE)
write_tsv(final.dataframe, file.path(repo,"__Public","comparative-data",paste0(item_encoded,".tsv")),na="",quote="needed")
message(item_name, ": ",nrow(final.dataframe)," rows; ",ncol(final.dataframe)," columns")
