## CastroFonseca_etal_2023_Figure4_internal_check.R -- within-paper check
## of the Figure 4 digitization against the paper's printed values.
##
## Three check families, computed from the Figure 4 snapshot (the frozen
## digitization), per panel (A-E) and series (Total amount of cells,
## Non-neuronal cells, Neurons) and measure column (Absolute numbers,
## Density):
##   count  digitized point count vs the 43 subjects of the study (the
##          figure plots one point per subject per panel and series;
##          shortfalls are glyphs that coincide or are fully occluded in
##          the printed raster and cannot be separated from the pixels);
##   mean   digitized series mean vs the whole-sample value printed in
##          the Results text / Figure 5 of the same paper, taken from
##          the Results Text item's analysis CSV (the Figure 4 lobes sum
##          over the same 43 subjects). For the total-cells series the
##          printed counterpart is the sum of the printed neuron and
##          non-neuronal means; for total density it is the ratio of the
##          printed total cells to the printed lobe mass (a ratio of
##          means, so a few percent deviation is expected: the mean of
##          the per-subject densities is not the ratio of the means);
##   r, P   Pearson r and P of value vs age from the digitized points vs
##          the r/P printed in the figure, for the five series the figure
##          annotates (panel A non-neuronal cells and neurons, absolute
##          numbers; panel B total cells, non-neuronal cells and
##          neurons, absolute numbers; the series assignment is the one
##          printed in the Results text, pp. 8659-8660, because the
##          figure's callout boxes sit between the bands). r passes
##          within |difference| <= 0.15; P passes when the digitized and
##          printed values fall on the same side of 0.05.
##
## Outputs CastroFonseca_etal_2023_Figure4_internal_check.csv
## beside this script. Warnings are printed for the series whose P
## significance verdict differs from the printed one; the script exits 0
## (the digitization is checked, not gated, by this script).
local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  p <- if (!is.null(o)) o else if (length(a)) sub("^--file=", "", a[1]) else
    stop("Run the saved script with Rscript or source().", call. = FALSE)
  here <- dirname(normalizePath(p))
  paper <- dirname(here)
  snap <- read.csv(file.path(paper, "CastroFonseca_etal_2023_Figure4_snapshot.csv"),
                   stringsAsFactors = FALSE, check.names = FALSE, encoding = "UTF-8")
  d <- snap[snap$row_type == "data", , drop = FALSE]
  rt <- read.csv(file.path(paper, "CastroFonseca_etal_2023_ResultsText.csv"),
                 stringsAsFactors = FALSE, check.names = FALSE, encoding = "UTF-8")

  ## Printed whole-sample means from the Results Text item (Figure 5
  ## values, both sexes): structure -> list of printed means.
  printed_mean <- function(structure, measure) {
    s <- rt[rt$section == "Figure 5" & rt$structure == structure &
            rt$measure == measure & rt$sex_group == "both sexes", , drop = FALSE]
    if (nrow(s) != 1L) stop("printed mean not found: ", structure, " / ", measure)
    as.numeric(s$mean)
  }
  structures <- c(A = "Cerebral cortex", B = "Frontal lobe", C = "Parietal lobe",
                  D = "Temporal lobe", E = "Occipital lobe")
  means <- list()
  for (pl in names(structures)) {
    st <- structures[[pl]]
    tot_abs <- printed_mean(st, "neurons") + printed_mean(st, "non_neuronal_cells")
    tot_den <- tot_abs / printed_mean(st, "cortex_mass") * 1000
    means[[pl]] <- c("Absolute numbers|Total amount of cells" = tot_abs,
                     "Absolute numbers|Non-neuronal cells" = printed_mean(st, "non_neuronal_cells"),
                     "Absolute numbers|Neurons" = printed_mean(st, "neurons"),
                     "Density|Total amount of cells" = tot_den,
                     "Density|Non-neuronal cells" = printed_mean(st, "non_neuronal_density"),
                     "Density|Neurons" = printed_mean(st, "neuron_density"))
  }
  ## Printed r/P in the figure (series assignment from the Results text).
  printed_rp <- list(
    "A|Absolute numbers|Non-neuronal cells" = c(r = -0.34, P = 0.027),
    "A|Absolute numbers|Neurons" = c(r = -0.08, P = 0.59),
    "B|Absolute numbers|Total amount of cells" = c(r = -0.39, P = 0.009),
    "B|Absolute numbers|Non-neuronal cells" = c(r = -0.40, P = 0.008),
    "B|Absolute numbers|Neurons" = c(r = -0.10, P = 0.54))

  series_order <- c("Total amount of cells", "Non-neuronal cells", "Neurons")
  rows <- list(); k <- 0L
  add <- function(check_id, basis, observed, printed, difference, tolerance, status, note) {
    k <<- k + 1L
    rows[[k]] <<- data.frame(check_id = check_id, basis = basis,
                             observed = observed, printed = printed,
                             difference = difference, tolerance = tolerance,
                             status = status, note = note, stringsAsFactors = FALSE)
  }
  for (pl in names(structures)) {
    for (ms in c("Absolute numbers", "Density")) {
      for (sr in series_order) {
        s <- d[d$panel == pl & d$measure == ms & d$series_as_printed == sr, , drop = FALSE]
        tag <- paste0(pl, " ", ms, " / ", sr)
        n <- nrow(s)
        add(paste0("fig4_count_", pl, "_", ifelse(ms == "Absolute numbers", "abs", "den"),
                   "_", switch(sr, "Total amount of cells" = "total",
                               "Non-neuronal cells" = "nonneuronal", "Neurons" = "neurons")),
            paste0("point count vs the 43 subjects (", tag, ")"),
            n, 43, n - 43, 0, if (n == 43) "pass" else "mismatch",
            if (n == 43) "all subjects recovered" else
              paste0(43 - n, " subject(s) not separately recoverable: glyphs coincide or are fully occluded in the printed raster"))
        pm <- unname(means[[pl]][paste0(ms, "|", sr)])
        obs_mean <- mean(as.numeric(s$y_value))
        add(paste0("fig4_mean_", pl, "_", ifelse(ms == "Absolute numbers", "abs", "den"),
                   "_", switch(sr, "Total amount of cells" = "total",
                               "Non-neuronal cells" = "nonneuronal", "Neurons" = "neurons")),
            paste0("series mean vs printed (", tag, ")"),
            round(obs_mean, 3), pm, round(obs_mean - pm, 3), round(0.10 * pm, 3),
            if (abs(obs_mean - pm) <= 0.10 * pm) "pass" else "mismatch",
            if (sr == "Total amount of cells" && ms == "Absolute numbers")
              "printed counterpart = printed neuron mean + printed non-neuronal mean (Results text / Figure 5)"
            else if (sr == "Total amount of cells" && ms == "Density")
              "printed counterpart derived as printed total cells / printed lobe mass (ratio of means; a few percent deviation from the mean of per-subject densities is expected)"
            else "printed whole-sample mean (Results text / Figure 5, both sexes)")
        key <- paste0(pl, "|", ms, "|", sr)
        if (key %in% names(printed_rp)) {
          ct <- suppressWarnings(cor.test(as.numeric(s$x_value), as.numeric(s$y_value),
                                          method = "pearson"))
          pr <- printed_rp[[key]]
          add(paste0("fig4_r_", pl, "_", switch(sr, "Total amount of cells" = "total",
                                                "Non-neuronal cells" = "nonneuronal",
                                                "Neurons" = "neurons")),
              paste0("Pearson r of value vs age vs printed in Figure 4 (", tag, ")"),
              round(unname(ct$estimate), 3), pr[["r"]],
              round(unname(ct$estimate) - pr[["r"]], 3), 0.15,
              if (abs(unname(ct$estimate) - pr[["r"]]) <= 0.15) "pass" else "mismatch",
              paste0("digitized n = ", n, " of 43"))
          same_side <- (ct$p.value < 0.05) == (pr[["P"]] < 0.05)
          add(paste0("fig4_P_", pl, "_", switch(sr, "Total amount of cells" = "total",
                                                "Non-neuronal cells" = "nonneuronal",
                                                "Neurons" = "neurons")),
              paste0("P of value vs age vs printed in Figure 4 (", tag, ")"),
              round(ct$p.value, 4), pr[["P"]],
              round(ct$p.value - pr[["P"]], 4), "same side of 0.05",
              if (same_side) "pass" else "mismatch",
              paste0("digitized n = ", n, " of 43"))
        }
      }
    }
  }
  res <- do.call(rbind, rows)
  out <- file.path(here, "CastroFonseca_etal_2023_Figure4_internal_check.csv")
  write.csv(res, out, row.names = FALSE, na = "", fileEncoding = "UTF-8")
  bad_p <- res[grepl("^fig4_P_", res$check_id) & res$status != "pass", , drop = FALSE]
  for (i in seq_len(nrow(bad_p)))
    warning("P significance verdict differs from the printed figure: ",
            bad_p$basis[i], " (digitized P = ", bad_p$observed[i],
            ", printed P = ", bad_p$printed[i], ")", call. = FALSE)
  message("Figure 4 internal check: ", nrow(res), " checks; ",
          sum(res$status == "pass"), " pass, ",
          sum(res$status != "pass"), " mismatch (",
          sum(grepl("^fig4_count_", res$check_id) & res$status != "pass"),
          " point-count shortfalls, ",
          sum(grepl("^fig4_mean_", res$check_id) & res$status != "pass"),
          " means, ", sum(grepl("^fig4_r_", res$check_id) & res$status != "pass"),
          " r, ", nrow(bad_p), " P verdicts)")
})
