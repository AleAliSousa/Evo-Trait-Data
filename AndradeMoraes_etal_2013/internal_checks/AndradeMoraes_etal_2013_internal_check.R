## AndradeMoraes_etal_2013_internal_check.R -- internal check for the
## Andrade-Moraes et al. (2013) item set.
##
## Andrade-Moraes, C. H., et al. (2013). Cell number changes in Alzheimer's
## disease relate to dementia, not to plaques and tangles. Brain, 136(12),
## 3738-3752. https://doi.org/10.1093/brain/awt273
##
## The same printed quantities appear in up to three places in the paper:
## Supplementary Tables 1-10 (means), the Results prose (means, percent
## comparisons and two aggregates that exist only in prose) and the bar
## charts of Figures 3-6 (the same means, drawn, with SD error bars).
## This script cross-verifies every overlap, recomputes the paper's
## composite structures from their printed components, and compares
## Table 1's per-case masses with Supplementary Table 10's group means.
## It reads only the built analysis tables of the three items and the
## figure digitization produced by
## AndradeMoraes_etal_2013_digitize_figures.py (same folder).
##
## Output: AndradeMoraes_etal_2013_internal_check.csv (this
## folder), one row per check with both values, the difference and a
## verdict. Verdicts: agree / agree_rounding (within the rounding of the
## less precise printing) / low_resolution_bar (figure bar under 15 px
## tall: not readable to 5% at 175 ppi) / discrepancy (a real difference
## between two printings in the paper, reported, never adjusted).

options(stringsAsFactors = FALSE)
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  if (!is.null(o)) return(normalizePath(o))
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript file.R", call. = FALSE)
})
here <- dirname(.sp)
paper_dir <- dirname(here)
sup <- read.csv(file.path(paper_dir, "AndradeMoraes_etal_2013_SupplementaryTables1-10.csv"),
                check.names = FALSE, encoding = "UTF-8")
txt <- read.csv(file.path(paper_dir, "AndradeMoraes_etal_2013_ResultsText.csv"),
                check.names = FALSE, encoding = "UTF-8")
tab1 <- read.csv(file.path(paper_dir, "AndradeMoraes_etal_2013_Table1.csv"),
                 check.names = FALSE, encoding = "UTF-8")
fig <- read.csv(file.path(here, "AndradeMoraes_etal_2013_figure_digitization.csv"),
                check.names = FALSE, encoding = "UTF-8")
sup <- sup[sup$row_type == "data", ]
txt <- txt[txt$row_type == "data", ]
tab1 <- tab1[tab1$row_type == "data", ]

out <- list()
add <- function(check_type, table_no, structure, measure, group,
                value_a, source_a, value_b, source_b, verdict, note = "") {
  d <- if (is.na(value_a) || is.na(value_b)) NA_real_ else value_b - value_a
  pc <- if (is.na(d) || is.na(value_a) || value_a == 0) NA_real_ else 100 * d / value_a
  out[[length(out) + 1]] <<- data.frame(
    check_type = check_type, table_no = table_no, structure = structure,
    measure = measure, diagnosis_group = group, value_a = value_a, source_a = source_a,
    value_b = value_b, source_b = source_b, difference = d, pct_difference = pc,
    verdict = verdict, note = note, stringsAsFactors = FALSE)
}
sup_val <- function(table_no, measure, group, printed = TRUE) {
  r <- sup[sup$table_no == table_no & sup$measure == measure &
           sup$diagnosis_group == group, ]
  if (nrow(r) != 1) return(NA_real_)
  if (printed) r$value_as_printed else r$value
}
decimals <- function(x) {
  x <- sub("\\.?0+$", "", format(x, scientific = FALSE, trim = TRUE))
  if (!grepl(".", x, fixed = TRUE)) 0L else nchar(sub("^.*\\.", "", x))
}

## ---- A. Results text group means vs Supplementary Tables 1-10 ---------------
table_of <- c("Cerebellum" = 1, "Hippocampal formation and amygdala" = 2,
              "Frontal lobe grey matter" = 3, "Frontal lobe white matter" = 4,
              "Other lobes grey matter" = 5, "Other lobes white matter" = 6,
              "Entire cerebral cortex (grey matter)" = 7,
              "Subcortical white matter (total)" = 8,
              "Remaining brain regions" = 9, "Whole brain" = 10)
