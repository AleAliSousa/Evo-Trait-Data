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
suppressPackageStartupMessages(library(xml2))
tmp <- tempfile(); dir.create(tmp)
unzip(file.path(folder,paste0(item_name,"_snapshot.docx")),files="word/document.xml",exdir=tmp)
doc <- read_xml(file.path(tmp,"word/document.xml"));ns <- xml_ns(doc)
tables <- xml_find_all(doc,"//w:tbl",ns)
rows <- lapply(xml_find_all(tables[[1]],"./w:tr",ns),function(r) vapply(xml_find_all(r,"./w:tc",ns),function(c) paste0(xml_text(xml_find_all(c,".//w:t",ns)),collapse=""),character(1)))
rows <- Filter(function(r)length(r)==5L && grepl("^[123]b?$",trimws(r[4])),rows)
raw <- as.data.frame(do.call(rbind,rows),stringsAsFactors=FALSE)
names(raw) <- c("Species","M opsin (λmax ≤ 543 nm)","L opsin (λmax ≥ 558 nm)","Code","References")
unlink(tmp,recursive=TRUE)
final.dataframe <- as.data.frame(raw,stringsAsFactors=FALSE)
final.dataframe$Source_row <- seq_len(nrow(raw))+1L
scalar <- function(v) {ok <- grepl("^[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)$",trimws(v));ifelse(ok,suppressWarnings(as.numeric(v)),NA_real_)}
final.dataframe$Species <- raw[["Species"]]
final.dataframe$Opsin_code <- num(sub("b$","",raw$Code))
final.dataframe$M_opsin_present <- raw[[2]]=="X"
final.dataframe$L_opsin_present <- raw[[3]]=="X"
final.dataframe$Reference_keys <- gsub(", *","; ",trimws(raw$References))
final.dataframe$Single_individual_flag <- grepl("b$",raw$Code)
final.dataframe$Data_role <- ifelse(raw$References=="This study","primary",ifelse(grepl("This study",raw$References),"both","secondary"))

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
