## Dunbar (1992), Table 1: Data for main variables (generic means)
## Neocortex size as a constraint on group size in primates.
## Journal of Human Evolution 22:469-493.
##
## Input : Dunbar__1992_Table1_snapshot.csv
## Output: Dunbar__1992_Table1.csv and DOI-coded public TSV
options(scipen=999)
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
folder <- dirname(.sp); item_name <- tools::file_path_sans_ext(basename(.sp)); setwd(folder)
base <- local({ d<-folder; while(dirname(d)!=d && !file.exists(file.path(d,"_PUBLIC_ROOT.md"))) d<-dirname(d); if(file.exists(file.path(d,"_PUBLIC_ROOT.md"))) d else NA_character_ })
snap <- read.csv("Dunbar__1992_Table1_snapshot.csv",check.names=FALSE,stringsAsFactors=FALSE,na.strings=c("","NA","-"))
stopifnot(nrow(snap)==37L,!anyDuplicated(snap$genus),all(nzchar(snap$genus)))
num <- setdiff(names(snap),"genus"); for(nm in num) snap[[nm]] <- suppressWarnings(as.numeric(snap[[nm]]))
clean <- snap; clean$source <- "Dunbar__1992_Table1"
write.csv(clean,paste0(item_name,".csv"),row.names=FALSE,na="NA")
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
 out_dir <- file.path(base,"__Public","comparative-data")
 if(!is.na(item_encoded) && nzchar(item_encoded) && dir.exists(out_dir)) write.table(clean,file.path(out_dir,paste0(item_encoded,".tsv")),sep="\t",row.names=FALSE,quote=TRUE,na="NA") else warning("Public TSV skipped: registry entry or output directory unavailable.")
} else warning("Repository root not found; public TSV skipped.")
message(item_name,": ",nrow(clean)," rows written")
