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
raw <- read_csv(file.path(folder,paste0(item_name,"_snapshot.csv")),skip=2,col_names=FALSE,col_types=cols(.default=col_character()),na=character(),trim_ws=FALSE,name_repair="minimal",show_col_types=FALSE)
# The snapshot keeps the printed species header tier; analysis labels are assigned here.
names(raw) <- c("Vocal pattern","A_rate","A_pct","B_rate","B_pct","FI_printed")
final.dataframe <- as.data.frame(raw,stringsAsFactors=FALSE)
final.dataframe$Source_row <- seq_len(nrow(raw))+2L
scalar <- function(v) {ok <- grepl("^[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)$",trimws(v));ifelse(ok,suppressWarnings(as.numeric(v)),NA_real_)}
final.dataframe$FI <- scalar(raw$FI_printed)
final.dataframe$FI_recalculated <- abs(num(gsub("[()]","",raw$A_pct))-num(gsub("[()]","",raw$B_pct)))/(num(gsub("[()]","",raw$A_pct))+num(gsub("[()]","",raw$B_pct)))
final.dataframe$FI_discrepancy <- abs(final.dataframe$FI-final.dataframe$FI_recalculated)>.002
final.dataframe <- do.call(rbind,lapply(1:2,function(j){z<-final.dataframe;z$Species<-c("Presbytis johnii","Presbytis entellus")[j];z$Rate_per_10h<-num(gsub(",","",raw[[if(j==1)"A_rate" else "B_rate"]]));z$Call_pct<-num(gsub("[()]","",raw[[if(j==1)"A_pct" else "B_pct"]]));z}))
# ManyPrimates table arithmetic audit
table_checks<-data.frame(check="frequency-difference index",group=final.dataframe[[1]],observed=final.dataframe$FI,expected=final.dataframe$FI_recalculated,status=ifelse(is.na(final.dataframe$FI),"not evaluable",ifelse(final.dataframe$FI_discrepancy,"mismatch","pass")))
if(any(table_checks$status=="mismatch"))warning("Printed FI discrepancy retained")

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
