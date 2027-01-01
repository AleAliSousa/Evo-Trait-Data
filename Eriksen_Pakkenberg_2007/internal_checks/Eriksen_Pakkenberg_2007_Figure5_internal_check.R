## Eriksen_Pakkenberg_2007_Figure5_internal_check.R -- digitization vs printed summaries
## Reads sibling analysis CSVs only; writes results CSV beside script.
## Status "reported" = printed fault kept as printed, not digitization failure.
## NOTE: generated CSV was produced by Python mirror (no Rscript on build VM);
## this R script reproduces the same checks when run.
options(scipen=999)
.sp <- local({ a<-grep("^--file=",commandArgs(FALSE),value=TRUE); if(length(a)) return(normalizePath(sub("^--file=","",a[1]))); for(fr in rev(sys.frames())) if(!is.null(fr$ofile)) return(normalizePath(fr$ofile)); stop("Run with Rscript file.R",call.=FALSE) })
folder <- dirname(dirname(.sp)); item_name <- sub("_internal_check$","",tools::file_path_sans_ext(basename(.sp)))
read_item <- function(name) utils::read.csv(file.path(folder,paste0(name,".csv")),stringsAsFactors=FALSE,check.names=FALSE,encoding="UTF-8")
checks <- list()
chk <- function(id,basis,observed,printed,tolerance,note,status=NULL) { if(is.null(status)) status<-if(abs(observed-printed)<=tolerance) "agree" else "CHECK"; checks[[length(checks)+1L]]<<-data.frame(check_id=id,basis=basis,observed=format(observed,digits=6),printed=format(printed,digits=6),difference=abs(observed-printed),tolerance=tolerance,status=status,note=note,stringsAsFactors=FALSE) }
finish <- function() { out<-do.call(rbind,checks); utils::write.csv(out,file.path(dirname(.sp),paste0(item_name,"_internal_check.csv")),row.names=FALSE,na="",fileEncoding="UTF-8"); message(item_name," internal check: ",sum(out$status=="agree")," agree, ",sum(out$status=="reported")," reported, ",sum(out$status=="CHECK")," CHECK of ",nrow(out)); print(out[out$status!="agree",],row.names=FALSE) }

fig <- read_item("Eriksen_Pakkenberg_2007_Figure5"); tab3 <- read_item("Eriksen_Pakkenberg_2007_Table3")
for (panel in c("A","B","C")) for (series in c("Neurons","Glial cells")) {
  diffs <- sapply(1:5,function(a){ l<-fig$y_value[fig$panel==paste0(panel,"-left") & fig$series_as_printed==series & fig$matched_animal==a]; r<-fig$y_value[fig$panel==paste0(panel,"-right") & fig$series_as_printed==series & fig$matched_animal==a]; abs(l-r) })
  chk(paste0(panel,"_",tolower(strsplit(series," ")[[1]][1]),"_left_right_maxdiff"),"Figure 5 left vs right panel same values, max abs difference (plotted units)",max(diffs),0,0.6,"Same five y-values plotted twice.")
  xs <- fig$y_value[fig$panel==paste0(panel,"-left") & fig$series_as_printed==series]
  struct <- c(A="Neocortex",B="Auditory cortex",C="Visual cortex")[[panel]]
  meas <- if(series=="Neurons") "neuron number" else "glial cell number"
  row <- tab3[tab3$structure==struct & tab3$measure==meas & tab3$sex_group=="all",]
  pm <- if(panel=="A") row$mean else row$mean*10
  slug <- paste0(panel,"_",tolower(strsplit(series," ")[[1]][1]))
  chk(paste0(slug,"_mean"),"Figure 5 digitized mean (left panel, plotted units) vs Table 3 (converted)",mean(xs),pm,pm*0.08+0.2,"B/C panels plotted in 10^8 cells.")
  chk(paste0(slug,"_cv"),"Figure 5 digitized CV vs Table 3",stats::sd(xs)/mean(xs),row$cv,0.09,"")
}
finish()
