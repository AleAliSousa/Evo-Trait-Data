# Hevner_WongRiley_1992_Text_snapshot.R ---------------------------------------
#
# Builds the frozen, CONSTRUCTED snapshot of Hevner & Wong-Riley (1992)
# "Entorhinal cortex of the human, monkey, and rat: Metabolic map as revealed
# by cytochrome oxidase", J Comp Neurol 326: 451-469, doi 10.1002/cne.903260310.
#
#   Hevner_WongRiley_1992_Text_snapshot.csv   every NUMERIC value printed in the
#       ABSTRACT (p. 451), MATERIALS AND METHODS (p. 452) and RESULTS (pp. 453,
#       455, 459): specimen numbers, species, body weights, ages, postmortem
#       interval, fixation, anesthesia, section thickness, antibody dilution,
#       field counts, CO-island diameter and the island / dark-spot counts.
#
# The paper prints NO table and NO densitometry (all 19 PDF pages inspected:
# Figs. 1-9 are photomicrographs). Figure scale bars (0.5, 1, 2 mm) are not
# data and are not rowed. The DISCUSSION prints no new numeric value.
#
# Source: scanned two-column journal PDF with OCR text layer (columns
# interleaved; "µm" rendered as "km"/"pm"; "ml/kg" as "mlikg"). Every number
# below was read from 170-220 dpi page renders of pp. 451, 452, 453, 455, 459
# (__HOWTO_make_a_snapshot.md method 5, the WongRiley_etal_1993_Text pattern).
# This script writes the frozen file and refuses to overwrite a frozen copy
# that differs; the build script READS it. No cleaning happens here.
#
# Fidelity decisions:
#  * One row per printed value LEXEME; a printed range ("300-400 g") is ONE row
#    (value_printed keeps the range; the build parses low/high). Number words
#    ("Seven", "six", "two", "four", "three", "Five") are kept as printed.
#  * "~200-250" keeps the tilde in stat_as_printed. "ages 3 days to 80 years"
#    gives two rows (range low, range high) because the units differ.
#  * Antibody dilutions "1:1,000 to 1:4,000" give two rows with the dilution
#    factor as the value (1000, 4000).
#  * The Results "3-day-old" is a restatement of the Methods age range.
#
# Transcribed by an AI assistant (Claude) on 2026-11-18 from page renders.
# ---------------------------------------------------------------------------

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder <- dirname(.sp)
paper  <- basename(folder)
item_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))

