## Kjær_etal_2017_Figure2_replot.R -- visual check of the extracted table against the source figure.
## Reads Kjær_etal_2017_Figure2.csv only; no measurements are hardcoded, refitted or re-extracted.
## Run from the repository root: LC_ALL=C.UTF-8 Rscript --vanilla Kjær_etal_2017/Kjær_etal_2017_Figure2_replot.R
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

## Symbols follow the drawing (plot_symbol), so the reversed symbols for the
## four oldest children are visible here exactly as printed. Regression lines
## and confidence bands are not extracted data and are omitted.
grDevices::png(file.path(folder, paste0(item_name, "_replot.png")),
               width = 1200, height = 1500, res = 150)
old <- graphics::par(mfrow = c(3, 2), mar = c(4, 4.5, 2.5, 1))
panels <- c(a = "Neurons", b = "Total Glial", c = "Oligodendrocytes",
            d = "Astrocytes", e = "Microglia")
for (panel in names(panels)) {
  x <- d[d$panel == panel, ]
  graphics::plot(x$subject_age_months, x$y_value, type = "n",
                 xlim = c(0, 40), ylim = c(0, max(x$y_value) * 1.15),
                 xlab = "Age (months)", ylab = "10^9 cells",
                 main = paste0("(", panel, ") ", panels[[panel]]))
  open <- grepl("^open", x$plot_symbol)
  graphics::points(x$subject_age_months[open], x$y_value[open], pch = 1, cex = 1.4)
  graphics::points(x$subject_age_months[!open], x$y_value[!open], pch = 16, cex = 1.4)
}
bars <- d[d$panel == "f", ]
ages <- sort(unique(bars$subject_age_months))
order_series <- c("Total Neurons", "Microglia", "Astrocytes", "Oligodendrocytes")
mat <- sapply(ages, function(age) {
  b <- bars[bars$subject_age_months == age, ]
  b$y_value[match(order_series, b$series_as_printed)]
})
graphics::barplot(mat, names.arg = ages, ylim = c(0, 100),
                  xlab = "Age (months)", ylab = "Percent of cells",
                  main = "(f) Percent distribution",
                  col = c("white", "black", "gray70", "gray35"))
graphics::legend("topright", legend = order_series, fill = c("white", "black", "gray70", "gray35"),
                 cex = 0.7, bty = "n")
graphics::par(old)
grDevices::dev.off()
message(item_name, " replot written")
