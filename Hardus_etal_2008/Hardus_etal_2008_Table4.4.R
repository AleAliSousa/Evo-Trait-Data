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
grid <- read_csv(file.path(folder,paste0(item_name,"_snapshot.csv")),skip=1L,
                 col_types=cols(.default=col_character()),na=character(),
                 trim_ws=FALSE,name_repair="minimal",show_col_types=FALSE)
section <- grid[[1L]] %in% c("Wild", "Rehabilitants and captives") &
           apply(grid[-1L] == "", 1L, all)
context <- rep(NA_character_, nrow(grid))
context[section] <- grid[[1L]][section]
for (i in seq_along(context)) if (is.na(context[i]) && i > 1L) context[i] <- context[i-1L]
raw <- grid[!section, , drop=FALSE]
final.dataframe <- data.frame(Context=context[!section],as.data.frame(raw,stringsAsFactors=FALSE),check.names=FALSE)
names(final.dataframe)[2L] <- "Call type"
names(final.dataframe)[11L] <- "Culture or innovation suggestion"
final.dataframe$Source_row <- seq_len(nrow(raw))+1L
scalar <- function(v) {ok <- grepl("^[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)$",trimws(v));ifelse(ok,suppressWarnings(as.numeric(v)),NA_real_)}
final.dataframe<-do.call(rbind,lapply(seq_len(nrow(raw)),function(i)do.call(rbind,lapply(names(final.dataframe)[3:10],function(nm)data.frame(final.dataframe[i,,drop=FALSE],Site=nm,Status=final.dataframe[[nm]][i],Confirmed_presence=if(final.dataframe[[nm]][i]%in%c("P","P¹"))1 else if(final.dataframe[[nm]][i]=="A")0 else NA_real_,check.names=FALSE)))))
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
