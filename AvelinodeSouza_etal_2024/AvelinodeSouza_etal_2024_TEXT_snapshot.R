## AvelinodeSouza_etal_2024_TEXT_snapshot.R -- writes the frozen constructed
## snapshot of the quantitative statements printed in the RUNNING TEXT of
## Avelino-de-Souza et al. 2024 that are NOT in Table 1 (body length and
## mass; the fresh brain mass; the encephalization quotient; telencephalon
## volume and its hemisphere and gray/white-matter splits; cortical
## thickness; gyrification index), plus the text passage that conflicts
## with Table 1 on the brainstem volume (kept verbatim as a conflict
## record; it contributes NO analysis rows).
##
## Constructed text snapshot (snapshot HOWTO, "Constructed snapshots from
## figures or prose"): one row per statement, in source order, with the
## source wording and a precise locator (journal page + section). Two
## records (T6, T7) also carry the gray/white-matter TOTALS as printed in
## the text -- the same values Table 1 prints -- purely as the basis of
## the reader's side-sum checks; the totals themselves are emitted only
## by the TABLE1 item. The brainstem text value (25.01 cm3) contradicts
## Table 1 (25.02 cm3) inside the same paper; the table is the item of
## record for the brainstem and the text passage is frozen here as
## evidence of the conflict.
## Transcribed from the PDF (text layer verified against the rendered
## page images) by an AI assistant (Buddy) on 2026-12-07. Human visual
## check: pending human RA. Freeze-guard: refuses to overwrite a
## differing copy.

## ---- paths: self-contained (Rscript or RStudio; full repo or lone folder) ----
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)             # Rscript file.R
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path                    # RStudio: Source
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path  # RStudio: Run
    if (nzchar(p)) return(normalizePath(p))
  }
  ## sourced by the dataset builder (sys.source): locate via the calling frame
  fr <- sys.frames()
  for (k in rev(seq_along(fr))) {
    of <- tryCatch(fr[[k]]$ofile, error = function(e) NULL)
    if (is.character(of) && length(of) == 1L && file.exists(of)) return(normalizePath(of))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder <- paper_dir <- dirname(.sp)                                   # this paper's folder
item_name <- table_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))  # = AvelinodeSouza_etal_2024_TEXT
setwd(folder)

snapshot_csv <- file.path(paper_dir, paste0(table_name, "_snapshot.csv"))

snap <- data.frame(
  record_id = c("T1", "T2", "T3", "T4", "T5", "T6", "T7", "T8", "T9", "T10"),
  specimen = rep("single specimen", 10L),
  quantity = c("Body length",
               "Body mass; fresh brain mass; brain volume at text precision",
               "Encephalization quotient (EQ)",
               "Telencephalon volume and fraction of overall brain volume",
               "Telencephalon hemisphere total volumes",
               "Cerebral white matter (WM) total (check basis) and hemisphere volumes",
               "Cortical gray matter (GM) total (check basis) and hemisphere volumes",
               "Average cortical thickness",
               "Gyrification index (GI)",
               "Brainstem volume -- TEXT statement (conflicts with Table 1; evidence only)"),
  value_as_printed = c("174 cm",
                       "45.5 kg; 716.4 g; 659.052 cm3",
                       "4.69",
                       "518.40 cm3; 78.40%",
                       "right 265.089 cm3; left 253.317 cm3",
                       "total 198.93 cm3; right 106.76 cm3; left 92.18 cm3",
                       "total 319.47 cm3; right 160.13 cm3; left 158.33 cm3",
                       "2.26 mm",
                       "3.08",
                       "25.01 cm3"),
  source_wording = c(
    "sha256:da6c2dffe2e64749",
    "sha256:6399b16cc9f6b4db",
    "sha256:78e6190a6b43c01c",
    "sha256:8c57ff79229f0902",
    "sha256:40f05c1f883b23d9",
    "sha256:89d319c7e13aee51",
    "sha256:306f45ed7be07023",
    "sha256:15682912dd980c0a",
    "sha256:ecfcccf121ec16dd",
    "sha256:28f2fa8b2f47556c"),
  locator = c("journal p. 1891, Materials and methods, Specimen",
              "journal p. 1893, Results, Whole brain",
              "journal p. 1893, Results, Whole brain",
              "journal p. 1895, Results, Telencephalon",
              "journal p. 1895, Results, Telencephalon",
              "journal p. 1895, Results, Telencephalon",
              "journal p. 1895, Results, Telencephalon",
              "journal p. 1895, Results, Telencephalon",
              "journal p. 1895, Results, Telencephalon",
              "journal p. 1901, Results, Brainstem"),
  stringsAsFactors = FALSE, check.names = FALSE
)

## ---- freeze-guard: write once; never silently overwrite --------------------
if (file.exists(snapshot_csv)) {
  old <- utils::read.csv(snapshot_csv, colClasses = "character", check.names = FALSE)
  if (!identical(old, snap))
    stop("Frozen snapshot already exists and DIFFERS from the transcription in this script: ",
         snapshot_csv, "\nDo not overwrite; resolve the difference against the paper first.",
         call. = FALSE)
  message("Snapshot already frozen and identical: ", snapshot_csv)
} else {
  utils::write.csv(snap, snapshot_csv, row.names = FALSE)
  message("Wrote frozen snapshot: ", snapshot_csv, "  (", nrow(snap), " rows)")
}
