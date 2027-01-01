## Andersen_etal_2003_Figure3_internal_check.R -- digitized Figure3 summaries vs printed tables/text.
## Reads Andersen_etal_2003_Figure3.csv only; printed targets are constants below with their basis.
## Age effect recomputed as (exp(slope*65)-1)*100 from log(y) on age (19 to 84 y).
## Run: LC_ALL=C.UTF-8 Rscript --vanilla Andersen_etal_2003/internal_checks/Andersen_etal_2003_Figure3_internal_check.R
options(scipen=999)
.sp <- local({ a<-grep("^--file=",commandArgs(FALSE),value=TRUE); if(length(a)) return(normalizePath(sub("^--file=","",a[1]))); for(fr in rev(sys.frames())) if(!is.null(fr$ofile)) return(normalizePath(fr$ofile)); stop("Run with Rscript file.R",call.=FALSE) })
folder <- dirname(dirname(.sp))
d <- utils::read.csv(file.path(folder,"Andersen_etal_2003_Figure3.csv"),stringsAsFactors=FALSE,check.names=FALSE,encoding="UTF-8")
targets <- list(
  list(series="W(Cer)", gm=135.4, cv=0.1, eff=-18, basis="Table 1 printed mean/CV cerebellum weight; Results -18% (arithmetic mean printed; digitized geometric mean compared)"),
  list(series="V(Cor)", gm=90.8, cv=0.14, eff=-10.8, basis="Table 2 total cortex volume"),
  list(series="V(Whi)", gm=31.9, cv=0.18, eff=-25.9, basis="Table 2 total white matter volume (CV printed is RCV, significant row)"))
rows <- list()
for (t in targets) {
  s <- d[d$series_as_printed == t$series, ]
  gm <- exp(mean(log(s$y_value))); cv <- sqrt(exp(stats::var(log(s$y_value))) - 1)
  eff <- (exp(stats::coef(stats::lm(log(y_value) ~ x_value, data=s))[2] * 65) - 1) * 100
  add <- function(id, obs, printed, tol) {
    if (is.na(printed)) return(NULL)
    data.frame(check_id=id, basis=t$basis, observed=round(obs,4), printed=printed,
      difference=round(obs-printed,4), tolerance=tol,
      status=ifelse(abs(obs-printed) <= tol, "agree", "reported"), note="",
      stringsAsFactors=FALSE)
  }
  rows[[length(rows)+1]] <- add(paste0(t$series,"_geomean"), gm, t$gm, 0.06*t$gm)
  rows[[length(rows)+1]] <- add(paste0(t$series,"_cv"), cv, t$cv, 0.06)
  rows[[length(rows)+1]] <- add(paste0(t$series,"_age_effect"), eff, t$eff, 9)
}
out <- do.call(rbind, rows)
utils::write.csv(out, file.path(dirname(.sp), "Andersen_etal_2003_Figure3_internal_check.csv"), row.names=FALSE, na="", fileEncoding="UTF-8")
print(out)
