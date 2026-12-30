## OliveiraPinto_etal_2016_Figures2-5_internal_check.R -- the digitized
## Figures 2-5 points against the printed Results text means (cross-item).
##
## Oliveira-Pinto, A. V., et al. (2016). Do age and sex impact on the absolute
## cell numbers of human brain regions? Brain Structure and Function, 221,
## 3547-3559. https://doi.org/10.1007/s00429-015-1118-4
##
## For every figure (2, 3, 4, 5), series (total cells, neurons, non-neuronal
## cells, mass) and sex, the sex-group mean of the digitized points in the
## Figures 2-5 snapshot is recomputed and compared with the printed group
## mean of the Results text item (its snapshot). Tolerance is 3% of the
## printed mean (digitizing tolerance for values read off a printed axis).
## Mismatches are warned and kept: they are properties of the printed
## figures, documented in the Figures item README (Fig. 3A's non-neuronal
## pile at the panel bottom; Fig. 4 panels A-C, whose data layers are
## inconsistent with their own printed axes). Only reads; never writes a
## snapshot, CSV or TSV of an item, and never changes a value. Writes
## internal_checks/OliveiraPinto_etal_2016_Figures2-5_internal_check.csv
## (one row per check, the section 7a columns).

## 0. PATHS --------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  if (!is.null(o)) return(normalizePath(o))
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
check_dir <- dirname(.sp)                                     # <Paper>/internal_checks
folder    <- dirname(check_dir)                               # the paper folder
item_name <- sub("_internal_check$", "", tools::file_path_sans_ext(basename(.sp)))

fig_snap  <- file.path(folder, paste0(item_name, "_snapshot.csv"))
text_snap <- file.path(folder, "OliveiraPinto_etal_2016_ResultsText_snapshot.csv")
stopifnot(file.exists(fig_snap), file.exists(text_snap))

## 1. READ THE TWO SNAPSHOTS ------------------------------------------
f <- read.csv(fig_snap, stringsAsFactors = FALSE, check.names = FALSE,
              colClasses = "character", na.strings = "", encoding = "UTF-8")
f <- f[f$row_type == "data", , drop = FALSE]
f$y <- as.numeric(f$y_value)
f$value <- ifelse(f$y_unit == "billion cells", f$y * 1000, f$y)   # million cells, or g for Mass

t <- read.csv(text_snap, stringsAsFactors = FALSE, check.names = FALSE,
              colClasses = "character", na.strings = "", encoding = "UTF-8")
t$value <- as.numeric(t$value_as_printed) *
  ifelse(t$unit_as_printed == "billion cells", 1000, 1)           # million cells, or g / million cells per g / years

printed_mean <- function(structure, measure, sex) {
  v <- t$value[t$structure == structure & t$measure == measure & t$sex == sex]
  stopifnot(length(v) == 1L)
  v
}
printed_n <- function(structure, measure, sex) {
  v <- t$n[t$structure == structure & t$measure == measure & t$sex == sex]
  stopifnot(length(v) == 1L)
  as.integer(v)
}

## 2. CHECKS ------------------------------------------------------------
series_measure <- c("Total cells" = "TotalCells", "Neurons" = "Neurons",
                    "Non-neuronal cells" = "NonNeuronalCells", "Mass" = "Mass")
fig_structure <- c("Figure 2" = "Medial temporal lobe", "Figure 3" = "Cerebellum",
                   "Figure 4" = "Medial temporal lobe", "Figure 5" = "Cerebellum")
panel_note <- function(figure, panel, series) {
  if (figure == "Figure 4" && panel %in% c("A", "B", "C"))
    return("the printed panel's data layer is inconsistent with its own printed axis (see the Figures item README); digitized strictly by the printed axis, not rescaled")
  if (figure == "Figure 3" && panel == "A" && series == "Non-neuronal cells")
    return("dense pile of overlapping glyphs at the panel bottom; fragment centroids are biased low")
  ""
}
ck <- list()
for (figure in names(fig_structure)) {
  for (panel in c("A", "B", "C", "D")) {
    for (series in names(series_measure)) {
      for (sex in c("Male", "Female")) {
        sel <- f$figure == figure & f$panel == panel & f$series_as_printed == series & f$sex == sex
        if (!any(sel)) next
        obs <- mean(f$value[sel])
        prn <- printed_mean(fig_structure[[figure]], series_measure[[series]], sex)
        pn  <- printed_n(fig_structure[[figure]], series_measure[[series]], sex)
        tol <- 0.03 * prn
        d <- obs - prn
        ck[[length(ck) + 1L]] <- data.frame(
          check_id = paste0(tolower(gsub(" ", "", figure)), "_", panel, "_",
                            gsub(" ", "_", tolower(series)), "_", tolower(sex)),
          basis = paste0(figure, " panel ", panel, ", ", series, ", ", sex,
                         ": mean of the digitized points vs the printed Results mean (",
                         fig_structure[[figure]], ")"),
          observed = round(obs, 2), printed = prn, difference = round(d, 2),
          tolerance = round(tol, 2),
          status = ifelse(abs(d) <= tol, "pass", "mismatch"),
          note = paste0("digitized n = ", sum(sel), " of printed group n = ", pn,
                        "; difference ", sprintf("%+.1f%%", 100 * d / prn), " of the printed mean. ",
                        panel_note(figure, panel, series)),
          stringsAsFactors = FALSE)
      }
    }
  }
}
internal_checks <- do.call(rbind, ck)
write.csv(internal_checks, file.path(check_dir, paste0(item_name, "_internal_check.csv")),
          row.names = FALSE, na = "", fileEncoding = "UTF-8")
if (any(internal_checks$status == "mismatch"))
  warning(sum(internal_checks$status == "mismatch"),
          " internal check(s) beyond digitizing tolerance -- see the notes and the item README", call. = FALSE)
message(item_name, " internal check: ", nrow(internal_checks), " checks: ",
        paste(names(table(internal_checks$status)), table(internal_checks$status),
              sep = " = ", collapse = ", "))
