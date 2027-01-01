## Sigaard_etal_2016_Figure3_internal_check.R -- legend percentages vs Figure 2 shares
## Reads sibling analysis CSVs only; writes the results CSV beside this script.
## Legend percentages are the distribution of counted cells, so agreement
## with shares of Figure 2 estimated totals is expected to be approximate.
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

fig3 <- read_item("Sigaard_etal_2016_Figure3")
fig2 <- read_item("Sigaard_etal_2016_Figure2")
for (age in sort(unique(fig3$subject_age_months))) {
  d <- fig3[fig3$subject_age_months == age, ]
  chk(paste0("legend_sum_age_", age), "Printed legend percentages sum",
      sum(d$y_value), 100, 0.15, "Includes unidentified cells")
  total <- sum(fig2$y_value[fig2$subject_age_months == age])
  label_series <- c("Neurons" = "Neurons", "Oligo" = "Oligodendrocytes",
                    "Astro" = "Astrocytes", "Micro" = "Microglia")
  for (label in names(label_series)) {
    share <- fig2$y_value[fig2$subject_age_months == age &
                          fig2$series_as_printed == label_series[[label]]] / total * 100
    chk(paste0("share_", tolower(label), "_age_", age),
        "Printed legend percentage vs share of Figure 2 estimated total",
        d$y_value[d$series_as_printed == label], share, 1.2,
        "Percentage points; counted-cell distribution vs estimated-total share")
  }
}

finish()