gm <- txt[txt$record_kind == "group_mean" & txt$structure %in% names(table_of), ]
for (i in seq_len(nrow(gm))) {
  r <- gm[i, ]
  tn <- unname(table_of[r$structure])
  sv <- sup_val(tn, r$measure, r$diagnosis_group, printed = FALSE)
  ## compare in project units (million cells / million cells per g / % / g)
  tol <- 0.5 * 10^(-decimals(r$mean_as_printed)) *
         if (r$unit_as_printed == "billion") 1000 else 1
  d <- abs(r$mean - sv)
  add("text_vs_supplement", tn, r$structure, r$measure, r$diagnosis_group,
      sv, paste0("Supplementary Table ", tn), r$mean, "Results text",
      if (is.na(d)) "mismatch" else if (d <= tol + 1e-9) "agree_rounding" else "discrepancy",
      if (is.na(d)) "no supplement counterpart found" else
        sprintf("text prints %s %s; supplement %s (project units)", r$mean_as_printed,
                r$unit_as_printed, sv))
}

## ---- B. Printed percent comparisons, recomputed from the supplement ---------
pc_rows <- txt[txt$record_kind == "percent_difference", ]
for (i in seq_len(nrow(pc_rows))) {
  r <- pc_rows[i, ]
  tn <- unname(table_of[r$structure])
  ga <- if (r$diagnosis_group == "AD vs Control") "Control" else "ASYMAD"
  a <- sup_val(tn, r$measure, ga); b <- sup_val(tn, r$measure, "AD")
  recomp <- 100 * (b - a) / a
  printed <- as.numeric(sub(".*?(\\d+).*", "\\1", r$percent_as_printed))
  direction_ok <- (grepl("increase", r$percent_as_printed) && recomp > 0) ||
                  (grepl("reduction", r$percent_as_printed) && recomp < 0)
  add("percent_recompute", tn, r$structure, r$measure, r$diagnosis_group,
      printed, "Results text (printed percent)", abs(recomp),
      paste0("recomputed from Supplementary Table ", tn),
      if (direction_ok && abs(abs(recomp) - printed) <= 1.6) "agree_rounding"
        else "discrepancy",
      sprintf("printed '%s'; recomputed %+.1f%%", r$percent_as_printed, recomp))
}

## ---- C. Figures 3-6 digitized bar heights vs Supplementary Tables 1-10 ------
for (i in seq_len(nrow(fig))) {
  r <- fig[i, ]
  meas <- if (r$kind == "absolute") r$measure else
    c(Neurons = "NeuronalDensity", NonNeuronalCells = "NonNeuronalDensity",
      TotalCells = "TotalDensity")[r$measure]
  sv <- sup_val(r$table_no, meas, r$diagnosis_group)
  pct <- 100 * (r$mean_digitized - sv) / sv
  verdict <- if (r$bar_height_px < 15) "low_resolution_bar" else
    if (abs(pct) <= 5) "agree" else "discrepancy"
  add("figure_vs_supplement", r$table_no,
      sup$structure[sup$table_no == r$table_no][1], meas, r$diagnosis_group,
      sv, paste0("Supplementary Table ", r$table_no), r$mean_digitized,
      paste0("Figure ", r$figure, r$panel, " (digitized)"), verdict,
      sprintf("bar height %.0f px; digitized SD %s %s", r$bar_height_px,
              r$sd_digitized, r$unit))
}

