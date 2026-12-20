## Frozen printed model-output table -> analysis CSV -> registry-coded public TSV.
.sp <- local({
  a <- grep('^--file=',commandArgs(FALSE),value=TRUE)
  if(length(a))return(normalizePath(sub('^--file=','',a[1])))
  for(i in rev(seq_len(sys.nframe()))){p <- sys.frame(i)$ofile;if(!is.null(p))return(normalizePath(p))}
  stop('Run saved item script with Rscript or source().')
})
folder <- dirname(.sp);item_name <- tools::file_path_sans_ext(basename(.sp));base <- dirname(folder)
snap <- utils::read.csv(file.path(folder,paste0(item_name,'_snapshot.csv')),check.names=FALSE,
  stringsAsFactors=FALSE,colClasses='character',na.strings='',fileEncoding='UTF-8')
stopifnot(nrow(snap)==45L,ncol(snap)==6L)
# The printed group cell spans each block; carry its first-row label in R.
for (j in seq_len(nrow(snap))[-1]) if (is.na(snap$Group[j])) snap$Group[j] <- snap$Group[j-1]
key <- utils::read.csv(file.path(base,'_keys','General','species_key.csv'),stringsAsFactors=FALSE,fileEncoding='UTF-8')
key <- key[key$source_publication==basename(folder),]
i <- match(snap$Species,key$variant_name);stopifnot(!anyNA(i))
measure <- c('N','peak workspace','relative object size (R)','real object size R (mm)')
for(x in measure) snap[[x]] <- as.numeric(snap[[x]])
stopifnot(!anyNA(snap[,measure]),all(snap$N>=1L),all(snap[[measure[2]]]>0),all(snap[[measure[3]]]>0),all(snap[[measure[4]]]>0))
variant <- ifelse(grepl('\\(Pan\\)$',snap$Species),'Pan',ifelse(grepl('\\(Human\\)$',snap$Species),'Human',''))
final.dataframe <- data.frame(source_row=seq_len(nrow(snap)),group_as_published=snap$Group,
 species_as_published=snap$Species,N_as_published=snap$N,
 peak_workspace=snap[['peak workspace']],relative_object_size_R=snap[['relative object size (R)']],
 real_object_size_R_mm=snap[['real object size R (mm)']],model_variant=variant,
 Species=key$accepted_name[i],observation_level=ifelse(snap$Group=='Fossils','fossil individual/composite model','taxon model summary'),
 data_role='primary modeled output',check.names=FALSE,stringsAsFactors=FALSE)
stopifnot(sum(final.dataframe$group_as_published=='Fossils',na.rm=TRUE)==7L,sum(nzchar(variant))==4L)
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
cat('Registry:',registry_source,'; item:',item_name,'; rows:',nrow(final.dataframe),'\n')
