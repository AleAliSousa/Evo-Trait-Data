## Sigaard_etal_2016_Figure3_replot.R -- visual check of the extracted table against the source figure.
## Reads Sigaard_etal_2016_Figure3.csv only; no measurements are hardcoded, refitted or re-extracted.
## Run from the repository root: LC_ALL=C.UTF-8 Rscript --vanilla Sigaard_etal_2016/Sigaard_etal_2016_Figure3_replot.R
options(scipen = 999)
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  stop("Run with Rscript file.R", call. = FALSE)
})
folder <- dirname(.sp)
item_name <- sub("_replot$", "", tools::file_path_sans_ext(basename(.sp)))
d <- utils::read.csv(file.path(folder, paste0(item_name, ".csv")),
                     stringsAsFactors = FALSE, check.names = FALSE, encoding = "UTF-8")

## Pies are drawn from the printed legend percentages in the extracted table;
## slice angles were not digitized from the source image.
grDevices::png(file.path(folder, paste0(item_name, "_replot.png")),
               width = 1200, height = 900, res = 150)
old <- graphics::par(mfrow = c(2, 2), mar = c(1, 1, 2.5, 1))
ages <- sort(unique(d$subject_age_months))
labels_age <- c("0" = "Newborn", "8" = "8 months", "19" = "19 months", "33" = "33 months")
for (age in ages) {
  x <- d[d$subject_age_months == age, ]
  graphics::pie(x$y_value,
                labels = paste0(x$series_as_printed, " ", x$y_value, "%"),
                main = labels_age[[as.character(age)]], cex = 0.8)
}
graphics::par(old)
grDevices::dev.off()
message(item_name, " replot written")
