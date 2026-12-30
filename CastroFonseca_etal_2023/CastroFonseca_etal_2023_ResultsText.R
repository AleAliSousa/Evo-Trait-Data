## CastroFonseca_etal_2023_ResultsText.R -- Results text + Figure 5 printed group values
##   -> analysis CSV + public TSV
##
## Castro-Fonseca, E., et al. (2023). The influence of age and sex on the absolute cell numbers
##   of the human brain cerebral cortex. Cerebral Cortex, 33(13), 8654-8666.
##   https://doi.org/10.1093/cercor/bhad148
##
## Item: the group values the paper PRINTS for its own data -- in the Results prose (journal
##   pp. 8658-8660) and in the Figure 5 summary diagram (p. 8662): subject numbers, age ranges
##   and means, brain mass by sex, absolute numbers of neurons, non-neuronal cells and total
##   cells and their densities for the whole cerebral cortex and each lobe, by sex where printed,
##   the printed age correlations, and the prefrontal/precentral subdivision values.
##   NOT captured: per-lobe values by sex (printed only as bars in Figure 3 -- for those
##   comparisons only the printed P values are recorded); values of other studies quoted in the
##   Discussion; Figure 4 (a raster image in the publisher PDF, no vector data -- no figure
##   item was built; see the paper README).
##
## Frozen source: CastroFonseca_etal_2023_ResultsText_snapshot.csv -- a constructed text
##   snapshot (snapshot HOWTO method 5) of 68 records, typed from the rendered pages. Its
##   source_wording column is the repository's redaction: the verbatim wording is held in the
##   private repository (Evo-Trait-Data-sources, same path) and each public cell carries
##   sha256:<first 16 hex digits of the SHA-256 of the wording>. The public twin was written by
##   CastroFonseca_etal_2023_ResultsText_snapshot.py. This reader reads the public snapshot and
##   does not carry the wording (or its hash) into the analysis table: the snapshot is the
##   wording's home; record_id + journal_page are the link.
##
## Data role: PRIMARY -- the authors' own isotropic-fractionator counts and the statistics
##   computed from them. Observation level: group summary (a sex group, or all 43 subjects).
##   Conventions as printed: all cell numbers derive from left hemispheres multiplied by 2
##   (Results, p. 8658); the temporal lobe excludes the medial temporal lobe.
## Values are kept in the printed units (billion cells; million cells per gram; grams; years;
##   percent). P values are kept as printed text ("< 0.001" stays "< 0.001").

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
item_name <- tools::file_path_sans_ext(basename(.sp))        # CastroFonseca_etal_2023_ResultsText
base <- local({ d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_PUBLIC_ROOT.md"))) stop("No _PUBLIC_ROOT.md found above ", folder, call. = FALSE)
  d })

snap_file <- file.path(folder, paste0(item_name, "_snapshot.csv"))
if (!file.exists(snap_file)) stop("Frozen snapshot missing: ", snap_file, call. = FALSE)
snap <- utils::read.csv(snap_file, colClasses = "character", check.names = FALSE,
                        na.strings = "", encoding = "UTF-8")
expected_cols <- c("record_id", "journal_page", "section", "structure_as_printed",
                   "group_as_printed", "measure_as_printed", "mean_as_printed", "sd_as_printed",
                   "unit_as_printed", "n_as_printed", "range_as_printed", "percent_as_printed",
                   "r_as_printed", "p_as_printed", "qualifier_as_printed", "source_wording")
if (!identical(names(snap), expected_cols)) stop("Unexpected snapshot columns", call. = FALSE)
if (nrow(snap) != 68L) stop("Expected 68 snapshot records, found ", nrow(snap), call. = FALSE)
if (anyNA(snap$record_id) || anyDuplicated(snap$record_id))
  stop("Snapshot record_id missing or duplicated", call. = FALSE)
bad_wording <- snap$source_wording[!grepl("^sha256:[0-9a-f]{16}$", snap$source_wording)]
if (length(bad_wording))
  stop("Public snapshot holds ", length(bad_wording), " unredacted wording cell(s); ",
       "the public twin must carry sha256 tokens only", call. = FALSE)

