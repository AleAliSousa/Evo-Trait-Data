## Printed case-by-area LT-ICMS threshold table -> analysis CSV and public TSV.
.sp <- local({a<-grep('^--file=',commandArgs(FALSE),value=TRUE);if(length(a))return(normalizePath(sub('^--file=','',a[1])));for(i in rev(seq_len(sys.nframe()))){p<-sys.frame(i)$ofile;if(!is.null(p))return(normalizePath(p))};stop('Run saved item script.')})
folder<-dirname(.sp);item_name<-tools::file_path_sans_ext(basename(.sp));base<-dirname(folder)
snap<-utils::read.csv(file.path(folder,paste0(item_name,'_snapshot.csv')),header=FALSE,check.names=FALSE,colClasses='character',stringsAsFactors=FALSE,na.strings=NULL,fileEncoding='UTF-8')
stopifnot(nrow(snap)==25L,ncol(snap)==7L,snap[2,1]=='Case No.',snap[25,1]!='')
areas<-c('M','3a','3b','Sc','PP','S2/Pv')
case_rows<-which(seq_len(nrow(snap))>=4L & seq_len(nrow(snap))<25L & nzchar(snap[[1]]))
stopifnot(length(case_rows)==11L,identical(snap[[1]][case_rows[11]],'Average'))
parts<-lapply(seq_along(areas),function(j){
 n_printed<-vapply(case_rows,function(i){if(i+1L<25L && !nzchar(snap[[1]][i+1L]))snap[[j+1L]][i+1L] else ''},character(1))
 data.frame(source_row=case_rows,case_as_published=snap[[1]][case_rows],cortical_area=areas[j],
  threshold_as_published=snap[[j+1L]][case_rows],n_as_published=sub('^[nN]\\s*=\\s*','',n_printed),stringsAsFactors=FALSE)
})
final.dataframe<-do.call(rbind,lapply(seq_along(case_rows),function(i)do.call(rbind,lapply(parts,function(p)p[i,,drop=FALSE]))))
final.dataframe$case_id<-gsub('–','-',final.dataframe$case_as_published,fixed=TRUE)
final.dataframe$mean_threshold_uA<-suppressWarnings(as.numeric(final.dataframe$threshold_as_published))
final.dataframe$sites_n<-suppressWarnings(as.integer(final.dataframe$n_as_published))
final.dataframe$threshold_status<-ifelse(final.dataframe$threshold_as_published=='nm','not measured',ifelse(final.dataframe$threshold_as_published=='n/a','n/a as printed','measured'))
final.dataframe$species_as_published<-'Tupaia belangeri'
final.dataframe$observation_level<-ifelse(final.dataframe$case_as_published=='Average','across-case summary','case x cortical area')
final.dataframe$data_role<-ifelse(final.dataframe$case_as_published=='Average','source summary','primary')
stopifnot(sum(final.dataframe$threshold_status=='measured')==sum(!is.na(final.dataframe$mean_threshold_uA)),
 all(is.na(final.dataframe$sites_n)|final.dataframe$sites_n>=1L),nrow(final.dataframe)==66L)
for(a in areas){x<-final.dataframe[final.dataframe$cortical_area==a,];stopifnot(sum(x$sites_n[x$case_as_published!='Average'],na.rm=TRUE)==x$sites_n[x$case_as_published=='Average'])}
utils::write.csv(final.dataframe,file.path(folder,paste0(item_name,'.csv')),row.names=FALSE,na='',fileEncoding='UTF-8')
if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(base, "_helpers", "item_registry.R")))) source(file.path(base, "_helpers", "item_registry.R"), local = FALSE)
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
filecodes<-evom1_registry_items(table = "main", na_empty = TRUE);registry_source<-'item registry (main table)'
if(!item_name %in% filecodes[['Item name']]){filecodes<-evom1_registry_items(table = "addon", na_empty = TRUE);registry_source<-'item registry (AddON table)'}
rr<-which(!is.na(filecodes[['Item name']])&filecodes[['Item name']]==item_name);stopifnot(length(rr)==1L)
item_encoded<-filecodes[['Item encoded']][rr];stopifnot(!is.na(item_encoded),nzchar(item_encoded),!grepl('_$',item_encoded))
utils::write.table(final.dataframe,file.path(base,'__Public','comparative-data',paste0(item_encoded,'.tsv')),sep='\t',row.names=FALSE,na='',fileEncoding='UTF-8')
cat('Registry:',registry_source,'; item:',item_name,'; rows:',nrow(final.dataframe),'\n')
