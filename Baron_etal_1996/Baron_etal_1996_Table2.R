## Baron, G., Stephan, H., & Frahm, H. D. (1996)
## Comparative Neurobiology in Chiroptera: Macromorphology, Brain Structures,
## Tables, and Atlases. Birkhauser. ISBN 978-3-7643-5370-4.
## Table 2. Linear measures of brains in mm (PDF pp. 4-11, printed pp. 266-273)
##
## Input  : Baron_etal_1996_Table2_snapshot.csv (frozen transcription; see
##          Baron_etal_1996_Table2_snapshot.R for the reproducible extraction
##          pipeline and Baron_etal_1996_Table2.README.md for the full record)
## Output : Baron_etal_1996_Table2.csv
##          __Public/comparative-data/<Item encoded>.tsv
##
## No numeric re-derivation is performed.

options(scipen = 999)

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript file.R", call. = FALSE)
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

printed <- read.csv(paste0(item_name, "_snapshot.csv"), header = FALSE,
                    colClasses = "character", na.strings = c("", "NA"),
                    stringsAsFactors = FALSE, check.names = FALSE)
page_lookup <- read.csv(file.path("reference_tables", paste0(item_name, "_page_lookup.csv")),
                        stringsAsFactors = FALSE)
stopifnot(nrow(page_lookup) == 303L,
          all(page_lookup$source_grid_row <= nrow(printed)))
cells <- printed[page_lookup$source_grid_row, , drop = FALSE]
numeric_cell <- function(x) suppressWarnings(as.numeric(x))
dat <- data.frame(
  species_row = page_lookup$species_row,
  source_pdf_page = page_lookup$source_pdf_page,
  species_printed = trimws(cells[[1]]),
  n = numeric_cell(cells[[2]]),
  BL = numeric_cell(cells[[3]]),
  HL = numeric_cell(cells[[4]]),
  HW = numeric_cell(cells[[5]]),
  HH = numeric_cell(cells[[6]]),
  n2 = numeric_cell(cells[[7]]),
  CCL = numeric_cell(cells[[8]]),
  stringsAsFactors = FALSE)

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
