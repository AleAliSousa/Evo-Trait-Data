## Morino et al. 2017 Table 3: hand-preference subsets, with secondary row kept.
a <- grep("^--file=",commandArgs(FALSE),value=TRUE)
if (!length(a)) stop("Run with Rscript <script>.R",call.=FALSE)
sp <- normalizePath(sub("^--file=","",a[1]))
folder <- dirname(sp);base <- dirname(folder)
item_name <- sub("\\.R$","",basename(sp))
raw <- read.csv(file.path(folder,paste0(item_name,"_snapshot.csv")),
                colClasses="character",check.names=FALSE,na.strings=character(),
                stringsAsFactors=FALSE,fileEncoding="UTF-8")
stopifnot(nrow(raw)==7L,ncol(raw)==6L,
          identical(names(raw),c("Data subset","No. L","No. R","No. A","Mean HI-Freq.","SE")))
num <- function(x) as.numeric(chartr("−","-",x))
for(j in 2:4) stopifnot(all(grepl("^[0-9]+$",raw[[j]])))
stopifnot(all(grepl("^−[0-9]+\\.[0-9]{2}$",raw[[5]])),
          all(grepl("^[0-9]+\\.[0-9]{2}$",raw[[6]])))
is_siamang <- grepl("[Ss]iamangs",raw[[1]]) & !grepl("Non-",raw[[1]])
is_secondary <- grepl("ᵃ",raw[[1]],fixed=TRUE)
out <- data.frame(source_row=seq_len(nrow(raw)),
  data_subset_as_printed=raw[[1]],
  species_as_published=ifelse(is_siamang,"siamangs","mixed hylobatids"),
  Species=ifelse(is_siamang,"Symphalangus syndactylus",NA_character_),
  n_left_handed=as.integer(raw[[2]]),n_right_handed=as.integer(raw[[3]]),
  n_ambiguous=as.integer(raw[[4]]),
  n_classified=as.integer(raw[[2]])+as.integer(raw[[3]])+as.integer(raw[[4]]),
  mean_frequency_handedness_index=num(raw[[5]]),SE=num(raw[[6]]),
  source_role=ifelse(is_secondary,"secondary: Morino 2011","primary: Morino 2017"),
  stringsAsFactors=FALSE,check.names=FALSE)
stopifnot(all(is.finite(out$mean_frequency_handedness_index)),
          all(out$mean_frequency_handedness_index>=-1 & out$mean_frequency_handedness_index<=1),
          identical(out$n_classified[1],37L),sum(is_secondary)==1L)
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
message(item_name,": 7 overlapping subsets; 1 secondary-source row")
