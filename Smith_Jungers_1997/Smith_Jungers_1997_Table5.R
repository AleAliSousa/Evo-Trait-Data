args <- grep('^--file=',commandArgs(FALSE),value=TRUE)
stopifnot(length(args)==1L)
folder <- dirname(normalizePath(sub('^--file=','',args[1])))
root <- dirname(folder)
item <- 'Smith_Jungers_1997_Table5'
grid <- read.csv(file.path(folder,paste0(item,'_snapshot.csv')),header=FALSE,
                 stringsAsFactors=FALSE,check.names=FALSE,colClasses='character',
                 na.strings=character(0),fill=TRUE,blank.lines.skip=FALSE)
map <- read.csv(file.path(folder,'reference_tables',paste0(item,'_row_map.csv')),
                stringsAsFactors=FALSE,check.names=FALSE,colClasses='character',
                na.strings=character(0))
family_heading <- grepl('idae$',grid[[1]]) & apply(grid[-1],1,function(x) all(!nzchar(x)))
family_at <- rep('',nrow(grid))
family <- ''
for (i in seq_len(nrow(grid))) {
  if (family_heading[i]) family <- grid[[1]][i]
  family_at[i] <- family
}
source_cells <- grid[as.integer(map$grid_row),,drop=FALSE]
species <- source_cells[[1]]
for (i in seq_along(species)) if (!nzchar(species[i]) && i>1L) species[i] <- species[i-1L]
s <- data.frame(source_row=as.integer(map$source_row),
                source_pdf_page=as.integer(map$source_pdf_page),
                source_line_on_page=as.integer(map$source_line_on_page),
                family_as_published=family_at[as.integer(map$grid_row)],
                species_as_published=species,
                species_label_printed_this_row=source_cells[[1]],
                male_sample_size_as_printed=source_cells[[2]],
                female_sample_size_as_printed=source_cells[[3]],
                male_body_mass_kg_as_printed=source_cells[[4]],
                female_body_mass_kg_as_printed=source_cells[[5]],
                raw_source_line=map$raw_source_line,
                parser_overflow_tokens=map$parser_overflow_tokens,
                stringsAsFactors=FALSE)
stopifnot(nrow(s)==317L,length(unique(s$species_as_published))==249L,
          sum(!nzchar(s$male_body_mass_kg_as_printed) & !nzchar(s$female_body_mass_kg_as_printed))==18L)
exact_numeric <- function(x) {
  x <- gsub('·','.',x,fixed=TRUE)
  y <- suppressWarnings(as.numeric(x))
  y[!grepl('^[0-9]+(\\.[0-9]+)?$',x)] <- NA_real_
  y
}
out <- data.frame(source_row=s$source_row,
                  Species=s$species_as_published,
                  family_as_published=s$family_as_published,
                  male_n=exact_numeric(s$male_sample_size_as_printed),
                  female_n=exact_numeric(s$female_sample_size_as_printed),
                  male_body_mass_kg=exact_numeric(s$male_body_mass_kg_as_printed),
                  female_body_mass_kg=exact_numeric(s$female_body_mass_kg_as_printed),
                  male_n_as_printed=s$male_sample_size_as_printed,
                  female_n_as_printed=s$female_sample_size_as_printed,
                  male_body_mass_kg_as_printed=s$male_body_mass_kg_as_printed,
                  female_body_mass_kg_as_printed=s$female_body_mass_kg_as_printed,
                  raw_source_line=s$raw_source_line,
                  source_pdf_page=s$source_pdf_page,
                  source_line_on_page=s$source_line_on_page,
                  stringsAsFactors=FALSE)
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
code <- unname(evom1_item_encoded(item, must_exist = FALSE))
stopifnot(!is.na(code))
write.table(out,file.path(root,'__Public','comparative-data',paste0(code,'.tsv')),
            sep='\t',row.names=FALSE,na='',fileEncoding='UTF-8')
cat(item,':',nrow(out),'source-layout rows ->',code,'\n')
