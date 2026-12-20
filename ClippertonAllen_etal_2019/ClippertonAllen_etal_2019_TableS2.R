a <- grep("^--file=",commandArgs(FALSE),value=TRUE)
if (!length(a)) stop("Run with Rscript")
folder <- dirname(normalizePath(sub("^--file=","",a[1])))
item_name <- "ClippertonAllen_etal_2019_TableS2";root <- dirname(folder)
s <- suppressMessages(readxl::read_excel(file.path(folder,paste0(item_name,"_snapshot.xlsx")),col_names=FALSE))
stopifnot(nrow(s)>=157L,ncol(s)>=4L)
v <- lapply(s[1:4],as.character)
section <- rep(NA_character_,nrow(s)); current <- NA_character_
for (i in seq_len(nrow(s))) {
 if (i>2L && !is.na(v[[1]][i]) && is.na(v[[2]][i]) && is.na(v[[3]][i]) && is.na(v[[4]][i])) current <- v[[1]][i]
 section[i] <- current
}
keep <- which(!is.na(v[[3]]) & seq_len(nrow(s))>2L)
out <- data.frame(source_xlsx_row=keep,section_as_published=section[keep],analysis_as_published=ifelse(is.na(v[[1]][keep]),"",v[[1]][keep]),effect_as_published=ifelse(is.na(v[[2]][keep]),"",v[[2]][keep]),statistics_as_published=v[[3]][keep],effect_size_as_published=ifelse(is.na(v[[4]][keep]),"",v[[4]][keep]),data_role="published inferential statistics; not raw brain volume observations",stringsAsFactors=FALSE)
stopifnot(nrow(out)>100L,all(nzchar(out$statistics_as_published)))
utils::write.csv(out,file.path(folder,paste0(item_name,".csv")),row.names=FALSE,na="",fileEncoding="UTF-8")
if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(root, "_helpers", "item_registry.R")))) source(file.path(root, "_helpers", "item_registry.R"), local = FALSE)
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
hit <- unname(evom1_item_encoded(item_name, must_exist = FALSE));if(is.na(hit)) stop("Expected one AddON registry row")
encoded <- as.character(hit)
utils::write.table(out,file.path(root,"__Public","comparative-data",paste0(encoded,".tsv")),sep="\t",row.names=FALSE,na="",fileEncoding="UTF-8")
cat(item_name,": ",nrow(out)," statistical result rows\n",sep="")
