# WongRiley_etal_1993_Text_snapshot.R ---------------------------------------
#
# Builds the frozen, CONSTRUCTED snapshot of Wong-Riley, Hevner, Cutlan,
# Earnest, Egan, Frost & Nguyen (1993) "Cytochrome oxidase in the human visual
# cortex: Distribution in the developing and the adult brain", Visual
# Neuroscience 10: 41-58, doi 10.1017/S0952523800003217.
#
#   WongRiley_etal_1993_Text_snapshot.csv   values printed only in running text:
#                                           MATERIALS AND METHODS (p. 42),
#                                           RESULTS (pp. 42, 44, 45, 47, 49) and
#                                           DISCUSSION "Supragranular puffs" (p. 56)
#
# The paper prints NO numbered table and NO densitometric plot (all 18 PDF pages
# were inspected as images: Figs. 1-6, 8, 9, 11 are photomicrographs; Figs. 7
# and 10 are stippled schematics with no axis). The optical-densitometry result
# (layer IVc-alpha vs IVc-beta) is printed only as percent differences with P values.
#
# The source is a scanned journal PDF whose OCR text layer garbles Greek letters
# (alpha/beta subscripts dropped or shown as "a"/"^"/"0"), micro signs ("/xm",
# "fim", "pm") and some digits ("1.'4"). Words were cross-read from the text
# layer; every NUMBER below was read from 220-dpi page renders
# (__HOWTO_make_a_snapshot.md method 5, the Kennedy_etal_1978_Text pattern).
# This script writes the frozen file and refuses to overwrite a frozen copy that
# differs; the build script READS it. No cleaning happens here.
#
# Fidelity decisions:
#  * One snapshot row per printed value LEXEME, with page, section, location,
#    the sentence it comes from (quoted; Greek subscripts written IVcα / IVcβ,
#    micro sign written µm), the quantity, region, layer, age group as printed.
#    A printed RANGE ("2.1-2.5 mm") is ONE lexeme and ONE row (value_printed
#    keeps the hyphenated range; the build script parses low/high). A printed
#    range plus a printed mean ("300-380 µm, with a mean of 340 µm") gives TWO
#    rows (range, mean). "~" and "approximately" are kept in stat_as_printed.
#  * Values the paper cites from other work keep the printed author-year in
#    cited_ref; the Discussion restatements of this paper's own values are kept
#    as rows (the build script flags them as restatements).
#  * P values are kept in significance_as_printed, not as separate rows.
#  * Legibility: p. 44 "approximately 1.'4-1.7 mm thick" — the render shows a
#    stray mark between "1." and "4"; read as 1.4-1.7 (consistent with the
#    4-month 2.35 mm and adult 2.1-2.5 mm). Flagged in the build script note.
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
text_row|page|section|location|passage_as_printed|quantity|region_as_printed|layer_as_printed|age_group_as_printed|value_printed|units_printed|stat_as_printed|significance_as_printed|cited_ref
1|42|MATERIALS AND METHODS|left column, paragraph 1|sha256:d82ed56bbede3b28|fixation duration|visual cortices|||4-6|h|range||
2|42|MATERIALS AND METHODS|right column, paragraph 1|sha256:d3f15c0d9f146e71|section thickness|visual cortices|||40-50|µm|range||
3|42|MATERIALS AND METHODS|right column, paragraph 2|sha256:5c3448a8f6b0fbf4|densitometry measuring spot|striate cortex|IVcα and IVcβ|newborn, 4-month, and adult|50|µm|||
4|42|MATERIALS AND METHODS|right column, paragraph 2|sha256:5c3448a8f6b0fbf4|densitometry readings per region of interest|striate cortex|IVcα and IVcβ|newborn, 4-month, and adult|50|readings|minimum||
5|42|MATERIALS AND METHODS|right column, paragraph 2|sha256:ac53e3a2503a0a8f|measurements per densitometry reading|striate cortex|IVcα and IVcβ|newborn, 4-month, and adult|15|measurements|mean of||
6|42|MATERIALS AND METHODS|right column, paragraph 2|sha256:3f3a782c60dac516|significance threshold|||  |0.01|P value|threshold (or less)||
7|42|MATERIALS AND METHODS|right column, paragraph 3|sha256:5bf3110b5c358e01|postmortem period preceding fixation|||all specimens|6-24|h|range||
8|42|MATERIALS AND METHODS|right column, paragraph 3|sha256:ee3dd6969d81321e|specimen collection period|||all specimens|5|years|||
9|42|MATERIALS AND METHODS|right column, paragraph 3|sha256:f851df4c6c454ed1|number of brains|brains||adults|24|adults|count||
10|42|MATERIALS AND METHODS|right column, paragraph 3|sha256:f851df4c6c454ed1|age|brains||adults|29-84|years of age|range||
11|42|MATERIALS AND METHODS|right column, paragraph 3|sha256:f851df4c6c454ed1|age|brains||fetus|26|weeks gestation|||
12|42|MATERIALS AND METHODS|right column, paragraph 3|sha256:f851df4c6c454ed1|number of brains|brains||newborns|two|newborns|count||
13|42|MATERIALS AND METHODS|right column, paragraph 3|sha256:f851df4c6c454ed1|age|brains||infant|24|days|||
14|42|MATERIALS AND METHODS|right column, paragraph 3|sha256:f851df4c6c454ed1|age|brains||infant|4|months|||
15|42|RESULTS: Prenatal development|right column|sha256:67dfcf70b3cb0847|thickness|occipital lobe|cortical plate|26 weeks of gestation|1|mm|about||
16|42|RESULTS: Prenatal development|right column|sha256:67dfcf70b3cb0847|thickness|occipital lobe|marginal zone|26 weeks of gestation|0.3|mm|||
17|42|RESULTS: Prenatal development|right column|sha256:17e95d5f106e8c1e|thickness of cell-dense zone (Nissl)|occipital lobe|cortical plate, upper (zone S; future lamina II)|26 weeks of gestation|0.1|mm|||
18|42|RESULTS: Prenatal development|right column|sha256:17e95d5f106e8c1e|thickness of cell-dense zone (Nissl)|occipital lobe|cortical plate, mid (zone P; future lamina IV)|26 weeks of gestation|0.25|mm|||
19|42|RESULTS: Prenatal development|right column|sha256:17e95d5f106e8c1e|thickness of cell zone (Nissl)|occipital lobe|cortical plate, lower (future lamina VI)|26 weeks of gestation|0.2|mm|||
20|42|RESULTS: Prenatal development|right column|sha256:a9dc3718c730c31e|distance above cortical plate|occipital lobe|marginal zone, thin band of cells|26 weeks of gestation|0.05|mm|about||
21|44|RESULTS: Neonatal visual cortex|left column|sha256:0f464e0b37da28c4|cortical thickness|primary visual cortex|all layers|at birth|1.4-1.7|mm|approximately; range||
22|44|RESULTS: Neonatal visual cortex|left column|sha256:224d4049da31b42e|laminar thickness (Nissl)|primary visual cortex|I|at birth|0.16-0.2|mm|range||
23|44|RESULTS: Neonatal visual cortex|left column|sha256:bdecee512614a046|thickness of cell-aggregated border (Nissl)|primary visual cortex|II, top border|at birth|0.05|mm|||
24|44|RESULTS: Neonatal visual cortex|left column|sha256:0067ee40e484f0c5|thickness of densely packed part (Nissl)|primary visual cortex|IVc, lower part|at birth|0.2|mm|||
25|44|RESULTS: Neonatal visual cortex|left column|sha256:799573963fa8df32|laminar thickness (Nissl)|primary visual cortex|VI|at birth|0.24-0.37|mm|range||
26|44|RESULTS: Neonatal visual cortex|left column|sha256:7466c7a351b99748|laminar width (CO band)|primary visual cortex|IVc|at birth|0.4|mm|||
27|44|RESULTS: Neonatal visual cortex|left column|sha256:d5234a73be9c1ed6|CO optical density difference, IVcβ proper relative to IVcα|primary visual cortex|IVcβ proper vs IVcα|at birth|7|% lower|difference|P < 0.01|
28|44|RESULTS: Neonatal visual cortex|left column|sha256:62f5734773175925|age|primary visual cortex||neonatal case 1|2|days|||
29|44|RESULTS: Neonatal visual cortex|left column|sha256:62f5734773175925|age|primary visual cortex||neonatal case 2|3|days|||
30|44|RESULTS: Neonatal visual cortex|left column|sha256:409ed71a4854c82a|age at which puffs are identified (monkey)|striate cortex (monkey)|supragranular puffs|prenatal (monkey)|3-3.5|weeks before birth|about; range||Horton, 1984; Wong-Riley et al., 1988
31|44|RESULTS: Postnatal visual cortex|right column|sha256:7afbd59d090701d8|puff diameter|primary visual cortex|supragranular puffs|postnatal day 24|200-350|µm|mean being about; range||
32|44|RESULTS: Postnatal visual cortex|right column|sha256:7afbd59d090701d8|puff center-to-center spacing|primary visual cortex|supragranular puffs|postnatal day 24|400-600|µm|about; range||
33|44|RESULTS: Postnatal visual cortex|right column|sha256:0c06101c8a1f242a|puff density|primary visual cortex|supragranular puffs|postnatal day 24|2|puffs/mm2|average||
34|44|RESULTS: Postnatal visual cortex|right column|sha256:c5d045aa4e202222|cortical thickness|primary visual cortex|all layers|fourth postnatal month|2.35|mm|approximately||
35|44|RESULTS: Postnatal visual cortex|right column|sha256:f2ebe811059ca1f3|laminar thickness|primary visual cortex|I|fourth postnatal month|0.15|mm|||
36|44|RESULTS: Postnatal visual cortex|right column|sha256:a20d02e1cecf85d9|laminar thickness|primary visual cortex|IVc|fourth postnatal month|0.51|mm|||
37|44|RESULTS: Postnatal visual cortex|right column|sha256:a20d02e1cecf85d9|CO optical density difference, IVcα relative to IVcβ|primary visual cortex|IVcα vs IVcβ|fourth postnatal month|10|% lower|difference|P < 0.01|
38|44|RESULTS: Postnatal visual cortex|right column|sha256:e6fd6d56958ab4b1|laminar width|primary visual cortex|IVcβ|fourth postnatal month|0.29|mm|approximately||
39|44|RESULTS: Postnatal visual cortex|right column|sha256:e6fd6d56958ab4b1|laminar width|primary visual cortex|IVcα|fourth postnatal month|0.21|mm|approximately||
40|44|RESULTS: Postnatal visual cortex|right column|sha256:467ca2a0ea346f9b|laminar thickness|primary visual cortex|IVb|fourth postnatal month|0.19|mm|||
41|44|RESULTS: Postnatal visual cortex|right column|sha256:d19913a6423912ba|laminar thickness|primary visual cortex|V|fourth postnatal month|0.33|mm|||
42|44|RESULTS: Postnatal visual cortex|right column|sha256:d19913a6423912ba|laminar thickness|primary visual cortex|VI|fourth postnatal month|0.51|mm|||
43|44|RESULTS: Postnatal visual cortex|right column|sha256:1f50bb448c5fe603|puff cross-sectional diameter|primary visual cortex|supragranular puffs|fourth postnatal month|320-440|µm|range||
44|44|RESULTS: Adult primary visual cortex (area 17)|right column|sha256:f5b62f91770fa0f7|cortical thickness|striate cortex (area 17)|all layers|adult|2.1-2.5|mm|approximately; range||
45|44|RESULTS: Adult primary visual cortex (area 17)|right column|sha256:6b371c46e8e68d6b|laminar thickness|striate cortex (area 17)|I|adult|0.2|mm|approximately||
46|44|RESULTS: Adult primary visual cortex (area 17)|right column|sha256:2c33de204d21981b|laminar thickness|striate cortex (area 17)|II/III|adult|0.75-0.77|mm|range||
47|45|RESULTS: Adult primary visual cortex (area 17)|right column|sha256:3d8896b419ff5f65|puff diameter (tangential)|striate cortex (area 17)|supragranular puffs|adult|300-380|µm|range||
48|45|RESULTS: Adult primary visual cortex (area 17)|right column|sha256:3d8896b419ff5f65|puff diameter (tangential)|striate cortex (area 17)|supragranular puffs|adult|340|µm|mean||
49|45|RESULTS: Adult primary visual cortex (area 17)|right column|sha256:b50f83a3dc1d1b9d|puff width (cross section)|striate cortex (area 17)|supragranular puffs|adult|320|µm|approximately||
50|45|RESULTS: Adult primary visual cortex (area 17)|right column|sha256:b50f83a3dc1d1b9d|puff height (cross section)|striate cortex (area 17)|supragranular puffs|adult|450|µm|approximately; or more||
51|45|RESULTS: Adult primary visual cortex (area 17)|right column|sha256:b50f83a3dc1d1b9d|puff height (cross section)|striate cortex (area 17)|supragranular puffs|adult|550|µm|up to||
52|45|RESULTS: Adult primary visual cortex (area 17)|right column|sha256:82e4c56339b1f8f8|puff density|striate cortex (area 17)|supragranular puffs|adult|2.0-3.0|puffs/mm2|range||
53|45|RESULTS: Adult primary visual cortex (area 17)|right column|sha256:82e4c56339b1f8f8|puff density|striate cortex (area 17)|supragranular puffs|adult|2.35|puffs/mm2|mean||
54|45|RESULTS: Adult primary visual cortex (area 17)|right column|sha256:3a2809bb1621909e|puff center-to-center spacing within rows|striate cortex (area 17)|supragranular puffs|adult|0.5-0.8|mm|range||
55|45|RESULTS: Adult primary visual cortex (area 17)|right column|sha256:3a2809bb1621909e|puff center-to-center spacing within rows|striate cortex (area 17)|supragranular puffs|adult|0.65|mm|mean||
56|45|RESULTS: Adult primary visual cortex (area 17)|right column|sha256:3a2809bb1621909e|puff spacing between rows|striate cortex (area 17)|supragranular puffs|adult|0.65-1.05|mm|range||
57|45|RESULTS: Adult primary visual cortex (area 17)|right column|sha256:3a2809bb1621909e|puff spacing between rows|striate cortex (area 17)|supragranular puffs|adult|0.8|mm|mean||
58|45|RESULTS: Adult primary visual cortex (area 17)|right column|sha256:552cce3cceb22a8c|laminar thickness|striate cortex (area 17)|IVb|adult|0.11-0.16|mm|range||
59|45|RESULTS: Adult primary visual cortex (area 17)|right column|sha256:e8e19925e02e88d7|laminar thickness|striate cortex (area 17)|IVcα|adult|0.21-0.27|mm|range||
60|45|RESULTS: Adult primary visual cortex (area 17)|right column|sha256:e8e19925e02e88d7|laminar thickness|striate cortex (area 17)|IVcβ|adult|0.3-0.35|mm|range||
61|45|RESULTS: Adult primary visual cortex (area 17)|right column|sha256:06bcfeb26b2311eb|CO optical density difference, IVcα relative to IVcβ|striate cortex (area 17)|IVcα vs IVcβ|adult|5-14|% lower|range across cases|P < 0.01 in every case|
62|45|RESULTS: Adult primary visual cortex (area 17)|right column|sha256:cafd7a3dc27dea34|laminar thickness|striate cortex (area 17)|V|adult|0.16-0.24|mm|range||
63|45|RESULTS: Adult primary visual cortex (area 17)|right column|sha256:cafd7a3dc27dea34|laminar thickness|striate cortex (area 17)|VI|adult|0.3-0.48|mm|range||
64|47|RESULTS: The second visual cortical area (V2)|left column|sha256:6ba9bcc773b0b191|CO-rich globular zone dimension|V2|III to mid IV|at birth|700-1100|µm|range||
65|47|RESULTS: The second visual cortical area (V2)|right column|sha256:b884c261344a3b8b|CO-rich globular zone diameter|V2|lower II to mid IV|adult|580-1400|µm|range||
66|47|RESULTS: The second visual cortical area (V2)|right column|sha256:b884c261344a3b8b|center-to-center spacing between stripes|V2|lower II to mid IV|adult|1500-2300|µm|range||
67|49|RESULTS: The second visual cortical area (V2)|left column (sentence continued from p. 47)|sha256:b884c261344a3b8b|center-to-center spacing within stripes|V2|lower II to mid IV|adult|850-1850|µm|range||
68|49|RESULTS: Comparison of striate and extrastriate cortical areas|left column|sha256:de078d731ed8dc9d|extent of stripe-like pattern beyond V1/V2 border|V2||adult|1.4|cm|at least||
69|49|RESULTS: Comparison of striate and extrastriate cortical areas|right column|sha256:9c6f695fbe57aefc|extent of globular pattern beyond V1/V2 border|V2||adult|2.5|cm|up to||
70|49|RESULTS: Comparison of striate and extrastriate cortical areas|right column|sha256:ca011afb9914cccc|width of V2|V2||adult|1.5-2.5|cm|range; or more||
71|56|DISCUSSION: Supragranular puffs|left column|sha256:cf631e555ef44acd|puff diameter (squirrel monkey)|striate cortex (squirrel monkey)|supragranular puffs|adult|210|µm|||Carroll & Wong-Riley, 1984
72|56|DISCUSSION: Supragranular puffs|left column|sha256:cf631e555ef44acd|puff width (macaque monkey)|striate cortex (macaque monkey)|supragranular puffs|adult|262|µm|~||Wong-Riley & Carroll, 1984b
73|56|DISCUSSION: Supragranular puffs|left column|sha256:cf631e555ef44acd|puff height (macaque monkey)|striate cortex (macaque monkey)|supragranular puffs|adult|377|µm|||Wong-Riley & Carroll, 1984b
74|56|DISCUSSION: Supragranular puffs|left column|sha256:cf631e555ef44acd|puff width (man)|striate cortex (man)|supragranular puffs|adult|320|µm|~||
75|56|DISCUSSION: Supragranular puffs|left column|sha256:cf631e555ef44acd|puff height (man)|striate cortex (man)|supragranular puffs|adult|450|µm|||
76|56|DISCUSSION: Supragranular puffs|left column|sha256:1b6eb4d846ac9b8a|puff center-to-center spacing within rows (macaque)|striate cortex (macaque)|supragranular puffs|adult|450|µm|||
77|56|DISCUSSION: Supragranular puffs|left column|sha256:1b6eb4d846ac9b8a|puff spacing between rows (macaque)|striate cortex (macaque)|supragranular puffs|adult|350|µm|||
78|56|DISCUSSION: Supragranular puffs|left column|sha256:1689e121dc13fc62|puff center-to-center spacing within rows (man)|striate cortex (man)|supragranular puffs|adult|650|µm|||
79|56|DISCUSSION: Supragranular puffs|left column|sha256:1689e121dc13fc62|puff spacing between rows (man)|striate cortex (man)|supragranular puffs|adult|800|µm|||
80|56|DISCUSSION: Supragranular puffs|left column|sha256:2789968ce3b024da|puff density (macaque)|primary visual cortex (macaque)|supragranular puffs|adult|5.1|puffs/mm2|reported||Horton, 1984; Purves & LaMantia, 1990
81|56|DISCUSSION: Supragranular puffs|left column|sha256:2789968ce3b024da|puff density (macaque)|primary visual cortex (macaque)|supragranular puffs|adult|6.08|puffs/mm2|our own unpublished datum||
82|56|DISCUSSION: Supragranular puffs|left column|sha256:2789968ce3b024da|puff density (macaque, theoretical)|primary visual cortex (macaque)|supragranular puffs|adult|6.56|puffs/mm2|theoretical value||Schein & de Monasterio, 1987
83|56|DISCUSSION: Supragranular puffs|left column|sha256:2789968ce3b024da|puff density (man)|primary visual cortex (man)|supragranular puffs|adult|2-3|puffs/mm2|range||
84|56|DISCUSSION: Supragranular puffs|left column|sha256:2789968ce3b024da|puff density (man)|primary visual cortex (man)|supragranular puffs|adult|1.25-1.67|puffs/mm2|range; reported||Horton & Hedley-Whyte, 1984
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

grid_tx <- to_grid(printed_text, 14L)

stopifnot(nrow(grid_tx) == 85L)                      # header + 84 printed values
stopifnot(identical(grid_tx[-1, 1], as.character(1:84)))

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
