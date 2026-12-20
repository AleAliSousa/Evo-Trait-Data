## Elston (2000). Pyramidal cells of the frontal lobe: all the more spinous
## to think with. The Journal of Neuroscience, 20:RC95 (1-4).
##
## No printed table in this paper. Figure 2 (panels A-C: basal dendritic
## field area, branching complexity, and spine density, by cortical area) is
## a set of plots/frequency distributions with no per-point values or axis
## data printed. However, several summary statistics ARE stated as explicit
## numbers in the running Results text (not read off the figure), for basal
## dendritic field area (areas 10, 11, 12), maximum branch count at 75 um
## from the soma (areas 10, 11), and total estimated basal-dendritic-field
## spine count per "average" neuron (areas 10, 11, 12, V1, 7a, TE).
##
## Input  : Elston__2000_Figure2_snapshot.csv (hand-transcribed from the
##          stated sentences in the Results section, p. 2 of the PDF)
## Output : Elston__2000_Figure2.csv
##          __Public/comparative-data/<Item encoded>.tsv
##
## What is NOT included: the continuous Sholl branching curves, the
## per-distance spine-density curves, and the frequency-distribution
## histograms in Figure 2 itself -- these have no printed per-point values or
## axis data and would require digitizing the plot, which this build does not
## attempt (per the same policy applied to Fritsches_etal_2005_Fig2 and the
## Halley_Krubitzer_2019_Figure1 documented skip). Field-area means/SDs for
## V1, 7a, and TE are also not printed as numbers in the text (only
## significance, "p < 0.01"), so those cells are blank rather than inferred.

options(scipen = 999)

## Locate this script: source() or RStudio's Source button (source() keeps the path
## in `ofile`), Rscript file.R (--file=), or lines run from the RStudio editor.
.sp <- local({
  for (f in rev(sys.frames())) {
    p <- f$ofile
    if (is.character(p) && length(p) == 1L && file.exists(p)) return(normalizePath(p))
  }
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, source() the file, or run it from the RStudio editor ",
       "(save it first).", call. = FALSE)
})

folder <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))

base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) {
    d <- dirname(d)
  }
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})

setwd(folder)

dat <- read.csv(
  paste0(item_name, "_snapshot.csv"),
  stringsAsFactors = FALSE,
  check.names = FALSE
)

csv_file <- paste0(item_name, ".csv")

write.csv(
  dat,
  csv_file,
  row.names = FALSE,
  na = ""
)

message("Rows: ", nrow(dat))
message("CSV: ", basename(csv_file))

if (!is.na(base)) {

  if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(base, "_helpers", "item_registry.R")))) source(file.path(base, "_helpers", "item_registry.R"), local = FALSE)
  if (!exists("evom1_item_encoded", mode = "function")) local({
    a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
    o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
    d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
    while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
    if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) { d <- getwd(); while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d) }
    if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
    source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
  })

  item_encoded <- unname(evom1_item_encoded(item_name, must_exist = FALSE))

  if (!is.na(item_encoded) && nzchar(item_encoded)) {

    write.table(
      dat,
      file.path(
        base,
        "__Public",
        "comparative-data",
        paste0(item_encoded, ".tsv")
      ),
      sep = "\t",
      row.names = FALSE,
      quote = TRUE,
      na = ""
    )

    message("Wrote public file: ", item_encoded, ".tsv")
  }
}
