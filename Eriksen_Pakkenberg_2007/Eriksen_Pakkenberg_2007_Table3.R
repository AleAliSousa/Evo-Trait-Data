## Eriksen_Pakkenberg_2007_Table3.R -- snapshot -> analysis CSV + public TSV
##
## Eriksen, N., & Pakkenberg, B. (2007). Total neocortical cell number in the mysticete brain. The Anatomical Record, 290(1), 83-95. https://doi.org/10.1002/ar.20404
## Printed values as printed; see item README and errata.
options(scipen = 999)
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- local({ d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_PUBLIC_ROOT.md"))) stop("No _PUBLIC_ROOT.md found above ", folder, call. = FALSE)
  d })
snap_file <- file.path(folder, paste0(item_name, "_snapshot.csv"))
if (!file.exists(snap_file)) stop("Frozen snapshot missing: ", snap_file, call. = FALSE)


snap <- utils::read.csv(snap_file,colClasses="character",check.names=FALSE,na.strings="",encoding="UTF-8")
regions <- c("Neocortex","Auditory cortex","Visual cortex")
measure_map <- c("MEAN NEURON NUMBER, 10⁹"="neuron number","MEAN GLIAL CELL NUMBER, 10⁹"="glial cell number","MEAN DENSITY OF NEURONS, 10⁶/cm³"="neuron density","MEAN DENSITY OF GLIAL CELLS, 10⁶/cm³"="glial cell density","MEAN VOLUME, cm³"="volume","MEAN SURFACE AREA, cm²"="surface area","MEAN CORTICAL THICKNESS, mm"="cortical thickness")
rows <- list(); current <- NA
for (i in seq_len(nrow(snap))) {
  lab <- snap$c1[i]
  if (!is.na(lab) && lab %in% names(measure_map)) { current <- lab; next }
  if (!is.na(current) && !is.na(lab) && lab %in% c("F","M","All")) {
    for (j in 1:3) {
      val <- snap[i, 2*j]; cecv <- snap[i, 2*j+1]
      if (is.na(val) || val %in% c("","–","-")) next
      m <- regmatches(cecv, regexec("^([0-9.]+) \\(([0-9.]+)\\)$", cecv))[[1]]
      rows[[length(rows)+1]] <- data.frame(structure=regions[j],measure=unname(measure_map[current]),measure_as_printed=current,group=lab,mean_raw=val,ce=as.numeric(m[2]),cv=as.numeric(m[3]),stringsAsFactors=FALSE)
    }
  }
}
d <- do.call(rbind, rows)

