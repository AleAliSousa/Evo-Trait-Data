## Table 1 individual TUBE-task MHI and cerebellar measures; reads own snapshot only.
.sp <- local({
  for (i in rev(seq_len(sys.nframe()))) {
    p <- sys.frame(i)$ofile; if (!is.null(p) && grepl('Table1[.]R$', p)) return(normalizePath(p))
    p <- sys.frame(i)$build_script; if (!is.null(p) && grepl('Table1[.]R$', p)) return(normalizePath(p))
  }
  a <- grep('^--file=', commandArgs(FALSE), value=TRUE)
  if (length(a)) return(normalizePath(sub('^--file=', '', a[1])))
  stop('Run saved item script with Rscript or source().')
})
folder <- dirname(.sp); item_name <- tools::file_path_sans_ext(basename(.sp)); base <- dirname(folder)
snap <- utils::read.csv(file.path(folder,paste0(item_name,'_snapshot.csv')),
                        header=FALSE,colClasses='character',na.strings='',check.names=FALSE,fileEncoding='UTF-8')
stopifnot(nrow(snap)==32L,ncol(snap)==6L,snap[1,1]=='Table 1',
          snap[3,2]=='MHI',snap[4,1]=='Chimpanzees',snap[21,1]=='Capuchins')
source_rows <- c(5:20,22:32)
d <- snap[source_rows,,drop=FALSE]
stopifnot(nrow(d)==27L,!anyDuplicated(d[[1]]),all(d[[3]] %in% c('R','NR')))
group <- c(rep('Chimpanzees',16),rep('Capuchins',11))
key <- utils::read.csv(file.path(base,'_keys','General','species_key.csv'),stringsAsFactors=FALSE,fileEncoding='UTF-8')
key <- key[key$source_publication=='Phillips_Hopkins_2007',]
idx <- match(group,key$variant_name)
stopifnot(nrow(key)==2L,!anyNA(idx))
to_number <- function(x) as.numeric(chartr('−','-',x))
numeric_cols <- lapply(c(2,4,5,6),function(j) to_number(d[[j]]))
stopifnot(all(vapply(numeric_cols,function(x) !anyNA(x),logical(1))),
          all(abs(numeric_cols[[1]])<=1),all(numeric_cols[[2]]>0))
final.dataframe <- data.frame(
  source_row=seq_len(nrow(d)),subject_as_published=d[[1]],group_as_published=group,
  MHI_as_published=d[[2]],MHI=numeric_cols[[1]],dextral_group_as_published=d[[3]],
  whole_cerebellar_volume_cc=numeric_cols[[2]],anterior_cerebellar_AQ=numeric_cols[[3]],
  posterior_cerebellar_AQ=numeric_cols[[4]],Species=key$accepted_name[idx],
  task='coordinated bimanual TUBE',observation_level='individual',source_locator='Table 1',
  data_role='primary',stringsAsFactors=FALSE)
stopifnot(nrow(final.dataframe)==27L)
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
filecodes <- evom1_registry_items(table = "main", na_empty = TRUE); registry_source <- 'item registry (main table)'
if(!item_name %in% filecodes[['Item name']]){filecodes <- evom1_registry_items(table = "addon", na_empty = TRUE); registry_source <- 'item registry (AddON table)'}
rr <- which(!is.na(filecodes[['Item name']]) & filecodes[['Item name']]==item_name);stopifnot(length(rr)==1L)
item_encoded <- filecodes[['Item encoded']][rr];stopifnot(!is.na(item_encoded),nzchar(item_encoded),!grepl('_$',item_encoded))
utils::write.table(final.dataframe,file.path(base,'__Public','comparative-data',paste0(item_encoded,'.tsv')),
                   sep='\t',row.names=FALSE,na='',fileEncoding='UTF-8')
cat('Registry:',registry_source,'; item:',item_name,'; individuals:',nrow(final.dataframe),'\n')
