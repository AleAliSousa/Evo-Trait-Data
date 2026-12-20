## Pirlot_Jiao_1985_Table1
## Input : Pirlot_Jiao_1985_Table1_snapshot.csv
## Output: Pirlot_Jiao_1985_Table1.csv and DOI-coded public TSV from the item registry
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
base <- local({ d <- folder; while(dirname(d)!=d && !file.exists(file.path(d,"_PUBLIC_ROOT.md"))) d <- dirname(d); if(file.exists(file.path(d,"_PUBLIC_ROOT.md"))) d else NA_character_ })
snap <- read.csv(paste0(item_name,"_snapshot.csv"), check.names=FALSE, stringsAsFactors=FALSE, na.strings=c("","NA"))
stopifnot(identical(names(snap),c("","Panda","Raccoon","Bear")))
snap <- snap[rowSums(!is.na(snap))>0L,,drop=FALSE]
stopifnot(nrow(snap)==22L)
percent_rows <- seq.int(1L,nrow(snap),by=2L)
stopifnot(
 identical(snap[[1]][percent_rows],c("BO","N","RH","S","D","ST","H","M","C","O","Total")),
 all(is.na(snap[[1]][percent_rows+1L])),
 all(vapply(snap[-1L],is.numeric,logical(1L))),
 !anyNA(snap[-1L]),
 all(is.finite(as.matrix(snap[-1L])))
)
# Each percentage row is followed by its volume; keep the Total pair only in the snapshot.
percent_rows <- percent_rows[-length(percent_rows)]
volume_rows <- percent_rows+1L
clean <- data.frame(
 component=snap[[1]][percent_rows],
 panda_volume_mm3=snap$Panda[volume_rows], panda_percent=snap$Panda[percent_rows],
 raccoon_volume_mm3=snap$Raccoon[volume_rows], raccoon_percent=snap$Raccoon[percent_rows],
 bear_volume_mm3=snap$Bear[volume_rows], bear_percent=snap$Bear[percent_rows],
 stringsAsFactors=FALSE
)
clean$source <- item_name
write.csv(clean, paste0(item_name,".csv"), row.names=FALSE, na="NA")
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