num <- function(x) {
  x <- gsub(",", "", x, fixed = TRUE)
  x <- gsub("−", "-", x, fixed = TRUE)          # printed minus sign
  v <- suppressWarnings(as.numeric(x))
  v[x == ""] <- NA_real_
  v
}
rng <- strsplit(ifelse(is.na(snap$range_as_printed), "", snap$range_as_printed), "–", fixed = TRUE)

structure_map <- c("subjects" = "Subjects", "brain" = "Brain", "cortex" = "Cerebral cortex",
                   "Whole Cortex" = "Cerebral cortex", "frontal lobe" = "Frontal lobe",
                   "frontal cortex" = "Frontal lobe", "Frontal" = "Frontal lobe",
                   "parietal cortex" = "Parietal lobe", "Parietal" = "Parietal lobe",
                   "temporal cortex" = "Temporal lobe", "Temporal" = "Temporal lobe",
                   "occipital cortex" = "Occipital lobe", "occipital lobe" = "Occipital lobe",
                   "Occipital" = "Occipital lobe", "prefrontal cortex" = "Prefrontal cortex",
                   "precentral cortex" = "Precentral cortex")
measure_map <- c("number of subjects" = "n_subjects", "age" = "age", "age range" = "age_range",
                 "brain mass" = "brain_mass", "mass" = "cortex_mass",
                 "cortex mass" = "cortex_mass", "number of neurons" = "neurons",
                 "number of non-neuronal cells" = "non_neuronal_cells",
                 "total number of cells" = "total_cells", "neuronal density" = "neuron_density",
                 "non-neuronal cell density" = "non_neuronal_density",
                 "share of cortical neurons" = "share_of_neurons",
                 "share of cortical gray matter mass" = "share_of_mass")
measure <- unname(measure_map[snap$measure_as_printed])
corr <- startsWith(snap$measure_as_printed, "correlation of")
measure[corr] <- "correlation_with_age"
if (anyNA(measure)) stop("Unmapped measure: ", snap$measure_as_printed[is.na(measure)][1], call. = FALSE)
structure <- unname(structure_map[snap$structure_as_printed])
if (anyNA(structure))
  stop("Unmapped structure: ", snap$structure_as_printed[is.na(structure)][1], call. = FALSE)

final.dataframe <- data.frame(
  record_id           = snap$record_id,
  journal_page        = as.integer(snap$journal_page),
  section             = snap$section,
  structure           = structure,
  structure_as_printed = snap$structure_as_printed,
  sex_group           = unname(c("men" = "male", "women" = "female",
                                 "both sexes" = "both sexes",
                                 "men and women" = "male vs female")[snap$group_as_printed]),
  group_as_printed    = snap$group_as_printed,
  measure             = measure,
  measure_as_printed  = snap$measure_as_printed,
  mean                = num(snap$mean_as_printed),
  sd                  = num(snap$sd_as_printed),
  unit                = snap$unit_as_printed,
  n                   = num(snap$n_as_printed),
  range_low           = vapply(rng, function(z) if (length(z) == 2) num(z[1]) else NA_real_, numeric(1)),
  range_high          = vapply(rng, function(z) if (length(z) == 2) num(z[2]) else NA_real_, numeric(1)),
  percent             = num(snap$percent_as_printed),
  r                   = num(snap$r_as_printed),
  p_value_as_printed  = snap$p_as_printed,
  qualifier_as_printed = snap$qualifier_as_printed,
  species_as_published = "Homo sapiens",
  observation_level   = "group summary",
  source_locator      = ifelse(snap$section == "Figure 5",
                               paste0("Figure 5, journal p. ", snap$journal_page),
                               paste0("Results, journal p. ", snap$journal_page)),
  stringsAsFactors = FALSE, check.names = FALSE)
stopifnot(nrow(final.dataframe) == 68L)