printed_text <- r"-[
text_row|page|section|location|passage_as_printed|quantity|species_as_printed|region_as_printed|layer_as_printed|group_as_printed|value_printed|units_printed|stat_as_printed|cited_ref
1|451|ABSTRACT|paragraph 2|sha256:7c139dc10efc78a8|number of CO-reactive layer II islands|human|EC (one hemisphere)|II|adult|200-250|islands|~ (approximately), range|
2|452|MATERIALS AND METHODS|Animal tissues, paragraph 1|sha256:bcdb77d61772b474|number of animals|Sprague-Dawley rats|||adult male|Seven|rats|count|
3|452|MATERIALS AND METHODS|Animal tissues, paragraph 1|sha256:bcdb77d61772b474|body weight|Sprague-Dawley rats|||adult male|300-400|g|range|
4|452|MATERIALS AND METHODS|Animal tissues, paragraph 1|sha256:bcdb77d61772b474|anesthetic concentration (chloral hydrate)|Sprague-Dawley rats|||adult male|4|%||
5|452|MATERIALS AND METHODS|Animal tissues, paragraph 1|sha256:bcdb77d61772b474|anesthetic dose (chloral hydrate, i.p.)|Sprague-Dawley rats|||adult male|10|ml/kg||
6|452|MATERIALS AND METHODS|Animal tissues, paragraph 1|sha256:bcdb77d61772b474|perfusion volume (warm phosphate-buffered saline)|Sprague-Dawley rats|||adult male|30|ml||
7|452|MATERIALS AND METHODS|Animal tissues, paragraph 1|sha256:bcdb77d61772b474|perfusion volume (cold buffered fixative)|Sprague-Dawley rats|||adult male|100|ml||
8|452|MATERIALS AND METHODS|Animal tissues, paragraph 1|sha256:bcdb77d61772b474|fixative concentration (paraformaldehyde)|Sprague-Dawley rats|||adult male|4|%||
9|452|MATERIALS AND METHODS|Animal tissues, paragraph 1|sha256:fb075c73d0a550e4|postfixation duration (immersion)|Sprague-Dawley rats|brain||adult male|1|hour||
10|452|MATERIALS AND METHODS|Animal tissues, paragraph 1|sha256:fb075c73d0a550e4|cryoprotectant concentration (sucrose)|Sprague-Dawley rats|brain||adult male|4-30|%|range (increasing)|
11|452|MATERIALS AND METHODS|Animal tissues, paragraph 2|sha256:b1d9a2d413f623cb|number of animals|macaques|EC||adult male and female|six|macaques|count|
12|452|MATERIALS AND METHODS|Animal tissues, paragraph 2|sha256:b1d9a2d413f623cb|number of animals|Macaca fascicularis|EC||adult|two|animals|count|
13|452|MATERIALS AND METHODS|Animal tissues, paragraph 2|sha256:b1d9a2d413f623cb|number of animals|M. radiata|EC||adult|two|animals|count|
14|452|MATERIALS AND METHODS|Animal tissues, paragraph 2|sha256:b1d9a2d413f623cb|number of animals|M. mulatta|EC||adult|two|animals|count|
15|452|MATERIALS AND METHODS|Animal tissues, paragraph 2|sha256:b1d9a2d413f623cb|body weight|macaques|||adult male and female|2.7-6.7|kg|range|
16|452|MATERIALS AND METHODS|Animal tissues, paragraph 2|sha256:b87351a8869d71b2|anesthetic dose (ketamine, i.m.)|macaques|||adult|20|mg/kg||
17|452|MATERIALS AND METHODS|Animal tissues, paragraph 2|sha256:b87351a8869d71b2|anesthetic dose (sodium pentobarbital, i.v.)|macaques|||adult|30|mg/kg|plus 30 mg/kg i.p.|
18|452|MATERIALS AND METHODS|Animal tissues, paragraph 2|sha256:b87351a8869d71b2|anesthetic dose (sodium pentobarbital, i.p., in addition to i.v.)|macaques|||adult|30|mg/kg||
19|452|MATERIALS AND METHODS|Animal tissues, paragraph 2|sha256:b87351a8869d71b2|anesthetic dose (sodium pentobarbital, i.v., alternative regimen)|macaques|||adult|65|mg/kg|or|
20|452|MATERIALS AND METHODS|Animal tissues, paragraph 2|sha256:84de752dde42e3ea|fixation duration (immersion)|macaques|EC blocks||adult|4-6|hours|range|
21|452|MATERIALS AND METHODS|Animal tissues, paragraph 2|sha256:84de752dde42e3ea|fixative concentration (paraformaldehyde)|macaques|EC blocks||adult|4|%||
22|452|MATERIALS AND METHODS|Human tissue|sha256:b6fd3095c54cdfe9|postmortem interval before fixation|human|EC||all specimens|12-24|hours|range|
23|452|MATERIALS AND METHODS|Human tissue|sha256:06344d2453b1f987|number of hemispheres|human|EC||all specimens|six|hemispheres|count|
24|452|MATERIALS AND METHODS|Human tissue|sha256:06344d2453b1f987|number of individuals|human|EC||all specimens|four|individuals|count|
25|452|MATERIALS AND METHODS|Human tissue|sha256:06344d2453b1f987|age (youngest)|human|||all specimens|3|days|range low|
26|452|MATERIALS AND METHODS|Human tissue|sha256:06344d2453b1f987|age (oldest)|human|||all specimens|80|years|range high|
27|452|MATERIALS AND METHODS|Histology|sha256:b2f8331f97551b14|section thickness|rat|EC|||30|µm||
28|452|MATERIALS AND METHODS|Histology|sha256:b2f8331f97551b14|section thickness|monkey|EC|||30-40|µm|range|
29|452|MATERIALS AND METHODS|Histology|sha256:b2f8331f97551b14|section thickness|human|EC|||40-60|µm|range|
30|452|MATERIALS AND METHODS|Histology|sha256:7943daa1120ee0be|antibody dilution (anti-CO), most concentrated|all species||||1000|dilution factor (1:x)|range low|
31|452|MATERIALS AND METHODS|Histology|sha256:7943daa1120ee0be|antibody dilution (anti-CO), most dilute|all species||||4000|dilution factor (1:x)|range high|
32|453|RESULTS: Cytochrome oxidase in the human entorhinal cortex|paragraph 1|sha256:c158e204a2fb88a4|age of youngest specimen|human|EC||3-day-old|3|days|restatement of METHODS|
33|453|RESULTS: human EC, Laminar and field CO reactivity|paragraph 1|sha256:ce769f0a71e0f67a|number of EC fields (nomenclature)|human|EC|||seven|fields|count|Amaral et al., '87
34|453|RESULTS: human EC, Laminar and field CO reactivity|paragraph 1|sha256:22a217b789a5ad76|number of EC fields visible in Figure 1|human|EC|||Five|fields|count|
35|455|RESULTS: human EC, Tangential sections|paragraph 2|sha256:d7c44ab84dcf949e|CO island diameter|human|EC|I-II|adult|200-800|µm|range (mostly)|
36|455|RESULTS: human EC, Tangential sections|paragraph 3|sha256:e49ac1701808a849|number of CO island groups|human|EC|I-II|adult|Two|groups|count|
37|459|RESULTS: human EC, Tangential sections|paragraph 1|sha256:07a923434b27c72d|number of dark spots on the intact EC surface (one hemisphere, Fig. 3A)|human|EC surface||adult|247|dark spots|count (probable underestimate)|
38|459|RESULTS: human EC, Tangential sections|paragraph 1|sha256:07a923434b27c72d|number of CO islands (one hemisphere, Fig. 3B)|human|EC|I-II|adult|224|CO islands|count (probable underestimate)|
39|459|RESULTS: Cytochrome oxidase in the monkey entorhinal cortex|paragraph 1|sha256:517d72d0b84b5983|number of macaque species|macaques|EC||adult|three|species|count|
]-"

