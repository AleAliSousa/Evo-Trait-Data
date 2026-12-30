## Pakkenberg_Gundersen_1997_Figure2_internal_check.R -- within-paper
## checks of the Figure 2 digitization against the paper's printed
## values, and of the Tables item against the Results Text item.
##
## Check families:
##   counts   digitized point counts per panel and sex vs the sample
##            (94 brains: 62 males, 32 females). Panel b carries 61 of
##            the 62 males: one male glyph (neuron number about
##            19.4 billion, from its panel a value) is merged into the
##            stack of filled glyphs at figure pixels x 1858-1881,
##            y 230-264 and cannot be separated into its own centre;
##            the stack's silhouette is fully explained by the four
##            separated glyphs around it. The shortfall is reported as
##            a documented mismatch, not hidden.
##   means    geometric means and log-based CVs of the panel a points
##            by sex (and pooled) vs Table 1's printed geometric means
##            and CVs. The paper's means are geometric (the variables
##            were log-transformed before analysis), and its CV is
##            exp(SD(ln x)) - 1.
##   range    digitized minimum and maximum vs the printed range
##            14.7-32.0 billion (Results text).
##   effects  the age effect and sex difference recomputed from the
##            panel a points (regression of ln neuron number on age
##            and sex) vs the printed 9.5% loss over 70 years and the
##            printed sex differences (Table 1: 15.5% as (M-F)/M;
##            Results text: 16%).
##   panels   the same brains are plotted twice (panel a against age,
##            panels b/c against body height): the sorted neuron
##            values of panel b (males) and panel c (females) must
##            reproduce panel a's values within digitization tolerance.
##   crosses  the printed bivariate mean crosses of panels b and c,
##            read through the calibrations, vs the printed means
##            (body heights 175 and 161 cm, text; neuron numbers 22.8
##            and 19.3 billion, Table 1).
##   items    Tables item vs Results Text item: the neuron-number
##            geometric means agree exactly (22.8 / 19.3 billion); the
##            sex difference is printed as 15.5% in Table 1 and as 16%
##            in the text -- a rounding difference between the paper's
##            own statements, kept as printed in both items.
##
## Outputs Pakkenberg_Gundersen_1997_Figure2_internal_check.csv
## beside this script. The script exits 0; the digitization is checked,
## not gated, by this script.

here <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  p <- if (!is.null(o)) o else sub("^--file=", "", a[1])
  dirname(normalizePath(p))
})
paper <- dirname(here)
fig <- read.csv(file.path(paper, "Pakkenberg_Gundersen_1997_Figure2.csv"),
                stringsAsFactors = FALSE)
snap <- read.csv(file.path(paper, "Pakkenberg_Gundersen_1997_Figure2_snapshot.csv"),
                 stringsAsFactors = FALSE, check.names = FALSE)
tab <- read.csv(file.path(paper, "Pakkenberg_Gundersen_1997_Tables1-3.csv"),
                stringsAsFactors = FALSE)
txt <- read.csv(file.path(paper, "Pakkenberg_Gundersen_1997_ResultsText.csv"),
                stringsAsFactors = FALSE)

rows <- list()
add <- function(check_id, basis, observed, printed, tolerance, status, note = "") {
  rows[[length(rows) + 1]] <<- data.frame(
    check_id = check_id, basis = basis, observed = observed, printed = printed,
    difference = if (is.numeric(observed) && is.numeric(printed)) observed - printed else NA,
    tolerance = tolerance, status = status, note = note, stringsAsFactors = FALSE)
}
verdict <- function(diff, tol) if (abs(diff) <= tol) "pass" else "mismatch"

pa <- fig[fig$panel == "a", ]
pb <- fig[fig$panel == "b", ]
pc <- fig[fig$panel == "c", ]
geo <- function(v) { lv <- log(v); c(mean = exp(mean(lv)), cv = exp(sd(lv)) - 1) }

## counts -----------------------------------------------------------------
add("fig2_count_a_male", "panel a filled (male) points vs the 62 male brains",
    sum(pa$sex == "male"), 62, "0", verdict(sum(pa$sex == "male") - 62, 0))
add("fig2_count_a_female", "panel a open (female) points vs the 32 female brains",
    sum(pa$sex == "female"), 32, "0", verdict(sum(pa$sex == "female") - 32, 0))
