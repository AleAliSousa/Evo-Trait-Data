# Hevner_WongRiley_1992_OrdinalLaminar_snapshot.R -----------------------------
#
# Builds the frozen, CONSTRUCTED snapshot of Hevner & Wong-Riley (1992)
# "Entorhinal cortex of the human, monkey, and rat: Metabolic map as revealed
# by cytochrome oxidase", J Comp Neurol 326: 451-469, doi 10.1002/cne.903260310.
#
#   Hevner_WongRiley_1992_OrdinalLaminar_snapshot.csv
#       one row per printed QUALITATIVE statement about cytochrome-oxidase (CO)
#       reactivity of an entorhinal (EC) layer, laminar compartment (neuron
#       clusters, interstices, islands, bridges) or field, for human, monkey
#       (macaque) and rat: ABSTRACT p. 451; RESULTS pp. 453-461 (fields Eo, ER,
#       EI, Ec, ECL, ELr/ELc for human and monkey; EM and EL for rat; tangential
#       sections); figure legends (Figs. 2, 6, 9); DISCUSSION "Comparative
#       laminar and field analysis" pp. 463-467.
#
# The paper is QUALITATIVE: no densitometry, no table, no plot. Every row is an
# ORDINAL reading of the authors' own words (state_as_read = our coding of the
# printed adjective; printed_wording = the sentence or clause it comes from).
# The only numbers are the island diameter range (200-800 um), the island count
# (~200-250) and the Fig. 3 counts, which also live in Hevner_WongRiley_1992_Text.
# Preuss_etal_1999 statement-row convention (house precedent for ordinal data).
#
# Words were cross-read from the PDF text layer (two-column scan, OCR
# interleaves columns and garbles "II"/"III" as "I1"/"111"); the numbers and the
# laminar adjectives were checked on page renders of pp. 451, 452, 453, 455,
# 459 (__HOWTO_make_a_snapshot.md method 5). This script writes the frozen file
# and refuses to overwrite a frozen copy that differs; the build script READS
# it. No cleaning happens here.
#
# Fidelity decisions:
#  * Group statements ("in all three species", "monkey and human") are expanded
#    to one row per species named; the note says so.
#  * A sentence giving two states for two portions of a layer gives two rows
#    (e.g. ECL layer III: inner two-thirds dark, outermost one-third moderate).
#  * Relative statements ("less reactive than the neuron clusters") keep the
#    comparison target in comparison_target and get no absolute state.
#  * Printed "low-to-moderate" / "lightly or moderately" are coded
#    light-to-moderate; "high"/"CO-rich"/"specifically heightened" are coded
#    dark; the printed word is always kept in printed_wording.
#  * Roman numerals are written I, II, III, IV, V, VI; subdivisions as printed
#    (Vab, Vc, Va, Vb; lamina dissecans = layer IV).
#
# Transcribed by an AI assistant (Claude) on 2026-11-18 from the PDF text layer
# and page renders. Human visual check pending.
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
row|page|section|taxon_as_printed|taxon_in_methods|cortical_area|subfield|layer|compartment|condition|feature|state_as_read|comparison_target|value_low|value_high|unit|n_as_printed|printed_wording|evidence|note
1|451|ABSTRACT|human|human|entorhinal cortex|all fields|II-III|neuron clusters|adult (human: adult and 3-day-old)|CO reactivity|dark|||||4|sha256:d586e44ceea2aa0c|Abstract|group statement 'all three species' expanded to one row per species
2|451|ABSTRACT|human|human|entorhinal cortex|all fields|II-III|neuropil between clusters (interstices)|adult|CO reactivity|light-to-moderate|||||4|sha256:df3852537730cba2|Abstract|printed 'lightly or moderately'; coded light-to-moderate
3|451|ABSTRACT|monkey|macaques|entorhinal cortex|all fields|II-III|neuron clusters|adult (human: adult and 3-day-old)|CO reactivity|dark|||||6|sha256:d586e44ceea2aa0c|Abstract|group statement 'all three species' expanded to one row per species
4|451|ABSTRACT|monkey|macaques|entorhinal cortex|all fields|II-III|neuropil between clusters (interstices)|adult|CO reactivity|light-to-moderate|||||6|sha256:df3852537730cba2|Abstract|printed 'lightly or moderately'; coded light-to-moderate
5|451|ABSTRACT|rat|Sprague-Dawley rats|entorhinal cortex|all fields|II-III|neuron clusters|adult (human: adult and 3-day-old)|CO reactivity|dark|||||7|sha256:d586e44ceea2aa0c|Abstract|group statement 'all three species' expanded to one row per species
6|451|ABSTRACT|rat|Sprague-Dawley rats|entorhinal cortex|all fields|II-III|neuropil between clusters (interstices)|adult|CO reactivity|light-to-moderate|||||7|sha256:df3852537730cba2|Abstract|printed 'lightly or moderately'; coded light-to-moderate
7|451|ABSTRACT|human|human|entorhinal cortex|all fields|I and II|neuropil directly adjacent to neuron clusters|adult|CO reactivity|dark|||||4|sha256:2c13fbbd62a6033d|Abstract|'especially in the human'; the Results state that monkey layer I lacks such regions and that rat lacks columnar extensions into layer I
8|451|ABSTRACT|human|human|entorhinal cortex|all fields|I-II|CO-reactive islands (tangential)|adult|CO island / stripe pattern|present|||||4|sha256:8d9e9262fc5dedee|Abstract|
9|451|ABSTRACT|human|human|entorhinal cortex|all fields|II|CO-reactive islands (one hemisphere)|adult|number of CO-reactive layer II islands|value||200|250|islands|4|sha256:558abc428f940637|Abstract|printed with a tilde (approximately); also row in Hevner_WongRiley_1992_Text
10|451|ABSTRACT|human|human|entorhinal cortex|all fields|IV-VI|whole layer|adult|CO modularity|absent|||||4|sha256:13464429d08a739c|Abstract|group statement expanded to the three species
11|451|ABSTRACT|monkey|macaques|entorhinal cortex|all fields|IV-VI|whole layer|adult|CO modularity|absent|||||6|sha256:13464429d08a739c|Abstract|group statement expanded to the three species
12|451|ABSTRACT|rat|Sprague-Dawley rats|entorhinal cortex|all fields|IV-VI|whole layer|adult|CO modularity|absent|||||7|sha256:13464429d08a739c|Abstract|group statement expanded to the three species
13|453|RESULTS: Cytochrome oxidase in the human entorhinal cortex|human|human|entorhinal cortex|all fields|II and III|neuron clusters|adult|CO reactivity|dark|||||4|sha256:f49311cc6d552613|Results|
14|453|RESULTS: Cytochrome oxidase in the human entorhinal cortex|human|human|entorhinal cortex|all fields|II and III|neuropil vertically and horizontally adjacent to clusters|adult|CO reactivity|dark|||||4|sha256:a15526b831283603|Results|
15|453|RESULTS: Cytochrome oxidase in the human entorhinal cortex|human|human|entorhinal cortex|all fields|II and III|interstices|adult|CO reactivity|less reactive than|neuron clusters||||4|sha256:0b7f3847397fec09|Results|
16|453|RESULTS: human EC, field Eo (olfactory)|human|human|entorhinal cortex|Eo|I|whole layer|adult|CO reactivity|light|||||4|sha256:f97cdce17dc4776f|Results|
17|453|RESULTS: human EC, field Eo (olfactory)|human|human|entorhinal cortex|Eo|II|whole layer|adult|CO reactivity|dark|||||4|sha256:b7e3b0e163a25587|Results|Eo has a very thin layer II
18|453|RESULTS: human EC, field Eo (olfactory)|human|human|entorhinal cortex|Eo|III|outermost portion|adult|CO reactivity|dark|||||4|sha256:5a71dda47c1d353c|Results|
19|453|RESULTS: human EC, field Eo (olfactory)|human|human|entorhinal cortex|Eo|III|inner portion|adult|CO reactivity|moderate|||||4|sha256:66acb6afedcca24a|Results|
20|453|RESULTS: human EC, field Eo (olfactory)|human|human|entorhinal cortex|Eo|IV-VI|whole layers (indistinct)|adult|CO reactivity|light-to-moderate|||||4|sha256:e9bd6d51ef80e9c9|Results|
21|453|RESULTS: human EC, field ER (rostral)|human|human|entorhinal cortex|ER|I|whole layer (mostly)|adult|CO reactivity|light|||||4|sha256:a5495dd5077b7701|Results|
22|453|RESULTS: human EC, field ER (rostral)|human|human|entorhinal cortex|ER|I|islands above layer II neuron clusters|adult|CO reactivity|moderate-to-dark|||||4|sha256:7f1fd6c1fd30ffcf|Results|
23|453|RESULTS: human EC, field ER (rostral)|human|human|entorhinal cortex|ER|II and III|neuron clusters|adult|CO reactivity|dark|||||4|sha256:e33c3328d8e4114e|Results|
24|453|RESULTS: human EC, field ER (rostral)|human|human|entorhinal cortex|ER|II and III|interstices|adult|CO reactivity|somewhat less reactive than|neuron clusters||||4|sha256:be2f92609e47a382|Results|
25|453|RESULTS: human EC, field ER (rostral)|human|human|entorhinal cortex|ER|III|inner portion|adult|CO reactivity|moderate|||||4|sha256:f462b1b3ba206820|Results|
26|453|RESULTS: human EC, field ER (rostral)|human|human|entorhinal cortex|ER|V|whole layer|adult|CO reactivity|moderate|||||4|sha256:f462b1b3ba206820|Results|ER lacks distinct layers IV and Vc except at the transition with EI (Nissl)
27|453|RESULTS: human EC, field ER (rostral)|human|human|entorhinal cortex|ER|VI|whole layer|adult|CO reactivity|moderate|||||4|sha256:f462b1b3ba206820|Results|
28|455|RESULTS: human EC, field EI (intermediate)|human|human|entorhinal cortex|EI|I|whole layer (generally)|adult|CO reactivity|light|||||4|sha256:4a57518e45e00cd1|Results|largest field
29|455|RESULTS: human EC, field EI (intermediate)|human|human|entorhinal cortex|EI|I|places overlying layer II neuron clusters|adult|CO reactivity|dark|||||4|sha256:00ccf304d7caa27d|Results|
30|455|RESULTS: human EC, field EI (intermediate)|human|human|entorhinal cortex|EI|II|neuron clusters|adult|CO reactivity|dark|||||4|sha256:2a7d94a198a0b036|Results|
31|455|RESULTS: human EC, field EI (intermediate)|human|human|entorhinal cortex|EI|III|neuron clusters|adult|CO reactivity|dark|||||4|sha256:2a7d94a198a0b036|Results|layer III clusters largest and most developed anteromedially; layer III thinner and more nearly continuous posterolaterally
32|455|RESULTS: human EC, field EI (intermediate)|human|human|entorhinal cortex|EI|II and III|interstices|adult|CO reactivity|less reactive than|neuron clusters||||4|sha256:62f6179c62e10253|Results|
33|455|RESULTS: human EC, field EI (intermediate)|human|human|entorhinal cortex|EI|II|bridges between neuron clusters (in interstices)|adult|CO-dark bridges between clusters|present|||||4|sha256:c44949c194da658f|Results|'sometimes'; also seen in tangential sections (p. 457, Fig. 3C,D)
34|455|RESULTS: human EC, field EI (intermediate)|human|human|entorhinal cortex|EI|IV|whole layer|adult|CO reactivity|light|||||4|sha256:550ddd09ef779400|Results|layer IV = lamina dissecans; somewhat more distinct medially than laterally
35|455|RESULTS: human EC, field EI (intermediate)|human|human|entorhinal cortex|EI|Vc|whole layer|adult|CO reactivity|light|||||4|sha256:550ddd09ef779400|Results|
36|455|RESULTS: human EC, field EI (intermediate)|human|human|entorhinal cortex|EI|Vab|whole layer|adult|CO reactivity|moderate|||||4|sha256:cd1eee7078a1692b|Results|authors designate the entire cellular layer Vab rather than Va / Vb in the human
37|455|RESULTS: human EC, field EI (intermediate)|human|human|entorhinal cortex|EI|VI|whole layer|adult|CO reactivity|moderate|||||4|sha256:cd1eee7078a1692b|Results|
38|455|RESULTS: human EC, field Ec (caudal)|human|human|entorhinal cortex|Ec|I|whole layer (mostly)|adult|CO reactivity|light|||||4|sha256:89a219d66fdaec6f|Results|
39|455|RESULTS: human EC, field Ec (caudal)|human|human|entorhinal cortex|Ec|I|extensions from layer II neuron clusters|adult|CO reactivity|dark|||||4|sha256:e9e4e689f67d642e|Results|sometimes followed a slight curve through layer I
40|455|RESULTS: human EC, field Ec (caudal)|human|human|entorhinal cortex|Ec|II|neuron clusters|adult|CO reactivity|dark|||||4|sha256:9503b8a4b40db2b5|Results|Ec has clusters in layer II but not in layer III
41|455|RESULTS: human EC, field Ec (caudal)|human|human|entorhinal cortex|Ec|II|interstices|adult|CO reactivity|moderate|||||4|sha256:9503b8a4b40db2b5|Results|
42|455|RESULTS: human EC, field Ec (caudal)|human|human|entorhinal cortex|Ec|III|whole layer|adult|CO reactivity|dark|||||4|sha256:c28d95bcaa7e834f|Results|
43|455|RESULTS: human EC, field Ec (caudal)|human|human|entorhinal cortex|Ec|Vab|whole layer|adult|CO reactivity|moderate-to-dark|||||4|sha256:603a97efe51ebf58|Results|
44|455|RESULTS: human EC, field Ec (caudal)|human|human|entorhinal cortex|Ec|Vc|whole layer|adult|CO reactivity|slightly paler than|VI||||4|sha256:4b8379ccf113568d|Results|
45|455|RESULTS: human EC, field Ec (caudal)|human|human|entorhinal cortex|Ec|VI|whole layer|adult|CO reactivity|moderate|||||4|sha256:dfd6f28ac254f3a8|Results|
46|455|RESULTS: human EC, field ECL (caudal limiting)|human|human|entorhinal cortex|ECL|I|whole layer|adult|CO reactivity|light|||||4|sha256:eb28e0ff48e81f1c|Results|
47|457|RESULTS: human EC, field ECL (caudal limiting)|human|human|entorhinal cortex|ECL|I|above layer II neuron clusters|adult|CO reactivity|dark|||||4|sha256:19297e95815953ed|Fig. 2 legend|Fig. 2A,B = ECL; the Results sentence (p. 455) states only 'except above neuron clusters'
48|455|RESULTS: human EC, field ECL (caudal limiting)|human|human|entorhinal cortex|ECL|II|neuron clusters|adult|CO reactivity|dark|||||4|sha256:567229d2ac7034dc|Results|
49|455|RESULTS: human EC, field ECL (caudal limiting)|human|human|entorhinal cortex|ECL|II|interstices|adult|CO reactivity|light-to-moderate|||||4|sha256:6dca51f80a7f21da|Results|
50|455|RESULTS: human EC, field ECL (caudal limiting)|human|human|entorhinal cortex|ECL|III|inner two-thirds|adult|CO reactivity|dark|||||4|sha256:8e281ba8fbeafa45|Results|
51|455|RESULTS: human EC, field ECL (caudal limiting)|human|human|entorhinal cortex|ECL|III|outermost one-third|adult|CO reactivity|moderate|||||4|sha256:8e281ba8fbeafa45|Results|
52|455|RESULTS: human EC, field ECL (caudal limiting)|human|human|entorhinal cortex|ECL|V|upper portion|adult|CO reactivity|dark|||||4|sha256:7a4ad878b4712287|Results|ECL lacks distinct fibrous layers IV and Vc
53|455|RESULTS: human EC, field ECL (caudal limiting)|human|human|entorhinal cortex|ECL|V|lower portion|adult|CO reactivity|moderate|||||4|sha256:7a4ad878b4712287|Results|
54|455|RESULTS: human EC, field ECL (caudal limiting)|human|human|entorhinal cortex|ECL|VI|whole layer|adult|CO reactivity|light-to-moderate|||||4|sha256:daea141f98b30a64|Results|
55|457|RESULTS: human EC (Fig. 2 legend)|human|human|entorhinal cortex|ECL, Ec, EI|II and III|whole layers|adult|CO reactivity|dark|||||4|sha256:530f40f29af85971|Fig. 2 legend|Fig. 2 shows ECL (A,B), Ec (C,D), EI (E,F)
56|457|RESULTS: human EC (Fig. 2 legend)|human|human|entorhinal cortex|ECL, Ec, EI|II|neuron clusters|adult|CO reactivity|darker than|interstices||||4|sha256:3e59c383eed62b83|Fig. 2 legend|
57|457|RESULTS: human EC (Fig. 2 legend)|human|human|entorhinal cortex|EI (anterior fields)|III|neuron clusters|adult|CO-dark layer III clusters|present|||||4|sha256:fe9efea4d0334abb|Fig. 2 legend|
58|457|RESULTS: human EC (Fig. 2 legend)|human|human|entorhinal cortex|Ec, ECL|III|neuron clusters|adult|CO-dark layer III clusters|absent|||||4|sha256:fe9efea4d0334abb|Fig. 2 legend|
59|457|RESULTS: human EC (Fig. 2 legend)|human|human|entorhinal cortex|ECL / parahippocampal cortex border|III|whole layer|adult|CO reactivity|higher than|parahippocampal cortex layer III||||4|sha256:4a4b668dc73b4d8c|Fig. 2 legend|EC side higher; decrease is in the adjoining parahippocampal cortex
60|455|RESULTS: human EC, fields ELr and ELc (lateral rostral, lateral caudal)|human|human|entorhinal cortex|ELr and ELc|IV|whole layer|adult|distinct layer IV|absent|||||4|sha256:22ac7fc2abfc7936|Results|cytoarchitectural (Nissl) statement
61|455|RESULTS: human EC, fields ELr and ELc (lateral rostral, lateral caudal)|human|human|entorhinal cortex|ELr and ELc|other laminae|whole layers|adult|CO reactivity|similar to|medially adjacent fields ER and EI||||4|sha256:6220865ab1ce9710|Results|
62|455|RESULTS: human EC, tangential sections|human|human|entorhinal cortex|all fields|upper layers (I-III)|CO islands|adult|CO reactivity|dark|||||4|sha256:cb971f6bf91d62a3|Results|
63|455|RESULTS: human EC, tangential sections|human|human|entorhinal cortex|all fields|upper layers (I-III)|areas surrounding islands (mainly interstices)|adult|CO reactivity|much lighter than|CO islands||||4|sha256:569909dd07dc2dd2|Results|
64|455|RESULTS: human EC, tangential sections|human|human|entorhinal cortex|all fields|I-II|CO islands|adult|CO island diameter|value||200|800|µm|4|sha256:9f9db67526a2d303|Results|'mostly'; a few islands smaller or larger; also a row in Hevner_WongRiley_1992_Text
65|455|RESULTS: human EC, tangential sections|human|human|entorhinal cortex|fields other than Ec and ECL|III|CO islands|adult|CO-dark layer III islands|present|||||4|sha256:3c2d9c27e7817212|Results|layer III islands had less definite margins and were less coherently organized
66|455|RESULTS: human EC, tangential sections|human|human|entorhinal cortex|Ec and ECL|III|CO islands|adult|CO-dark layer III islands|absent|||||4|sha256:a70a5d5c12045628|Results|
67|455|RESULTS: human EC, tangential sections|human|human|entorhinal cortex|anteromedial group (probably Eo, ER, EI)|I-II|CO islands|adult|CO island / stripe pattern|present|||||4|sha256:daf9fcc5a67f823c|Results|stripes oriented mainly perpendicular to the anteromedial border of the EC
68|455|RESULTS: human EC, tangential sections|human|human|entorhinal cortex|posterolateral group (probably Ec, ECL, ELr, ELc)|I-II|CO islands|adult|CO island / stripe pattern|present|||||4|sha256:c2e10e546dddf325|Results|
69|457|RESULTS: human EC, tangential sections|human|human|entorhinal cortex|all fields|I|small (presumably glial) cells outside islands|adult|cell distribution relative to CO islands|present|||||4|sha256:4f22fcf821d18f7c|Results|
70|459|RESULTS: Cytochrome oxidase in the monkey entorhinal cortex|monkey|macaques|entorhinal cortex|all fields|II-III|neuron clusters|adult|CO reactivity|dark|||||6|sha256:4d31bf93ece7ba39|Results|clusters and CO-stained regions less distinct than in the human
71|459|RESULTS: Cytochrome oxidase in the monkey entorhinal cortex|monkey|macaques|entorhinal cortex|all fields|II-III|interstices|adult|CO reactivity|lighter than|neuron clusters||||6|sha256:4d31bf93ece7ba39|Results|
72|459|RESULTS: Cytochrome oxidase in the monkey entorhinal cortex|monkey|macaques|entorhinal cortex|all fields|I|regions above layer II neuron clusters|adult|CO-dark layer I regions above clusters|absent|||||6|sha256:54f1c41554694dfe|Results|
73|459|RESULTS: Cytochrome oxidase in the monkey entorhinal cortex|monkey|macaques|entorhinal cortex|all fields|I-II|CO islands (tangential)|adult|CO island / stripe pattern|absent|||||6|sha256:f3b21bd4a0ac69f0|Results|tangential sections: clusters formed a few discrete islands (most common anteriorly) but were more often interconnected by cellular bridges (p. 461)
74|459|RESULTS: monkey EC, field Eo|monkey|macaques|entorhinal cortex|Eo|I|whole layer|adult|CO reactivity|light|||||6|sha256:f97cdce17dc4776f|Results|
75|459|RESULTS: monkey EC, field Eo|monkey|macaques|entorhinal cortex|Eo|II|whole layer|adult|CO reactivity|dark|||||6|sha256:b7e3b0e163a25587|Results|very thin layer II
76|459|RESULTS: monkey EC, field Eo|monkey|macaques|entorhinal cortex|Eo|III|whole layer|adult|CO reactivity|moderate-to-dark|||||6|sha256:38d9c7f1b7aedfb3|Results|
77|459|RESULTS: monkey EC, field Eo|monkey|macaques|entorhinal cortex|Eo|III|outer portion|adult|CO reactivity|darker than|III inner portion||||6|sha256:342f0ce099f53d0b|Results|
78|459|RESULTS: monkey EC, field Eo|monkey|macaques|entorhinal cortex|Eo|IV-VI|whole layers (rudimentary)|adult|CO reactivity|light-to-moderate|||||6|sha256:d3f3c10b8a1b5286|Results|
79|459|RESULTS: monkey EC, field ER|monkey|macaques|entorhinal cortex|ER|I|whole layer|adult|CO reactivity|light|||||6|sha256:10f30e9afeb7abc0|Results|
80|459|RESULTS: monkey EC, field ER|monkey|macaques|entorhinal cortex|ER|II-III|whole layers|adult|CO reactivity|dark|||||6|sha256:10f30e9afeb7abc0|Results|
81|459|RESULTS: monkey EC, field ER|monkey|macaques|entorhinal cortex|ER|II and III|neuron clusters|adult|CO reactivity|slightly darker than|interstices||||6|sha256:dde434a5a4109cbe|Results|
82|459|RESULTS: monkey EC, field ER|monkey|macaques|entorhinal cortex|ER|IV-VI|whole layers|adult|CO reactivity|moderate|||||6|sha256:3d5ba838d017fb96|Results|
83|459|RESULTS: monkey EC, field ER|monkey|macaques|entorhinal cortex|ER|IV and Vc|whole layers|adult|CO reactivity|somewhat paler than|Vab and VI||||6|sha256:3623d49b5eb9489a|Results|
84|459|RESULTS: monkey EC, field EI|monkey|macaques|entorhinal cortex|EI|I|whole layer|adult|CO reactivity|light|||||6|sha256:4df6b0866a7ab74c|Results|largest field; shown at higher magnification as typical of monkey EC
85|459|RESULTS: monkey EC, field EI|monkey|macaques|entorhinal cortex|EI|II and III|neuron clusters|adult|CO reactivity|darker than|interstices||||6|sha256:fd1f945285bbeff2|Results|relation established more convincingly in tangential sections (Fig. 7)
86|463|RESULTS: monkey EC, field EI|monkey|macaques|entorhinal cortex|EI|II|whole layer|adult|CO reactivity|dark|||||6|sha256:c5ddd2b1a2b36485|Fig. 6 legend|Layer II was broken into clusters associated with dark CO staining
87|463|RESULTS: monkey EC, field EI|monkey|macaques|entorhinal cortex|EI|III|whole layer|adult|CO reactivity|dark|||||6|sha256:c5ddd2b1a2b36485|Fig. 6 legend|
88|459|RESULTS: monkey EC, field EI|monkey|macaques|entorhinal cortex|EI|IV|whole layer|adult|CO reactivity|light|||||6|sha256:36d171b2650fdbd0|Results|
89|459|RESULTS: monkey EC, field EI|monkey|macaques|entorhinal cortex|EI|Vc|whole layer|adult|CO reactivity|light|||||6|sha256:36d171b2650fdbd0|Results|
90|459|RESULTS: monkey EC, field EI|monkey|macaques|entorhinal cortex|EI|Va|whole layer|adult|CO reactivity|moderate|||||6|sha256:758321ab136b91fc|Results|
91|459|RESULTS: monkey EC, field EI|monkey|macaques|entorhinal cortex|EI|Vb|whole layer|adult|CO reactivity|moderate|||||6|sha256:758321ab136b91fc|Results|
92|459|RESULTS: monkey EC, field EI|monkey|macaques|entorhinal cortex|EI|VI|whole layer|adult|CO reactivity|moderate|||||6|sha256:758321ab136b91fc|Results|
93|459|RESULTS: monkey EC, field EI|monkey|macaques|entorhinal cortex|EI|V and VI|radial myelinated fiber bundles|adult|CO reactivity|pale|||||6|sha256:e631c379a291b4f1|Results|
94|459|RESULTS: monkey EC, field Ec|monkey|macaques|entorhinal cortex|Ec|most layers|whole layers|adult|CO reactivity|similar to|corresponding layers in EI||||6|sha256:fdea98b1590a2f89|Results|neurons of II and III mostly continuously distributed, rare clusters in II
95|459|RESULTS: monkey EC, field Ec|monkey|macaques|entorhinal cortex|Ec|VI|whole layer|adult|CO reactivity|slightly lighter than|layer VI of other EC fields||||6|sha256:9ff71cc1c67a6b24|Results|
96|459|RESULTS: monkey EC, field Ec|monkey|macaques|entorhinal cortex|Ec|IV|whole layer|adult|distinct layer IV|not distinguishable|||||6|sha256:cf19a558359d70f0|Results|
97|459|RESULTS: monkey EC, field ECL|monkey|macaques|entorhinal cortex|ECL|I|whole layer|adult|CO reactivity|light|||||6|sha256:f97cdce17dc4776f|Results|
98|459|RESULTS: monkey EC, field ECL|monkey|macaques|entorhinal cortex|ECL|II|small neuron clusters|adult|CO reactivity|dark|||||6|sha256:fb4f0dce79023e5f|Results|Amaral et al. (1987) described layer II as mostly continuous in ECL
99|459|RESULTS: monkey EC, field ECL|monkey|macaques|entorhinal cortex|ECL|II|remainder of layer (between clusters)|adult|CO reactivity|slightly less reactive than|neuron clusters||||6|sha256:1c3aa40e4a34cc17|Results|
100|459|RESULTS: monkey EC, field ECL|monkey|macaques|entorhinal cortex|ECL|III|whole layer except uppermost portion|adult|CO reactivity|dark|||||6|sha256:c9542408f1358b98|Results|
101|459|RESULTS: monkey EC, field ECL|monkey|macaques|entorhinal cortex|ECL|III|uppermost portion|adult|CO reactivity|moderate|||||6|sha256:c9542408f1358b98|Results|
102|459|RESULTS: monkey EC, field ECL|monkey|macaques|entorhinal cortex|ECL|V|upper portion|adult|CO reactivity|slightly darker than|V lower portion||||6|sha256:b85516249cdc2a41|Results|layer V thinned and lost its laminar appearance; Vc no longer visible
103|459|RESULTS: monkey EC, field ECL|monkey|macaques|entorhinal cortex|ECL|V|lower portion|adult|CO reactivity|moderate|||||6|sha256:b85516249cdc2a41|Results|
104|459|RESULTS: monkey EC, field ECL|monkey|macaques|entorhinal cortex|ECL|VI|whole layer|adult|CO reactivity|light-to-moderate|||||6|sha256:daea141f98b30a64|Results|
105|461|RESULTS: monkey EC, field ECL|monkey|macaques|entorhinal cortex|ECL / area TH border|III|whole layer|adult|CO reactivity|higher than|neocortical area TH||||6|sha256:9dc1d61916eaea8e|Results|
106|461|RESULTS: monkey EC, fields ELr and ELc|monkey|macaques|entorhinal cortex|ELr and ELc|Vc|whole layer (wide)|adult|CO reactivity|light|||||6|sha256:5cdf395f0a0a5792|Results|
107|461|RESULTS: monkey EC, fields ELr and ELc|monkey|macaques|entorhinal cortex|ELr and ELc|IV|whole layer|adult|distinct layer IV|not distinguishable|||||6|sha256:2ebe76a05b557e10|Results|
108|461|RESULTS: monkey EC, fields ELr and ELc|monkey|macaques|entorhinal cortex|ELr and ELc|other layers|whole layers|adult|CO reactivity|similar to|medially adjacent fields ER and EI||||6|sha256:6d8deee48abacd39|Results|
109|461|RESULTS: rat EC, field EM (medial)|rat|Sprague-Dawley rats|entorhinal cortex|EM|I|whole layer|adult, all dorsoventral levels|CO reactivity|light-to-moderate|||||7|sha256:f4da891dbcffe350|Results|
110|461|RESULTS: rat EC, field EM (medial)|rat|Sprague-Dawley rats|entorhinal cortex|EM|II|whole layer (thick, continuous)|adult, all dorsoventral levels|CO reactivity|dark|||||7|sha256:f4da891dbcffe350|Results|dark reactivity extended slightly above and below layer II into adjacent portions of layers I and III
111|461|RESULTS: rat EC, field EM (medial)|rat|Sprague-Dawley rats|entorhinal cortex|EM|III|whole layer|adult, all dorsoventral levels|CO reactivity|moderate|||||7|sha256:a601f42fe730b366|Results|
112|461|RESULTS: rat EC, field EM (medial)|rat|Sprague-Dawley rats|entorhinal cortex|EM|III|border with layer II|adult, all dorsoventral levels|CO reactivity|dark|||||7|sha256:a601f42fe730b366|Results|
113|461|RESULTS: rat EC, field EM (medial)|rat|Sprague-Dawley rats|entorhinal cortex|EM|IV (lamina dissecans)|whole layer|adult, dorsal EM|CO reactivity|light|||||7|sha256:51c24c5ba2cdcb34|Results|
114|461|RESULTS: rat EC, field EM (medial)|rat|Sprague-Dawley rats|entorhinal cortex|EM|IV (lamina dissecans)|whole layer|adult, ventral EM|CO reactivity|moderate|||||7|sha256:51c24c5ba2cdcb34|Results|
115|461|RESULTS: rat EC, field EM (medial)|rat|Sprague-Dawley rats|entorhinal cortex|EM|V|whole layer|adult, dorsal EM|CO reactivity|moderate|||||7|sha256:e54df0a6bc535bc9|Results|
116|461|RESULTS: rat EC, field EM (medial)|rat|Sprague-Dawley rats|entorhinal cortex|EM|V|whole layer (cell bodies and neuropil)|adult, ventral EM|CO reactivity|dark|||||7|sha256:e54df0a6bc535bc9|Results|dark reactivity in both cell bodies and neuropil; the thin ribbon of dark layer V continued into the ventral atypical EC (p. 461)
117|461|RESULTS: rat EC, field EM (medial)|rat|Sprague-Dawley rats|entorhinal cortex|EM|VI|whole layer|adult, dorsal EM|CO reactivity|light|||||7|sha256:9e8de7ba3ccaf8f7|Results|
118|461|RESULTS: rat EC, field EM (medial)|rat|Sprague-Dawley rats|entorhinal cortex|EM|VI|whole layer|adult, ventral EM|CO reactivity|moderate|||||7|sha256:9e8de7ba3ccaf8f7|Results|
119|461|RESULTS: rat EC, field EM (medial)|rat|Sprague-Dawley rats|entorhinal cortex|EM|VI|inner portion|adult, all dorsoventral levels|CO reactivity|slightly darker than|VI superficial portion||||7|sha256:19b701d0305dd16a|Results|
120|461|RESULTS: rat EC, field EL (lateral)|rat|Sprague-Dawley rats|entorhinal cortex|EL|all layers|whole layers|adult|CO reactivity|similar to|EM||||7|sha256:ed29a09cc2e79f5f|Results|exceptions listed in the following rows
121|461|RESULTS: rat EC, field EL (lateral)|rat|Sprague-Dawley rats|entorhinal cortex|EL|II|neuron clusters|adult|CO reactivity|dark|||||7|sha256:cafddb52a795cc6e|Results|clusters most prominent ventrally; neuron clusters in the rat EC occur only in layer II and only in EL
122|461|RESULTS: rat EC, field EL (lateral)|rat|Sprague-Dawley rats|entorhinal cortex|EL|II|gaps between clusters (interstices)|adult|CO reactivity|lighter than|neuron clusters||||7|sha256:cafddb52a795cc6e|Results|
123|461|RESULTS: rat EC, field EL (lateral)|rat|Sprague-Dawley rats|entorhinal cortex|EL|III-VI|whole layers|adult|CO reactivity|somewhat less reactive than|same layers in EM||||7|sha256:577d20986602f7a7|Results|
124|461|RESULTS: rat EC, field EL (lateral)|rat|Sprague-Dawley rats|entorhinal cortex|EL|V|whole layer|adult, ventral|CO-dark layer V band|absent|||||7|sha256:9ae7922f2ffe232f|Results|
125|461|RESULTS: rat EC, field EL (lateral)|rat|Sprague-Dawley rats|entorhinal cortex|EL|II|bridges between neuron clusters|adult|CO-dark bridges between clusters|absent|||||7|sha256:eb8f324bae9d131f|Results|
126|461|RESULTS: rat EC, field EL (lateral)|rat|Sprague-Dawley rats|entorhinal cortex|EL|I|columnar extensions above clusters|adult|CO-dark layer I regions above clusters|absent|||||7|sha256:eb8f324bae9d131f|Results|
127|464|RESULTS: rat EC (Fig. 9 legend)|rat|Sprague-Dawley rats|entorhinal cortex|EM and EL|II|whole layer|adult|CO reactivity|dark|||||7|sha256:47815c97f0f7ba64|Fig. 9 legend|
128|464|RESULTS: rat EC (Fig. 9 legend)|rat|Sprague-Dawley rats|entorhinal cortex|EL|II|interstices between clusters|adult, ventral|CO reactivity|less reactive than|neuron clusters||||7|sha256:0441c3e93f38ee54|Fig. 9 legend|
129|461|RESULTS: rat EC, boundaries|rat|Sprague-Dawley rats|entorhinal cortex|atypical EC (ventral)|V|thin ribbon|adult|CO reactivity|dark|||||7|sha256:9374c6e460477dfd|Results|atypical EC of Haug (1976): thinner cortex with fewer laminae
130|463|DISCUSSION: Comparative laminar and field analysis|human|human|entorhinal cortex|EC (general)|I|whole layer (mostly)|adult|CO reactivity|light-to-moderate|||||4|sha256:27bc74802eb17d14|Discussion|printed 'low-to-moderate'; coded light-to-moderate
131|463|DISCUSSION: Comparative laminar and field analysis|human|human|entorhinal cortex|EC (general)|I|outer (Ia) vs inner layer I|adult|CO reactivity|similar to|inner layer I||||4|sha256:cad0689f8b7b3403|Discussion|apparent dark outer layer I in some sections attributed to edge effects
132|463|DISCUSSION: Comparative laminar and field analysis|human|human|entorhinal cortex|EC (general)|II|much of layer|adult|CO reactivity|dark|||||4|sha256:ea8d7fb38c18861d|Discussion|
133|463|DISCUSSION: Comparative laminar and field analysis|human|human|entorhinal cortex|EC (general)|II|cellular portions, in particular neuron clusters|adult|CO reactivity|darkest|||||4|sha256:309d8a8fce4a6103|Discussion|darkest within the EC
134|464|DISCUSSION: Comparative laminar and field analysis|human|human|entorhinal cortex|EC (general)|II|interstices|adult|CO reactivity|lower than|neuron clusters||||4|sha256:7804a88670272409|Discussion|
135|466|DISCUSSION: Comparative laminar and field analysis|human|human|entorhinal cortex|EC (general)|IV (lamina dissecans)|whole layer|adult|CO reactivity|light-to-moderate|||||4|sha256:8924a69bc6d6364d|Discussion|printed 'low-moderate'; coded light-to-moderate
136|466|DISCUSSION: Comparative laminar and field analysis|human|human|entorhinal cortex|EC (general)|V|most of layer|adult|CO reactivity|light-to-moderate|||||4|sha256:b98081139c949723|Discussion|printed 'low-to-moderate'; coded light-to-moderate
137|466|DISCUSSION: Comparative laminar and field analysis|human|human|entorhinal cortex|EC (general)|VI|whole layer (generally)|adult|CO reactivity|moderate|||||4|sha256:69227f7ecd51a466|Discussion|
138|467|DISCUSSION: Modular patterns in the entorhinal cortex|human|human|entorhinal cortex|EC (general)|IV-VI|whole layers|adult|CO modularity|absent|||||4|sha256:d44e18a9ebe8e090|Discussion|
139|463|DISCUSSION: Comparative laminar and field analysis|monkey|macaques|entorhinal cortex|EC (general)|I|whole layer (mostly)|adult|CO reactivity|light-to-moderate|||||6|sha256:27bc74802eb17d14|Discussion|printed 'low-to-moderate'; coded light-to-moderate
140|463|DISCUSSION: Comparative laminar and field analysis|monkey|macaques|entorhinal cortex|EC (general)|I|outer (Ia) vs inner layer I|adult|CO reactivity|similar to|inner layer I||||6|sha256:cad0689f8b7b3403|Discussion|apparent dark outer layer I in some sections attributed to edge effects
141|463|DISCUSSION: Comparative laminar and field analysis|monkey|macaques|entorhinal cortex|EC (general)|II|much of layer|adult|CO reactivity|dark|||||6|sha256:ea8d7fb38c18861d|Discussion|
142|463|DISCUSSION: Comparative laminar and field analysis|monkey|macaques|entorhinal cortex|EC (general)|II|cellular portions, in particular neuron clusters|adult|CO reactivity|darkest|||||6|sha256:309d8a8fce4a6103|Discussion|darkest within the EC
143|464|DISCUSSION: Comparative laminar and field analysis|monkey|macaques|entorhinal cortex|EC (general)|II|interstices|adult|CO reactivity|lower than|neuron clusters||||6|sha256:7804a88670272409|Discussion|
144|466|DISCUSSION: Comparative laminar and field analysis|monkey|macaques|entorhinal cortex|EC (general)|IV (lamina dissecans)|whole layer|adult|CO reactivity|light-to-moderate|||||6|sha256:8924a69bc6d6364d|Discussion|printed 'low-moderate'; coded light-to-moderate
145|466|DISCUSSION: Comparative laminar and field analysis|monkey|macaques|entorhinal cortex|EC (general)|V|most of layer|adult|CO reactivity|light-to-moderate|||||6|sha256:b98081139c949723|Discussion|printed 'low-to-moderate'; coded light-to-moderate
146|466|DISCUSSION: Comparative laminar and field analysis|monkey|macaques|entorhinal cortex|EC (general)|VI|whole layer (generally)|adult|CO reactivity|moderate|||||6|sha256:69227f7ecd51a466|Discussion|
147|467|DISCUSSION: Modular patterns in the entorhinal cortex|monkey|macaques|entorhinal cortex|EC (general)|IV-VI|whole layers|adult|CO modularity|absent|||||6|sha256:d44e18a9ebe8e090|Discussion|
148|463|DISCUSSION: Comparative laminar and field analysis|rat|Sprague-Dawley rats|entorhinal cortex|EC (general)|I|whole layer (mostly)|adult|CO reactivity|light-to-moderate|||||7|sha256:27bc74802eb17d14|Discussion|printed 'low-to-moderate'; coded light-to-moderate
149|463|DISCUSSION: Comparative laminar and field analysis|rat|Sprague-Dawley rats|entorhinal cortex|EC (general)|I|outer (Ia) vs inner layer I|adult|CO reactivity|similar to|inner layer I||||7|sha256:cad0689f8b7b3403|Discussion|apparent dark outer layer I in some sections attributed to edge effects
150|463|DISCUSSION: Comparative laminar and field analysis|rat|Sprague-Dawley rats|entorhinal cortex|EC (general)|II|much of layer|adult|CO reactivity|dark|||||7|sha256:ea8d7fb38c18861d|Discussion|
151|463|DISCUSSION: Comparative laminar and field analysis|rat|Sprague-Dawley rats|entorhinal cortex|EC (general)|II|cellular portions, in particular neuron clusters|adult|CO reactivity|darkest|||||7|sha256:309d8a8fce4a6103|Discussion|darkest within the EC
152|464|DISCUSSION: Comparative laminar and field analysis|rat|Sprague-Dawley rats|entorhinal cortex|EC (general)|II|interstices|adult|CO reactivity|lower than|neuron clusters||||7|sha256:7804a88670272409|Discussion|
153|466|DISCUSSION: Comparative laminar and field analysis|rat|Sprague-Dawley rats|entorhinal cortex|EC (general)|IV (lamina dissecans)|whole layer|adult|CO reactivity|light-to-moderate|||||7|sha256:8924a69bc6d6364d|Discussion|printed 'low-moderate'; coded light-to-moderate
154|466|DISCUSSION: Comparative laminar and field analysis|rat|Sprague-Dawley rats|entorhinal cortex|EC (general)|V|most of layer|adult|CO reactivity|light-to-moderate|||||7|sha256:b98081139c949723|Discussion|printed 'low-to-moderate'; coded light-to-moderate
155|466|DISCUSSION: Comparative laminar and field analysis|rat|Sprague-Dawley rats|entorhinal cortex|EC (general)|VI|whole layer (generally)|adult|CO reactivity|moderate|||||7|sha256:69227f7ecd51a466|Discussion|
156|467|DISCUSSION: Modular patterns in the entorhinal cortex|rat|Sprague-Dawley rats|entorhinal cortex|EC (general)|IV-VI|whole layers|adult|CO modularity|absent|||||7|sha256:d44e18a9ebe8e090|Discussion|
157|466|DISCUSSION: Comparative laminar and field analysis|human|human|entorhinal cortex|EC (general)|I|regions above layer II neuron clusters|adult|CO reactivity|darker than|layer I regions above interstices||||4|sha256:8f12733823772f0d|Discussion|
158|466|DISCUSSION: Comparative laminar and field analysis|rat|Sprague-Dawley rats|entorhinal cortex|EC (general)|III|whole layer|adult|CO reactivity|lighter than|II||||7|sha256:f22db747d0c55f8f|Discussion|
159|466|DISCUSSION: Comparative laminar and field analysis|human|human|entorhinal cortex|EC (general)|II and III|cellular portions|adult|CO reactivity|dark|||||4|sha256:e3aa509446722a59|Discussion|
160|466|DISCUSSION: Comparative laminar and field analysis|human|human|entorhinal cortex|EC (general, some fields)|III|neuron clusters|adult|CO reactivity|dark|||||4|sha256:099bf69c9ec547b3|Discussion|layer III clusters occur only in some fields of the primate EC
161|466|DISCUSSION: Comparative laminar and field analysis|human|human|entorhinal cortex|EC (general)|Va-b|whole layer|adult|CO reactivity|moderate|||||4|sha256:941c0f043b7ea921|Discussion|
162|466|DISCUSSION: Comparative laminar and field analysis|human|human|entorhinal cortex|EC (general)|Vc|whole layer|adult|CO reactivity|lower than|Va-b||||4|sha256:607be2056c4e8d3b|Discussion|
163|466|DISCUSSION: Comparative laminar and field analysis|monkey|macaques|entorhinal cortex|EC (general)|II and III|cellular portions|adult|CO reactivity|dark|||||6|sha256:e3aa509446722a59|Discussion|
164|466|DISCUSSION: Comparative laminar and field analysis|monkey|macaques|entorhinal cortex|EC (general, some fields)|III|neuron clusters|adult|CO reactivity|dark|||||6|sha256:099bf69c9ec547b3|Discussion|layer III clusters occur only in some fields of the primate EC
165|466|DISCUSSION: Comparative laminar and field analysis|monkey|macaques|entorhinal cortex|EC (general)|Va-b|whole layer|adult|CO reactivity|moderate|||||6|sha256:941c0f043b7ea921|Discussion|
166|466|DISCUSSION: Comparative laminar and field analysis|monkey|macaques|entorhinal cortex|EC (general)|Vc|whole layer|adult|CO reactivity|lower than|Va-b||||6|sha256:607be2056c4e8d3b|Discussion|
167|466|DISCUSSION: Comparative laminar and field analysis|rat|Sprague-Dawley rats|entorhinal cortex|EC (especially EL)|III|whole layer|adult, ventrolateral gradient|CO reactivity|increasing toward|ventrolateral EC||||7|sha256:e237a4fc6c2652cd|Discussion|gradient statement; no absolute level
168|466|DISCUSSION: Comparative laminar and field analysis|rat|Sprague-Dawley rats|entorhinal cortex|EM (ventral half)|V|whole layer|adult, ventral EM|CO reactivity|dark|||||7|sha256:9658a8ec3d72c29b|Discussion|printed 'specifically heightened'; coded dark, consistent with Results p. 461 'quite darkly stained'
169|466|DISCUSSION: Comparative laminar and field analysis|rat|Sprague-Dawley rats|entorhinal cortex|EC (dorsal)|VI|whole layer|adult, dorsal|CO reactivity|lower than|layer VI elsewhere (moderate)||||7|sha256:c59b33392753e52a|Discussion|
170|466|DISCUSSION: Comparative laminar and field analysis|monkey|macaques|entorhinal cortex|EC (caudal)|VI|whole layer|adult, caudal|CO reactivity|lower than|layer VI elsewhere (moderate)||||6|sha256:c59b33392753e52a|Discussion|
171|467|DISCUSSION: Species differences|rat|Sprague-Dawley rats|entorhinal cortex|EL only|II|neuron clusters and CO-reactive islands|adult|CO-dark layer II clusters / islands|present|||||7|sha256:f0ad7ab2e8223f1e|Discussion|
172|467|DISCUSSION: Species differences|rat|Sprague-Dawley rats|entorhinal cortex|EM|II|neuron clusters and CO-reactive islands|adult|CO-dark layer II clusters / islands|absent|||||7|sha256:c79dfdafaf403acc|Discussion|
173|467|DISCUSSION: Species differences|rat|Sprague-Dawley rats|entorhinal cortex|EC (general)|III|whole layer|adult|CO modularity|absent|||||7|sha256:930f35ab7d9117e6|Discussion|
174|467|DISCUSSION: Modular patterns in the entorhinal cortex|human|human|entorhinal cortex|EC (some fields)|III|neuron clusters and CO-reactive islands|adult|CO modularity|present|||||4|sha256:d4c3aa0ab7acfb98|Discussion|partial modularity
175|467|DISCUSSION: Modular patterns in the entorhinal cortex|monkey|macaques|entorhinal cortex|EC (some fields)|III|neuron clusters and CO-reactive islands|adult|CO modularity|present|||||6|sha256:d4c3aa0ab7acfb98|Discussion|partial modularity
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

grid_tx <- to_grid(printed_text, 20L)

stopifnot(nrow(grid_tx) == 176L)                      # header + 175 rows
stopifnot(identical(grid_tx[-1, 1], as.character(1:175)))
stopifnot(identical(grid_tx[1, 1], "row"))

freeze(grid_tx, file.path(folder, paste0(item_name, "_snapshot.csv")))
