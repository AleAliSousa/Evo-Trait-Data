## OliveiraPinto_etal_2016_Figures2-5_replot.R -- visual check of the
## extracted Figures 2-5 table against the published panels.
##
## Reads the item's analysis CSV only (no extraction, no fitting, no data
## writes) and saves OliveiraPinto_etal_2016_Figures2-5_replot.png beside
## it: 16 panels in the published arrangement (rows = Figures 2-5, columns
## = panels A-D). Figs. 2-3 plot value against the printed category, Figs.
## 4-5 plot value against age. Symbol fill and shape follow the published
## symbols (blue square = male, magenta circle = female, orange = ASYMAD,
## green = AGD). Base R only.
## Run: Rscript OliveiraPinto_etal_2016/OliveiraPinto_etal_2016_Figures2-5_replot.R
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
  fills <- c(blue = rgb(0, 175, 240, maxColorValue = 255),
             magenta = rgb(235, 38, 143, maxColorValue = 255),
             orange = rgb(250, 170, 85, maxColorValue = 255),
             green = rgb(169, 207, 70, maxColorValue = 255))
  parts <- strsplit(d$plot_symbol, " ", fixed = TRUE)
  col <- fills[vapply(parts, `[`, character(1), 1)]
  pch <- ifelse(vapply(parts, `[`, character(1), 2) == "square", 15, 16)

  png(file.path(folder, paste0(item_name, "_replot.png")),
      width = 2200, height = 2200, res = 150)
  on.exit(dev.off())
  par(mfrow = c(4, 4), mar = c(3.2, 3.6, 2.2, 0.6), mgp = c(2.2, 0.7, 0), cex = 0.8)
  for (figure in c("Figure 2", "Figure 3", "Figure 4", "Figure 5")) {
    for (panel in c("A", "B", "C", "D")) {
      sel <- d$figure == figure & d$panel == panel
      if (!any(sel)) {   # Figs. 2 and 3 have panels A and B only
        plot.new(); title(paste(figure, panel, "(no such panel)")); next
      }
      s <- d[sel, , drop = FALSE]
      cc <- col[sel]; pp <- pch[sel]
      ylab <- if (unique(s$unit) == "g") "Mass (g)" else "Cells (million)"
      if (figure %in% c("Figure 2", "Figure 3")) {
        cats <- names(sort(tapply(s$source_x_px, s$series_as_printed, mean)))  # printed left-to-right order
        x <- match(s$series_as_printed, cats) +
             ifelse(s$sex == "Male", -0.13, 0.13)
        plot(x, s$value, col = cc, pch = pp,
             xaxt = "n", xlim = c(0.6, length(cats) + 0.4),
             xlab = "", ylab = ylab, main = paste(figure, panel))
        axis(1, at = seq_along(cats), labels = gsub(" ", "\n", cats), cex.axis = 0.75)
      } else {
        plot(s$age_years, s$value, col = cc, pch = pp,
             xlab = "Age (years)", ylab = ylab, main = paste(figure, panel))
      }
    }
  }
})