add("fig2_count_b_male", "panel b points vs the 62 male brains",
    nrow(pb), 62, "0", "mismatch",
    "1 subject not separately recoverable: its glyph is merged into the stack at figure pixels x 1858-1881, y 230-264 (see the item README)")
add("fig2_count_c_female", "panel c points vs the 32 female brains",
    nrow(pc), 32, "0", verdict(nrow(pc) - 32, 0))

## means and CVs (panel a vs Table 1) --------------------------------------
t1 <- tab[tab$table == "Table 1" & tab$variable_code == "NeuronNumber", ]
printed_geo <- function(g) as.numeric(t1$value_as_printed[t1$group == g]) # billion
printed_cv  <- function(g) as.numeric(t1$cv_as_printed[t1$group == g])
for (g in c("Male", "Female", "All")) {
  v <- if (g == "All") pa$neuron_number_as_printed else
         pa$neuron_number_as_printed[pa$sex == tolower(g)]
  gm <- geo(v)
  add(sprintf("fig2_geomean_%s", tolower(g)),
      sprintf("geometric mean of panel a %s points vs Table 1 printed geometric mean (billion)", g),
      round(gm[["mean"]], 2), printed_geo(g), "0.7 (3%)",
      verdict(gm[["mean"]] - printed_geo(g), 0.03 * printed_geo(g)))
  add(sprintf("fig2_cv_%s", tolower(g)),
      sprintf("log-based CV of panel a %s points vs Table 1 printed CV", g),
      round(gm[["cv"]], 3), printed_cv(g), "0.03",
      verdict(gm[["cv"]] - printed_cv(g), 0.03))
}

## range --------------------------------------------------------------------
add("fig2_range_min", "minimum panel a neuron number vs printed range low (billion)",
    round(min(pa$neuron_number_as_printed), 2), 14.7, "0.35",
    verdict(min(pa$neuron_number_as_printed) - 14.7, 0.35))
add("fig2_range_max", "maximum panel a neuron number vs printed range high (billion)",
    round(max(pa$neuron_number_as_printed), 2), 32.0, "0.35",
    verdict(max(pa$neuron_number_as_printed) - 32.0, 0.35))

## effects ------------------------------------------------------------------
fit <- lm(log(neuron_number_as_printed) ~ x_value + sex, data = pa)
age_pct <- (exp(coef(fit)[["x_value"]] * 70) - 1) * 100
add("fig2_age_effect_70y", "age effect over 70 years from the panel a regression vs printed (percent)",
    round(age_pct, 1), -9.5, "3.5", verdict(age_pct - (-9.5), 3.5))
gm_m <- geo(pa$neuron_number_as_printed[pa$sex == "male"])[["mean"]]
gm_f <- geo(pa$neuron_number_as_printed[pa$sex == "female"])[["mean"]]
sexdiff <- (gm_m - gm_f) / gm_m * 100
add("fig2_sexdiff_table1_form", "sex difference (M-F)/M from the panel a geometric means vs Table 1 printed (percent)",
    round(sexdiff, 1), 15.5, "1.5", verdict(sexdiff - 15.5, 1.5))
sex_ratio <- (exp(coef(fit)[["sexmale"]]) - 1) * 100
add("fig2_sexdiff_text_form", "sex difference from the panel a regression (sex coefficient) vs Results text printed (percent)",
    round(sex_ratio, 1), 16, "3", verdict(sex_ratio - 16, 3))

## panels b/c vs panel a -----------------------------------------------------
align_diffs <- function(A, B) {
  # sorted pairing allowing skips (dynamic-programming alignment, penalty 0.8)
  A <- sort(A); B <- sort(B); n <- length(A); k <- length(B); PEN <- 0.8
  D <- matrix(0, n + 1, k + 1); D[, 1] <- (0:n) * PEN; D[1, ] <- (0:k) * PEN
  for (i in 1:n) for (j in 1:k)
    D[i + 1, j + 1] <- min(D[i, j] + abs(A[i] - B[j]), D[i, j + 1] + PEN, D[i + 1, j] + PEN)
  i <- n; j <- k; diffs <- c(); unmatched <- c()
  while (i > 0 || j > 0) {
    if (i > 0 && j > 0 && abs(D[i + 1, j + 1] - (D[i, j] + abs(A[i] - B[j]))) < 1e-9) {
      diffs <- c(diffs, abs(A[i] - B[j])); i <- i - 1; j <- j - 1
    } else if (i > 0 && abs(D[i + 1, j + 1] - (D[i, j + 1] + PEN)) < 1e-9) {
      unmatched <- c(unmatched, A[i]); i <- i - 1
    } else { unmatched <- c(unmatched, -B[j]); j <- j - 1 }
  }
  list(diffs = diffs, unmatched = unmatched)
}
al_m <- align_diffs(pa$neuron_number_as_printed[pa$sex == "male"], pb$neuron_number_as_printed)
add("fig2_panels_male_maxdiff", "largest sorted-pair difference, panel a males vs panel b (billion)",
    round(max(al_m$diffs), 3), 0, "0.6", verdict(max(al_m$diffs), 0.6),
    sprintf("%d pairs; mean difference %.3f", length(al_m$diffs), mean(al_m$diffs)))
