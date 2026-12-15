# Hevner_etal_1995_Text_snapshot.R ----------------------------------------------
#
# Builds the frozen, CONSTRUCTED snapshot of the numeric values printed in the
# RUNNING TEXT of Hevner R. F., Liu S. & Wong-Riley M. T. T. (1995) "A metabolic
# map of cytochrome oxidase in the rat brain: histochemical, densitometric and
# biochemical studies", Neuroscience 65(2): 313-342.
#
#   Hevner_etal_1995_Text_snapshot.csv   one row per printed value: Abstract (p. 313),
#                                        EXPERIMENTAL PROCEDURES (p. 314), RESULTS
#                                        (pp. 335-338) and DISCUSSION (pp. 339-341)
#
# The paper prints no table. Values that exist only as bars are in the sibling
# items Hevner_etal_1995_Figure31 / _Figure32; this item holds every number the
# prose prints (results, sample descriptors, ratio statements, regression
# coefficients and values the paper CITES from other work, with the printed
# reference number in cited_ref). Method parameters (aperture diameters, section
# thickness, doses, buffer concentrations, magnifications, scale bars, P
# thresholds) are deliberately NOT rows; see the README.
#
# The PDF is a scanned journal article whose OCR text layer renders +/- as "___",
# "_+" or "-I-" and drops some digits, so the sentences below were cross-read
# against 300-dpi renders of the page images (every numeral, +/- sign and
# decimal checked on the image), then typed as a verbatim printed-layout block.
# HOWTO method 5 (hand transcription), the Kennedy_etal_1978_Text pattern. This
# script writes the frozen file and refuses to overwrite a frozen copy that
# differs; the build script READS it. No cleaning happens here.
#
# Fidelity decisions:
#  * One row per printed value. A sentence with two values gives two rows that
#    quote the same sentence. A printed range ("eight- to 12-fold", "300-400 g")
#    is ONE row with the range kept verbatim in value_printed; the build script
#    parses value_low / value_high.
#  * dispersion_type_as_printed records what the sentence itself says; when the
#    type is stated once for a clause and the next value inherits it, that is
#    written as "(inherits ...)".
#  * Restatements of an earlier value are kept as rows (the build marks them).
#
# Transcribed by an AI assistant (Claude) on 2026-11-18 from page renders.
# -----------------------------------------------------------------------------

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

