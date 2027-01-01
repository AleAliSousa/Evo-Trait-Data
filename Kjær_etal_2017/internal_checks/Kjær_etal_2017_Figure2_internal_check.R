## Kjær_etal_2017_Figure2_internal_check.R -- digitization vs printed summaries
## Reads sibling analysis CSVs only; writes the results CSV beside this script.
## Tolerances are digitization allowances (marker centres to about 1-2 px),
## not biological uncertainty. Status "reported" marks a printed fault that
## is kept as printed, not a digitization failure.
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

fig <- read_item("Kjær_etal_2017_Figure2")
tab2 <- read_item("Kjær_etal_2017_Table2")
tab3 <- read_item("Kjær_etal_2017_Table3")
txt <- read_item("Kjær_etal_2017_ResultsText")
scatter <- fig[fig$panel %in% c("a", "b", "c", "d", "e"), ]
series_measure <- c("Neurons" = "total_neurons", "Total Glial" = "total_glial_cells",
                    "Oligodendrocytes" = "number_of_oligodendrocytes",
                    "Astrocytes" = "number_of_astrocytes",
                    "Microglia" = "number_of_microglia")
for (series in names(series_measure)) {
  x <- scatter$y_value[scatter$series_as_printed == series]
  rec <- txt[txt$measure == series_measure[[series]], ]
  slug <- gsub(" ", "_", tolower(series))
  chk(paste0(slug, "_mean"), "Figure 2 digitized mean vs Results text mean",
      mean(x), rec$mean, 0.15, "10 children")
  chk(paste0(slug, "_range_low"), "Figure 2 digitized minimum vs Results text range",
      min(x), rec$range_low, 0.20, "Newborn/14-day markers overlap in panels (b) and (d)")
  chk(paste0(slug, "_range_high"), "Figure 2 digitized maximum vs Results text range",
      max(x), rec$range_high, 0.15, "")
  chk(paste0(slug, "_cv"), "Figure 2 digitized CV vs Results text CV",
      stats::sd(x) / mean(x), rec$cv, 0.03, "CV = SD/mean")
  for (sex in c("female", "male")) {
    xs <- scatter$y_value[scatter$series_as_printed == series & scatter$sex == sex]
    cell <- c("Neurons" = "neurons", "Total Glial" = "total glia",
              "Oligodendrocytes" = "oligodendrocytes", "Astrocytes" = "astrocytes",
              "Microglia" = "microglia")[[series]]
    printed <- tab3$mean_1e9_cells[tab3$cell_type == cell & tab3$sex_group == sex]
    chk(paste0(slug, "_mean_", sex), "Figure 2 digitized sex mean vs Table 3",
        mean(xs), printed, 0.12,
        if (series == "Astrocytes" && sex == "female")
          "Largest sex-mean difference; see errata Kjær_etal_2017-E005" else "")
  }
}
## Regressions on age vs the Results text (and the panel b printed equation).
reg_measure <- c("Total Glial" = "regression_total_glia_age",
                 "Oligodendrocytes" = "regression_oligodendrocytes_age",
                 "Astrocytes" = "regression_astrocytes_age")
for (series in names(reg_measure)) {
  d <- scatter[scatter$series_as_printed == series, ]
  fit <- stats::lm(y_value ~ subject_age_months, data = d)
  rec <- txt[txt$measure == reg_measure[[series]], ]
  slug <- gsub(" ", "_", tolower(series))
  chk(paste0(slug, "_regression_slope"), "Digitized regression slope vs Results text",
      unname(stats::coef(fit)[2]), rec$slope, 0.03, "10^9 cells per month")
  chk(paste0(slug, "_regression_intercept"), "Digitized regression intercept vs Results text",
      unname(stats::coef(fit)[1]), rec$intercept, 0.30, "10^9 cells")
  chk(paste0(slug, "_regression_r2"), "Digitized regression R2 vs Results text",
      summary(fit)$r.squared, rec$r2, 0.04, "")
}
d <- scatter[scatter$series_as_printed == "Total Glial", ]
fit <- stats::lm(y_value ~ subject_age_months, data = d)
chk("total_glia_panel_equation_slope", "Digitized slope vs Figure 2(b) printed equation",
    unname(stats::coef(fit)[2]), 0.47, 0.03,
    "Panel equation disagrees with the Results text and the plotted points; errata Kjær_etal_2017-E003",
    status = "reported")
chk("total_glia_panel_equation_r2", "Digitized R2 vs Figure 2(b) printed equation",
    summary(fit)$r.squared, 0.62, 0.04,
    "Panel equation disagrees with the Results text and the plotted points; errata Kjær_etal_2017-E003",
    status = "reported")
## Per-child component sums and glia/neuron ratios.
ages <- sort(unique(scatter$subject_age_months))
for (age in ages) {
  get_series <- function(series) scatter$y_value[
    scatter$series_as_printed == series & scatter$subject_age_months == age]
  chk(paste0("glia_sum_age_", age), "Oligodendrocytes + astrocytes + microglia vs total glia, same child",
      get_series("Oligodendrocytes") + get_series("Astrocytes") + get_series("Microglia"),
      get_series("Total Glial"), 0.35, "Digitized panels (b)-(e)")
  ratio_printed <- tab2$glia_neuron_ratio[
    tab2$statistic == "individual" & tab2$subject_age_months == age]
  ratio_status <- if (age %in% c(19, 33)) "reported" else NULL
  chk(paste0("glia_neuron_ratio_age_", age), "Digitized total glia / neurons vs Table 2 ratio",
      get_series("Total Glial") / get_series("Neurons"), ratio_printed, 0.04,
      if (age %in% c(19, 33))
        "Printed Table 2 ratio disagrees with Figure 2 and with the Table 2 summary rows; errata Kjær_etal_2017-E006" else "",
      status = ratio_status)
}
## Panel f shares vs shares computed from panels a, c, d, e; bar sums.
bars <- fig[fig$panel == "f", ]
for (age in ages) {
  b <- bars[bars$subject_age_months == age, ]
  chk(paste0("bar_sum_age_", age), "Panel f segment percentages sum",
      sum(b$y_value), 100, 0.2, "")
  get_series <- function(series) scatter$y_value[
    scatter$series_as_printed == series & scatter$subject_age_months == age]
  total <- get_series("Neurons") + get_series("Oligodendrocytes") +
    get_series("Astrocytes") + get_series("Microglia")
  shares <- c("Total Neurons" = get_series("Neurons"),
              "Microglia" = get_series("Microglia"),
              "Astrocytes" = get_series("Astrocytes"),
              "Oligodendrocytes" = get_series("Oligodendrocytes")) / total * 100
  for (series in names(shares)) {
    chk(paste0("bar_share_", gsub(" ", "_", tolower(series)), "_age_", age),
        "Panel f segment vs share from digitized scatter panels",
        b$y_value[b$series_as_printed == series], shares[[series]], 1.2,
        "Percentage points; microglia segment is 1-4 px tall")
  }
}

finish()
