## CastroFonseca_etal_2023_Tables1-2_internal_check.R -- internal check (build HOWTO sec. 7b):
##   recompute the Results text's printed group statistics from the Tables 1-2 snapshots.
##
## Castro-Fonseca, E., et al. (2023). The influence of age and sex on the absolute cell numbers
##   of the human brain cerebral cortex. Cerebral Cortex, 33(13), 8654-8666.
##   https://doi.org/10.1093/cercor/bhad148
##
## The Results text (journal pp. 8658-8659) prints group statistics for the 43 tabulated
## subjects: numbers of subjects, age ranges, mean +/- SD age by sex with the comparison's
## P value, mean +/- SD brain mass by sex, and the brain-mass/age correlation. This script
## recomputes all of them from the frozen Tables 1-2 snapshots and compares them with the
## printed values, which it reads from the Results Text item's analysis CSV (no constant is
## restated here). Output: CastroFonseca_etal_2023_Tables1-2_internal_check.csv beside this
## script. Discrepancies are reported, never corrected.
##
## Two printed caveats govern the reading of the results:
##   * Brain mass: "For brain mass comparison, we included more cases because of data
##     availability" (Results, p. 8658) -- the printed brain-mass means need not be
##     reproducible from the 43 tabulated subjects alone.
##   * Correlations: "sex was included as a covariate in the correlation tests" (Methods,
##     p. 8657) -- the printed brain-mass/age r may be the sex-adjusted (partial) correlation,
##     so both the raw Pearson r and the sex-partial r are computed and compared.
## The paper's Figure 4 check (recomputing means and correlations from digitized points) could
## NOT be run: in the publisher PDF, Figure 4 is a single raster image with no vector drawing
## commands, so no figure item was built (see the paper README). Per-subject cell numbers are
## not printed anywhere in the paper, so the cell-number means cannot be recomputed either.

options(scipen = 999)
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  stop("Run with Rscript file.R", call. = FALSE)
})
here  <- dirname(.sp)                       # .../CastroFonseca_etal_2023/internal_checks
paper <- dirname(here)                      # .../CastroFonseca_etal_2023

## ---- the tabulated subjects, from the two frozen snapshots (same parsing as the reader) ----
read_subjects <- function(file, sex) {
  raw <- utils::read.csv(file, colClasses = "character", check.names = FALSE, header = FALSE,
                         na.strings = "", encoding = "UTF-8")
  dat <- raw[3:(nrow(raw) - 1), , drop = FALSE]
  data.frame(sex = sex,
             age = as.numeric(dat[[2]]),
             brain_mass = as.numeric(gsub(",", "", dat[[5]], fixed = TRUE)),
             stringsAsFactors = FALSE)
}
subj <- rbind(read_subjects(file.path(paper, "CastroFonseca_etal_2023_Tables1-2_Table1_snapshot.csv"), "male"),
              read_subjects(file.path(paper, "CastroFonseca_etal_2023_Tables1-2_Table2_snapshot.csv"), "female"))
m <- subj[subj$sex == "male", ]; f <- subj[subj$sex == "female", ]

## ---- the printed values, from the Results Text item's analysis CSV ----
txt <- utils::read.csv(file.path(paper, "CastroFonseca_etal_2023_ResultsText.csv"),
                       stringsAsFactors = FALSE, encoding = "UTF-8")
pv <- function(structure, sex_group, measure, field) {
  i <- which(txt$structure == structure & txt$sex_group == sex_group & txt$measure == measure &
             txt$section == "Results")
  if (length(i) != 1L) stop("printed-value lookup failed: ", structure, "/", sex_group, "/",
                            measure, call. = FALSE)
  txt[[field]][i]
}

rows <- list()
add <- function(check_id, observed, printed, tolerance, note, basis =
                "Tables 1-2 snapshots recomputed vs the value printed in the Results text") {
  d <- abs(observed - printed)
  rows[[length(rows) + 1L]] <<- data.frame(
    check_id = check_id, basis = basis,
    observed = format(round(observed, 4), nsmall = 4), printed = format(round(printed, 4), nsmall = 4),
    difference = round(d, 4), tolerance = tolerance,
    status = if (d <= tolerance) "agree" else "CHECK", note = note, stringsAsFactors = FALSE)
}
add("n_subjects_male", nrow(m), pv("Subjects", "male", "n_subjects", "mean"), 0,
    "Results, p. 8658")
add("n_subjects_female", nrow(f), pv("Subjects", "female", "n_subjects", "mean"), 0,
    "Results, p. 8658")