## ---- Table self-checks (build HOWTO sec. 7a): relations the item itself guarantees ----
## Figure 5 prints each lobe's values and the whole-cortex values: the four lobes must add up
## to the whole cortex. And the whole-cortex values printed in the Results text must agree with
## the ones printed again in Figure 5. Warned, never corrected.
getv <- function(section, structure, measure, field = "mean") {
  i <- which(final.dataframe$section == section & final.dataframe$structure == structure &
             final.dataframe$measure == measure & final.dataframe$sex_group == "both sexes")
  if (length(i) != 1L) stop("check lookup failed: ", section, " / ", structure, " / ", measure,
                            call. = FALSE)
  final.dataframe[[field]][i]
}
lobes <- c("Frontal lobe", "Parietal lobe", "Temporal lobe", "Occipital lobe")
chk <- function(id, observed, printed, tolerance, note) data.frame(
  check_id = id, basis = "this item's snapshot (printed values only)",
  observed = format(observed, digits = 6), printed = format(printed, digits = 6),
  difference = abs(observed - printed), tolerance = tolerance,
  status = if (abs(observed - printed) <= tolerance) "agree" else "CHECK",
  note = note, stringsAsFactors = FALSE)
table_checks <- rbind(
  chk("fig5_lobe_mass_sum",
      sum(vapply(lobes, function(s) getv("Figure 5", s, "cortex_mass"), numeric(1))),
      getv("Figure 5", "Cerebral cortex", "cortex_mass"), 0.25,
      "Figure 5: frontal + parietal + temporal + occipital mass vs the printed whole-cortex mass (tolerance: five values each rounded to 0.1 g)"),
  chk("fig5_lobe_neuron_sum",
      sum(vapply(lobes, function(s) getv("Figure 5", s, "neurons"), numeric(1))),
      getv("Figure 5", "Cerebral cortex", "neurons"), 0.25,
      "Figure 5: the four lobes' neurons vs the printed whole-cortex neurons"),
  chk("fig5_lobe_nonneuronal_sum",
      sum(vapply(lobes, function(s) getv("Figure 5", s, "non_neuronal_cells"), numeric(1))),
      getv("Figure 5", "Cerebral cortex", "non_neuronal_cells"), 0.25,
      "Figure 5: the four lobes' non-neuronal cells vs the printed whole-cortex non-neuronal cells"),
  chk("text_vs_fig5_whole_cortex_neurons",
      getv("Results", "Cerebral cortex", "neurons"), getv("Figure 5", "Cerebral cortex", "neurons"),
      0.05, "Whole-cortex neurons: Results text (p. 8659) vs Figure 5 (p. 8662)"),
  chk("text_vs_fig5_whole_cortex_mass",
      getv("Results", "Cerebral cortex", "cortex_mass"), getv("Figure 5", "Cerebral cortex", "cortex_mass"),
      0.05, "Whole-cortex mass: Results text (p. 8659) vs Figure 5 (p. 8662)"),
  chk("text_vs_fig5_whole_cortex_neuron_density",
      getv("Results", "Cerebral cortex", "neuron_density"), getv("Figure 5", "Cerebral cortex", "neuron_density"),
      0.05, "Whole-cortex neuronal density: Results text (p. 8659) vs Figure 5 (p. 8662)"),
  chk("text_vs_fig5_whole_cortex_nonneuronal_density",
      getv("Results", "Cerebral cortex", "non_neuronal_density"), getv("Figure 5", "Cerebral cortex", "non_neuronal_density"),
      0.05, "Whole-cortex non-neuronal density: Results text (p. 8659) vs Figure 5 (p. 8662)"))
if (any(table_checks$status != "agree"))
  warning("Table check(s) to review: ",
          paste(table_checks$check_id[table_checks$status != "agree"], collapse = ", "))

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
## The tool layer needs packages beyond base R (e.g. fs); where they are not installed the
## validation is skipped with this note, and the invariants are covered by the registry
## assembler and the repository checks instead.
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
message(item_name, ": ", nrow(final.dataframe), " records; table checks: ",
        sum(table_checks$status == "agree"), " of ", nrow(table_checks), " agree")
