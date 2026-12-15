# Aschoff__1971_Text_snapshot.R -------------------------------------------
#
# Builds the frozen snapshot of Aschoff, J. (1971), "Temperaturregulation" section of
# Aschoff, Guenther & Kramer, "Energiehaushalt und Temperaturregulation", in Gauer,
# Kramer & Jung (eds), Physiologie des Menschen, Band 2, Urban & Schwarzenberg,
# Muenchen-Berlin-Wien (scanned excerpt, 12 PDF pages; book pp. 43-69).
#
#   Aschoff__1971_Text_snapshot.csv       CONSTRUCTED: values printed in Abb. 1 (p. 45)
#                                         and in the running text of pp. 44-45
#
# The scan has a poor OCR layer (decimal commas and thousands points survive in
# Tabelle 1, but Abb. 1 is a figure). The blocks below are a HAND TRANSCRIPTION read
# from 170/300-dpi renders of PDF page 2 by an AI assistant (Claude) on 2026-11-03
# (__HOWTO_make_a_snapshot.md method 5). The text layer of Tabelle 1 was read
# afterwards as an independent second reading and agrees on all 42 value cells.
# This script writes only the frozen file named above and refuses to overwrite a differing frozen copy;
# the build scripts READ it.
#
# Fidelity: German decimal commas ("3,20") and thousands points ("27.000") kept as
# printed; row label "Splanchnikus-\ngebiet" kept as a two-line cell; header tiers
# kept with blank padding under spanners. Printed arithmetic is NOT corrected here.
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

