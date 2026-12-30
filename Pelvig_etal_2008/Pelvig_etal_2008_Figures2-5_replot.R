## Pelvig_etal_2008_Figures2-5_replot.R -- visual check of the digitized
## Figures 2-5 points against the printed figures' shape.
##
## Reads the analysis CSV (Pelvig_etal_2008_Figures2-5.csv) and redraws
## each figure's panels with the digitized points only (no refitting, no
## regression lines: the printed lines are not part of the item). Solid
## symbols are females, open symbols males, as printed. Run with Rscript;
## writes Pelvig_etal_2008_Figures2-5_replot.png beside this script.
local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  p <- if (!is.null(o)) o else if (length(a)) sub("^--file=", "", a[1]) else
    stop("Run the saved script with Rscript or source().", call. = FALSE)
  here <- dirname(normalizePath(p))
  d <- read.csv(file.path(here, "Pelvig_etal_2008_Figures2-5.csv"),
                stringsAsFactors = FALSE, check.names = FALSE, encoding = "UTF-8")
  d$panel[is.na(d$panel)] <- ""
  png(file.path(here, "Pelvig_etal_2008_Figures2-5_replot.png"),
      width = 1600, height = 2000, res = 150)
  layout(matrix(1:8, ncol = 2, byrow = TRUE))
  par(mar = c(4, 4.5, 3, 1))
  sym <- function(sex) ifelse(sex == "female", 16, 1)
  ## Figure 2: four lobe panels
  for (pl in c("a", "b", "c", "d")) {
    s <- d[d$figure == "Figure 2" & d$panel == pl, ]
    plot(s$x_value, s$y_value, pch = sym(s$sex), xlim = c(0, 100),
         ylim = c(0, max(s$y_value) * 1.1), xlab = "Age (years)",
         ylab = "Oligodendrocytes (10^9)",
         main = paste0("Figure 2", pl, ": ", s$structure[1]))
  }
  ## Figure 3: two panels, four cell types
  cellpch <- list(a = c("Oligodendrocytes" = 1, "Neurons" = 2,
                        "Astrocytes" = 0, "Microglia" = 4),
                  b = c("Oligodendrocytes" = 16, "Neurons" = 17,
                        "Astrocytes" = 15, "Microglia" = 4))
  for (pl in c("a", "b")) {
    s <- d[d$figure == "Figure 3" & d$panel == pl, ]
    cell <- sub(",.*", "", s$series_as_printed)
    plot(s$x_value, s$y_value, pch = cellpch[[pl]][cell], xlim = c(0, 100),
         ylim = c(0, 50), xlab = "Age (years)", ylab = "Cells (10^9)",
         main = paste0("Figure 3", pl, ": ",
                       if (pl == "a") "males (open)" else "females (solid)"))
  }
  ## Figure 4
  s <- d[d$figure == "Figure 4", ]
  plot(s$x_value, s$y_value, pch = sym(s$sex), xlim = c(0, 35),
       ylim = c(0, 50), xlab = "Neurons (10^9)",
       ylab = "Oligodendrocytes (10^9)", main = "Figure 4")
  ## Figure 5
  s <- d[d$figure == "Figure 5", ]
  plot(s$x_value, s$y_value, pch = sym(s$sex), xlim = c(0, 100),
       ylim = c(0, 2), xlab = "Age (years)", ylab = "Glia/neuron ratio",
       main = "Figure 5")
  dev.off()
  message("wrote Pelvig_etal_2008_Figures2-5_replot.png")
})
