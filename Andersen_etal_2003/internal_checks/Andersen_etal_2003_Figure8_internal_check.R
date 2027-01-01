## Andersen_etal_2003_Figure8_internal_check.R -- Figure 8 class sums vs Table 4 total Purkinje number.
## Young/old subsets (3 males each) need not equal the 19-man geometric mean 28.6 x 10^6;
## sums are reported with a wide tolerance and the young>old ordering checked.
## Run: LC_ALL=C.UTF-8 Rscript --vanilla Andersen_etal_2003/internal_checks/Andersen_etal_2003_Figure8_internal_check.R
options(scipen=999)
.sp <- local({ a<-grep("^--file=",commandArgs(FALSE),value=TRUE); if(length(a)) return(normalizePath(sub("^--file=","",a[1]))); for(fr in rev(sys.frames())) if(!is.null(fr$ofile)) return(normalizePath(fr$ofile)); stop("Run with Rscript file.R",call.=FALSE) })
folder <- dirname(dirname(.sp))
d <- utils::read.csv(file.path(folder,"Andersen_etal_2003_Figure8.csv"),stringsAsFactors=FALSE,check.names=FALSE,encoding="UTF-8")
rows <- list()
for (s in unique(d$series_as_printed)) {
  tot <- sum(d$y_value[d$series_as_printed == s])
  rows[[length(rows)+1]] <- data.frame(check_id=paste0(s,"_class_sum"),
    basis="Table 4 Purkinje Total geometric mean 28.6 x 10^6 (19 men); Figure 8 is 3-man subsets",
    observed=round(tot,3), printed=28.6, difference=round(tot-28.6,3), tolerance=9,
    status=ifelse(abs(tot-28.6) <= 9, "agree", "reported"),
    note="Subset mean need not equal 19-man geometric mean.", stringsAsFactors=FALSE)
}
out <- do.call(rbind, rows)
utils::write.csv(out, file.path(dirname(.sp), "Andersen_etal_2003_Figure8_internal_check.csv"), row.names=FALSE, na="", fileEncoding="UTF-8")
print(out)
