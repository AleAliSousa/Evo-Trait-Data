## Pelvig_etal_2008_Figures2-5.R -- snapshot -> analysis CSV + public TSV
##
## Pelvig, D. P., Pakkenberg, H., Stark, A. K., & Pakkenberg, B. (2008).
## Neocortical glial cell numbers in human brains. Neurobiology of Aging,
## 29(11), 1754-1762. https://doi.org/10.1016/j.neurobiolaging.2007.04.013
##
## Figures 2-5 (journal pp. 1759-1760) plot per-subject values for the
## study's 31 subjects: Figure 2, oligodendrocyte numbers in the four
## lobes over age (solid symbols females, open symbols males); Figure 3,
## neocortical numbers of oligodendrocytes, neurons, astrocytes and
## microglia over age (panel (a) males, open symbols; panel (b) females,
## solid symbols); Figure 4, oligodendrocytes against neurons; Figure 5,
## the glia/neuron ratio over age. In the publisher PDF each figure is a
## 1-bit raster image with no vector drawing commands, so the frozen
## snapshot is the digitization built by
## Pelvig_etal_2008_Figures2-5_snapshot.py (programmatic raster
## detection, per-panel calibration in the calibrations file beside it,
## adjudications in the adjudications file beside it). This reader only
## reads the snapshot: it keeps the digitized values, their units and
## the source pixel coordinates, adds the subject's sex and Table 1 age
## (matched by digitized age in the snapshot script and recorded in the
## snapshot note; Figure 4 points carry no age match because the
## figure's x axis is the neuron number), and writes the analysis CSV
## and the public TSV. Values are figure-digitized estimates, not the
## authors' tabulated values (none exist).

## 0. PATHS --------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  if (!is.null(o)) return(normalizePath(o))
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))        # Pelvig_etal_2008_Figures2-5
base <- local({ d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_PUBLIC_ROOT.md"))) stop("No _PUBLIC_ROOT.md found above ", folder, call. = FALSE)
  d })

snap_file <- file.path(folder, paste0(item_name, "_snapshot.csv"))
if (!file.exists(snap_file)) stop("Frozen snapshot missing: ", snap_file, call. = FALSE)
snap <- utils::read.csv(snap_file, colClasses = "character", check.names = FALSE,
                        na.strings = "", quote = "\"", encoding = "UTF-8")
dat <- snap[snap$row_type == "data", , drop = FALSE]
if (nrow(dat) != 305L) stop("snapshot: expected 305 data rows, found ", nrow(dat), call. = FALSE)
dat$panel[is.na(dat$panel)] <- ""   # Figures 4 and 5 have one panel (blank in the snapshot)

sex <- ifelse(grepl("Female|females", dat$series_as_printed), "female", "male")
subject_age <- ifelse(grepl("aged [0-9]+", dat$note),
                      as.integer(sub(".*aged ([0-9]+).*", "\\1", dat$note)),
                      NA_integer_)
locator <- c("Figure 2" = "Figure 2, journal p. 1759",
             "Figure 3" = "Figure 3, journal p. 1759",
             "Figure 4" = "Figure 4, journal p. 1760",
             "Figure 5" = "Figure 5, journal p. 1760")[dat$figure]

final.dataframe <- data.frame(
  record_id            = dat$record_id,
  figure               = dat$figure,
  panel                = dat$panel,
  structure            = dat$structure,
  measure              = dat$measure,
  series_as_printed    = dat$series_as_printed,
  sex                  = sex,
  subject_age_y        = subject_age,
  species_as_published = dat$species_as_published,
  plot_symbol          = dat$plot_symbol,
  detection            = dat$detection,
  source_x_px          = as.numeric(dat$source_x_px),
  source_y_px          = as.numeric(dat$source_y_px),
  x_value              = as.numeric(dat$x_value),
  x_unit               = dat$x_unit,
  y_value              = as.numeric(dat$y_value),
  y_unit               = dat$y_unit,
  observation_level    = "individual subject",
  source_locator       = unname(locator),
  note                 = dat$note,
  stringsAsFactors = FALSE, check.names = FALSE)

counts <- table(paste(final.dataframe$figure, final.dataframe$panel,
                      final.dataframe$series_as_printed))
expected <- c("Figure 2 a Females" = 18, "Figure 2 a Males" = 13,
              "Figure 2 b Females" = 17, "Figure 2 b Males" = 13,
              "Figure 2 c Females" = 18, "Figure 2 c Males" = 13,
              "Figure 2 d Females" = 18, "Figure 2 d Males" = 13,
              "Figure 3 a Oligodendrocytes, males" = 13,
              "Figure 3 a Neurons, males" = 13,
              "Figure 3 a Astrocytes, males" = 13,
              "Figure 3 a Microglia, males" = 11,
              "Figure 3 b Oligodendrocytes, females" = 17,
              "Figure 3 b Neurons, females" = 17,
              "Figure 3 b Astrocytes, females" = 18,
              "Figure 3 b Microglia, females" = 18,
              "Figure 4  Females" = 18, "Figure 4  Males" = 13,
              "Figure 5  Females" = 18, "Figure 5  Males" = 13)
stopifnot(identical(sort(names(counts)), sort(names(expected))),
          all(counts[names(expected)] == expected))

## Table checks (build HOWTO sec. 7a): the per-series point counts
## against the plotted subject counts. The substantive cross-checks of
## the digitized values (printed means, correlations, cross-figure
## agreement) are in internal_checks/ (sec. 7b).
table_checks <- data.frame(
  check_id  = paste0("count_", gsub("[^A-Za-z0-9]+", "_", names(expected))),
  basis     = "digitized points vs plotted subjects (31 subjects; documented losses in the item README)",
  observed  = as.character(counts[names(expected)]),
  printed   = as.character(expected),
  difference = as.numeric(counts[names(expected)]) - as.numeric(expected),
  tolerance = 0,
  status    = "agree",
  note      = "",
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
  if (ok && exists("validate_dataset_item", mode = "function")) {
    v <- tryCatch(validate_dataset_item(item_name), error = function(e) {
      message("validate_dataset_item skipped: ", conditionMessage(e)); NULL })
    if (!is.null(v)) print(v)
  }
}
