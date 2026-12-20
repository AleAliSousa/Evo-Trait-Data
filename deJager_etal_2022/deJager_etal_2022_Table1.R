# Table 1, printed p. 450, PDF p. 4. Return the analysis rows for the paper's calibration.
final.dataframe <- local({
  folder <- local({
    for (frame in rev(sys.frames())) {
      path <- frame$ofile
      if (is.character(path) && length(path) == 1L && nzchar(path)) return(dirname(normalizePath(path)))
    }
    arg <- grep("^--file=", commandArgs(FALSE), value = TRUE)
    if (length(arg)) return(dirname(normalizePath(sub("^--file=", "", arg[1]))))
    if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
      path <- rstudioapi::getActiveDocumentContext()$path
      if (nzchar(path)) return(dirname(normalizePath(path)))
    }
    stop("Run with Rscript or source()")
  })

  printed <- read.csv(file.path(folder, "deJager_etal_2022_Table1_snapshot.csv"), skip = 1,
                      colClasses = "character", fileEncoding = "UTF-8")
  codes <- c("RF", "LF", "RA", "LA")
  sections <- which(grepl("^C[1-6]$", printed$Vertebra))
  means <- which(printed$Vertebra == "Mean")
  ranges <- which(printed$Vertebra == "Range")
  stopifnot(identical(names(printed), c("Vertebra", codes)),
            identical(printed$Vertebra[sections], paste0("C", 1:6)),
            identical(means, c(sections + 1L, nrow(printed) - 1L)),
            identical(ranges, means + 1L))

  # The last Mean/Range pair is the paper's overall summary and has no level heading.
  mean_cells <- as.vector(t(printed[means, codes]))
  range_cells <- as.vector(t(printed[ranges, codes]))
  limits <- strsplit(range_cells, "\u2013", fixed = TRUE)
  stopifnot(all(lengths(limits) == 2L))
  tab1 <- data.frame(level = rep(c(printed$Vertebra[sections], "all"), each = length(codes)),
                     variable = rep(codes, times = length(means)),
                     structure = rep(c("transverse_foramen", "vertebral_artery"), each = 2L),
                     side = c("right", "left"),
                     mean_mm2 = as.numeric(mean_cells),
                     min_mm2 = as.numeric(vapply(limits, `[[`, "", 1L)),
                     max_mm2 = as.numeric(vapply(limits, `[[`, "", 2L)),
                     n = 16L)  # Study cohort, Methods section 2.1 on printed p. 448.
  stopifnot(all(is.finite(as.matrix(tab1[c("mean_mm2", "min_mm2", "max_mm2")]))))

  local_table <- tab1
  for (field in c("mean_mm2", "min_mm2", "max_mm2")) {
    local_table[[field]] <- sprintf("%.2f", tab1[[field]])
  }
  write.table(local_table, file.path(folder, "deJager_etal_2022_Table1.csv"), sep = ",",
              quote = FALSE, row.names = FALSE)

  root <- dirname(folder)
  registry <- file.path(root, "_PUBLIC_ROOT.md")
  public_dir <- file.path(root, "__Public", "comparative-data")
  if (file.exists(registry) && dir.exists(public_dir)) {
    if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(root, "_helpers", "item_registry.R")))) source(file.path(root, "_helpers", "item_registry.R"), local = FALSE)
    if (!exists("evom1_item_encoded", mode = "function")) local({
      a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
      o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
      d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
      while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
      if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
      source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
    })
    encoded <- unname(evom1_item_encoded("deJager_etal_2022_Table1", must_exist = FALSE))
    if (!is.na(encoded) && nzchar(encoded)) {
      public_file <- file.path(public_dir, paste0(encoded, ".tsv"))
      write.table(tab1, public_file, sep = "\t", row.names = FALSE)
      message("Wrote ", public_file)
    } else {
      warning("No 'Item encoded' for deJager_etal_2022_Table1; public TSV skipped.")
    }
  } else {
    warning("Registry or public data directory unavailable; public TSV skipped.")
  }
  tab1
})
