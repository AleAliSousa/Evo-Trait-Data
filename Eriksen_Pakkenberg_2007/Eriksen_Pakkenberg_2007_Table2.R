## Eriksen_Pakkenberg_2007_Table2.R -- snapshot -> analysis CSV + public TSV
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
if (ncol(snap)!=12 || nrow(snap)!=8) stop("Unexpected Table 2 snapshot shape",call.=FALSE)
d <- snap[3:8,]; parts <- strsplit(d$c1,": ",fixed=TRUE)
final.dataframe <- data.frame(cell_type=vapply(parts,`[`,character(1),1),structure=vapply(parts,`[`,character(1),2),ba_um=as.numeric(d$c2),inv_ssf=as.numeric(d$c3),sum_sect=as.numeric(d$c4),a_frame_um2=as.numeric(d$c5),stepsize_xy_um=as.numeric(d$c6),inv_asf=as.numeric(d$c7),sum_dis=as.numeric(d$c8),hdis_um_as_printed=d$c9,tq_minus_um=as.numeric(d$c10),inv_hsf=as.numeric(d$c11),sum_q_minus=as.numeric(d$c12),species_as_published="Balaenoptera acutorostrata",observation_level="group summary",source_locator="Table 2, journal p. 89",note="Printed 1/asf values kept as printed; they do not equal stepsize/a(frame) simply and appear to incorporate other sampling fractions.",stringsAsFactors=FALSE,check.names=FALSE)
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
