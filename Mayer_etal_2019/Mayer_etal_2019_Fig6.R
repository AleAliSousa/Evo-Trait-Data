# Rebuild only values transcribed from the article PDF Results text.
# 2026-11-09: made self-locating (the run_all sweep runs from the repo root) and given the house
# public-TSV step; the transcription file, the checks and the CSV output are unchanged.
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  of <- tryCatch(sys.frames()[[1]]$ofile, error = function(e) NULL)
  if (is.character(of) && length(of) == 1L && nzchar(of)) return(normalizePath(of))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open it in RStudio and click Source.", call. = FALSE)
})
item_dir  <- dirname(.sp)
item_name <- sub("\\.R$", "", basename(.sp))
root <- local({
  d <- item_dir
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
source <- read.csv(file.path(item_dir, "Mayer_etal_2019_Fig6_pdf_transcription.csv"), stringsAsFactors = FALSE, encoding = "UTF-8")
stopifnot(nrow(source) == 3L, identical(source$case_number, c("15-01", "15-03", "15-04")))
write.csv(source, file.path(item_dir, "Mayer_etal_2019_Fig6.csv"), row.names = FALSE, na = "")

## Public TSV (added 2026-11-09): Item encoded looked up from the item registry by Item name.
if (is.na(root)) {
  warning("No _PUBLIC_ROOT.md above ", item_dir, " -- public TSV NOT written.", call. = FALSE)
} else {
  if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(root, "_helpers", "item_registry.R")))) source(file.path(root, "_helpers", "item_registry.R"), local = FALSE)
  if (!exists("evom1_item_encoded", mode = "function")) local({
    a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
    o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
    d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
    while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
    if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
    source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
  })
  item_encoded <- unname(evom1_item_encoded(item_name, must_exist = FALSE))
  if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded) || grepl("_$", item_encoded)) {
    warning("No 'Item encoded' in the item registry for ", item_name, " -- public TSV NOT written.", call. = FALSE)
  } else {
    utils::write.table(source, file.path(root, "__Public", "comparative-data", paste0(item_encoded, ".tsv")),
                       sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
    message("Wrote public TSV: ", item_encoded, ".tsv")
  }
}
