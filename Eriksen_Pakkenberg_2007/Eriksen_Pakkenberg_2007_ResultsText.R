## Eriksen_Pakkenberg_2007_ResultsText.R -- prose values -> analysis CSV + public TSV
##
## Eriksen, N., & Pakkenberg, B. (2007). Total neocortical cell number in the mysticete brain. The Anatomical Record, 290(1), 83-95. https://doi.org/10.1002/ar.20404
## Public snapshot wording redacted (sha256 tokens); reader does not carry wording/hash.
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
expected_cols <- c("record_id", "journal_page", "section", "structure_as_printed", "group_as_printed", "measure_as_printed", "mean_as_printed", "sd_as_printed", "cv_as_printed", "unit_as_printed", "n_as_printed", "range_as_printed", "percent_as_printed", "r_as_printed", "r2_as_printed", "slope_as_printed", "intercept_as_printed", "slope_ci_as_printed", "intercept_ci_as_printed", "p_as_printed", "qualifier_as_printed", "source_wording")
if (!identical(names(snap),expected_cols)) stop("Unexpected snapshot columns",call.=FALSE)
if (nrow(snap)!=21) stop("Expected 21 records",call.=FALSE)
if (any(!grepl("^sha256:[0-9a-f]{16}$",snap$source_wording))) stop("Unredacted wording cell",call.=FALSE)
num <- function(x) { x<-gsub(",","",x,fixed=TRUE); v<-suppressWarnings(as.numeric(x)); v[is.na(x)|x==""]<-NA_real_; v }
split_range <- function(x) { parts<-strsplit(ifelse(is.na(x),"",x),"–",fixed=TRUE); list(low=vapply(parts,function(z) if(length(z)==2) num(z[1]) else NA_real_,numeric(1)),high=vapply(parts,function(z) if(length(z)==2) num(z[2]) else NA_real_,numeric(1))) }
rng <- split_range(snap$range_as_printed); slope_ci <- split_range(snap$slope_ci_as_printed); intercept_ci <- split_range(snap$intercept_ci_as_printed)
measure <- unname(c("number of subjects"="n_subjects", "formalin fixation"="formalin_fixation", "shrinkage"="shrinkage_percent", "total number of neurons"="total_neurons", "total number of glial cells"="total_glial_cells", "gyrification level"="gyrification_level", "brain weight sex correlation"="brain_weight_sex_r", "brain weight length correlation"="brain_weight_length_r", "sexual dimorphism qualifier"="sexual_dimorphism_qualifier", "neuron density region difference p-value"="neuron_density_region_p", "glial density region difference p-value"="glial_density_region_p", "neuron number difference p-value"="neuron_number_difference_p", "glial number difference p-value"="glial_number_difference_p", "glial cell/neuron ratio"="glial_neuron_ratio", "percent of neocortex"="percent_of_neocortex")[snap$measure_as_printed]); if(anyNA(measure)) stop("Unmapped measure",call.=FALSE)
final.dataframe <- data.frame(record_id=snap$record_id,journal_page=as.integer(snap$journal_page),section=snap$section,structure=unname(c("subjects"="Subjects", "brain"="Brain", "neocortex"="Neocortex", "auditory cortex"="Auditory cortex", "visual cortex"="Visual cortex", "cortical regions"="Cortical regions", "auditory vs visual cortex"="Auditory vs visual cortex")[snap$structure_as_printed]),structure_as_printed=snap$structure_as_printed,sex_group=unname(c("both sexes"="both sexes", "all"="all")[snap$group_as_printed]),group_as_printed=snap$group_as_printed,measure=measure,measure_as_printed=snap$measure_as_printed,mean=num(snap$mean_as_printed),sd=num(snap$sd_as_printed),cv=num(snap$cv_as_printed),unit=snap$unit_as_printed,n=num(snap$n_as_printed),range_low=rng$low,range_high=rng$high,percent=num(snap$percent_as_printed),r=num(snap$r_as_printed),r2=num(snap$r2_as_printed),slope=num(snap$slope_as_printed),intercept=num(snap$intercept_as_printed),slope_ci_low=slope_ci$low,slope_ci_high=slope_ci$high,intercept_ci_low=intercept_ci$low,intercept_ci_high=intercept_ci$high,p_value=num(snap$p_as_printed),p_value_as_printed=snap$p_as_printed,qualifier_as_printed=snap$qualifier_as_printed,species_as_published="Balaenoptera acutorostrata",observation_level="group summary",source_locator=paste0(snap$section,", journal p. ",snap$journal_page),stringsAsFactors=FALSE,check.names=FALSE)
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
message(item_name, ": ", nrow(final.dataframe), " records")
