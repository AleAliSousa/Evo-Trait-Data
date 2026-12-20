## Printed age-class hand-preference counts; preserve discrepant ratio.
a <- grep("^--file=",commandArgs(FALSE),value=TRUE)
if(!length(a))stop("Run with Rscript <script>.R",call.=FALSE)
sp<-normalizePath(sub("^--file=","",a[1]));folder<-dirname(sp);base<-dirname(folder)
item<-sub("\\.R$","",basename(sp))
raw<-read.csv(file.path(folder,paste0(item,"_snapshot.csv")),skip=2,colClasses="character",
              check.names=FALSE,stringsAsFactors=FALSE,na.strings=character())
names(raw)<-c("Species","Adults #L","Adults #A","Adults #R","Sub-Adults #L","Sub-Adults #A","Sub-Adults #R","Adults Only R:L Ratio")
stopifnot(nrow(raw)==4L,identical(raw$Species,c("Orangutan","Gorilla","Chimpanzees","Bonobo")))
map<-read.csv(file.path(folder,"reference_tables","Hopkins_etal_2011_source_species_map.csv"),
              stringsAsFactors=FALSE)
species<-map$method_species_label[match(raw$Species,map$source_label)]
stopifnot(!anyNA(species))
out<-data.frame(source_row=4:7,species_as_printed=raw$Species,
  species_in_methods=species,Species=species,
  adult_n_left=as.integer(raw[[2]]),adult_n_ambiguous=as.integer(raw[[3]]),
  adult_n_right=as.integer(raw[[4]]),subadult_n_left=as.integer(raw[[5]]),
  subadult_n_ambiguous=as.integer(raw[[6]]),subadult_n_right=as.integer(raw[[7]]),
  adult_right_left_ratio_as_printed=as.numeric(raw[[8]]),
  stringsAsFactors=FALSE,check.names=FALSE)
out$n_adults_classified<-out$adult_n_left+out$adult_n_ambiguous+out$adult_n_right
out$n_subadults_classified<-out$subadult_n_left+out$subadult_n_ambiguous+out$subadult_n_right
out$adult_right_left_ratio_from_counts<-out$adult_n_right/out$adult_n_left
out$ratio_agrees_with_counts<-abs(out$adult_right_left_ratio_as_printed-
                                  out$adult_right_left_ratio_from_counts)<0.02
stopifnot(sum(out$n_adults_classified+out$n_subadults_classified)==777L,
          identical(out$ratio_agrees_with_counts,c(FALSE,TRUE,TRUE,TRUE)))
write.csv(out,file.path(folder,paste0(item,".csv")),row.names=FALSE,na="")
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
code<-unname(evom1_item_encoded(item, must_exist = FALSE))
if(length(code)==1L&&!is.na(code)&&nzchar(code)&&!grepl("_$",code)){
 write.table(out,file.path(base,"__Public","comparative-data",paste0(code,".tsv")),sep="\t",row.names=FALSE,na="")
}else message(item,": analysis CSV built; public TSV pending owner registry row")
message(item,": 4 taxa; counts sum to 777; orangutan printed R:L ratio differs from counts")
