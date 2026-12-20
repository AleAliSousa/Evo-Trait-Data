# Locate this reader for Rscript, source() and the repository dataset builder.
expected <- "Barbas__1988_Connectivity.R"
script <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value=TRUE)[1])
for (frame in rev(sys.frames())) {
  candidates <- c(character(), if (is.character(frame$ofile)) frame$ofile, if (is.character(frame$file)) frame$file)
  paths <- candidates[stringi::stri_trans_nfc(basename(candidates)) == expected]
  if (length(paths)) {
    script <- paths[1]
    break
  }
}
script <- normalizePath(script, mustWork = TRUE)
folder <- dirname(script)
root <- dirname(folder)
item_name <- stringi::stri_trans_nfc(tools::file_path_sans_ext(basename(script)))
source(file.path(root, "_tools", "dataset_builder", "read_cortical_projection_records.R"), local = TRUE)
final.dataframe <- read_cortical_projection_records(folder, item_name)

# Keep case percentages and detection limits distinct from laminar classifications.
tab <- utils::read.csv(file.path(folder, "reference_tables", "Barbas__1988_Table2_snapshot.csv"),
                       header = FALSE, colClasses = "character", na.strings = NULL)
case_ids <- sub("^Case: ", "", as.character(unlist(tab[5L, -1L], use.names = FALSE)))
stopifnot(identical(case_ids, as.character(seq_len(8L))))
body <- tab[6L:19L, ]
case_values <- do.call(rbind, lapply(seq_along(case_ids), function(j) {
  raw <- body[[j + 1L]]
  data.frame(source_row = body[[1L]], case_id = case_ids[j], area_injected = sub("^Area: ", "", tab[4L, j + 1L]),
             percent_as_printed = raw, percent = suppressWarnings(as.numeric(raw)),
             detection = ifelse(raw == "*", "<0.1%", ifelse(raw == "—", "no labeled neurons", "reported percentage")),
             row_type = ifelse(body[[1L]] == "Total", "printed total", "source region"))
}))
utils::write.csv(case_values, file.path(folder, "reference_tables", "Barbas__1988_Table2_case_percentages.csv"),
                 row.names = FALSE, na = "", fileEncoding = "UTF-8")

if (!exists("evom1_item_encoded", mode = "function") && isTRUE(file.exists(file.path(root, "_helpers", "item_registry.R")))) source(file.path(root, "_helpers", "item_registry.R"), local = FALSE)
if (!exists("evom1_item_encoded", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  o <- NULL; for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { o <- fr$ofile; break }
  d <- if (!is.null(o)) dirname(normalizePath(o)) else if (length(a)) dirname(normalizePath(gsub("~+~", " ", sub("^--file=", "", a[1]), fixed = TRUE), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- dirname(d)
  if (!file.exists(file.path(d, "_helpers", "item_registry.R"))) d <- Sys.getenv("EVOM1_REPO", d)
  source(file.path(d, "_helpers", "item_registry.R"), local = FALSE)
})
item_encoded <- unname(evom1_item_encoded(item_name, must_exist = FALSE))
stopifnot(!is.na(item_encoded))
stopifnot(!is.na(item_encoded), nzchar(item_encoded))
utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
          row.names=FALSE, na="", fileEncoding="UTF-8")
utils::write.table(final.dataframe, file.path(root, "__Public", "comparative-data", paste0(item_encoded, ".tsv")),
            sep="\t", row.names=FALSE, quote=TRUE, na="", fileEncoding="UTF-8")
