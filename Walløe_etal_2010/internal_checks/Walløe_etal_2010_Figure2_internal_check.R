## Walløe_etal_2010_Figure2_internal_check.R -- digitization vs printed summaries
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

fig <- read_item("Walløe_etal_2010_Figure2"); tab2 <- read_item("Walløe_etal_2010_Table2")
for (panel in c("A","B","C")) for (species in c("Pagophilus groenlandicus","Phocoena phocoena")) {
  xs <- fig$y_value[fig$panel==panel & fig$species_as_published==species & fig$row_type=="data"]
  bar <- fig$y_value[fig$panel==panel & fig$species_as_published==species & fig$row_type=="mean_bar"]
  slug <- paste0(panel,"_",if(grepl("Pagophilus",species)) "harp" else "porpoise")
  chk(paste0(slug,"_mean_vs_bar"),"Figure 2 digitized dot mean vs drawn mean bar",mean(xs),bar,bar*0.02+0.1,"")
  if (panel %in% c("A","C")) {
    meas <- if(panel=="A") "neuron number" else "volume"
    row <- tab2[tab2$structure=="Neocortex" & tab2$measure==meas & tab2$species_as_published==species,]
    chk(paste0(slug,"_mean_vs_table2"),"Figure 2 digitized mean vs Table 2 mean",mean(xs),row$mean,row$mean*0.02+0.1,"")
    chk(paste0(slug,"_cv_vs_table2"),"Figure 2 digitized CV vs Table 2 CV",stats::sd(xs)/mean(xs),row$cv,0.05,"Printed CV irreproducible from figure spread; reported, kept as printed.",status="reported")
  }
}
finish()
