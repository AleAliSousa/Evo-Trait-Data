## Kjær_etal_2017_Figure3_replot.R -- visual check of the extracted table against the source figure.
## Reads Kjær_etal_2017_Figure3.csv only; no measurements are hardcoded, refitted or re-extracted.
## Run from the repository root: LC_ALL=C.UTF-8 Rscript --vanilla Kjær_etal_2017/Kjær_etal_2017_Figure3_replot.R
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

## Mean lines and SEM caps are the extracted summary rows; frontal SEM caps
## were not separately legible in the source and are absent here too.
grDevices::png(file.path(folder, paste0(item_name, "_replot.png")),
               width = 1200, height = 800, res = 150)
old <- graphics::par(mar = c(4, 4.5, 2.5, 1))
lobes <- c("Frontal lobe", "Temporal lobe", "Parietal lobe", "Occipital lobe")
points_d <- d[d$row_type == "data", ]
summaries <- d[d$row_type == "summary", ]
graphics::plot(NA, xlim = c(0.5, 4.5), ylim = c(0, max(d$y_value) * 1.1),
               xaxt = "n", xlab = "", ylab = "10^9 neurons",
               main = "Neurons by cortical subregion (9 children)")
graphics::axis(1, at = 1:4, labels = sub(" lobe", "", lobes))
set.seed(1)
for (i in seq_along(lobes)) {
  x <- points_d[points_d$structure == lobes[i], ]
  jitter_x <- i + stats::runif(nrow(x), -0.18, 0.18)
  female <- x$sex == "female"
  graphics::points(jitter_x[female], x$y_value[female], pch = 1, cex = 1.4)
  graphics::points(jitter_x[!female], x$y_value[!female], pch = 16, cex = 1.4)
  s <- summaries[summaries$structure == lobes[i], ]
  mean_y <- s$y_value[s$series_as_printed == "Mean"]
  graphics::segments(i - 0.3, mean_y, i + 0.3, mean_y, lwd = 2)
  caps <- s$y_value[s$series_as_printed %in% c("Mean + SEM", "Mean - SEM")]
  if (length(caps) == 2L) {
    graphics::segments(i, min(caps), i, max(caps), lwd = 1.5)
    graphics::segments(i - 0.12, caps, i + 0.12, caps, lwd = 1.5)
  }
}
graphics::legend("topright", legend = c("Female (open)", "Male (solid)", "Mean +/- SEM"),
                 pch = c(1, 16, NA), lty = c(NA, NA, 1), bty = "n", cex = 0.8)
graphics::par(old)
grDevices::dev.off()
message(item_name, " replot written")
