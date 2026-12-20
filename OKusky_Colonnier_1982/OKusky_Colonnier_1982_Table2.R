a <- grep('^--file=',commandArgs(FALSE),value=TRUE)
if (!length(a)) stop('Run with Rscript')
folder <- dirname(normalizePath(sub('^--file=','',a[1])))
item_name <- tools::file_path_sans_ext(basename(sub('^--file=','',a[1])))
root <- dirname(folder)
grid <- utils::read.csv(file.path(folder,paste0(item_name,'_snapshot.csv')),
                        header=FALSE,fill=TRUE,check.names=FALSE,
                        colClasses='character',na.strings=NULL,fileEncoding='UTF-8')
stopifnot(ncol(grid)==4L,startsWith(grid[[1]][1],'TABLE 2.'))
s <- grid[-(1:2),,drop=FALSE]
names(s) <- c('Right specimen','Right surface (mm²)','Left specimen','Left surface (mm²)')
num <- function(x) as.numeric(gsub(',','',x,fixed=TRUE))
p <- s[grepl('^[mf][0-9]+$',s[['Right specimen']]),]
p$Group <- ifelse(startsWith(p[['Right specimen']],'m'),'Macaca mulatta','Macaca fascicularis')
r <- data.frame(source_order=seq_len(nrow(p)),specimen=p[['Right specimen']],hemisphere='right',species_label_in_article=p$Group,Species=p$Group,area17_surface_mm2=num(p[['Right surface (mm²)']]),stringsAsFactors=FALSE)
l <- p[grepl('^[mf][0-9]+$',p[['Left specimen']]),]
l <- data.frame(source_order=match(l[['Left specimen']],p[['Right specimen']])+0.5,specimen=l[['Left specimen']],hemisphere='left',species_label_in_article=l$Group,Species=l$Group,area17_surface_mm2=num(l[['Left surface (mm²)']]),stringsAsFactors=FALSE)
final.dataframe <- rbind(r,l); final.dataframe <- final.dataframe[order(final.dataframe$source_order),]
pooled <- s[['Right specimen']][which(grepl('^Average of 7',s[['Right specimen']]))+1L]
printed_pooled_mean <- num(strsplit(pooled,' ± ',fixed=TRUE)[[1]][1])
stopifnot(nrow(final.dataframe)==7L,abs(mean(final.dataframe$area17_surface_mm2)-printed_pooled_mean)<0.01)
utils::write.csv(final.dataframe,file.path(folder,paste0(item_name,'.csv')),row.names=FALSE,na='',fileEncoding='UTF-8')
if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(root, "_helpers", "item_registry.R")))) source(file.path(root, "_helpers", "item_registry.R"), local = FALSE)
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
encoded <- as.character(unname(evom1_item_encoded(item_name, must_exist = FALSE)))
if(is.na(encoded)) stop('Expected one registry row')
utils::write.table(final.dataframe,file.path(root,'__Public','comparative-data',paste0(encoded,'.tsv')),sep='	',row.names=FALSE,na='',fileEncoding='UTF-8')
cat(item_name,': ',nrow(final.dataframe),' rows
',sep='')
