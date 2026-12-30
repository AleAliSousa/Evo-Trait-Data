## OliveiraPinto_etal_2016_Table1.R -- snapshot -> analysis CSV + public TSV
##
## Oliveira-Pinto, A. V., et al. (2016). Do age and sex impact on the absolute
## cell numbers of human brain regions? Brain Structure and Function, 221,
## 3547-3559. https://doi.org/10.1007/s00429-015-1118-4
##
## Table 1 (printed p. 3549): the 33 cases with demographic and clinical data,
## plus the printed mean row at the foot of the table. The frozen snapshot is
## built from the publisher PDF by OliveiraPinto_etal_2016_Table1_snapshot.py
## and keeps the printed layout (caption, headers, values as printed, mean
## row, footnotes). This reader only reads the snapshot: it parses the four
## weight/age columns to numbers (printed "NA" becomes NA), keeps the
## clinical columns as printed, and checks the printed mean row against the
## case rows (table_checks, HOWTO section 7a). Values are never changed to
## make a check pass.

## 0. PATHS --------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  if (!is.null(o)) return(normalizePath(o))
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))   # "OliveiraPinto_etal_2016_Table1"
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d <- dirname(d)
  if (file.exists(file.path(d, "_PUBLIC_ROOT.md"))) d else NA_character_
})
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA_character_

## 1. LOAD ------------------------------------------------------------
snap <- read.csv(snapshot_csv, stringsAsFactors = FALSE, check.names = FALSE,
                 colClasses = "character", na.strings = "", encoding = "UTF-8",
                 skip = 1)   # the snapshot's first row is the printed caption
is_case <- grepl("^[0-9]+$", snap$Case)
is_mean <- !is.na(snap$Sex) & snap$Sex == "Mean"
cases_snap <- snap[is_case, , drop = FALSE]
mean_snap  <- snap[is_mean, , drop = FALSE]
stopifnot(nrow(cases_snap) == 33L, nrow(mean_snap) == 1L,
          identical(cases_snap$Case, as.character(1:33)))

num <- function(x) {           # printed token -> number ("NA" -> NA)
  x <- trimws(x)
  out <- suppressWarnings(as.numeric(x))
  out[is.na(x) | x == "NA"] <- NA_real_
  out
}
lead_num <- function(x) as.numeric(sub("^([0-9.]+).*$", "\\1", x))       # "65.4 (2.96)a" -> 65.4
paren_num <- function(x) as.numeric(sub("^.*\\(([0-9.]+)\\).*$", "\\1", x)) # "65.4 (2.96)a" -> 2.96

## 2. ANALYSIS TABLE ----------------------------------------------------
mk <- function(df, row_type) {
  data.frame(
    species_as_published = "Homo sapiens",
    case_no = if (row_type == "data") as.integer(df$Case) else NA_integer_,
    sex = df$Sex,
    age_years = if (row_type == "data") num(df[["Age (years)"]]) else lead_num(df[["Age (years)"]]),
    brain_weight_g = if (row_type == "data") num(df[["Brain weight (g)"]]) else lead_num(df[["Brain weight (g)"]]),
    cbl_weight_g = if (row_type == "data") num(df[["Cbl weight (g)"]]) else lead_num(df[["Cbl weight (g)"]]),
    mtl_weight_g = if (row_type == "data") num(df[["MTL weight (g)"]]) else lead_num(df[["MTL weight (g)"]]),
    cdr_as_printed = df$CDR,
    iqcode_as_printed = df$IQCODE,
    braak_as_printed = df$Braak,
    cerad_as_printed = df$CERAD,
    ap_diagnostic_as_printed = df[["AP diagnostic"]],
    time_from_death_to_fixation_as_printed = df[["Time from death to fixation (pH at fixation)"]],
    cause_of_death_as_printed = df[["Cause of death"]],
    row_type = row_type,
    printed_mean_note = "",
    stringsAsFactors = FALSE)
}
final.dataframe <- rbind(mk(cases_snap, "data"), mk(mean_snap, "printed_mean"))
final.dataframe$printed_mean_note[final.dataframe$row_type == "printed_mean"] <- paste0(
  "printed mean row: Age (years) ", mean_snap[["Age (years)"]],
  "; Brain weight (g) ", mean_snap[["Brain weight (g)"]],
  "; Cbl weight (g) ", mean_snap[["Cbl weight (g)"]],
  "; MTL weight (g) ", mean_snap[["MTL weight (g)"]],
  "; Time from death to fixation (pH at fixation) ",
  mean_snap[["Time from death to fixation (pH at fixation)"]],
  " (the parenthetical carries superscript '2' as printed, not the footnote mark 'a')")
stopifnot(nrow(final.dataframe) == 34L)

