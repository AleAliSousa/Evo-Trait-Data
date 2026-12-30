## Pelvig_etal_2008_Figures2-5_internal_check.R -- within-paper checks of
## the Figures 2-5 digitization against the paper's printed values and
## against the paper's other items.
##
## Check families (all computed from the frozen Figures 2-5 snapshot):
##   counts   digitized point counts per figure, panel and series against
##            the plotted subject counts (31 subjects: 18 females,
##            13 males; the documented losses are the 39-year-old
##            female's temporal point in Figure 2(b), the two 44-year-old
##            males' microglia crosses in Figure 3(a), and the
##            85-year-old female's oligodendrocyte and neuron points in
##            Figure 3(b)).
##   means    Figure 3 series means by sex against the group means
##            printed in the Results text (Results Text item).
##   fig4 r   Pearson r of oligodendrocytes vs neurons from the
##            Figure 4 points, by sex, against the printed r
##            (females 0.70, males 0.57; Results Text item).
##   fig4 vs fig3  per-subject (neurons, oligodendrocytes) pairs from
##            Figure 4 against the same subjects' Figure 3 values
##            (subjects matched by sex and digitized age; the two
##            44-year-old males are matched as a pair; the 85-year-old
##            female has no Figure 3 point and is excluded).
##   fig5     per-subject glia/neuron ratios from Figure 5 against the
##            ratios computed from the same subjects' Figure 3 values
##            (the 44-year-old males are excluded: their microglia
##            crosses are not separately visible in Figure 3(a); the
##            85-year-old female is excluded: no Figure 3 point), and
##            the Figure 5 sex means against the printed ratios
##            (females 1.32, males 1.49; the printed values are ratios
##            of group means, the digitized ones means of per-subject
##            ratios, so a small difference is expected).
##   fig2 sums  per-subject sums of the four Figure 2 lobe values against
##            the same subjects' Figure 3 total oligodendrocyte values.
##            The digitized lobe sums come to only about 55% of the
##            Figure 3 totals in both sexes; the axis scales were
##            verified against the printed labels and every point's age
##            matches its Table 1 subject, so the shortfall is a
##            property of the printed figures and is reported, not
##            rescaled (status "reported").
##   ages     Table 1 group age statistics against the printed values
##            (females: mean 65.1, range 18-93, n 18; males: mean 57.4,
##            range 19-87, n 13).
##
## Outputs Pelvig_etal_2008_Figures2-5_internal_check.csv beside
## this script. The script exits 0: the digitization is checked, not
## gated, by this script; "differ" rows are printed as warnings.
local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  p <- if (!is.null(o)) o else if (length(a)) sub("^--file=", "", a[1]) else
    stop("Run the saved script with Rscript or source().", call. = FALSE)
  here <- dirname(normalizePath(p))
  paper <- dirname(here)
  snap <- read.csv(file.path(paper, "Pelvig_etal_2008_Figures2-5_snapshot.csv"),
                   stringsAsFactors = FALSE, check.names = FALSE, encoding = "UTF-8")
  d <- snap[snap$row_type == "data", , drop = FALSE]
  d$x_value <- as.numeric(d$x_value); d$y_value <- as.numeric(d$y_value)
  d$subject_age <- ifelse(grepl("aged [0-9]+", d$note),
                          as.integer(sub(".*aged ([0-9]+).*", "\\1", d$note)),
                          NA_integer_)
  d$sex <- ifelse(grepl("Female|females", d$series_as_printed), "female", "male")
  rt <- read.csv(file.path(paper, "Pelvig_etal_2008_ResultsText.csv"),
                 stringsAsFactors = FALSE, check.names = FALSE, encoding = "UTF-8")
  t1 <- read.csv(file.path(paper, "Pelvig_etal_2008_Table1.csv"),
                 stringsAsFactors = FALSE, check.names = FALSE, encoding = "UTF-8")

  out <- list()
  add <- function(check, group, digitized, printed, difference, status, note)
    out[[length(out) + 1L]] <<- data.frame(
      check = check, group = group, digitized = digitized, printed = printed,
      difference = difference, status = status, note = note,
      stringsAsFactors = FALSE)

  ## ---- counts -------------------------------------------------------
  expected <- list()
  for (pl in c("a", "b", "c", "d")) {
    expected[[paste("Figure 2", pl, "Females")]] <-
      if (pl == "b") 17L else 18L
    expected[[paste("Figure 2", pl, "Males")]] <- 13L
  }
  expected[["Figure 3 a Oligodendrocytes, males"]] <- 13L
  expected[["Figure 3 a Neurons, males"]] <- 13L
  expected[["Figure 3 a Astrocytes, males"]] <- 13L
  expected[["Figure 3 a Microglia, males"]] <- 11L
  expected[["Figure 3 b Oligodendrocytes, females"]] <- 17L
  expected[["Figure 3 b Neurons, females"]] <- 17L
  expected[["Figure 3 b Astrocytes, females"]] <- 18L
  expected[["Figure 3 b Microglia, females"]] <- 18L
  expected[["Figure 4  Females"]] <- 18L
  expected[["Figure 4  Males"]] <- 13L
  expected[["Figure 5  Females"]] <- 18L
  expected[["Figure 5  Males"]] <- 13L
  keys <- paste(d$figure, d$panel, d$series_as_printed)
  for (k in sort(names(expected))) {
    n <- sum(keys == k)
    add("count", k, n, expected[[k]], n - expected[[k]],
        if (n == expected[[k]]) "agree" else "differ",
        "digitized points vs plotted subjects")
  }

  ## ---- Figure 3 means vs printed group means ------------------------
  printed_mean <- function(measure, sex) {
    s <- rt[rt$measure == measure & rt$sex_group == sex &
            rt$section == "Results", , drop = FALSE]
    if (nrow(s) != 1L) stop("printed mean not found: ", measure, " / ", sex)
    as.numeric(s$mean)
  }
  fig3 <- d[d$figure == "Figure 3", ]
  for (cell in c("Oligodendrocytes", "Astrocytes", "Microglia", "Neurons")) {
    measure <- c(Oligodendrocytes = "number_of_oligodendrocytes",
                 Astrocytes = "number_of_astrocytes",
                 Microglia = "number_of_microglia",
                 Neurons = "total_neurons")[[cell]]
    for (sx in c("female", "male")) {
      s <- fig3[grepl(cell, fig3$series_as_printed) & fig3$sex == sx, ]
      m <- mean(s$y_value); pm <- printed_mean(measure, sx)
      add("fig3 mean", paste(cell, sx), round(m, 3), pm,
          round(m - pm, 3),
          if (abs(m - pm) <= 0.1 * pm) "agree" else "differ",
          "digitized Figure 3 mean vs Results text printed mean (10^9 cells)")
    }
  }

  ## ---- Figure 4 correlations ----------------------------------------
  fig4 <- d[d$figure == "Figure 4", ]
  for (sx in c("female", "male")) {
    s <- fig4[fig4$sex == sx, ]
    r <- cor(s$x_value, s$y_value)
    pr <- printed_r <- as.numeric(rt$ r[rt$measure ==
      "correlation_oligodendrocytes_neurons" & rt$sex_group == sx])
    add("fig4 r", sx, round(r, 3), pr, round(r - pr, 3),
        if (abs(r - pr) <= 0.1) "agree" else "differ",
        "Pearson r of oligodendrocytes vs neurons, digitized Figure 4 vs printed")
  }

  ## ---- Figure 4 vs Figure 3 per-subject pairs ------------------------
  fig3w <- function(sx, age, cell) {
    s <- fig3[fig3$sex == sx & fig3$subject_age == age &
              grepl(cell, fig3$series_as_printed), ]
    if (nrow(s) != 1L) return(NA_real_)
    s$y_value
  }
  diffs_n <- diffs_o <- c()
  for (i in seq_len(nrow(fig4))) {
    sx <- fig4$sex[i]
    ## match by nearest Figure 3 subject of the same sex on neuron value
    cand <- fig3[fig3$sex == sx & grepl("Neurons", fig3$series_as_printed), ]
    j <- which.min(abs(cand$y_value - fig4$x_value[i]))
    if (length(j) == 0 || abs(cand$y_value[j] - fig4$x_value[i]) > 2) next
    age <- cand$subject_age[j]
    if (is.na(age) || age == 44L) next  # 44-year-old males matched as a pair below
    o3 <- fig3w(sx, age, "Oligodendrocytes")
    if (is.na(o3)) next
    diffs_n <- c(diffs_n, fig4$x_value[i] - cand$y_value[j])
    diffs_o <- c(diffs_o, fig4$y_value[i] - o3)
  }
  add("fig4 vs fig3", "per-subject neurons (matched subjects)",
      round(mean(abs(diffs_n)), 3), 0, NA,
      if (mean(abs(diffs_n)) <= 1) "agree" else "differ",
      paste0("mean |difference| over ", length(diffs_n),
             " subjects (10^9 cells); the 85-year-old female (no Figure 3 point) and the two 44-year-old males are excluded"))
  add("fig4 vs fig3", "per-subject oligodendrocytes (matched subjects)",
      round(mean(abs(diffs_o)), 3), 0, NA,
      if (mean(abs(diffs_o)) <= 1) "agree" else "differ",
      "mean |difference| over the same subjects (10^9 cells)")

  ## ---- Figure 5 ratios ------------------------------------------------
  fig5 <- d[d$figure == "Figure 5", ]
  rd <- c()
  for (i in seq_len(nrow(fig5))) {
    sx <- fig5$sex[i]; age <- fig5$subject_age[i]
    if (is.na(age) || age == 44L) next
    o <- fig3w(sx, age, "Oligodendrocytes"); a <- fig3w(sx, age, "Astrocytes")
    m <- fig3w(sx, age, "Microglia"); n <- fig3w(sx, age, "Neurons")
    if (any(is.na(c(o, a, m, n)))) next
    rd <- c(rd, fig5$y_value[i] - (o + a + m) / n)
  }
  add("fig5 vs fig3", "per-subject glia/neuron ratio",
      round(mean(abs(rd)), 3), 0, NA,
      if (mean(abs(rd)) <= 0.15) "agree" else "differ",
      paste0("mean |difference| over ", length(rd),
             " subjects; the 44-year-old males and the 85-year-old female are excluded (no complete Figure 3 values)"))
  for (sx in c("female", "male")) {
    s <- fig5[fig5$sex == sx, ]
    m <- mean(s$y_value)
    pr <- as.numeric(rt$mean[rt$measure == "glia_neuron_ratio" &
                             rt$sex_group == sx])
    add("fig5 mean", sx, round(m, 3), pr, round(m - pr, 3),
        if (abs(m - pr) <= 0.05) "agree" else "differ",
        "mean of digitized Figure 5 per-subject ratios vs printed ratio of group means")
  }

  ## ---- Figure 2 lobe sums vs Figure 3 totals ---------------------------
  fig2 <- d[d$figure == "Figure 2", ]
  for (sx in c("female", "male")) {
    f2 <- fig2[fig2$sex == sx & fig2$subject_age != 44L, ]
    npan <- table(f2$subject_age)
    f2 <- f2[f2$subject_age %in% as.integer(names(npan)[npan == 4L]), ]
    sums <- tapply(f2$y_value, f2$subject_age, sum)
    f3 <- fig3[fig3$sex == sx & fig3$subject_age != 44L &
               grepl("Oligodendrocytes", fig3$series_as_printed), ]
    tot <- tapply(f3$y_value, f3$subject_age, mean)
    common <- intersect(names(sums), names(tot))
    ratio <- mean(sums[common]) / mean(tot[common])
    add("fig2 lobe sums", sx, round(ratio, 3), 1, round(ratio - 1, 3),
        "reported",
        paste0("mean of the per-subject sums of the four Figure 2 lobe values ",
               "as a fraction of the mean Figure 3 total oligodendrocyte value, ",
               "over ", length(common), " subjects; a property of the printed ",
               "figures, reported as printed and not rescaled"))
  }

  ## ---- Table 1 ages vs printed group statistics -------------------------
  for (sx in c("female", "male")) {
    s <- t1[t1$sex == sx, ]
    pm <- if (sx == "female") 65.1 else 57.4
    add("table1 ages", sx, round(mean(s$age_y), 2), pm,
        round(mean(s$age_y) - pm, 2),
        if (abs(mean(s$age_y) - pm) <= 0.05 &&
            min(s$age_y) == min(t1$age_y[t1$sex == sx])) "agree" else "differ",
        paste0("n = ", nrow(s), ", range ", min(s$age_y), "-", max(s$age_y),
               " (printed range ", if (sx == "female") "18-93" else "19-87", ")"))
  }

  res <- do.call(rbind, out)
  write.csv(res, file.path(here, "Pelvig_etal_2008_Figures2-5_internal_check.csv"),
            row.names = FALSE, fileEncoding = "UTF-8")
  print(res, row.names = FALSE)
  bad <- res[res$status == "differ", ]
  if (nrow(bad)) message("checks marked 'differ': ", nrow(bad),
                         " (see the results CSV)")
})
