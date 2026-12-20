## Read the frozen printed-table snapshot; write one analysis CSV and public TSV.
.sp <- local({
  for (i in rev(seq_len(sys.nframe()))) {
    p <- sys.frame(i)$ofile; if (!is.null(p) && grepl('[.]R$', p)) return(normalizePath(p))
    p <- sys.frame(i)$build_script; if (!is.null(p) && grepl('[.]R$', p)) return(normalizePath(p))
  }
  a <- grep('^--file=', commandArgs(FALSE), value=TRUE)
  if (length(a)) return(normalizePath(sub('^--file=', '', a[1])))
  stop('Run saved item script with Rscript or source().')
})
folder <- dirname(.sp); item_name <- tools::file_path_sans_ext(basename(.sp)); base <- dirname(folder)
snap <- utils::read.csv(file.path(folder,paste0(item_name,'_snapshot.csv')),check.names=FALSE,
                        stringsAsFactors=FALSE,colClasses='character',na.strings='',fileEncoding='UTF-8')
key <- utils::read.csv(file.path(base,'_keys','General','species_key.csv'),stringsAsFactors=FALSE,fileEncoding='UTF-8')
key <- key[key$source_publication==basename(folder),]
lookup <- function(x){m <- match(x,key$variant_name);stopifnot(!anyNA(m));key$accepted_name[m]}
stopifnot(nrow(snap)==144L,ncol(snap)==10L)
species <- lookup(snap$Species)
parts <- c('Mc1','PP1','DP1','Mc2','PP2','IP2','DP2')
measure <- snap[,parts,drop=FALSE]
for(p in parts)measure[[p]] <- as.numeric(measure[[p]])
stopifnot(!anyNA(measure),all(as.matrix(measure)>0))
final.dataframe <- data.frame(source_row=seq_len(nrow(snap)),group_as_published=snap$Group,
 species_as_published=snap$Species,specimen_key_as_published=snap$Key,
 model_variant=ifelse(grepl(' comp H$| MH2 H$',snap$Species),'H',ifelse(grepl(' comp P$| MH2 P$',snap$Species),'P','')),
 measure,Species=species,observation_level=ifelse(grepl(' comp ',snap$Species),'composite model','specimen'),
 data_role='primary',check.names=FALSE,stringsAsFactors=FALSE)
row.names(final.dataframe) <- NULL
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