unit_map <- c("neuron number"="10^9 cells","glial cell number"="10^9 cells","neuron density"="10^6 cells/cm3","glial cell density"="10^6 cells/cm3","volume"="cm3","surface area"="cm2","cortical thickness"="mm")
## p-values: rows labelled p-value following each block, in block order
p_rows <- snap[!is.na(snap$c1) & snap$c1=="p-value",]
block_order <- unique(d$measure)
p_map <- list()
for (k in seq_along(block_order)) for (j in 1:3) {
  v <- p_rows[k,2*j]; if (!is.na(v) && v!="–") p_map[[paste(block_order[k],regions[j])]] <- v
}
p_as_printed <- vapply(seq_len(nrow(d)),function(i) p_map[[paste(d$measure[i],d$structure[i])]],character(1))
final.dataframe <- data.frame(structure=d$structure,measure=d$measure,measure_as_printed=d$measure_as_printed,sex_group=unname(c(F="female",M="male",All="all")[d$group]),group_as_printed=d$group,mean=as.numeric(d$mean_raw),ce=d$ce,cv=d$cv,unit=unname(unit_map[d$measure]),n=unname(c(F=2,M=3,All=5)[d$group]),p_value=as.numeric(sub("\\*$","",p_as_printed)),p_value_as_printed=p_as_printed,species_as_published="Balaenoptera acutorostrata",observation_level="group summary",source_locator="Table 3, journal p. 90",note=ifelse(d$measure=="glial cell density" & d$structure!="Neocortex","Printed density is a factor of 10 low against printed glial number/volume; kept as printed (proposed errata).",""),stringsAsFactors=FALSE,check.names=FALSE)
ratio <- data.frame(structure=regions,measure="glial cell/neuron ratio",measure_as_printed="GLIAL CELL/NEURON RATIO",sex_group="all",group_as_printed="All",mean=c(7.7,8.2,7.6),ce=NA_real_,cv=NA_real_,unit="ratio",n=5,p_value=NA_real_,p_value_as_printed="",species_as_published="Balaenoptera acutorostrata",observation_level="group summary",source_locator="Table 3, journal p. 90",note=paste0("Printed as ",c(7.7,8.2,7.6),"/1."),stringsAsFactors=FALSE,check.names=FALSE)
final.dataframe <- rbind(final.dataframe,ratio)
## Table checks: density vs number/volume and ratio vs glia/neurons (All rows)
getv <- function(meas,reg) final.dataframe$mean[final.dataframe$measure==meas & final.dataframe$structure==reg & final.dataframe$sex_group=="all"]
chk <- function(id,obs,printed,tol,note,status=NULL) data.frame(check_id=id,basis="Table 3 printed values",observed=format(obs,digits=6),printed=format(printed,digits=6),difference=abs(obs-printed),tolerance=tol,status=if(!is.null(status)) status else if(abs(obs-printed)<=tol) "agree" else "CHECK",note=note,stringsAsFactors=FALSE)
table_checks <- do.call(rbind,lapply(regions,function(reg) rbind(
  chk(paste0("neuron_density_",reg),getv("neuron number",reg)/getv("volume",reg)*1000,getv("neuron density",reg),0.6,"10^9/cm3 to 10^6/cm3"),
  chk(paste0("glial_density_",reg),getv("glial cell number",reg)/getv("volume",reg)*1000,getv("glial cell density",reg),3,"Auditory/visual printed glial densities are factor-of-10 low; reported, kept as printed",status=if(reg=="Neocortex") NULL else "reported"),
  chk(paste0("ratio_",reg),getv("glial cell number",reg)/getv("neuron number",reg),getv("glial cell/neuron ratio",reg),0.15,""))))


## ---- Write the analysis CSV ----
write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")

## ---- Public TSV: Item encoded from the registry record, through the helper ----
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) { d <- getwd(); while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d) }
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
item_encoded <- evom1_item_encoded(item_name)
tsv_path <- file.path(base, "__Public", "comparative-data", paste0(item_encoded, ".tsv"))
utils::write.table(final.dataframe, tsv_path, sep = "\t", row.names = FALSE, na = "",
                   fileEncoding = "UTF-8")
message("Wrote public TSV: ", tsv_path)

## ---- Validate (when the dataset-builder tools are present and loadable) ----
loader <- file.path(base, "_tools", "dataset_builder", "load_dataset_builder.R")
if (file.exists(loader)) {
  ok <- tryCatch({ source(loader); TRUE }, error = function(e) {
    message("dataset_builder validation skipped (tool layer not loadable here: ",
            conditionMessage(e), ")"); FALSE })
  if (ok) tryCatch(print(validate_dataset_item(
    csv_file           = file.path(folder, paste0(item_name, ".csv")),
    tsv_file           = tsv_path,
    readme_file        = file.path(folder, paste0(item_name, ".README.md")),
    definitions_file   = file.path(folder, "reference_tables", paste0(item_name, "_definitions.csv")),
    frozen_source_file = snap_file,
    registry           = suppressMessages(evom1_registry_items(table = "main", na_empty = TRUE)),
    item_name          = item_name,
    item_encoded       = item_encoded)), error = function(e)
    message("dataset_builder validation skipped (tool layer not loadable here: ",
            conditionMessage(e), ")"))
}
message(item_name, ": ", nrow(final.dataframe), " rows")