add("fig2_panels_male_unmatched", "panel a male values with no panel b counterpart (the merged-stack subject)",
    length(al_m$unmatched), 1, "0", verdict(length(al_m$unmatched) - 1, 0),
    sprintf("unmatched value %.2f billion", al_m$unmatched))
al_f <- align_diffs(pa$neuron_number_as_printed[pa$sex == "female"], pc$neuron_number_as_printed)
add("fig2_panels_female_maxdiff", "largest sorted-pair difference, panel a females vs panel c (billion)",
    round(max(al_f$diffs), 3), 0, "0.6", verdict(max(al_f$diffs), 0.6),
    sprintf("%d pairs; mean difference %.3f", length(al_f$diffs), mean(al_f$diffs)))
add("fig2_panels_female_unmatched", "panel a female values with no panel c counterpart",
    length(al_f$unmatched), 0, "0", verdict(length(al_f$unmatched), 0))

## crosses -------------------------------------------------------------------
cr <- snap[snap$row_type == "mean_cross", ]
cr_h <- tapply(as.numeric(cr$x_value), cr$series_as_printed, mean)
cr_n <- tapply(as.numeric(cr$y_value), cr$series_as_printed, mean)
add("fig2_cross_height_male", "mean-cross body height, male (mean of panels b and c) vs printed sample mean (cm)",
    round(cr_h[["Male mean (printed cross)"]], 1), 175, "1.5",
    verdict(cr_h[["Male mean (printed cross)"]] - 175, 1.5))
add("fig2_cross_height_female", "mean-cross body height, female (mean of panels b and c) vs printed sample mean (cm)",
    round(cr_h[["Female mean (printed cross)"]], 1), 161, "1.5",
    verdict(cr_h[["Female mean (printed cross)"]] - 161, 1.5))
add("fig2_cross_neurons_male", "mean-cross neuron number, male (mean of panels b and c) vs Table 1 printed (billion)",
    round(cr_n[["Male mean (printed cross)"]], 2), 22.8, "0.6",
    verdict(cr_n[["Male mean (printed cross)"]] - 22.8, 0.6))
add("fig2_cross_neurons_female", "mean-cross neuron number, female (mean of panels b and c) vs Table 1 printed (billion)",
    round(cr_n[["Female mean (printed cross)"]], 2), 19.3, "0.6",
    verdict(cr_n[["Female mean (printed cross)"]] - 19.3, 0.6))

## items: Tables vs Results Text ----------------------------------------------
txt_geo <- function(g) as.numeric(txt$value_as_printed[txt$measure == "Neurons" &
                              txt$stat == "geometric mean" & txt$sex == g])
for (g in c("Male", "Female")) {
  add(sprintf("items_geomean_%s", tolower(g)),
      sprintf("Tables item vs Results Text item: neuron-number geometric mean, %s (billion)", g),
      txt_geo(g), printed_geo(g), "0", verdict(txt_geo(g) - printed_geo(g), 0))
}
add("items_sexdiff_rounding", "sex difference as printed in the Results text vs Table 1 (percent)",
    16, 15.5, "as printed", "note",
    "the paper prints 15.5% in Table 1 and 16% in the text; both are kept as printed in their items")

out <- do.call(rbind, rows)
write.csv(out, file.path(here, "Pakkenberg_Gundersen_1997_Figure2_internal_check.csv"),
          row.names = FALSE)
print(out[, c("check_id", "observed", "printed", "difference", "status")])
message("internal check: ", sum(out$status == "pass"), " pass, ",
        sum(out$status == "mismatch"), " mismatch, ",
        sum(out$status == "note"), " note, of ", nrow(out))
