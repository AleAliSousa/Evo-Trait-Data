# Common figure-matrix fields; retain legacy calculation names internally.
local({
  a <- grep('^--file=',commandArgs(FALSE),value=TRUE)
  p <- if (length(a)) sub('^--file=','',a[1]) else NULL
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { p <- fr$ofile; break }
  if (is.null(p)) stop('Run this saved figure script with Rscript or source().')
  d <- dirname(normalizePath(p))
  while (!file.exists(file.path(d,'_helpers','figure_matrix_format.R')) && dirname(d)!=d) d <- dirname(d)
  source(file.path(d,'_helpers','figure_matrix_format.R'),local=.GlobalEnv)
})
args <- grep('^--file=',commandArgs(FALSE),value=TRUE)
stopifnot(length(args)==1L)
folder <- dirname(normalizePath(sub('^--file=','',args[1])))
root <- dirname(folder)
item <- 'Norlén_etal_2019_Figure1'
s <- figure_read_csv(file.path(folder,paste0(item,'_snapshot.csv')),stringsAsFactors=FALSE)
stopifnot(nrow(s)==91L, identical(unique(s$panel),c('Sucrose','Fructose','Glucose','Maltose','Lactose')),
          all(s$series_symbol %in% c('circle','square','triangle')))
out <- data.frame(source_order=seq_len(nrow(s)),Species='Pan troglodytes verus',
                  sugar=s$panel,series_symbol=s$series_symbol,
                  point_order=s$point_order,
                  concentration_mM=round(10^(1+2*(s$source_pixel_x-s$x_at_10mM)/(s$x_at_1000mM-s$x_at_10mM)),1),
                  preference_percent=round(40+60*(s$y_at_40percent-s$source_pixel_y)/(s$y_at_40percent-s$y_at_100percent),1),
                  source_pdf_page=s$source_pdf_page,
                  measurement_note='approximate plotted-point digitization; animal identity not printed',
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
cat(item,':',nrow(out),'plotted points ->',code,'\n')

# Save the common layout after the source-specific calculations.
format_figure_outputs("Norlén_etal_2019_Figure1")