## ---- D. Component sums and derived rows inside the supplement ---------------
groups <- c("Control", "ASYMAD", "AD")
sum_check <- function(target_table, parts, measure, group) {
  tv <- sup_val(target_table, measure, group)
  pv <- sum(vapply(parts, function(t) sup_val(t, measure, group), numeric(1)))
  tol <- 0.005 * (length(parts) + 1) + 0.001
  add("component_sum", target_table,
      sup$structure[sup$table_no == target_table][1], measure, group,
      tv, paste0("Supplementary Table ", target_table), pv,
      paste0("sum of Tables ", paste(parts, collapse = "+")),
      if (abs(tv - pv) <= tol) "agree_rounding" else "discrepancy",
      sprintf("printed %.2f; components sum to %.2f", tv, pv))
}
for (g in groups) {
  for (m in c("Mass", "Neurons", "NonNeuronalCells", "TotalCells")) {
    sum_check(7, c(3, 5), m, g)
    sum_check(8, c(4, 6), m, g)
    sum_check(10, c(1, 2, 7, 8, 9), m, g)
  }
  for (tn in 1:10) {
    n <- sup_val(tn, "Neurons", g); nn <- sup_val(tn, "NonNeuronalCells", g)
    tt <- sup_val(tn, "TotalCells", g)
    add("component_sum", tn, sup$structure[sup$table_no == tn][1], "TotalCells", g,
        tt, paste0("Supplementary Table ", tn), n + nn, "neurons + non-neuronal",
        if (abs(tt - (n + nn)) <= 0.016) "agree_rounding" else "discrepancy", "")
    p1 <- sup_val(tn, "NeuronsPct", g); p2 <- sup_val(tn, "NonNeuronalPct", g)
    add("component_sum", tn, sup$structure[sup$table_no == tn][1], "NeuronsPct+NonNeuronalPct",
        g, 100, "definition", p1 + p2, paste0("Supplementary Table ", tn),
        if (abs(p1 + p2 - 100) <= 0.021) "agree_rounding" else "discrepancy",
        if (abs(p1 + p2 - 100) <= 0.021) "" else
          "the two printed percentage rows do not sum to 100; each row was evidently computed and rounded independently of the printed means")
    ratio <- sup_val(tn, "NonNeuronalPerNeuronalRatio", g)
    tol_ratio <- ratio * (0.005 / nn + 0.005 / n) + 0.006
    add("component_sum", tn, sup$structure[sup$table_no == tn][1],
        "NonNeuronalPerNeuronalRatio", g, ratio, paste0("Supplementary Table ", tn),
        nn / n, "non-neuronal / neurons recomputed",
        if (abs(ratio - nn / n) <= tol_ratio) "agree_rounding" else "discrepancy",
        "tolerance propagates the rounding of the two printed means")
    mass <- sup_val(tn, "Mass", g)
    nd <- sup_val(tn, "NeuronalDensity", g)
    tol_dens <- nd * (0.005 / n + 0.005 / mass) + 0.016
    add("component_sum", tn, sup$structure[sup$table_no == tn][1], "NeuronalDensity", g,
        nd, paste0("Supplementary Table ", tn), n * 1000 / mass,
        "neurons (billion) x 1000 / mass (g)",
        if (abs(nd - n * 1000 / mass) <= tol_dens) "agree_rounding" else "discrepancy",
        "tolerance propagates the rounding of the printed means")
  }
}

