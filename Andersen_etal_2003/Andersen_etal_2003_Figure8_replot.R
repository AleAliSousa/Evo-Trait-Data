## Andersen_etal_2003_Figure8_replot.R -- visual check against source figure. Reads Andersen_etal_2003_Figure8.csv only.
## Run: LC_ALL=C.UTF-8 Rscript --vanilla Andersen_etal_2003/Andersen_etal_2003_Figure8_replot.R
options(scipen=999)
.sp <- local({ a<-grep("^--file=",commandArgs(FALSE),value=TRUE); if(length(a)) return(normalizePath(sub("^--file=","",a[1]))); for(fr in rev(sys.frames())) if(!is.null(fr$ofile)) return(normalizePath(fr$ofile)); stop("Run with Rscript file.R",call.=FALSE) })
folder <- dirname(.sp); item_name <- sub("_replot$","",tools::file_path_sans_ext(basename(.sp)))
d <- utils::read.csv(file.path(folder,paste0(item_name,".csv")),stringsAsFactors=FALSE,check.names=FALSE,encoding="UTF-8")
grDevices::png(file.path(folder,paste0(item_name,"_replot.png")),width=1200,height=1000,res=150)
graphics::plot(d$x_value,d$y_value,type="n",log="x",xlab="Particle volume, µm3",ylab="Total number per class, 10^6",main="Figure 8 replot: Purkinje size distributions")
series <- unique(d$series_as_printed)
cols <- stats::setNames(grDevices::rainbow(length(series)), series)
for (i in seq_len(nrow(d))) graphics::points(d$x_value[i],d$y_value[i],pch=16,col=cols[[d$series_as_printed[i]]],cex=1.2)
for (i in seq_len(nrow(d))) graphics::segments(d$x_value[i], d$y_value[i]-d$sem_lower[i],
  d$x_value[i], d$y_value[i]+d$sem_upper[i], col=cols[[d$series_as_printed[i]]])
graphics::legend("topright",legend=series,pch=16,col=cols,bty="n",cex=0.8)
grDevices::dev.off()
message(item_name," replot written")
