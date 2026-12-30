## Azevedo_etal_2009_ResultsText_internal_check.R -- cross-item checks
##
## (1) The Results-text means against the observed values of the sibling
##     item Azevedo_etal_2009_Table1 (its analysis CSV): agreement within
##     rounding. Table 1 rounds the whole-brain mass to the gram and its
##     cell counts to two decimals in billions, as the text prints them.
## (2) The printed range of whole-brain neuron numbers (78.82-95.40
##     billion) against the printed mean +/- SD (86.06 +/- 8.12, n = 4):
##     the endpoints must be attainable sample values. Arithmetic: the
##     four values sum to 4 * 86.06 = 344.24; the endpoints sum to
##     174.22, so the two middle values sum to 170.02 (mean 85.01). The
##     total sum of squared deviations is (n - 1) * SD^2 = 3 * 8.12^2 =
##     197.80; the endpoints contribute (78.82 - 86.06)^2 + (95.40 -
##     86.06)^2 = 139.65, leaving 58.15 for the two middle values, whose
##     minimum possible contribution (both equal to 85.01) is 2.21 --
##     within budget, so the endpoints are attainable. As a further
##     arithmetic verification only (NOT data of this item), the
##     reconstituted set published by Goriely (Brain 2025, 148:689-691),
##     78.82, 79.72, 90.30, 95.40, is checked to reproduce the printed
##     mean, SD and range exactly.
## Writes Azevedo_etal_2009_ResultsText_internal_check.csv beside itself.

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  if (!is.null(o)) return(normalizePath(o))
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript file.R", call. = FALSE)
})
folder <- dirname(.sp)                       # internal_checks/
paper  <- dirname(folder)                    # Azevedo_etal_2009/
text_csv  <- read.csv(file.path(paper, "Azevedo_etal_2009_ResultsText.csv"),
                      stringsAsFactors = FALSE, check.names = FALSE)
table_csv <- read.csv(file.path(paper, "Azevedo_etal_2009_Table1.csv"),
                      stringsAsFactors = FALSE, check.names = FALSE)
get_text <- function(structure, measure) {
  r <- text_csv[text_csv$structure == structure & text_csv$measure == measure, ]
  stopifnot(nrow(r) == 1L); r$value_as_printed
}
t1 <- function(col) as.numeric(table_csv[[col]][1]) / 1e9   # billions
checks <- list()
add <- function(check, detail, expected, observed, tolerance, pass)
  checks[[length(checks) + 1L]] <<- data.frame(
    check = check, detail = detail, expected = expected, observed = observed,
    tolerance = tolerance, pass = pass, stringsAsFactors = FALSE)

## (1) text means vs Table 1 observed (billions; mass in g)
pairs <- list(
  list("Whole brain", "Mass", "Brain mass, g", 1),
  list("Whole brain", "TotalCells", "Whole brain Cells", 1e9),
  list("Whole brain", "Neurons", "Whole brain Neurons", 1e9),
  list("Whole brain", "NonNeuronalCells", "Whole brain Other cells", 1e9),
  list("Cerebral cortex", "Neurons", "Cerebral cortex N, n", 1e9),
  list("Cerebral cortex", "NonNeuronalCells", "Cerebral cortex O, n", 1e9),
  list("Cerebellum", "Neurons", "Cerebellum N, n", 1e9),
  list("Cerebellum", "NonNeuronalCells", "Cerebellum O, n", 1e9),
  list("Rest of brain", "NonNeuronalCells", "RoB O, n", 1e9))
for (p in pairs) {
  txt <- get_text(p[[1]], p[[2]])
  tab <- as.numeric(table_csv[[p[[3]]]][1]) / p[[4]]
  tol <- if (p[[2]] == "Mass") 1 else 0.005
  add("text_vs_table1", paste(p[[1]], p[[2]]), tab, txt, tol, abs(txt - tab) <= tol)
}
## cerebellar total: text prints it; Table 1 prints only its parts
cb_total_text <- get_text("Cerebellum", "TotalCells")
cb_total_t1 <- t1("Cerebellum N, n") + t1("Cerebellum O, n")
add("text_vs_table1", "Cerebellum TotalCells vs sum of Table 1 parts",
    cb_total_t1, cb_total_text, 0.015, abs(cb_total_text - cb_total_t1) <= 0.015)

## (2) range endpoints vs mean +/- SD at n = 4
m <- 86.06; s <- 8.12; n <- 4; lo <- 78.82; hi <- 95.40
ss_total <- (n - 1) * s^2
ss_ends  <- (lo - m)^2 + (hi - m)^2
mid_sum  <- n * m - lo - hi
ss_mid_min <- 2 * (mid_sum / 2 - m)^2
add("range_vs_mean_sd", "SS budget: endpoints' SS <= total SS",
    ss_total, ss_ends, NA, ss_ends <= ss_total)
add("range_vs_mean_sd", "SS budget: minimum middle-pair SS <= remaining SS",
    ss_total - ss_ends, ss_mid_min, NA, ss_mid_min <= ss_total - ss_ends)
gor <- c(78.82, 79.72, 90.30, 95.40)   # Goriely 2025 reconstitution: arithmetic check only, not item data
add("range_vs_mean_sd", "Goriely reconstitution reproduces printed mean",
    m, mean(gor), 0.005, abs(mean(gor) - m) <= 0.005)
add("range_vs_mean_sd", "Goriely reconstitution reproduces printed SD",
    s, sd(gor), 0.005, abs(sd(gor) - s) <= 0.005)
add("range_vs_mean_sd", "Goriely reconstitution reproduces printed range",
    paste(lo, hi), paste(min(gor), max(gor)), NA,
    min(gor) == lo && max(gor) == hi)

out <- do.call(rbind, checks)
write.csv(out, file.path(folder, "Azevedo_etal_2009_ResultsText_internal_check.csv"),
          row.names = FALSE, na = "", fileEncoding = "UTF-8")
message("internal check: ", sum(out$pass), "/", nrow(out), " pass")
if (!all(out$pass)) stop("internal check failures present", call. = FALSE)
