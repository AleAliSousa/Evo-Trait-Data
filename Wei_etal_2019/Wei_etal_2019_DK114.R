## Wei et al. 2019: 114 deposited cortical parcels, source values unchanged.
a <- grep("^--file=", commandArgs(FALSE), value=TRUE)
if (!length(a)) stop("Run with Rscript <script>.R",call.=FALSE)
sp <- normalizePath(sub("^--file=", "", a[1]))
folder <- dirname(sp); base <- dirname(folder)
item_name <- sub("\\.R$", "", basename(sp))
raw <- read.csv(file.path(folder,paste0(item_name,"_snapshot.csv")),
                check.names=FALSE,stringsAsFactors=FALSE,
                colClasses="character",na.strings=character())
stopifnot(nrow(raw)==114L,identical(names(raw),c("Regions","RSN","Expansion")),
          !anyDuplicated(raw$Regions),all(nzchar(raw$Regions)),all(nzchar(raw$RSN)))
expansion <- as.numeric(raw$Expansion)
stopifnot(!anyNA(expansion),all(is.finite(expansion)),all(expansion>0))
out <- data.frame(source_row=seq_len(nrow(raw)),
  region_as_deposited=raw$Regions,network_as_deposited=raw$RSN,
  expansion_as_deposited=raw$Expansion,expansion_ratio=expansion,
  numerator_species="Homo sapiens",denominator_species="Pan troglodytes",
  Species=NA_character_,stringsAsFactors=FALSE,check.names=FALSE)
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
  message("Public TSV: ",code,".tsv")
} else message(item_name,": analysis CSV built; public TSV pending owner registry row")
message(item_name,": 114 deposited cortical parcels across ",
        length(unique(out$network_as_deposited))," networks")
