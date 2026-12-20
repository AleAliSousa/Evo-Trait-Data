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
raw <- read_csv(file.path(folder,paste0(item_name,"_snapshot.csv")),skip=1,col_types=cols(.default=col_character()),na=character(),trim_ws=FALSE,name_repair="minimal",show_col_types=FALSE)
names(raw) <- c("Family", "Species", "Samples: Male", "Samples: Female", "X chromosomes", "Alleles: M", "Alleles: L")
final.dataframe <- as.data.frame(raw,stringsAsFactors=FALSE)
final.dataframe$Source_row <- seq_len(nrow(raw))+2L
scalar <- function(v) {ok <- grepl("^[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)$",trimws(v));ifelse(ok,suppressWarnings(as.numeric(v)),NA_real_)}
final.dataframe$Species <- raw[["Species"]]
final.dataframe[["Male_count"]] <- scalar(raw[["Samples: Male"]]) * 1
final.dataframe[["Female_count"]] <- scalar(raw[["Samples: Female"]]) * 1
final.dataframe[["X_chromosome_count"]] <- scalar(raw[["X chromosomes"]]) * 1
final.dataframe[["M_allele_count"]] <- scalar(raw[["Alleles: M"]]) * 1
final.dataframe[["L_allele_count"]] <- scalar(raw[["Alleles: L"]]) * 1
family <- raw[[1]]; for(i in seq_along(family)) if(i>1 && family[i]=="")family[i]<-family[i-1]
final.dataframe$Family_filled <- family
final.dataframe$M_allele_frequency <- final.dataframe$M_allele_count / final.dataframe$X_chromosome_count
final.dataframe$L_allele_frequency <- final.dataframe$L_allele_count / final.dataframe$X_chromosome_count
table_checks <- data.frame(check_id=c("sex_chromosome_total","allele_total"),observed=c(sum(final.dataframe$Male_count+2*final.dataframe$Female_count),sum(final.dataframe$M_allele_count+final.dataframe$L_allele_count)),printed=sum(final.dataframe$X_chromosome_count))
table_checks$status <- ifelse(table_checks$observed==table_checks$printed,"pass","mismatch")
stopifnot(all(final.dataframe$Male_count+2*final.dataframe$Female_count==final.dataframe$X_chromosome_count),all(final.dataframe$M_allele_count+final.dataframe$L_allele_count==final.dataframe$X_chromosome_count))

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
