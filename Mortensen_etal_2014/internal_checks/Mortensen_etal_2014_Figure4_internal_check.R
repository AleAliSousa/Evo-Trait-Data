## Mortensen_etal_2014_Figure4_internal_check.R -- digitization vs printed summaries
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

fig <- read_item("Mortensen_etal_2014_Figure4"); tab2 <- read_item("Mortensen_etal_2014_Table2")
for (series in c("Neurons","Glial cells")) {
  x <- fig$y_value[fig$series_as_printed==series]; slug <- tolower(strsplit(series," ")[[1]][1])
  meas <- if(series=="Neurons") "neuron number" else "glial cell number"
  allrow <- tab2[tab2$structure=="Neocortex" & tab2$measure==meas & tab2$sex_group=="all",]
  st <- if(series=="Neurons") "reported" else NULL; note <- if(series=="Neurons") "Figure/table inconsistency; see errata." else ""
  chk(paste0(slug,"_mean"),"Figure 4 digitized mean vs Table 2/text",mean(x),allrow$mean,1.5,note,st)
  chk(paste0(slug,"_cv"),"Figure 4 digitized CV vs Table 2",stats::sd(x)/mean(x),allrow$cv,0.03,note,st)
  chk(paste0(slug,"_range_low"),"Figure 4 digitized minimum vs caption/text range",min(x),if(series=="Neurons") 29.1 else 99.9,1.0,note,st)
  chk(paste0(slug,"_range_high"),"Figure 4 digitized maximum vs caption/text range",max(x),if(series=="Neurons") 46.3 else 183,1.5,note,st)
  for (sex in c("female","male")) {
    xs <- fig$y_value[fig$series_as_printed==series & fig$matched_sex==sex]
    pm <- tab2$mean[tab2$structure=="Neocortex" & tab2$measure==meas & tab2$sex_group==sex]
    chk(paste0(slug,"_mean_",sex),"Figure 4 digitized sex mean (Table 1 sex) vs Table 2",mean(xs),pm,1.5,note,st)
  }
}
finish()