## ---- E. Prose-only aggregates ------------------------------------------------
rng_rows <- txt[txt$record_kind == "range", ]
for (i in seq_len(nrow(rng_rows))) {
  r <- rng_rows[i, ]
  if (r$measure == "MassShare") {
    vals <- vapply(groups, function(g) sup_val(1, "MassShare", g), numeric(1))
    add("prose_aggregate", 1, "Cerebellum", "MassShare", "all groups",
        r$range_low, "Results text (printed range, low)", min(vals),
        "Supplementary Table 1 (min of groups)",
        if (abs(min(vals) - r$range_low) <= 0.06) "agree_rounding" else "discrepancy", "")
    add("prose_aggregate", 1, "Cerebellum", "MassShare", "all groups",
        r$range_high, "Results text (printed range, high)", max(vals),
        "Supplementary Table 1 (max of groups)",
        if (abs(max(vals) - r$range_high) <= 0.06) "agree_rounding" else "discrepancy", "")
  }
  if (r$measure == "NeuronsShareOfBrain") {
    pcts <- vapply(groups, function(g) sup_val(1, "NeuronsPct", g), numeric(1))
    add("prose_aggregate", 1, "Cerebellum", "NeuronsShareOfBrain", "all groups",
        r$range_low, "Results text (printed range, low)", min(pcts),
        "Supplementary Table 1 '% Neurons' (share of cerebellar cells)",
        if (abs(min(pcts) - r$range_low) <= 0.06) "agree_rounding" else "discrepancy",
        "the printed range matches the '% Neurons' row, not the share of whole-brain neurons")
    shares <- vapply(groups, function(g)
      100 * sup_val(1, "Neurons", g) / sup_val(10, "Neurons", g), numeric(1))
    add("prose_aggregate", 1, "Cerebellum", "NeuronsShareOfBrain", "all groups",
        r$range_high, "Results text (printed range, high)", max(shares),
        "computed share of whole-brain neurons (Tables 1 and 10)",
        "discrepancy",
        sprintf("computed shares %.1f-%.1f%%; the prose range is %.1f-%.1f%%",
                min(shares), max(shares), r$range_low, r$range_high))
  }
}
agg <- txt[txt$structure == "Cerebral cortex (grey + white matter)" &
           txt$record_kind == "group_mean" & !is.na(txt$mean), ]
for (i in seq_len(nrow(agg))) {
  r <- agg[i, ]
  s <- sup_val(7, r$measure, "Control") + sup_val(8, r$measure, "Control")
  tol <- 0.5 * 10^(-decimals(r$mean_as_printed)) + 0.011
  add("prose_aggregate", 7, "Cerebral cortex (grey + white)", r$measure, "Control",
      r$mean / 1000, "Results text (billion)", s,
      "Supplementary Tables 7 + 8 (billion)",
      if (abs(r$mean / 1000 - s) <= tol) "agree_rounding" else "discrepancy",
      "prose aggregate 'cerebral cortex as a whole' (control subjects)")
  if (nzchar(r$percent_as_printed)) {
    other <- if (r$measure == "Neurons") "NonNeuronalCells" else "Neurons"
    share <- 100 * s / (s + sup_val(7, other, "Control") +
                        sup_val(8, other, "Control"))
    printed <- as.numeric(sub(".*?(\\d+).*", "\\1", r$percent_as_printed))
    add("prose_aggregate", 7, "Cerebral cortex (grey + white)",
        paste0(r$measure, "Share"), "Control",
        printed, "Results text (printed share)", share,
        "Supplementary Tables 7 + 8",
        if (abs(share - printed) <= 0.6) "agree_rounding" else "discrepancy",
        "printed share of the cortex-as-a-whole cell total")
  }
}
ms <- (sup_val(7, "Mass", "Control") + sup_val(8, "Mass", "Control")) /
      sup_val(10, "Mass", "Control") * 100
add("prose_aggregate", 10, "Cerebral cortex (grey + white)", "MassShare", "Control",
    82, "Results text ('~82% of brain mass')", ms, "Supplementary Tables 7, 8 and 10",
    if (abs(ms - 82) <= 1.0) "agree_rounding" else "discrepancy",
    sprintf("recomputed share %.2f%%", ms))

## ---- F. Table 1 group mass means vs Supplementary Table 10 -------------------
for (g in groups) {
  m <- mean(tab1$mass_g[tab1$diagnosis_group == g])
  sv <- sup_val(10, "Mass", g)
  add("table1_vs_supplement", 10, "Whole brain", "Mass", g,
      sv, "Supplementary Table 10", m, "Table 1 (mean of per-case masses)",
      if (abs(m - sv) <= 0.011) "agree" else "discrepancy",
      sprintf("Table 1 mean %.2f g; supplement prints %.2f g", m, sv))
}

res <- do.call(rbind, out)
res <- cbind(check_id = sprintf("c%03d", seq_len(nrow(res))), res)
write.csv(res, file.path(here, "AndradeMoraes_etal_2013_internal_check.csv"),
          row.names = FALSE, na = "", fileEncoding = "UTF-8")
print(table(res$check_type, res$verdict))
message("internal check: ", nrow(res), " checks written")
