# Zhang_Sejnowski_2000_Figure3.R
# Source: Zhang & Sejnowski (2000), Figure 3; secondary compilation.
# Only numerically printed observations/results are captured; no plot coordinates invented.
args <- grep("^--file=", commandArgs(FALSE), value = TRUE)
if (length(args)) {
  script <- normalizePath(sub("^--file=", "", args[1]))
} else if (requireNamespace("rstudioapi", quietly=TRUE) && rstudioapi::isAvailable()) {
  script <- normalizePath(rstudioapi::getActiveDocumentContext()$path)
} else stop("Run with Rscript or source from a saved RStudio document")
folder <- dirname(script)
item_name <- tools::file_path_sans_ext(basename(script))
snapshot <- read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")),
                     stringsAsFactors=FALSE, check.names=FALSE)
stopifnot(identical(names(snapshot), c("result_as_printed","value_as_printed","unit_or_interpretation","source_as_printed","extraction_note")))
final.dataframe <- data.frame(result_as_printed=snapshot$result_as_printed,
  value=as.numeric(sub("^approximately ", "", snapshot$value_as_printed)),
  unit_or_interpretation=snapshot$unit_or_interpretation,
  source_as_printed=snapshot$source_as_printed, extraction_note=snapshot$extraction_note,
  value_origin="printed_in_caption_or_prose", check.names=FALSE)
write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")), row.names=FALSE, na="")
# The registry, not a guessed DOI stem, is authoritative for public TSV naming.
base <- folder
while (dirname(base) != base && !file.exists(file.path(base, "_PUBLIC_ROOT.md"))) base <- dirname(base)
item_encoded <- NA_character_
if (file.exists(file.path(base, "_PUBLIC_ROOT.md")) && requireNamespace("readxl", quietly=TRUE)) {
  if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(base, "_helpers", "item_registry.R")))) source(file.path(base, "_helpers", "item_registry.R"), local = FALSE)
  if (!exists("evom1_item_encoded", mode = "function")) local({
    a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
    o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
    d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
    while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
    if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
    source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
  })
  hit <- unname(evom1_item_encoded(item_name, must_exist = FALSE))
  if (!is.na(hit)) item_encoded <- hit
}
if (length(item_encoded)!=1 || is.na(item_encoded) || !nzchar(item_encoded) || grepl("_$",item_encoded)) {
  warning("Registry Item encoded unavailable; writing provisional local item-name TSV only")
  tsv_path <- file.path(folder, paste0(item_name, ".tsv"))
} else {
  public <- file.path(base, "__Public", "comparative-data")
  if (dir.exists(public)) tsv_path <- file.path(public, paste0(item_encoded, ".tsv"))
  else { warning("Public folder not mounted; writing local encoded TSV"); tsv_path <- file.path(folder, paste0(item_encoded, ".tsv")) }
}
write.table(final.dataframe, tsv_path, sep="\t", row.names=FALSE, na="", quote=TRUE)
