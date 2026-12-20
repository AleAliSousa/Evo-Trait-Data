# Chapter III Table 3.2: neuron counts and both density bases.
arg <- grep('^--file=',commandArgs(FALSE),value=TRUE)
if(length(arg)!=1L)stop('Run with Rscript')
script <- normalizePath(sub('^--file=','',arg))
folder <- dirname(script); root <- dirname(folder)
item <- tools::file_path_sans_ext(basename(script))
x <- read.csv(file.path(folder,paste0(item,'_snapshot.csv')),check.names=FALSE,
              colClasses='character',na.strings=NULL)
stopifnot(nrow(x)==14L,length(unique(x[['Specimen ID']]))==14L)
number <- function(z) suppressWarnings(as.numeric(z))
parts <- list()
for(side in c('L','R')) for(area in c('44','45')) {
  prefix <- paste('Area',area)
  parts[[length(parts)+1L]] <- data.frame(
    source_row=seq_len(nrow(x)),taxon_as_published=x$Species,
    specimen_as_published=x[['Specimen ID']],
    hemisphere=if(side=='L')'left' else 'right',cortical_area=paste0('BA',area),
    n_neurons=number(x[[paste(prefix,'Count',side,'(x10^6)')]])*1000000,
    neuron_density_uncorrected_per_mm3=number(x[[paste(prefix,'Uncorrected Density',side,'(1000s/mm3)')]])*1000,
    neuron_density_corrected_per_mm3=number(x[[paste(prefix,'Corrected Density',side,'(1000s/mm3)')]])*1000,
    observation_level='individual specimen x hemisphere x cortical area',
    data_role='primary',source=item,check.names=FALSE)
}
out <- do.call(rbind,parts)
out <- out[order(out$source_row,factor(out$hemisphere,c('left','right')),
                 factor(out$cortical_area,c('BA44','BA45'))),,drop=FALSE]
# CS025, 1548, and A375 have printed dashes in every neuron-data cell.
out <- out[!is.na(out$n_neurons),,drop=FALSE]
stopifnot(nrow(out)==44L,length(unique(out$specimen_as_published))==11L,
          all(out$n_neurons>0))
options(scipen=999)
write.csv(out,file.path(folder,paste0(item,'.csv')),row.names=FALSE,na='',fileEncoding='UTF-8')
if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(root, "_helpers", "item_registry.R")))) source(file.path(root, "_helpers", "item_registry.R"), local = FALSE)
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
code <- as.character(unname(evom1_item_encoded(item, must_exist = FALSE)))
if(is.na(code))stop('Expected exactly one main registry row')
if(is.na(code)||!nzchar(code)||endsWith(code,'_'))stop('Invalid Item encoded')
write.table(out,file.path(root,'__Public','comparative-data',paste0(code,'.tsv')),
 sep='\t',row.names=FALSE,na='',fileEncoding='UTF-8')
cat(item,': ',nrow(out),' rows\n',sep='')
