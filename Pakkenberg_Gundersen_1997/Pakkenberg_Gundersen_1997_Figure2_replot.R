## Pakkenberg_Gundersen_1997_Figure2_replot.R -- visual check of the digitization
##
## Replots the digitized points of the Figure 2 analysis CSV in the
## figure's own layout (panel a left, panels b and c right, logarithmic
## neuron axis throughout; crosses at the printed bivariate means of
## panels b and c) so the result can be compared with the printed
## figure by eye. Base R only. Writes
## Pakkenberg_Gundersen_1997_Figure2_replot.png beside this script.

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  if (!is.null(o)) return(normalizePath(o))
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript file.R", call. = FALSE)
})
folder <- dirname(.sp)
dat <- read.csv(file.path(folder, "Pakkenberg_Gundersen_1997_Figure2.csv"),
                stringsAsFactors = FALSE)
snap <- read.csv(file.path(folder, "Pakkenberg_Gundersen_1997_Figure2_snapshot.csv"),
                 stringsAsFactors = FALSE, check.names = FALSE)
crosses <- snap[snap$row_type == "mean_cross", ]

png(file.path(folder, "Pakkenberg_Gundersen_1997_Figure2_replot.png"),
    width = 2051, height = 971, res = 150)
layout(matrix(c(1, 2, 1, 3), nrow = 2, ncol = 2, byrow = TRUE), widths = c(1.6, 1))
par(mar = c(4, 4.5, 1.5, 1))

pa <- dat[dat$panel == "a", ]
plot(pa$x_value[pa$sex == "female"], pa$neuron_number_as_printed[pa$sex == "female"],
     log = "y", xlim = c(0, 100), ylim = c(14, 33),
     xlab = "Age (years)", ylab = "Neocortical Neurons, 10^9",
     pch = 1, cex = 1.1, main = "a (replot)")
points(pa$x_value[pa$sex == "male"], pa$neuron_number_as_printed[pa$sex == "male"],
       pch = 16, cex = 1.1)
abline(lm(log10(neuron_number_as_printed) ~ x_value, data = pa[pa$sex == "male", ]))
abline(lm(log10(neuron_number_as_printed) ~ x_value, data = pa[pa$sex == "female", ]),
       lty = 2)

for (pn in c("b", "c")) {
  pd <- dat[dat$panel == pn, ]
  plot(pd$x_value, pd$neuron_number_as_printed, log = "xy",
       xlim = c(135, 200), ylim = c(14, 33),
       xlab = "Body Height, cm", ylab = if (pn == "b") "Neocortical Neurons, 10^9" else "",
       pch = if (pn == "b") 16 else 1, cex = 1.1, main = paste0(pn, " (replot)"))
  cr <- crosses[crosses$panel == pn, ]
  points(as.numeric(cr$x_value), as.numeric(cr$y_value), pch = 3, cex = 1.6, lwd = 2)
}
dev.off()
message("replot written")
