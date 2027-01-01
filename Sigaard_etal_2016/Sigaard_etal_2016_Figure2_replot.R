## Sigaard_etal_2016_Figure2_replot.R -- visual check of the extracted table against the source figure.
## Reads Sigaard_etal_2016_Figure2.csv only; no measurements are hardcoded, refitted or re-extracted.
## Run from the repository root: LC_ALL=C.UTF-8 Rscript --vanilla Sigaard_etal_2016/Sigaard_etal_2016_Figure2_replot.R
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

## The gray meningitis microglia point is drawn gray, as printed. Regression
## lines and confidence bands are not extracted data and are omitted.
grDevices::png(file.path(folder, paste0(item_name, "_replot.png")),
               width = 1200, height = 1000, res = 150)
old <- graphics::par(mfrow = c(2, 2), mar = c(4, 4.5, 2.5, 1))
panels <- c(a = "Neurons", b = "Microglia", c = "Oligodendrocytes", d = "Astrocytes")
pch_by_panel <- c(a = 0, b = 5, c = 1, d = 2)
for (panel in names(panels)) {
  x <- d[d$panel == panel, ]
  graphics::plot(x$subject_age_months, x$y_value, type = "n",
                 xlim = c(0, 40), ylim = c(0, max(x$y_value) * 1.15),
                 xlab = "Age (months)", ylab = "10^9 cells",
                 main = paste0("(", panel, ") ", panels[[panel]]))
  gray <- grepl("^gray", x$plot_symbol)
  open <- grepl("^open", x$plot_symbol)
  solid <- !gray & !open
  graphics::points(x$subject_age_months[open], x$y_value[open],
                   pch = pch_by_panel[[panel]], cex = 1.5)
  graphics::points(x$subject_age_months[solid], x$y_value[solid],
                   pch = pch_by_panel[[panel]] + 15, cex = 1.5)
  if (any(gray)) {
    graphics::points(x$subject_age_months[gray], x$y_value[gray],
                     pch = 18, cex = 1.8, col = "gray50")
  }
}
graphics::par(old)
grDevices::dev.off()
message(item_name, " replot written")
