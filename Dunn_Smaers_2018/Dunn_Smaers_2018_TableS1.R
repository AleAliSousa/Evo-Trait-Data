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
raw <- read_csv(file.path(folder,paste0(item_name,"_snapshot.csv")),col_types=cols(.default=col_character()),na=character(),trim_ws=FALSE,name_repair="minimal",show_col_types=FALSE)
final.dataframe <- as.data.frame(raw,stringsAsFactors=FALSE)
final.dataframe$Source_row <- seq_len(nrow(raw))+1L
scalar <- function(v) {ok <- grepl("^[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)$",trimws(v));ifelse(ok,suppressWarnings(as.numeric(v)),NA_real_)}
final.dataframe[["Vocal_repertoire_size"]] <- scalar(raw[["VR"]]) * 1
final.dataframe[["Group_size_MS"]] <- scalar(raw[["MS\nGroup"]]) * 1
final.dataframe[["Group_size_population"]] <- scalar(raw[["Pop\nGroup"]]) * 1
final.dataframe[["Group_size_foraging"]] <- scalar(raw[["For\nGroup"]]) * 1
final.dataframe[["Body_mass_g"]] <- scalar(raw[["Body -size"]]) * 1
final.dataframe[["Brain_volume_mm3"]] <- scalar(raw[["Brain"]]) * 1
final.dataframe[["Neocortex_volume_mm3"]] <- scalar(raw[["Neo-\ncortex"]]) * 1
final.dataframe[["Prefrontal_volume_mm3"]] <- scalar(raw[["Pre-\nfrontal"]]) * 1
final.dataframe[["Frontal_motor_volume_mm3"]] <- scalar(raw[["Frontal --\nmotor"]]) * 1
final.dataframe[["Temporal_parietal_volume_mm3"]] <- scalar(raw[["Temporal -\nP arietal"]]) * 1
final.dataframe[["Striate_volume_mm3"]] <- scalar(raw[["Striate"]]) * 1
final.dataframe[["Medulla_volume_mm3"]] <- scalar(raw[["Medulla"]]) * 1
final.dataframe[["Trigeminal_volume_mm3"]] <- scalar(raw[["Trigeminal"]]) * 1
final.dataframe[["Facial_volume_mm3"]] <- scalar(raw[["Facial"]]) * 1
final.dataframe[["Hypoglossal_volume_mm3"]] <- scalar(raw[["Hypogloss"]]) * 1
final.dataframe$Species_printed <- raw$Species
final.dataframe$Species <- trimws(gsub("-"," ",gsub("\n","",raw$Species)))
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