## 3. TABLE CHECKS (section 7a): the printed mean row against the case rows --
## Tolerance is half a unit of the last printed decimal. Blanks/print-NA cells
## are left out, never counted as zero. Mismatches are warned and kept.
time_min <- function(x) {
  h <- as.numeric(sub("^([0-9]+) h.*$", "\\1", x))
  m <- suppressWarnings(as.numeric(sub("^.* ([0-9]+) min.*$", "\\1", x)))
  m[is.na(m)] <- 0
  h * 60 + m
}
ck <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, note = "") {
  d <- observed - printed
  ck[[length(ck) + 1L]] <<- data.frame(
    check_id = check_id, basis = basis, observed = observed, printed = printed,
    difference = d, tolerance = tolerance,
    status = ifelse(abs(d) <= tolerance, "pass", "mismatch"), note = note,
    stringsAsFactors = FALSE)
}
d33 <- final.dataframe[final.dataframe$row_type == "data", ]
add_check("mean_age_years", "mean of the 33 printed ages vs printed mean row, Age (years)",
          mean(d33$age_years), lead_num(mean_snap[["Age (years)"]]), 0.05,
          "the four text group means (66.2/64.4/65.4/64.6) all match the case ages; only the table's overall mean row differs")
add_check("mean_brain_weight_g", "mean of the 33 printed brain weights vs printed mean row",
          mean(d33$brain_weight_g), lead_num(mean_snap[["Brain weight (g)"]]), 0.05)
add_check("mean_cbl_weight_g", "mean of the 31 printed cerebellum weights (cases 4 and 14 print NA, left out) vs printed mean row",
          mean(d33$cbl_weight_g, na.rm = TRUE), lead_num(mean_snap[["Cbl weight (g)"]]), 0.05,
          "n = 31 of 33")
add_check("mean_mtl_weight_g", "mean of the 32 printed MTL weights (case 20 prints NA, left out) vs printed mean row",
          mean(d33$mtl_weight_g, na.rm = TRUE), lead_num(mean_snap[["MTL weight (g)"]]), 0.05,
          "n = 32 of 33")
add_check("mean_time_min", "mean of the 33 printed times from death to fixation, in minutes, vs printed mean row '12 h 50 min' = 770",
          mean(time_min(d33$time_from_death_to_fixation_as_printed)), 770, 1.0,
          "tolerance 1.0 min = rounding of the printed cells (0.5 min each) plus rounding of the printed mean (0.5 min). The mean row's parenthetical '(0.13)2' is not checked: its unit is not stated and it carries superscript '2', not the footnote mark 'a'")
sem_check <- function(id, x, cell, tol, label) {
  v <- x[!is.na(x)]
  n <- length(v)
  sd_pop <- sd(v) * sqrt((n - 1) / n)
  add_check(id, paste0("SEM of the printed ", label, " (sample SD/sqrt(n), n = ", n,
                       ") vs the mean row's parenthetical value"),
            sd(v) / sqrt(n), paren_num(cell), tol,
            paste0("footnote a calls the parenthesis a standard deviation; the SD of the cells is ",
                   sprintf("%.2f", sd(v)), ", so the parenthesis is an SEM, not the SD. ",
                   "With the population SD (", sprintf("%.2f", sd_pop), ") the SEM would be ",
                   sprintf("%.2f", sd_pop / sqrt(n)), "."))
}
sem_check("parenthesis_age", d33$age_years, mean_snap[["Age (years)"]], 0.005, "ages")
sem_check("parenthesis_brain_weight", d33$brain_weight_g, mean_snap[["Brain weight (g)"]], 0.05, "brain weights")
sem_check("parenthesis_cbl_weight", d33$cbl_weight_g, mean_snap[["Cbl weight (g)"]], 0.05, "cerebellum weights")
sem_check("parenthesis_mtl_weight", d33$mtl_weight_g, mean_snap[["MTL weight (g)"]], 0.05, "MTL weights")
table_checks <- do.call(rbind, ck)
if (any(table_checks$status == "mismatch"))
  warning(sum(table_checks$status == "mismatch"),
          " table check(s) did not pass -- values kept as printed; see the item README", call. = FALSE)

## 4. WRITE CSV + PUBLIC TSV ----------------------------------------------
write.csv(final.dataframe, final_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) { d <- getwd(); while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d) }
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
item_encoded <- evom1_item_encoded(item_name)
write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
            sep = "\t", row.names = FALSE, na = "", quote = FALSE)

## 5. VALIDATE --------------------------------------------------------------
loader <- file.path(base, "_tools", "dataset_builder", "load_dataset_builder.R")
if (!is.na(base) && file.exists(loader)) {
  source(loader)
  reg <- suppressMessages(evom1_registry_items(table = "main", na_empty = TRUE))
  registry <- data.frame(`Item name` = as.character(reg[["Item name"]]),
                         `Item encoded` = as.character(reg[["Item encoded"]]),
                         check.names = FALSE, stringsAsFactors = FALSE)
  print(tryCatch(validate_dataset_item(
    csv_file           = final_csv,
    tsv_file           = file.path(tsv_dir, paste0(item_encoded, ".tsv")),
    readme_file        = file.path(folder, paste0(item_name, ".README.md")),
    definitions_file   = file.path(folder, "reference_tables", paste0(item_name, "_definitions.csv")),
    frozen_source_file = snapshot_csv,
    registry           = registry,
    item_name          = item_name,
    item_encoded       = item_encoded),
    error = function(e) warning("validate_dataset_item() could not run on this machine: ",
                                conditionMessage(e), call. = FALSE)))
}
message(item_name, ": ", nrow(final.dataframe), " rows; table checks: ",
        paste(names(table(table_checks$status)), table(table_checks$status), sep = " = ", collapse = ", "))