add("age_range_male_low", min(m$age), pv("Subjects", "male", "age_range", "range_low"), 0, "Results, p. 8658")
add("age_range_male_high", max(m$age), pv("Subjects", "male", "age_range", "range_high"), 0, "Results, p. 8658")
add("age_range_female_low", min(f$age), pv("Subjects", "female", "age_range", "range_low"), 0, "Results, p. 8658")
add("age_range_female_high", max(f$age), pv("Subjects", "female", "age_range", "range_high"), 0, "Results, p. 8658")
add("mean_age_male", mean(m$age), pv("Subjects", "male", "age", "mean"), 0.05, "Results, p. 8658")
add("sd_age_male", sd(m$age), pv("Subjects", "male", "age", "sd"), 0.05, "Results, p. 8658")
add("mean_age_female", mean(f$age), pv("Subjects", "female", "age", "mean"), 0.05, "Results, p. 8658")
add("sd_age_female", sd(f$age), pv("Subjects", "female", "age", "sd"), 0.05, "Results, p. 8658")
add("age_sex_difference_p", t.test(m$age, f$age)$p.value,
    as.numeric(pv("Subjects", "male", "age", "p_value_as_printed")), 0.01,
    "Welch two-sample t test on the tabulated ages vs the printed P = 0.33 (the paper's test is a one-way ANOVA with sex as covariate; Methods, p. 8657)")
add("mean_brain_mass_male", mean(m$brain_mass), pv("Brain", "male", "brain_mass", "mean"), 0.5,
    "Printed from MORE cases than the 43 tabulated (Results, p. 8658), so exact agreement is not expected")
add("sd_brain_mass_male", sd(m$brain_mass), pv("Brain", "male", "brain_mass", "sd"), 0.5,
    "Same caveat as mean_brain_mass_male")
add("mean_brain_mass_female", mean(f$brain_mass), pv("Brain", "female", "brain_mass", "mean"), 0.5,
    "Printed from MORE cases than the 43 tabulated (Results, p. 8658), so exact agreement is not expected")
add("sd_brain_mass_female", sd(f$brain_mass), pv("Brain", "female", "brain_mass", "sd"), 0.5,
    "Same caveat as mean_brain_mass_female")

## brain-mass sex difference: printed as P < 0.001 (an inequality, not a number)
p_bm <- t.test(m$brain_mass, f$brain_mass)$p.value
rows[[length(rows) + 1L]] <- data.frame(
  check_id = "brain_mass_sex_difference_p",
  basis = "Tables 1-2 snapshots recomputed vs the value printed in the Results text",
  observed = format(round(p_bm, 5), nsmall = 5), printed = "< 0.001",
  difference = NA_real_, tolerance = NA_real_,
  status = if (p_bm < 0.001) "agree" else "CHECK",
  note = "Welch two-sample t test on the tabulated brain masses; printed as an inequality. Caveat: the printed comparison used more cases (Results, p. 8658)",
  stringsAsFactors = FALSE)

## brain mass vs age: raw Pearson and sex-partial correlations vs printed r = -0.31, P = 0.02
ct_raw <- cor.test(subj$age, subj$brain_mass)
resid_bm  <- residuals(lm(brain_mass ~ sex, data = subj))
resid_age <- residuals(lm(age ~ sex, data = subj))
ct_par <- cor.test(resid_age, resid_bm)
printed_r <- pv("Brain", "both sexes", "correlation_with_age", "r")
printed_p <- as.numeric(pv("Brain", "both sexes", "correlation_with_age", "p_value_as_printed"))
add("brain_mass_age_r_raw_pearson", unname(ct_raw$estimate), printed_r, 0.02,
    "Raw Pearson correlation over the 43 tabulated subjects")
add("brain_mass_age_r_partial_sex", unname(ct_par$estimate), printed_r, 0.02,
    "Partial correlation with sex partialled out (the paper includes sex as a covariate in its correlation tests; Methods, p. 8657)")
p_pick <- if (abs(unname(ct_par$estimate) - printed_r) <= abs(unname(ct_raw$estimate) - printed_r))
            ct_par$p.value else ct_raw$p.value
add("brain_mass_age_p", p_pick, printed_p, 0.01,
    "P of whichever of the raw/partial correlations sits closer to the printed r")

checks <- do.call(rbind, rows)
out <- file.path(here, "CastroFonseca_etal_2023_Tables1-2_internal_check.csv")
write.csv(checks, out, row.names = FALSE, na = "", fileEncoding = "UTF-8")
message("Internal check: ", sum(checks$status == "agree"), " of ", nrow(checks),
        " agree; wrote ", out)
print(checks[, c("check_id", "observed", "printed", "difference", "status")])
