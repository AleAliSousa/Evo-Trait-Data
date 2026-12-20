## Table 3 individual laterality indices in three tasks; own snapshot only.
.sp <- local({
  for (i in rev(seq_len(sys.nframe()))) {
    p <- sys.frame(i)$ofile; if (!is.null(p) && grepl('Table3[.]R$', p)) return(normalizePath(p))
    p <- sys.frame(i)$build_script; if (!is.null(p) && grepl('Table3[.]R$', p)) return(normalizePath(p))
  }
  a <- grep('^--file=', commandArgs(FALSE), value=TRUE)
  if (length(a)) return(normalizePath(sub('^--file=', '', a[1])))
  stop('Run saved item script with Rscript or source().')
})
folder <- dirname(.sp);item_name <- tools::file_path_sans_ext(basename(.sp));base <- dirname(folder)
snap <- utils::read.csv(file.path(folder,paste0(item_name,'_snapshot.csv')),
                        header=FALSE,colClasses='character',na.strings='',check.names=FALSE,fileEncoding='UTF-8')
stopifnot(nrow(snap)==21L,ncol(snap)==4L,startsWith(snap[1,1],'Table 3.'),
          snap[2,1]=='Subject',startsWith(snap[21,1],'Note.'))
case_rows <- which(grepl('^ZH[0-9]+$',snap[[1]]))
sex <- ifelse(case_rows < which(snap[[1]]=='Females'),'Male','Female')
d <- data.frame(sex,snap[case_rows,,drop=FALSE],check.names=FALSE)
stopifnot(nrow(d)==16L,!anyDuplicated(d[[2]]))
key <- utils::read.csv(file.path(base,'_keys','General','species_key.csv'),stringsAsFactors=FALSE,fileEncoding='UTF-8')
key <- key[key$source_publication=='Nelson_etal_2011',]
idx <- match('rhesus monkey infants',key$variant_name);stopifnot(length(idx)==1L,!is.na(idx))
final.dataframe <- do.call(rbind,lapply(1:3,function(j){
  val <- as.numeric(chartr('−','-',d[[j+2]]));stopifnot(!anyNA(val),all(abs(val)<=1))
  data.frame(source_row=seq_len(nrow(d)),sex_as_published=d[[1]],subject_as_published=d[[2]],
             task=c('hand-to-face contacts','reaching','coordinated bimanual tube')[j],
             index_label_as_published=c('HFace','Reach','TUBE')[j],
             laterality_index=val,li_as_published=d[[j+2]],Species=key$accepted_name[idx],
             observation_level='individual-task',source_locator='Table 3',data_role='primary',stringsAsFactors=FALSE)
}))
final.dataframe <- final.dataframe[order(final.dataframe$source_row,match(final.dataframe$index_label_as_published,c('HFace','Reach','TUBE'))),]
row.names(final.dataframe) <- NULL
stopifnot(nrow(final.dataframe)==48L)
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
filecodes <- evom1_registry_items(table = "main", na_empty = TRUE);registry_source <- 'item registry (main table)'
if(!item_name %in% filecodes[['Item name']]){filecodes <- evom1_registry_items(table = "addon", na_empty = TRUE);registry_source <- 'item registry (AddON table)'}
rr <- which(!is.na(filecodes[['Item name']]) & filecodes[['Item name']]==item_name);stopifnot(length(rr)==1L)
item_encoded <- filecodes[['Item encoded']][rr];stopifnot(!is.na(item_encoded),nzchar(item_encoded),!grepl('_$',item_encoded))
utils::write.table(final.dataframe,file.path(base,'__Public','comparative-data',paste0(item_encoded,'.tsv')),
                   sep='\t',row.names=FALSE,na='',fileEncoding='UTF-8')
cat('Registry:',registry_source,'; item:',item_name,'; individual-task rows:',nrow(final.dataframe),'\n')
