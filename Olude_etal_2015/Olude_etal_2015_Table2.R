## Olude et al. 2015 Table 2: source astrocyte counts with SEM by age group.
a <- grep("^--file=", commandArgs(FALSE), value=TRUE)
if (!length(a)) stop("Run with Rscript <script>.R",call.=FALSE)
sp <- normalizePath(sub("^--file=", "", a[1]))
folder <- dirname(sp);base <- dirname(folder)
item_name <- sub("\\.R$", "", basename(sp))
raw <- read.csv(file.path(folder,paste0(item_name,"_snapshot.csv")),
                colClasses="character",check.names=FALSE,na.strings=character(),
                stringsAsFactors=FALSE,fileEncoding="UTF-8")
stopifnot(nrow(raw)==17L,identical(names(raw),c("Brain region","Juvenile","Adult")))
parse_cell <- function(x) {
  stopifnot(all(grepl("^[0-9]+\\.[0-9]{2} ± [0-9]+\\.[0-9]{2}$",x)))
  cbind(mean=as.numeric(sub(" ±.*$","",x)),
        SEM=as.numeric(sub("^.*± ","",x)))
}
j <- parse_cell(raw$Juvenile);a <- parse_cell(raw$Adult)
out <- data.frame(source_row=seq_len(nrow(raw)),
  species_as_published="Cricetomys gambianus",Species="Cricetomys gambianus",
  brain_region_as_printed=raw[[1]],
  significant_juvenile_adult_at_p_0_01=grepl("∗",raw[[1]],fixed=TRUE),
  juvenile_mean_astrocyte_count=j[,"mean"],juvenile_SEM=j[,"SEM"],
  adult_mean_astrocyte_count=a[,"mean"],adult_SEM=a[,"SEM"],
  n_juvenile_animals=5L,n_adult_animals=5L,
  count_basis="right-hemisphere sagittal sections; not cells per mm3",
  stringsAsFactors=FALSE,check.names=FALSE)
stopifnot(all(is.finite(out$juvenile_mean_astrocyte_count)),
          all(is.finite(out$adult_mean_astrocyte_count)),
          sum(out$significant_juvenile_adult_at_p_0_01)==7L)
write.csv(out,file.path(folder,paste0(item_name,".csv")),row.names=FALSE,na="",
          fileEncoding="UTF-8")
suppressPackageStartupMessages(library(readxl))
if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(base, "_helpers", "item_registry.R")))) source(file.path(base, "_helpers", "item_registry.R"), local = FALSE)
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
code <- unname(evom1_item_encoded(item_name, must_exist = FALSE))
if (length(code)==1L && !is.na(code) && nzchar(code) && !grepl("_$",code)) {
  write.table(out,file.path(base,"__Public","comparative-data",paste0(code,".tsv")),
              sep="\t",row.names=FALSE,na="",fileEncoding="UTF-8")
} else message(item_name,": analysis CSV built; public TSV pending owner registry row")
message(item_name,": 17 regions; 7 printed significance marks")
