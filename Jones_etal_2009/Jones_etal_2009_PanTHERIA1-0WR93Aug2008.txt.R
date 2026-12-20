## Jones et al. (2009), PanTHERIA 1.0
## Input: PanTHERIA_1-0_WR93_Aug2008.txt (original tab-delimited publication file; treated as frozen snapshot)
## Output: Jones_etal_2009_PanTHERIA1-0WR93Aug2008.txt.csv and encoded public .tsv (byte-identical copy of the tab-delimited publication file) from the item registry
## Missing-value sentinel -999 is preserved exactly as published.

options(scipen = 999)
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value=TRUE)
  if(length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if(requireNamespace("rstudioapi", quietly=TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if(!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if(nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call.=FALSE)
})
folder <- dirname(.sp); item_name <- sub("\\.R$","",basename(.sp)); setwd(folder)
base <- local({ d<-folder; while(dirname(d)!=d && !file.exists(file.path(d,"_PUBLIC_ROOT.md"))) d<-dirname(d); if(file.exists(file.path(d,"_PUBLIC_ROOT.md"))) d else NA_character_ })
input <- file.path(folder,"PanTHERIA_1-0_WR93_Aug2008.txt")
stopifnot(file.exists(input))
dat <- read.delim(input,sep="\t",quote="",check.names=FALSE,stringsAsFactors=FALSE,na.strings=NULL,comment.char="")
stopifnot(nrow(dat)==4629L,ncol(dat)==55L)
write.csv(dat,file.path(folder,paste0(item_name,".csv")),row.names=FALSE,na="-999")
if(!is.na(base)) {
  if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(base, "_helpers", "item_registry.R")))) source(file.path(base, "_helpers", "item_registry.R"), local = FALSE)
  if (!exists("evom1_item_encoded", mode = "function")) local({
    a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
    o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
    d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
    while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
    if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) { d <- getwd(); while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d) }
    if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
    source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
  })
  item_encoded <- unname(evom1_item_encoded(item_name, must_exist = FALSE))
  public_dir <- file.path(base,"__Public","comparative-data")
  if(is.na(item_encoded) || !nzchar(item_encoded)) warning("No Item encoded entry; public TSV skipped.")
  else if(!dir.exists(public_dir)) warning("Public directory unavailable; public TSV skipped.")
  else {
    raw <- readBin(input,"raw",n=file.info(input)$size)
    target <- file.path(public_dir,paste0(item_encoded,".tsv"))
    con <- file(target,"wb"); writeBin(raw,con); close(con)
    stopifnot(identical(unname(tools::md5sum(input)),unname(tools::md5sum(target))))
    message("Wrote byte-identical public TSV: ",target)
  }
} else warning("Repository root not found; public TSV skipped.")
message(item_name,": ",nrow(dat)," rows and ",ncol(dat)," columns")
