## Frozen printed table -> analysis CSV -> registry-coded public TSV.
.sp <- local({a<-grep('^--file=',commandArgs(FALSE),value=TRUE);if(length(a))return(normalizePath(sub('^--file=','',a[1])));for(i in rev(seq_len(sys.nframe()))){p<-sys.frame(i)$ofile;if(!is.null(p))return(normalizePath(p))};stop('Run the saved item script with Rscript or source().')})
folder<-dirname(.sp);item_name<-tools::file_path_sans_ext(basename(.sp));base<-dirname(folder)
raw_snapshot<-utils::read.csv(file.path(folder,paste0(item_name,'_snapshot.csv')),header=FALSE,colClasses='character',stringsAsFactors=FALSE,na.strings=NULL,fileEncoding='UTF-8')
stopifnot(ncol(raw_snapshot)==13L)
snap<-raw_snapshot[c(6:8,10:12),,drop=FALSE]
field_blocks<-rep(c('CE','ME'),c(3,3))
parse_mean<-function(x){x<-gsub(',','',x,fixed=TRUE);as.numeric(sub('^([0-9.]+).*','\\1',x))}
parse_sd<-function(x){ifelse(grepl('\\(',x),as.numeric(sub('.*\\(([0-9.]+)\\).*','\\1',x)),NA_real_)}
stopifnot(nrow(snap)==6L)
final.dataframe<-do.call(rbind,lapply(seq_len(nrow(snap)),function(i)do.call(rbind,lapply(c('Rat','Mouse'),function(sp)do.call(rbind,lapply(c('Density','Area'),function(measure)do.call(rbind,lapply(c('D','V'),function(side){
 prefix<-if(measure=='Area')'Area' else 'Density';suffix<-if(measure=='Area')' (um2)' else ''
 start_col<-if(measure=='Density')2L else 8L;sp_offset<-if(sp=='Rat')0L else 3L
 raw<-snap[[start_col+sp_offset+if(side=='D')0L else 1L]][i]
 data.frame(source_row=i,field=field_blocks[i],phenotype_as_published=snap[[1]][i],species_as_published=sp,
 Species=if(sp=='Rat')'Rattus norvegicus' else 'Mus musculus',dorsoventral=if(side=='D')'dorsal' else 'ventral',
 measure=if(measure=='Area')'soma sectional area' else 'cells per disector',mean_value=parse_mean(raw),SD=parse_sd(raw),
 unit=if(measure=='Area')'um2' else 'count per disector',p_dorsal_ventral_as_published=snap[[start_col+sp_offset+2L]][i],
 observation_level='species x field x phenotype x dorsoventral group mean',data_role='primary group mean',stringsAsFactors=FALSE)
}))))))))
stopifnot(nrow(final.dataframe)==48L,all(final.dataframe$mean_value>0))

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
