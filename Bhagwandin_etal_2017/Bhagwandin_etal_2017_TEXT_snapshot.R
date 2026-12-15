## Bhagwandin_etal_2017_TEXT_snapshot.R -- writes the frozen constructed
## snapshot of the quantitative statements printed in the RUNNING TEXT of
## Bhagwandin, Haagensen & Manger (2017). The paper has NO data table:
## every measurement is in the prose (Results pp. 3 and 7-8), so this TEXT
## item carries the paper's complete primary morphometric/volumetric data.
##
## NOTE ON THE NAME: the repo folder (and therefore this item, per house
## convention) is spelled "Bhagwandon"; the paper's first author is
## BHAGWANDIN. The discrepancy is the folder's, documented in the README.
##
## Constructed text snapshot (snapshot HOWTO, "Constructed snapshots from
## figures or prose"): one row per statement, in source order, with the
## source wording and a precise locator (journal page + section). Record
## T24 freezes the Discussion's derived ventricular-difference statement
## ("2.19 cm3 (or 122%) larger") as a CHECK record only: it emits no data
## rows; the reader uses it to verify the two printed ventricular volumes
## against each other (table_checks).
## Transcribed from the PDF text layer by an AI assistant (Buddy) on
## 2026-12-07; every value verified against the rendered page images of
## journal pp. 3, 7 and 8, which agreed throughout. Human visual check:
## pending human RA. Freeze-guard: refuses to overwrite a differing copy.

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
item_name <- table_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))  # = Bhagwandin_etal_2017_TEXT
setwd(folder)

snapshot_csv <- file.path(paper_dir, paste0(table_name, "_snapshot.csv"))

w_mass <- "sha256:dcff6934fb2aaa83"
w_eq <- "sha256:3ee9c865d77f881e"
w_len <- "sha256:da3429527969ed8f"
w_dims <- "sha256:6d5cebd2f9082510"
w_olf <- "sha256:d5900586487e217f"
w_gi <- "sha256:f9566cc7bde42f5b"
w_cc <- "sha256:4a1d50c061b9be97"
w_hip <- "sha256:e9ed571f6e5c4a7b"
w_amy <- "sha256:0958f93ea0b64516"
w_cbl <- "sha256:6e965b4effd8fb43"
w_ven <- "sha256:97033c8f6ef02d5b"
w_dif <- "sha256:6b15055c59c76663"

snap <- data.frame(
  record_id = paste0("T", 1:24),
  specimen = c("black rhinoceros", "white rhinoceros",
               "black rhinoceros", "white rhinoceros",
               "black rhinoceros", "white rhinoceros",
               "black rhinoceros", "white rhinoceros",
               "black rhinoceros", "white rhinoceros",
               "both species",
               "black rhinoceros", "white rhinoceros",
               "black rhinoceros", "white rhinoceros",
               "black rhinoceros", "white rhinoceros",
               "black rhinoceros", "white rhinoceros",
               "black rhinoceros", "white rhinoceros",
               "black rhinoceros", "white rhinoceros",
               "white vs black rhinoceros (derived statement; check only)"),
  quantity = c("Brain mass",
               "Brain mass",
               "Encephalization quotient (EQ)",
               "Encephalization quotient (EQ)",
               "Cerebral hemisphere rostrocaudal length",
               "Cerebral hemisphere rostrocaudal length",
               "Cerebral hemisphere dorsoventral height",
               "Cerebral hemisphere dorsoventral height",
               "Cerebral hemisphere mediolateral width",
               "Cerebral hemisphere mediolateral width",
               "Olfactory tract width (mediolateral)",
               "Gyrification index (GI)",
               "Gyrification index (GI)",
               "Corpus callosum mid-sagittal cross-sectional area",
               "Corpus callosum mid-sagittal cross-sectional area",
               "Hippocampus volume",
               "Hippocampus volume",
               "Amygdala volume",
               "Amygdala volume",
               "Cerebellum volume",
               "Cerebellum volume",
               "Total ventricular volume",
               "Total ventricular volume",
               "Ventricular volume difference, white minus black -- Discussion statement (check only; emits no data rows)"),
  value_as_printed = c("531 g", "536.5 g",
                       "0.469", "0.299",
                       "9.3 cm", "10.7 cm",
                       "7.1 cm", "6.7 cm",
                       "10.4 cm", "10 cm",
                       "around 15 mm",
                       "2.47", "2.44",
                       "2.52 cm2", "2.19 cm2",
                       "4.71 cm3", "3.97 cm3",
                       "3.10 cm3", "1.67 cm3",
                       "37.73 cm3", "44.50 cm3",
                       "9.86 ml", "12.05 ml",
                       "2.19 cm3 (or 122%) larger"),
  source_wording = c(w_mass, w_mass, w_eq, w_eq, w_len, w_len,
                     w_dims, w_dims, w_dims, w_dims, w_olf,
                     w_gi, w_gi, w_cc, w_cc, w_hip, w_hip,
                     w_amy, w_amy, w_cbl, w_cbl, w_ven, w_ven, w_dif),
  locator = c("journal p. 3, Results, opening paragraph",
              "journal p. 3, Results, opening paragraph",
              "journal p. 3, Results, opening paragraph",
              "journal p. 3, Results, opening paragraph",
              "journal p. 3, Results, Observable Features on the Surface of the Brain",
              "journal p. 3, Results, Observable Features on the Surface of the Brain",
              "journal p. 3, Results, Observable Features on the Surface of the Brain",
              "journal p. 3, Results, Observable Features on the Surface of the Brain",
              "journal p. 3, Results, Observable Features on the Surface of the Brain",
              "journal p. 3, Results, Observable Features on the Surface of the Brain",
              "journal p. 4, Results, Observable Features on the Surface of the Brain",
              "journal p. 7, Results, Volumetric Analyses",
              "journal p. 7, Results, Volumetric Analyses",
              "journal p. 8, Results, Volumetric Analyses",
              "journal p. 8, Results, Volumetric Analyses",
              "journal p. 8, Results, Volumetric Analyses",
              "journal p. 8, Results, Volumetric Analyses",
              "journal p. 8, Results, Volumetric Analyses",
              "journal p. 8, Results, Volumetric Analyses",
              "journal p. 8, Results, Volumetric Analyses",
              "journal p. 8, Results, Volumetric Analyses",
              "journal p. 8, Results, Volumetric Analyses",
              "journal p. 8, Results, Volumetric Analyses",
              "journal p. 10, Discussion, The Typically Mammalian Organization of the Rhinoceros Brain"),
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
