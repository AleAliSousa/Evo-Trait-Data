# Schenker et al. 2010 Table 3: BA44/45 neuron density and counts.
arg <- grep('^--file=', commandArgs(FALSE), value=TRUE)
if (length(arg) != 1L) stop('Run with Rscript')
folder <- dirname(normalizePath(sub('^--file=', '', arg)))
root <- dirname(folder)
item <- tools::file_path_sans_ext(basename(sub('^--file=', '', arg)))
x <- read.csv(file.path(folder, paste0(item, '_snapshot.csv')), skip=5L, header=FALSE,
              col.names=c('Subject','Left 44 neuron density (1000s/mm3)','Left 45 neuron density (1000s/mm3)','Right 44 neuron density (1000s/mm3)','Right 45 neuron density (1000s/mm3)','Left 44 total neurons (x10^6)','CE Left 44','Left 45 total neurons (x10^6)','CE Left 45','Right 44 total neurons (x10^6)','CE Right 44','Right 45 total neurons (x10^6)','CE Right 45'),
              check.names=FALSE, colClasses='character', na.strings=NULL)
x <- x[grepl('^C[0-9]{4}$', x$Subject),,drop=FALSE]
stopifnot(nrow(x)==12L, length(unique(x$Subject))==12L)
parts <- list()
for (side in c('Left','Right')) for (area in c('44','45')) {
  prefix <- paste(side,area)
  parts[[length(parts)+1L]] <- data.frame(
    source_row=seq_len(nrow(x)), species_as_published='Pan troglodytes',
    specimen_as_published=x$Subject, hemisphere=tolower(side),
    cortical_area=paste0('BA',area),
    neuron_density_per_mm3=as.numeric(x[[paste(prefix,'neuron density (1000s/mm3)')]])*1000,
    n_neurons=as.numeric(x[[paste(prefix,'total neurons (x10^6)')]])*1000000,
    neuron_count_coefficient_of_error=as.numeric(x[[paste('CE',prefix)]]),
    density_uses_shrinkage_corrected_volume=TRUE,
    observation_level='individual specimen x hemisphere x cortical area',
    data_role='primary', source=item, check.names=FALSE)
}
out <- do.call(rbind,parts)
out <- out[order(out$source_row, factor(out$hemisphere,c('left','right')),
                 factor(out$cortical_area,c('BA44','BA45'))),,drop=FALSE]
stopifnot(nrow(out)==48L,all(out$n_neurons>0),all(out$neuron_density_per_mm3>0))
options(scipen=999)
write.csv(out,file.path(folder,paste0(item,'.csv')),row.names=FALSE,na='',fileEncoding='UTF-8')
paths <- c("main", "addon")
if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(root, "_helpers", "item_registry.R")))) source(file.path(root, "_helpers", "item_registry.R"), local = FALSE)
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
hits <- lapply(paths,function(p){z<-evom1_registry_items(table = p, na_empty = TRUE);z[z[['Item name']]==item,,drop=FALSE]})
hits <- hits[vapply(hits,nrow,integer(1))==1L]
if(length(hits)!=1L)stop('Expected exactly one registry row')
code <- as.character(hits[[1]][['Item encoded']][1])
if(is.na(code)||!nzchar(code)||endsWith(code,'_'))stop('Invalid Item encoded')
write.table(out,file.path(root,'__Public','comparative-data',paste0(code,'.tsv')),
            sep='\t',row.names=FALSE,na='',fileEncoding='UTF-8')
cat(item,': ',nrow(out),' rows\n',sep='')
