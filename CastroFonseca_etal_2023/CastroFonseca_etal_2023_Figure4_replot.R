## CastroFonseca_etal_2023_Figure4_replot.R -- visual check of the
## digitized Figure 4 points against the published panels.
##
## Reads the item's analysis CSV only (no extraction, no fitting, no data
## writes) and saves CastroFonseca_etal_2023_Figure4_replot.png beside it:
## 10 panels in the published arrangement (rows = panels A-E, left column
## absolute numbers, right column density), value against age, symbols as
## published (circle = total amount of cells, star = non-neuronal cells,
## triangle = neurons). Base R only.
## Run: Rscript CastroFonseca_etal_2023/CastroFonseca_etal_2023_Figure4_replot.R
local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  p <- if (!is.null(o)) o else if (length(a)) sub("^--file=", "", a[1]) else
    stop("Run the saved script with Rscript or source().", call. = FALSE)
  folder <- dirname(normalizePath(p))
  item_name <- sub("_replot[.]R$", "", basename(p))
  d <- read.csv(file.path(folder, paste0(item_name, ".csv")),
                stringsAsFactors = FALSE, check.names = FALSE, encoding = "UTF-8")
  options(scipen = 999)
  pch <- c(circle = 16, star = 8, triangle = 17)

  png(file.path(folder, paste0(item_name, "_replot.png")),
      width = 1500, height = 2400, res = 150)
  on.exit(dev.off())
  par(mfrow = c(5, 2), mar = c(3.2, 4.0, 2.2, 0.6), mgp = c(2.4, 0.7, 0), cex = 0.85)
  for (panel in c("A", "B", "C", "D", "E")) {
    for (measure in c("Absolute numbers", "Density")) {
      s <- d[d$panel == panel & d$measure == measure, , drop = FALSE]
      ylab <- if (measure == "Absolute numbers") "Cells (million)" else "Cells (million/g)"
      plot(s$age_years, s$value, pch = pch[s$plot_symbol], col = "black",
           xlim = c(0, 100), xlab = "Age (years)", ylab = ylab,
           main = paste0(panel, ") ", unique(s$structure), " -- ", measure))
    }
  }
})