to_grid <- function(txt, ncol) {
  g <- do.call(rbind, lapply(strsplit(trimws(txt), "\n", fixed = TRUE)[[1]], function(line) {
    x <- trimws(strsplit(line, "|", fixed = TRUE)[[1]])
    length(x) <- ncol
    x
  }))
  g[is.na(g)] <- ""
  g
}

freeze <- function(grid, file) {
  if (file.exists(file)) {
    old <- as.matrix(read.csv(file, header = FALSE, colClasses = "character",
                              na.strings = character(0), check.names = FALSE,
                              encoding = "UTF-8"))
    dimnames(old) <- NULL
    new <- grid; dimnames(new) <- NULL
    if (!identical(dim(old), dim(new)) || !identical(old, new))
      stop(basename(file), ": the frozen snapshot on disk differs from the block in this ",
           "script. Refusing to overwrite. Reconcile the difference against the PDF and ",
           "move the superseded file to archive/ before re-running.", call. = FALSE)
    message(basename(file), ": frozen snapshot already on disk and identical; nothing written.")
  } else {
    write.table(grid, file, sep = ",", row.names = FALSE, col.names = FALSE,
                qmethod = "double", fileEncoding = "UTF-8")
    message(basename(file), ": wrote ", nrow(grid), " rows x ", ncol(grid), " cols")
  }
}

grid_tx <- to_grid(printed_text, 14L)

stopifnot(nrow(grid_tx) == 40L)                      # header + 39 rows
stopifnot(identical(grid_tx[-1, 1], as.character(1:39)))
stopifnot(identical(grid_tx[1, 1], "text_row"))

freeze(grid_tx, file.path(folder, paste0(item_name, "_snapshot.csv")))
