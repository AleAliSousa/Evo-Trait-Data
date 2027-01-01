## Walløe_etal_2010_Table2.R -- snapshot -> analysis CSV + public TSV
##
## Walløe, S., Eriksen, N., Dabelsteen, T., & Pakkenberg, B. (2010). A neurological comparative study of the harp seal (Pagophilus groenlandicus) and harbor porpoise (Phocoena phocoena) brain. The Anatomical Record, 293(12), 2129-2135. https://doi.org/10.1002/ar.21295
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
measure_map <- c("Mean Neuron number, 10⁹"="neuron number","Mean Glial cell number, 10⁹"="glial cell number","Mean volume, cm³"="volume")
rows <- list(); current <- NA
for (i in seq_len(nrow(snap))) {
  lab <- snap$c1[i]
  if (!is.na(lab) && lab %in% names(measure_map)) { current <- lab; next }
  if (!is.na(current) && !is.na(lab) && lab %in% c("Harp seal","Harbor porpoise")) {
    for (j in 1:3) {
      val <- snap[i, 2*j]; cecv <- snap[i, 2*j+1]
      if (is.na(val) || val %in% c("","–","-")) next
      m <- regmatches(cecv, regexec("^([0-9.]+) \\(([0-9.]+)\\)$", cecv))[[1]]
      rows[[length(rows)+1]] <- data.frame(structure=regions[j],measure=unname(measure_map[current]),measure_as_printed=current,group=lab,mean_raw=val,ce=as.numeric(m[2]),cv=as.numeric(m[3]),stringsAsFactors=FALSE)
    }
  }
}
d <- do.call(rbind, rows)

unit_map <- c("neuron number"="10^9 cells","glial cell number"="10^9 cells","volume"="cm3")
flag <- ifelse(grepl("a$",d$mean_raw),"a","")
final.dataframe <- data.frame(structure=d$structure,measure=d$measure,measure_as_printed=d$measure_as_printed,species_group=tolower(d$group),group_as_printed=d$group,mean=as.numeric(sub("a$","",d$mean_raw)),ce=d$ce,cv=d$cv,unit=unname(unit_map[d$measure]),n=5,shrinkage_corrected_as_printed=flag,species_as_published=ifelse(d$group=="Harp seal","Pagophilus groenlandicus","Phocoena phocoena"),observation_level="group summary",source_locator="Table 2, journal p. 2132",note=ifelse(d$group=="Harp seal" & d$structure!="Neocortex","Footnote a (corrected for shrinkage) marks only some harp-seal auditory/visual cells as printed; see errata.",""),stringsAsFactors=FALSE,check.names=FALSE)
table_checks <- data.frame(check_id = character(0), basis = character(0),
                           observed = character(0), printed = character(0),
                           difference = numeric(0), tolerance = numeric(0),
                           status = character(0), note = character(0),
                           stringsAsFactors = FALSE)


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
