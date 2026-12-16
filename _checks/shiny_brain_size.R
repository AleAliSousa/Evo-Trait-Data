# Local integration: label classification, plotting data and source provenance.
library(testthat)
Sys.setenv(EVOM1_SOURCE = "local")
repo <- normalizePath(getwd())
setwd(file.path(repo, "__ShinyApp"))
app <- new.env(parent = globalenv())
lines <- readLines("app.R")
eval(parse(text = lines[seq_len(grep("^shinyApp\\(", lines) - 1L)]), app)

test_that("both combined traits are classified, plot-ready and paired", {
  labs <- c("Brain mass (all usable sources) (g)", "Brain volume (all usable sources) (mL)")
  expect_true(all(labs %in% app$numeric_labels))
  m <- app$compiled[app$compiled$Variable == labs[1], ]
  v <- app$compiled[app$compiled$Variable == labs[2], ]
  # Step 50 (16 Dec 2026): the expectations below are written against the served table as it is read from
  # __compiled/compiled_long.csv.gz, which the app reads minus the species left out of it. Reasons:
  #  * "> 3000 rows" predates "Mammals only" (owner, 3 December 2026): the table holds 3,096 rows for
  #    each label over 3,025 species of all classes; the app serves the mammals (2,182 rows, 2,112 species).
  #    The row count is now checked against the table itself (nothing but left-out species may be lost) and
  #    the old size expectation becomes a floor on the mammal species (> 2000).
  #  * "no duplicated Species" was never a property of the table: a subspecies is served as its own row
  #    (column Subspecies, subspecies rule of __compiled/README.md), so 52 species have 2-4 rows. The app does
  #    not read the Subspecies column, so these rows look like repeats there. What is checked instead:
  #    (Species, Subspecies) is unique in the table, at most one row per species has a blank Subspecies, and
  #    every repeated species in the app is such a species.
  #  * the mass = 1.036 x volume ratio cannot be matched by Species when a species has several rows
  #    (match() took the first row: 68 false mismatches); it is checked on (Species, Subspecies).
  raw <- utils::read.csv(file.path(repo, "__compiled", "compiled_long.csv.gz"), colClasses = "character",
                         na.strings = character(0), encoding = "UTF-8")
  rm_ <- raw[raw$Variable == labs[1], ]
  rv <- raw[raw$Variable == labs[2], ]
  expect_gt(nrow(rm_), 0L)
  keep <- !rm_$Species %in% app$left_out_species$Species
  expect_equal(nrow(m), sum(keep))
  expect_equal(nrow(v), sum(!rv$Species %in% app$left_out_species$Species))
  expect_gt(length(unique(m$Species)), 2000)
  expect_setequal(m$Species, v$Species)
  expect_equal(anyDuplicated(rm_[c("Species", "Subspecies")]), 0L)
  expect_equal(anyDuplicated(rv[c("Species", "Subspecies")]), 0L)
  expect_equal(anyDuplicated(rm_$Species[rm_$Subspecies == ""]), 0L)
  expect_equal(anyDuplicated(rv$Species[rv$Subspecies == ""]), 0L)
  repeated <- unique(m$Species[duplicated(m$Species)])
  expect_true(all(vapply(repeated, function(s) any(rm_$Subspecies[rm_$Species == s] != ""), logical(1))))
  expect_true(all(is.finite(m$Value_num) & m$Value_num > 0))
  expect_equal(sort(m$Value_num), sort(as.numeric(rm_$Value_num[keep])), tolerance = 1e-8)
  pair <- merge(rm_, rv, by = c("Species", "Subspecies"), suffixes = c("_m", "_v"))
  expect_equal(nrow(pair), nrow(rm_))
  expect_equal(as.numeric(pair$Value_num_m), as.numeric(pair$Value_num_v) * 1.036, tolerance = 1e-8)
  expect_true(all(nzchar(m$Items)))
  # Combined brain size is a derived trait of the one route (step 28): Source lists the items; Source_details the
  # counted reports after conversion, the volume label the same reports divided by 1.036
  expect_true(all(grepl("^mean of [0-9]+ reports? after conversion; ", m$Source_details)))
  expect_true(all(grepl(" x1/1.036: ", v$Source_details)))
  expect_true("Brain mass (measured or estimated from volume) (g)" %in% app$numeric_labels)
})

test_that("both representations work as regression predictors", {
  shiny::testServer(app$server, {
    session$setInputs(r_y = "Neocortex_Vol.mm3", r_x = "Brain mass (all usable sources) (g)",
      r_control = "none", r_log = TRUE, r_method = "OLS", r_clade = "All", r_cohort = "")
    mass_fit <- r_ok()
    expect_gt(mass_fit$n, 100)
    expect_no_error(output$r_plot)
    session$setInputs(r_x = "Brain volume (all usable sources) (mL)")
    expect_equal(r_ok()$n, mass_fit$n)
    expect_setequal(r_ok()$species$Species, mass_fit$species$Species)
    expect_no_error(output$r_plot)
  })
})
