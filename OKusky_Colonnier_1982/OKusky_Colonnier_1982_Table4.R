a <- grep('^--file=',commandArgs(FALSE),value=TRUE)
if (!length(a)) stop('Run with Rscript')
folder <- dirname(normalizePath(sub('^--file=','',a[1])))
item_name <- tools::file_path_sans_ext(basename(sub('^--file=','',a[1])))
root <- dirname(folder)
grid <- utils::read.csv(file.path(folder,paste0(item_name,'_snapshot.csv')),
                        header=FALSE,fill=TRUE,check.names=FALSE,
                        colClasses='character',na.strings=NULL,fileEncoding='UTF-8')
stopifnot(nrow(grid)==16L,ncol(grid)==5L,startsWith(grid[[1]][1],'TABLE 4.'))
s <- grid[3:16,,drop=FALSE]
names(s) <- c('Lamina','A','B','C','D')
pair <- function(x,part) vapply(strsplit(x,' ± ',fixed=TRUE),`[`,character(1),part)
for (code in c('A','B','C','D')) {
  s[[paste0(code,'_mean')]] <- pair(s[[code]],1L)
  s[[paste0(code,'_SD')]] <- pair(s[[code]],2L)
}
num <- function(x) as.numeric(gsub(',','',x,fixed=TRUE))
final.dataframe <- data.frame(source_order=seq_len(nrow(s)),lamina=s$Lamina,source_species='Macaca fascicularis; Macaca mulatta',Species=NA_character_,neurons_per_mm3=num(s$A_mean)*1e3,neurons_per_mm3_SD=num(s$A_SD)*1e3,neurons_under_1mm2=num(s$B_mean)*1e3,neurons_under_1mm2_SD=num(s$B_SD)*1e3,neurons_under_25x25um=num(s$C_mean),neurons_under_25x25um_SD=num(s$C_SD),area17_hemisphere_neurons=num(s$D_mean)*1e6,area17_hemisphere_neurons_SD=num(s$D_SD)*1e6,stringsAsFactors=FALSE)
stopifnot(nrow(final.dataframe)==14L,sum(final.dataframe$area17_hemisphere_neurons[1:13])==final.dataframe$area17_hemisphere_neurons[14],abs(sum(final.dataframe$neurons_under_1mm2[1:13])-final.dataframe$neurons_under_1mm2[14])<=100)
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