printed_text <- "
text_row|page|location|passage_as_printed|value_printed|dispersion_printed|dispersion_type_as_printed|units_printed|quantity|structure_or_subjects_as_printed|n_as_printed|cited_ref
1|313|Abstract|sha256:d1154fa93ad18b30|eight- to 12-fold|||fold|ratio of gray-matter to white-matter CO activity|gray matter vs white matter||
2|313|Abstract|sha256:97a6096771989eed|nearly a two-fold|||fold|range of CO staining optical density across neuron types|11 neuron types||
3|313|Abstract|sha256:159dff067a5d1c66|about three-fold|||fold|ratio of gray-matter to white-matter 2-deoxyglucose uptake|gray matter vs white matter||Sokoloff L. et al. (1977) [30]
4|313|Abstract|sha256:159dff067a5d1c66|about eight- to 12-fold|||fold|ratio of gray-matter to white-matter CO activity|gray matter vs white matter||
5|314|EXPERIMENTAL PROCEDURES, Animals|sha256:5b6fc008b2073c9b|21|||rats|number of animals, whole study|adult albino rats|21|
6|314|EXPERIMENTAL PROCEDURES, Animals|sha256:5b6fc008b2073c9b|seven|||rats|number of animals, histochemistry|male, Sprague-Dawley|7|
7|314|EXPERIMENTAL PROCEDURES, Animals|sha256:5b6fc008b2073c9b|300-400|||g|body weight range, histochemistry animals|male, Sprague-Dawley|7|
8|314|EXPERIMENTAL PROCEDURES, Animals|sha256:5b6fc008b2073c9b|14|||rats|number of animals, biochemistry|male and female, Sprague-Dawley and Munich-Wistar strains|14|
9|314|EXPERIMENTAL PROCEDURES, Animals|sha256:5b6fc008b2073c9b|220-440|||g|body weight range, biochemistry animals|male and female, Sprague-Dawley and Munich-Wistar strains|14|
10|314|EXPERIMENTAL PROCEDURES, Regional densitometry|sha256:e4c02ea8b8a99dbe|n = 6|||rats|number of animals, regional densitometry|most regions|6|
11|314|EXPERIMENTAL PROCEDURES, Regional densitometry|sha256:e4c02ea8b8a99dbe|n = 4|||rats|number of animals, regional densitometry|visual cortex|4|
12|314|EXPERIMENTAL PROCEDURES, Cellular densitometry|sha256:a4b91b8f6ceaaa0f|n = 5|||rats|number of animals, cellular densitometry|each cell type|5|
13|314|EXPERIMENTAL PROCEDURES, Preparation of brain tissue homogenates|sha256:05add53793ab7a0c|n = 6|||rats|number of animals, whole-brain homogenates|whole brain|6|
14|314|EXPERIMENTAL PROCEDURES, Preparation of brain tissue homogenates|sha256:05add53793ab7a0c|n = 8|||rats|number of animals, regionally dissected brains|brain regions|8|
15|335|RESULTS, Whole brain cytochrome oxidase assays|sha256:1cc4ce0d168f13b5|n = 6|||rats|number of animals, whole-brain assays|whole adult rat brain|6|
16|335|RESULTS, Whole brain cytochrome oxidase assays|sha256:f3ef06f7e6e7648d|1.69|0.14|mean ± S.D.|g|brain weight|whole adult rat brain|6|
17|335|RESULTS, Whole brain cytochrome oxidase assays|sha256:f3ef06f7e6e7648d|about 9|||% of wet weight|protein content|whole adult rat brain|6|
18|335|RESULTS, Whole brain cytochrome oxidase assays|sha256:f3ef06f7e6e7648d|89.9|6.4|(inherits mean ± S.D. from the first clause)|mg protein/g tissue|protein content|whole adult rat brain|6|
19|335|RESULTS, Whole brain cytochrome oxidase assays|sha256:cd106ca3af4b6911|158|12|(not stated in this sentence; the preceding sentence gives mean ± S.D.)|mU/mg tissue (wet weight)|CO activity content|whole adult rat brain|6|
20|335|RESULTS, Whole brain cytochrome oxidase assays|sha256:cd106ca3af4b6911|1760|100|(not stated in this sentence; the preceding sentence gives mean ± S.D.)|mU/mg protein|CO specific activity|whole adult rat brain|6|
21|335|RESULTS, Whole brain cytochrome oxidase assays|sha256:ae4fca5aed262ad9|479|||s-1|CO molecular activity (turnover number), calculated|rat brain enzyme||
22|335|RESULTS, Whole brain cytochrome oxidase assays|sha256:ae4fca5aed262ad9|5.5|||nmol cytochrome aa3/g tissue|cytochrome aa3 content|adult rat brain||3
23|335|RESULTS, Regional cytochrome oxidase assays|sha256:248e41736fc23612|11|||regions|number of regions assayed biochemically|eight gray matter structures and three white matter structures||
24|336|RESULTS, Regional cytochrome oxidase assays|sha256:926880e6316dd19f|about 10- to 12-fold|||fold|ratio of gray-matter to white-matter CO activity content (by wet weight)|gray matter vs white matter||
25|336|RESULTS, Regional cytochrome oxidase assays|sha256:926880e6316dd19f|about eight- to 10-fold|||fold|ratio of gray-matter to white-matter CO specific activity (by protein)|gray matter vs white matter||
26|336|RESULTS, Regional cytochrome oxidase assays|sha256:81f20ef5d4eeb6db|157|17|mean ± S.E.M.|mU/mg tissue|CO activity content|cerebellar cortex||
27|336|RESULTS, Regional cytochrome oxidase assays|sha256:81f20ef5d4eeb6db|1760|150|(inherits mean ± S.E.M. from the first clause)|mU/mg protein|CO specific activity|visual cortex||
28|337|RESULTS, Cytochrome oxidase densitometry, Regional analysis|sha256:8dd66aa238ea16f3|about four to five times|||fold|ratio of gray-matter to white-matter optical density of CO staining (625 µm aperture)|gray matter vs white matter||
29|337|RESULTS, Cytochrome oxidase densitometry, Regional analysis|sha256:e36df8a8692eb141|eight- to 12-fold|||fold|ratio of gray-matter to white-matter CO activity (biochemical)|gray matter vs white matter||
30|337|RESULTS, Cytochrome oxidase densitometry, Regional analysis|sha256:06114fa4bd4cd4a9|0.929|||r2|linear regression of optical density on CO activity content (by wet weight), 11 regions|regions of gray and white matter||
31|337|RESULTS, Cytochrome oxidase densitometry, Regional analysis|sha256:06114fa4bd4cd4a9|0.946|||r2|linear regression of optical density on CO specific activity, 11 regions|regions of gray and white matter||
32|337|RESULTS, Cytochrome oxidase densitometry, Cellular analysis|sha256:dea524c77d1aaca9|11|||neuron types|number of neuron types measured|perikarya of 11 different neuron types||
33|337|RESULTS, Cytochrome oxidase densitometry, Cellular analysis|sha256:d6908c0857c91d5f|almost a two-fold|||fold|range of CO staining optical density across neuron types|11 neuron types||
34|337|RESULTS, Cytochrome oxidase densitometry, Cellular analysis|sha256:ac395b60c4747854|78|||% higher|optical density of mesencephalic trigeminal neurons relative to dentate granule cells|neurons of the mesencephalic trigeminal nucleus vs dentate granule cells||
35|337|RESULTS, Cytochrome oxidase densitometry, Cellular analysis|sha256:904120d5f584565f|0.495|0.017|mean ± S.E.M.|optical density (arbitrary units)|optical density of CO staining in perikarya (2 µm aperture)|hippocampal CA3 pyramids||
36|337|RESULTS, Cytochrome oxidase densitometry, Cellular analysis|sha256:904120d5f584565f|0.357|0.005|(inherits mean ± S.E.M. from the first clause)|optical density (arbitrary units)|optical density of CO staining in perikarya (2 µm aperture)|CA1 pyramids||
37|338|RESULTS, Comparison of cytochrome oxidase and 2-deoxyglucose metabolism: linear regression analysis|sha256:4d17fb6ee0f4f027|Seven|||regions|number of regions in the CO vs 2-DG regression|regions of gray and white matter examined in both studies||
38|338|RESULTS, Comparison of cytochrome oxidase and 2-deoxyglucose metabolism: linear regression analysis|sha256:b7ccb44c493f6b54|0.32|||r2|linear regression of 2-DG glucose utilization (Sokoloff et al. 1977) on CO activity content (by tissue wet weight), 7 regions|regions of gray and white matter||30
39|338|RESULTS, Comparison of cytochrome oxidase and 2-deoxyglucose metabolism: linear regression analysis|sha256:b7ccb44c493f6b54|0.30|||r2|linear regression of 2-DG glucose utilization (Sokoloff et al. 1977) on CO specific activity, 7 regions|regions of gray and white matter||30
40|338|RESULTS, Comparison of cytochrome oxidase and 2-deoxyglucose metabolism: linear regression analysis|sha256:b7ccb44c493f6b54|0.27|||r2|linear regression of 2-DG glucose utilization (Sokoloff et al. 1977) on optical density of CO staining, 7 regions|regions of gray and white matter||30
41|338|RESULTS, Comparison of cytochrome oxidase and 2-deoxyglucose metabolism: linear regression analysis|sha256:e769627ef050a0b6|four-fold|||fold|range of regional 2-DG glucose utilization across gray matter regions (Sokoloff et al. 1977 data)|gray matter regions||30
42|339|DISCUSSION, Cytochrome oxidase and neuronal functional activity|sha256:6968a31e1b712a5f|~40-60|||% of brain ATP|share of brain ATP devoted to ion pumping by Na+,K+-ATPase|brain||10
43|339|DISCUSSION, Gray versus white matter|sha256:ba6f3008db1bd0d9|~eight- to 12-fold|||fold|ratio of gray-matter to white-matter CO activity (biochemical)|gray matter vs white matter||
44|339|DISCUSSION, Gray versus white matter|sha256:92a9c47dc6d9fe0f|approximately 10-fold|||fold|ratio of gray-matter to white-matter CO activity (Darriet et al. 1986)|gray matter vs white matter||7
45|340|DISCUSSION, Comparison of patterns observed by cytochrome oxidase and 2-deoxyglucose methods, Gray and white matter|sha256:abb730ba6a123f96|approximately three-fold|||fold|ratio of gray-matter to white-matter 2-deoxyglucose uptake|gray matter vs white matter||30
46|340|DISCUSSION, Comparison of patterns observed by cytochrome oxidase and 2-deoxyglucose methods, Gray and white matter|sha256:abb730ba6a123f96|about eight- to 12-fold|||fold|ratio of gray-matter to white-matter CO activity|gray matter vs white matter||
47|341|DISCUSSION, Gray matter regions|sha256:6947d0fa254c79bf|~3.5-fold|||fold|range of regional 2-DG metabolic activity across gray matter areas (Sokoloff et al. 1977 data)|gray matter areas||30
48|341|DISCUSSION, Gray matter regions|sha256:b2b1cd89dae6180f|approximately 10-fold|||fold|ratio of tissue area covered by the 625 µm vs the 200 µm densitometric aperture|densitometric apertures||
"

to_grid <- function(txt, ncol) {
  g <- do.call(rbind, lapply(strsplit(trimws(txt), "\n", fixed = TRUE)[[1]], function(line) {
    x <- strsplit(line, "|", fixed = TRUE)[[1]]
    length(x) <- ncol
    x
  }))
  g[is.na(g)] <- ""
  g
}

grid_tx <- to_grid(printed_text, 12L)
stopifnot(nrow(grid_tx) == 49L)       # header + 48 printed values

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

freeze(grid_tx, file.path(folder, paste0(item_name, "_snapshot.csv")))
