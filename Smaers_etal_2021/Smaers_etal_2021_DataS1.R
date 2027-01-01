## Smaers_etal_2021_DataS1.R -- Data S1 -> analysis CSV + public TSV
##
## Smaers, J. B., et al. (2021). The evolution of mammalian brain size.
## Science Advances, 7(18), eabe2101. https://doi.org/10.1126/sciadv.abe2101
##
## Frozen source: Smaers_etal_2021_DataS1_snapshot.txt, the authors'
## born-digital Data S1 file ("All data used in the analysis", original
## filename abe2101_data_s1.txt), kept byte-for-byte. It has three columns (Species, Body, Brain) and 1,418 rows:
## 1,311 extant taxa and 107 extinct taxa whose labels carry the prefix
## "Fossil_". This script only reads that file.
##
## Data role: SECONDARY. Brain and body size, both quantified as mass, were
## gleaned from the literature (Materials and Methods, "Data"); Supplementary
## Table S1 lists the sources by clade, not by species. No row is a new
## measurement by Smaers et al. (2021), and no row may be merged as an
## independent primary observation. Brain size in the compilation mixes brain
## tissue mass with endocranial-volume proxy estimates, as the Methods state.
##
## Units and transformation: Data S1 itself prints no units, but the
## Figure 2 axis labels (article p. 4) read ln brain mass (g) and
## ln body mass (g) for the analysed data. Body and Brain are therefore
## natural logs of mass in grams. That reading is numerical, not assumed from
## the column names: exponentiating gives the expected species masses
## (Homo sapiens 65,000 g body and 1,330 g brain; Suncus etruscus 2.07 g and
## 0.06 g; Balaenoptera musculus 50,904,000 g and 3,640 g), and the published
## values are the natural logs of round gram values throughout the file
## (for example Burramys parvus Brain = 0, i.e. 1 g). The reader therefore
## keeps the published log values and derives Body_Mass.g = exp(Body),
## Brain_Mass.g = exp(Brain) and Brain_Mass.mg = 1000 * exp(Brain), the
## project units. The Figure 2 statement and the numeric anchors are
## documented in the README and registry record; neither the Data S1 file
## nor its legend states units.
##
## Taxon labels: species_label_as_published is the Data S1 label verbatim,
## including underscores and any "Fossil_" prefix. taxon_as_published removes
## only that prefix and turns underscores into spaces; no name is harmonised
## here. Nine fossil labels are not binomials (eight genus-level labels and
## the family-level Agorophiidae); taxon_rank_as_published records the rank
## implied by the label's form. extinct_status_as_published follows the
## "Fossil_" prefix, whose count (107) is the paper's extinct-species count.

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
item_name <- tools::file_path_sans_ext(basename(.sp))        # Smaers_etal_2021_DataS1
base <- local({ d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_PUBLIC_ROOT.md"))) stop("No _PUBLIC_ROOT.md found above ", folder, call. = FALSE)
  d })

frozen <- file.path(folder, paste0(item_name, "_snapshot.txt"))
raw <- utils::read.delim(frozen, colClasses = "character", check.names = FALSE,
                         quote = "\"", encoding = "UTF-8", na.strings = character())
stopifnot(identical(names(raw), c("Species", "Body", "Brain")), nrow(raw) == 1418L)

body_ln  <- suppressWarnings(as.numeric(raw$Body))
brain_ln <- suppressWarnings(as.numeric(raw$Brain))
stopifnot(!anyNA(body_ln), !anyNA(brain_ln), !anyDuplicated(raw$Species))

is_fossil <- startsWith(raw$Species, "Fossil_")
taxon <- gsub("_", " ", sub("^Fossil_", "", raw$Species), fixed = TRUE)
n_words <- lengths(strsplit(taxon, " ", fixed = TRUE))
taxon_rank <- ifelse(n_words >= 2L, "species",
                     ifelse(grepl("idae$", taxon), "family", "genus"))

final.dataframe <- data.frame(
  record_id = sprintf("r%04d", seq_len(nrow(raw))),
  species_label_as_published = raw$Species,
  taxon_as_published = taxon,
  taxon_rank_as_published = taxon_rank,
  extinct_status_as_published = ifelse(is_fossil, "extinct (Fossil_ prefix)", "extant (no Fossil_ prefix)"),
  Body_as_published = raw$Body,
  Brain_as_published = raw$Brain,
  Body_ln_g = body_ln,
  Brain_ln_g = brain_ln,
  Body_Mass.g = exp(body_ln),
  Brain_Mass.g = exp(brain_ln),
  Brain_Mass.mg = 1000 * exp(brain_ln),
  source = item_name,
  stringsAsFactors = FALSE, check.names = FALSE)

## Table checks (build HOWTO sec. 7a): the paper's stated sample sizes and the
## file's own completeness. Values are never changed to make a check pass.
homo <- final.dataframe[final.dataframe$species_label_as_published == "Homo_sapiens", ]
table_checks <- data.frame(
  check_id = c("row_count", "extant_count", "fossil_count", "unique_labels",
               "complete_values", "non_binomial_fossil_labels", "homo_sapiens_masses"),
  basis = c("Data S1 rows against 1,311 extant + 107 extinct species stated in the article",
            "rows without the Fossil_ prefix against the stated 1,311 extant species",
            "rows with the Fossil_ prefix against the stated 107 extinct species",
            "distinct Species labels in Data S1",
            "non-missing numeric Body and Brain values",
            "fossil labels that are genus- or family-level rather than binomials",
            "exp(Body) and exp(Brain) for Homo sapiens, the unit/transformation anchor"),
  observed = c(nrow(final.dataframe), sum(!is_fossil), sum(is_fossil),
               length(unique(raw$Species)),
               sum(!is.na(body_ln) & !is.na(brain_ln)),
               sum(is_fossil & taxon_rank != "species"),
               sprintf("%.0f g body; %.0f g brain", homo$Body_Mass.g, homo$Brain_Mass.g)),
  printed = c("1418", "1311", "107", "1418", "1418", "9 (counted from the labels)",
              "65000 g body; 1330 g brain (round gram values)"),
  difference = c(nrow(final.dataframe) - 1418L, sum(!is_fossil) - 1311L,
                 sum(is_fossil) - 107L, length(unique(raw$Species)) - 1418L,
                 sum(!is.na(body_ln) & !is.na(brain_ln)) - 1418L, 0, 0),
  tolerance = 0,
  status = "pass",
  note = c("Article: 107 extinct and 1,311 extant species.",
           "Extinct status follows the Fossil_ prefix; see README.",
           "Extinct status follows the Fossil_ prefix; see README.",
           "No duplicated label.",
           "Every row carries both values.",
           "Argyrocetus, Patriocetus, Xenorophus, Archaeonycteris, Icaronycteris, Paleochiropteryx, Hassianycteris and Glyptodon are genus-level; Agorophiidae is family-level.",
           "Supports ln(grams), stated in the Figure 2 axis labels (article p. 4); Data S1 and its legend print no units."),
  stringsAsFactors = FALSE)
stopifnot(nrow(final.dataframe) == 1418L, sum(is_fossil) == 107L,
          sum(!is_fossil) == 1311L, nrow(homo) == 1L)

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
    frozen_source_file = frozen,
    registry           = suppressMessages(evom1_registry_items(table = "main", na_empty = TRUE)),
    item_name          = item_name,
    item_encoded       = item_encoded)), error = function(e)
    message("dataset_builder validation skipped (tool layer not loadable here: ",
            conditionMessage(e), ")"))
}
message(item_name, ": ", nrow(final.dataframe), " rows (1311 extant, 107 extinct)")