## Constructed text snapshot: one row per printed value. Quantities are quoted as
## printed (German decimal comma kept); the sentence / label they come from is in
## passage_as_printed. Abb. 1 is a figure with printed numbers (a values-in-figure table).
printed_text <- "
text_row|page|location|passage_as_printed|value_printed|units_printed|quantity_as_printed|state_as_printed|region_as_printed|ref_key_printed
1|45|Abb. 1, column 'Wärmebildung %' / 'in Ruhe'|sha256:6e92381d5c9b0a73|16|%|Wärmebildung (heat production)|in Ruhe|Gehirn|
2|45|Abb. 1, column 'Wärmebildung %' / 'bei Arbeit'|sha256:6e92381d5c9b0a73|3|%|Wärmebildung (heat production)|bei Arbeit|Gehirn|
3|45|Abb. 1, column 'Gewicht %'|sha256:6e92381d5c9b0a73|2|%|Gewicht (weight)||Gehirn|
4|45|Abb. 1, column 'Wärmebildung %' / 'in Ruhe'|sha256:c37598cb624a8370|56|%|Wärmebildung (heat production)|in Ruhe|Brust und Bauch-\\neingeweide|
5|45|Abb. 1, column 'Wärmebildung %' / 'bei Arbeit'|sha256:c37598cb624a8370|22|%|Wärmebildung (heat production)|bei Arbeit|Brust und Bauch-\\neingeweide|
6|45|Abb. 1, column 'Gewicht %'|sha256:c37598cb624a8370|6|%|Gewicht (weight)||Brust und Bauch-\\neingeweide|
7|45|Abb. 1, column 'Wärmebildung %' / 'in Ruhe'|sha256:d7555f67b2c68b56|18|%|Wärmebildung (heat production)|in Ruhe|Haut und Muskel|
8|45|Abb. 1, column 'Wärmebildung %' / 'bei Arbeit'|sha256:d7555f67b2c68b56|73|%|Wärmebildung (heat production)|bei Arbeit|Haut und Muskel|
9|45|Abb. 1, column 'Gewicht %'|sha256:d7555f67b2c68b56|52|%|Gewicht (weight)||Haut und Muskel|
10|45|Abb. 1, column 'Wärmebildung %' / 'in Ruhe'|sha256:4675b94b492cdfb9|10|%|Wärmebildung (heat production)|in Ruhe|restliche Anteile\\n(Knochen usw.)|
11|45|Abb. 1, column 'Wärmebildung %' / 'bei Arbeit'|sha256:4675b94b492cdfb9|2|%|Wärmebildung (heat production)|bei Arbeit|restliche Anteile\\n(Knochen usw.)|
12|45|Abb. 1, column 'Gewicht %'|sha256:4675b94b492cdfb9|40|%|Gewicht (weight)||restliche Anteile\\n(Knochen usw.)|
13|45|Abb. 1, legend (shading classes)|sha256:8e3fda41edfe8f31|45,0|cal/100g·min|Wärmebildung per 100 g (shading class)|in Ruhe|(shading class; no organ named)|
14|45|Abb. 1, legend (shading classes)|sha256:05bb8a738dffe93f|35,0|cal/100g·min|Wärmebildung per 100 g (shading class)|in Ruhe|(shading class; no organ named)|
15|45|Abb. 1, legend (shading classes)|sha256:7aafd53265783e9b|15,0|cal/100g·min|Wärmebildung per 100 g (shading class)|in Ruhe|(shading class; no organ named)|
16|45|Abb. 1, legend (shading classes)|sha256:54c5089f5adab866|1,0|cal/100g·min|Wärmebildung per 100 g (shading class)|in Ruhe|(shading class; no organ named)|
17|45|Abb. 1, legend (shading classes)|sha256:b63f7569cd66be17|0,5|cal/100g·min|Wärmebildung per 100 g (shading class)|in Ruhe|(shading class; no organ named)|
18|45|Abb. 1, left axis 'Oberfläche/Volumen cm-1'|sha256:462c3fc1c662d9a1|0,1|cm-1|Oberfläche/Volumen||(leader line; body part not named in print)|
19|45|Abb. 1, left axis 'Oberfläche/Volumen cm-1'|sha256:0ca13e354695df29|0,6|cm-1|Oberfläche/Volumen||(leader line; body part not named in print)|
20|45|Abb. 1, left axis 'Oberfläche/Volumen cm-1'|sha256:9d86c570c195abec|1,0|cm-1|Oberfläche/Volumen||(leader line; body part not named in print)|
21|45|Abb. 1, left axis 'Oberfläche/Volumen cm-1'|sha256:b0fdf1fa24e99f6c|2,2|cm-1|Oberfläche/Volumen||(leader line; body part not named in print)|
22|45|Abb. 1, left axis 'Oberfläche/Volumen cm-1'|sha256:513570d92a8ee72d|0,9|cm-1|Oberfläche/Volumen||(leader line; body part not named in print)|
23|44|Tabelle 1 caption|sha256:805d55686ffe4bbc|65|kg|Körpergewicht (body weight of the reference body)|im ruhenden Körper|Körper|
24|44|Tabelle 1 caption|sha256:805d55686ffe4bbc|270|cm³/min|Sauerstoffaufnahme (whole-body O2 uptake)|im ruhenden Körper|Körper|
25|44|left column, 'Orte der Wärmebildung'|sha256:befc2446d533dc63|8|% (etwa)|Körpermasse (body mass share)||Organe mit hohem Stoffwechsel in der Schädel-, Brust- und Bauchhöhle|
26|44|left column, 'Orte der Wärmebildung'|sha256:befc2446d533dc63|70|% (über)|Umsatz (share of resting turnover)|ruhender Organismus|Organe mit hohem Stoffwechsel in der Schädel-, Brust- und Bauchhöhle|
27|44|left column, 'Orte der Wärmebildung'|sha256:3ed2dccb4cf7cce9|52|% (etwa)|Körpergewicht (body weight share)||Schale aus Muskulatur und Haut|[1]
28|44|left column, 'Orte der Wärmebildung'|sha256:3ed2dccb4cf7cce9|18|% (rund)|gesamte Wärme (share of total heat)||Schale aus Muskulatur und Haut|[1]
29|45|left column, 'Bei Muskelarbeit ...'|sha256:8c7b2d0c97a972cc|25|% (etwa)|Anteil der Kernorgane am Gesamtumsatz|bei mittelschwerer Arbeit|Kernorgane|
"

to_grid <- function(txt, ncol) {
  g <- do.call(rbind, lapply(strsplit(trimws(txt), "\n", fixed = TRUE)[[1]], function(line) {
    x <- strsplit(line, "|", fixed = TRUE)[[1]]
    length(x) <- ncol
    x
  }))
  g[is.na(g)] <- ""
  g[] <- gsub("\\n", "\n", g, fixed = TRUE)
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

grid_tx <- to_grid(printed_text, 10L)

## Structural guard: 1 header + 29 text rows.
stopifnot(nrow(grid_tx) == 30L, all(grid_tx[2:30, 1] == as.character(1:29)))

freeze(grid_tx, file.path(folder, paste0(paper, "_Text_snapshot.csv")))
