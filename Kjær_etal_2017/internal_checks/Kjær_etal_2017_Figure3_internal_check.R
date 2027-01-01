## Kjær_etal_2017_Figure3_internal_check.R -- lobe points vs mean/SEM lines and Figure 2(a)
## Reads sibling analysis CSVs only; writes the results CSV beside this script.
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

fig3 <- read_item("Kjær_etal_2017_Figure3")
fig2 <- read_item("Kjær_etal_2017_Figure2")
points <- fig3[fig3$row_type == "data", ]
summaries <- fig3[fig3$row_type == "summary", ]
for (lobe in unique(points$structure)) {
  x <- points$y_value[points$structure == lobe]
  slug <- gsub(" ", "_", tolower(lobe))
  mean_line <- summaries$y_value[summaries$structure == lobe &
                                 summaries$series_as_printed == "Mean"]
  chk(paste0(slug, "_mean"), "Digitized lobe mean vs drawn mean line",
      mean(x), mean_line, 0.06, "9 children; 10^9 neurons")
  sem <- stats::sd(x) / sqrt(length(x))
  for (side in c("Mean + SEM", "Mean - SEM")) {
    cap <- summaries$y_value[summaries$structure == lobe &
                             summaries$series_as_printed == side]
    if (length(cap) == 1L) {
      chk(paste0(slug, "_", gsub(" ", "_", tolower(side))),
          "Digitized mean +/- SEM vs drawn SEM cap",
          mean(x) + if (side == "Mean + SEM") sem else -sem, cap, 0.08, "")
    }
  }
}
chk("female_point_count", "Open-symbol (female) points across four lobes",
    sum(points$sex == "female"), 16, 0, "4 females x 4 lobes; unsubdivided child is male")
chk("male_point_count", "Solid-symbol (male) points across four lobes",
    sum(points$sex == "male"), 20, 0, "5 males x 4 lobes")
neurons <- fig2[fig2$panel == "a", ]
for (age in sort(unique(points$subject_age_months))) {
  lobe_sum <- sum(points$y_value[points$subject_age_months == age])
  total <- neurons$y_value[neurons$subject_age_months == age]
  chk(paste0("lobe_sum_age_", age), "Four-lobe sum vs Figure 2(a) total, same child",
      lobe_sum, total, 0.15, "Subject matching evidence; 10^9 neurons")
}
lobe_mean_sum <- sum(tapply(points$y_value, points$structure, mean))
chk("excluded_child_mean", "Sum of lobe means vs Figure 2(a) mean excluding the 17-month-old",
    lobe_mean_sum, mean(neurons$y_value[neurons$subject_age_months != 17]), 0.06,
    "Identifies the unsubdivided child as the 17-month-old male (inference)")
chk("excluded_child_total", "Implied excluded total vs Figure 2(a) 17-month-old total",
    sum(neurons$y_value) - 9 * lobe_mean_sum,
    neurons$y_value[neurons$subject_age_months == 17], 0.35,
    "Same identification, in total form")

finish()
