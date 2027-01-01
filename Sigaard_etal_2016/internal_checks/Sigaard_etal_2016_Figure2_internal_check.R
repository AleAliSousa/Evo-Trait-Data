## Sigaard_etal_2016_Figure2_internal_check.R -- digitization vs printed summaries
## Reads sibling analysis CSVs only; writes the results CSV beside this script.
## Tolerances are digitization allowances, not biological uncertainty.
options(scipen = 999)
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  stop("Run with Rscript file.R", call. = FALSE)
})
folder <- dirname(dirname(.sp))   # paper folder (script sits in internal_checks/)
item_name <- sub("_internal_check$", "", tools::file_path_sans_ext(basename(.sp)))
read_item <- function(name) utils::read.csv(file.path(folder, paste0(name, ".csv")),
                                            stringsAsFactors = FALSE, check.names = FALSE,
                                            encoding = "UTF-8")
checks <- list()
chk <- function(id, basis, observed, printed, tolerance, note, status = NULL) {
  if (is.null(status)) status <- if (abs(observed - printed) <= tolerance) "agree" else "CHECK"
  checks[[length(checks) + 1L]] <<- data.frame(
    check_id = id, basis = basis, observed = format(observed, digits = 6),
    printed = format(printed, digits = 6), difference = abs(observed - printed),
    tolerance = tolerance, status = status, note = note, stringsAsFactors = FALSE)
}
finish <- function() {
  out <- do.call(rbind, checks)
  utils::write.csv(out, file.path(dirname(.sp), paste0(item_name, "_internal_check.csv")),
                   row.names = FALSE, na = "", fileEncoding = "UTF-8")
  message(item_name, " internal check: ", sum(out$status == "agree"), " agree, ",
          sum(out$status == "reported"), " reported, ",
          sum(out$status == "CHECK"), " CHECK of ", nrow(out))
  print(out[out$status != "agree", ], row.names = FALSE)
}

fig <- read_item("Sigaard_etal_2016_Figure2")
txt <- read_item("Sigaard_etal_2016_ResultsText")
series_measure <- c("Neurons" = "total_neurons",
                    "Microglia" = "number_of_microglia",
                    "Oligodendrocytes" = "number_of_oligodendrocytes",
                    "Astrocytes" = "number_of_astrocytes")
for (series in names(series_measure)) {
  d <- fig[fig$series_as_printed == series, ]
  rec <- txt[txt$measure == series_measure[[series]], ]
  slug <- tolower(series)
  if (series == "Microglia") {
    x <- d$y_value[d$subject_age_months != 23]
    chk("microglia_mean_excluding_meningitis",
        "Digitized microglia mean excluding the gray 23-month point vs Results text",
        mean(x), rec$mean, 0.03, "Printed summary excludes the outlier unstated")
    chk("microglia_range_low_excluding_meningitis",
        "Digitized microglia minimum excluding the gray point vs Results text",
        min(x), rec$range_low, 0.03, "")
    chk("microglia_range_high_excluding_meningitis",
        "Digitized microglia maximum excluding the gray point vs Results text",
        max(x), rec$range_high, 0.03, "")
    chk("microglia_cv_excluding_meningitis",
        "Digitized microglia CV excluding the gray point vs Results text",
        stats::sd(x) / mean(x), rec$cv, 0.04, "")
    chk("microglia_mean_including_meningitis",
        "Digitized microglia mean including the gray point vs Results text",
        mean(d$y_value), rec$mean, 0.03,
        "Including the plotted meningitis point does not reproduce the printed summary; errata Sigaard_etal_2016-E001",
        status = "reported")
  } else {
    x <- d$y_value
    chk(paste0(slug, "_mean"), "Figure 2 digitized mean vs Results text mean",
        mean(x), rec$mean, 0.15, "9 infants")
    chk(paste0(slug, "_range_low"), "Figure 2 digitized minimum vs Results text range",
        min(x), rec$range_low, 0.15, "")
    chk(paste0(slug, "_range_high"), "Figure 2 digitized maximum vs Results text range",
        max(x), rec$range_high, 0.15, "")
    if (!is.na(rec$cv)) {
      chk(paste0(slug, "_cv"), "Figure 2 digitized CV vs Results text CV",
          stats::sd(x) / mean(x), rec$cv, 0.04, "")
    }
  }
}
reg_measure <- c("Oligodendrocytes" = "regression_oligodendrocytes_age",
                 "Astrocytes" = "regression_astrocytes_age")
for (series in names(reg_measure)) {
  d <- fig[fig$series_as_printed == series, ]
  fit <- stats::lm(y_value ~ subject_age_months, data = d)
  rec <- txt[txt$measure == reg_measure[[series]], ]
  slug <- tolower(series)
  chk(paste0(slug, "_regression_slope"), "Digitized regression slope vs Results text",
      unname(stats::coef(fit)[2]), rec$slope, 0.02, "10^9 cells per month")
  chk(paste0(slug, "_regression_intercept"), "Digitized regression intercept vs Results text",
      unname(stats::coef(fit)[1]), rec$intercept, 0.30, "10^9 cells")
  chk(paste0(slug, "_regression_r2"), "Digitized regression R2 vs Results text",
      summary(fit)$r.squared, rec$r2, 0.03, "")
}
## Per-infant totals from the four panels vs the printed total summary.
ages <- sort(unique(fig$subject_age_months))
totals <- vapply(ages, function(age) sum(fig$y_value[fig$subject_age_months == age]),
                 numeric(1))
glia <- vapply(ages, function(age) sum(fig$y_value[
  fig$subject_age_months == age & fig$series_as_printed != "Neurons"]), numeric(1))
rec_total <- txt[txt$measure == "total_cells", ]
rec_glia <- txt[txt$measure == "total_glial_cells", ]
chk("total_mean_components", "Mean of per-infant component sums vs printed total mean",
    mean(totals), rec_total$mean, 0.35,
    "Components include the meningitis microglia point and exclude unidentified cells")
chk("total_range_low_components", "Minimum per-infant component sum vs printed total range",
    min(totals), rec_total$range_low, 0.35, "")
chk("total_range_high_components", "Maximum per-infant component sum vs printed total range",
    max(totals), rec_total$range_high, 0.55, "Maximum is the 23-month meningitis infant; printed range may treat its microglia differently")
chk("glia_mean_components", "Mean of per-infant glia sums vs printed total glia",
    mean(glia), rec_glia$mean, 0.35, "")
chk("glia_range_low_components", "Minimum per-infant glia sum vs printed range",
    min(glia), rec_glia$range_low, 0.35, "")
chk("glia_range_high_components", "Maximum per-infant glia sum vs printed range",
    max(glia), rec_glia$range_high, 0.55, "Maximum is the 23-month meningitis infant")

finish()
